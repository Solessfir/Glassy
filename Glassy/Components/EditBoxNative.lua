local Core, Constants, Utils = unpack(select(2, ...))

local super = Utils.super
local EditBoxMixin = Core.Components.EditBoxMixin
local Helpers = Core.Components.EditBoxHelpers
local getVerticalPadding = Helpers.getVerticalPadding
local hasVisibleBackground = Helpers.hasVisibleBackground

local EditBoxVisibilityChanged = Constants.ACTIONS.EditBoxVisibilityChanged
local UPDATE_CONFIG = Constants.EVENTS.UPDATE_CONFIG
local CreateSeparatorFrame = Core.Components.CreateSeparatorFrame

-- WoW provides these globals at runtime, so suppress Luacheck's undefined-global warning while localizing them.
-- luacheck: push ignore 113
local C_ChatInfo = C_ChatInfo
local C_Timer = C_Timer
local ChatFrameUtil = ChatFrameUtil
local CreateFrame = CreateFrame
local CreateKeyChordStringUsingMetaKeyState = CreateKeyChordStringUsingMetaKeyState
local GetBindingAction = GetBindingAction
local GetCurrentKeyBoardFocus = GetCurrentKeyBoardFocus
local InCombatLockdown = InCombatLockdown
local IsAltKeyDown = IsAltKeyDown
local IsControlKeyDown = IsControlKeyDown
-- luacheck: pop

local EDIT_BOX_RIGHT_PADDING = 8
local SAVED_COMMAND_LIMIT = 32

local function isChatMessagingLocked()
  return C_ChatInfo and
    C_ChatInfo.InChatMessagingLockdown and
    C_ChatInfo.InChatMessagingLockdown()
end

local function keepsCommandHistory()
  return Core.db.profile.saveCommandHistory and not Core:IsPratModuleEnabled("History", "savehistory")
end

local function isRecallableCommand(text)
  if (_G.canaccessvalue and not _G.canaccessvalue(text)) or type(text) ~= "string"
    or #text > 1280 or text:find("[%c]") then return false end
  local command = text:match("^/[^/%s]+")
  if not command or command:match("^/%d+$") then return false end
  command = command:upper()
  local kind = _G.hash_ChatTypeInfoList and _G.hash_ChatTypeInfoList[command]
  -- Native history also records sent chat with a channel prefix. Keep only commands.
  if kind and _G.ChatTypeInfo and _G.ChatTypeInfo[kind] then return false end
  return _G.IsSecureCmd and not _G.IsSecureCmd(command)
end

function EditBoxMixin:ConnectCommandHistory()
  if not self.AddHistoryLine or not _G.hooksecurefunc then return end
  local history = Core.db.char.commandHistory
  if keepsCommandHistory() and type(history) == "table" then
    -- Let the client recall commands through its Alt+Up/Down history.
    for index = math.max(1, #history - SAVED_COMMAND_LIMIT + 1), #history do
      if isRecallableCommand(history[index]) then self:AddHistoryLine(history[index]) end
    end
  end
  _G.hooksecurefunc(self, "AddHistoryLine", function (_, text)
    if not keepsCommandHistory() or not isRecallableCommand(text) then return end
    local commands = Core.db.char.commandHistory
    if type(commands) ~= "table" then
      commands = {}
      Core.db.char.commandHistory = commands
    end
    for index = #commands, 1, -1 do
      if commands[index] == text then table.remove(commands, index) end
    end
    commands[#commands + 1] = text
    while #commands > SAVED_COMMAND_LIMIT do table.remove(commands, 1) end
  end)
end

-- Blizzard calls this extension after its own autocomplete and before switching chat channels.
local nativeCustomTab = _G.ChatEdit_CustomTabPressed
if type(nativeCustomTab) == "function" then
  _G.ChatEdit_CustomTabPressed = function (editBox)
    if nativeCustomTab(editBox) then return true end
    if not editBox.glassyEditBoxInitialized or not Core.db.profile.completePlayerNames
      or Core:IsPratModuleEnabled("PlayerNames") or isChatMessagingLocked() then return end
    local text = editBox:GetText()
    if _G.canaccessvalue and not _G.canaccessvalue(text) then return end
    if text:sub(1, 1) == "/" or editBox:GetCursorPosition() ~= #text then return end
    local prefix = text:match("([^%s]+)$")
    if not prefix then return end
    local name = Core:GetModule("MessageFormatting"):CompletePlayerName(prefix)
    if not name or name == prefix then return end
    local completed = text:sub(1, #text - #prefix)..name.." "
    editBox:SetText(completed)
    editBox:SetCursorPosition(#completed)
    return true
  end
end

local function setPropagateKeyboardInput(editBox, propagate)
  if InCombatLockdown() then
    return false
  end
  editBox:SetPropagateKeyboardInput(propagate)
  return true
end

-- Bindings.xml actions mapped to a chat type, or a channel number.
local CHAT_BINDINGS = {
  GLASSY_CHAT_SAY = "SAY",
  GLASSY_CHAT_YELL = "YELL",
  GLASSY_CHAT_PARTY = "PARTY",
  GLASSY_CHAT_RAID = "RAID",
  GLASSY_CHAT_INSTANCE = "INSTANCE_CHAT",
  GLASSY_CHAT_GUILD = "GUILD",
  GLASSY_CHAT_OFFICER = "OFFICER",
  GLASSY_CHAT_REPLY = "REPLY",
}
for channel = 1, 5 do
  CHAT_BINDINGS["GLASSY_CHAT_CHANNEL"..channel] = channel
end

-- Bindings.xml actions mapped to a docked tab index, or relative direction.
local TAB_BINDINGS = {
  GLASSY_CHAT_TAB_PREV = "PREV",
  GLASSY_CHAT_TAB_NEXT = "NEXT",
}
for index = 1, 10 do
  TAB_BINDINGS["GLASSY_CHAT_TAB"..index] = index
end

local function localize(text)
  return Core.Localize and Core:Localize(text) or text
end

BINDING_HEADER_GLASSY = "Glassy"
for action, target in pairs(CHAT_BINDINGS) do
  _G["BINDING_NAME_"..action] = type(target) == "number"
    and string.format("%s %d", _G.CHANNEL or "Channel", target)
    -- The labels of Blizzard's chat menu, which has no officer entry.
    or _G[target.."_MESSAGE"] or _G["CHAT_MSG_"..target] or target
end
for action, target in pairs(TAB_BINDINGS) do
  _G["BINDING_NAME_"..action] = type(target) == "number"
    and string.format(localize("Tab %d"), target)
    or localize(target == "PREV" and "Previous tab" or "Next tab")
end

-- What the box sends to, as Blizzard resolved it.
local function chatKey(editBox)
  return table.concat({tostring(editBox:GetChatType()), tostring(editBox:GetChannelTarget()), tostring(editBox:GetTellTarget())}, ":")
end

-- A chat type set by addon code is tainted, and Blizzard blocks sending with it during the lockdown.
local function refuseLockedSwitch()
  if not isChatMessagingLocked() then return false end
  Utils.notify(Core:Localize("Chat shortcuts are unavailable during chat messaging lockdown. Type /i, /p, or /ra instead."))
  return true
end

-- Blizzard's own prefix handling keeps the typed text, so switching works like typing "/p " in front of it.
-- With `toggle`, a switch that leaves an empty box in the same chat closes it like Escape.
-- The switch decides, as Blizzard turns Party into Instance in a dungeon group and Reply into a whisper.
-- Escape would also throw away typed text, so a draft stays.
-- A refused switch (locked chat, a channel not joined, Reply with no whispers yet) leaves the box as it was.
function EditBoxMixin:SwitchChat(target, toggle)
  if refuseLockedSwitch() then
    return
  end
  local before = toggle and self:GetText() == "" and chatKey(self)
  local switched
  if type(target) == "number" then
    switched = self:HandleChatType(self:GetText(), "/"..target, 0)
  else
    -- Without a home group, Party and Raid mean the instance group's chat, even when that group is not a raid.
    -- Blizzard redirects Raid only for instance raids and otherwise resets the box to Say when it next opens.
    if (target == "PARTY" and not IsInGroup(LE_PARTY_CATEGORY_HOME) or target == "RAID" and not IsInRaid(LE_PARTY_CATEGORY_HOME))
      and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
      target = "INSTANCE_CHAT"
    end
    -- Reply reports success even with no one to reply to.
    switched = self:ProcessChatType(self:GetText(), target, 0)
      and (target ~= "REPLY" or ChatFrameUtil.GetLastTellTarget() ~= nil)
  end
  if before and switched and chatKey(self) == before then
    -- The script rather than the method, in case another addon replaced it.
    local onEscape = self:GetScript("OnEscapePressed")
    if onEscape then onEscape(self) else self:ClearChat() end
  end
end

-- Runs from Bindings.xml when no edit box has focus, so it only opens or resumes the box.
function _G.GlassySwitchChat(target)
  -- Opening the box anyway would leave it on Say, where a message meant for the group would go.
  if refuseLockedSwitch() then return end
  local editBox = ChatFrameUtil.GetActiveWindow() or ChatFrameUtil.OpenChat()
  if editBox then
    EditBoxMixin.SwitchChat(editBox, target)
  end
end

-- Runs from Bindings.xml when no edit box has focus, and from OnKeyDown while typing.
function _G.GlassySelectTab(target)
  local manager = Core.GetModule and Core:GetModule("UIManager", true)
  local dock = manager and manager.dock
  if dock and dock.SelectTab then
    return dock:SelectTab(target)
  end
  return false
end

local function getLeftTextPadding()
  return math.max(0, tonumber(Core.db.profile.textLeftPadding) or Core.defaults.profile.textLeftPadding)
end


local function hideExternalBackgrounds(editBox)
  local name = editBox:GetName()
  for _, suffix in ipairs({"Left", "Mid", "Right", "FocusLeft", "FocusMid", "FocusRight"}) do
    local region = _G[name..suffix]
    if region then
      region:Hide()
    end
  end

  -- Prat places its own backdrop inside Blizzard's edit box, so keep it hidden while Glassy supplies the styling.
  if editBox.pratFrame then
    editBox.pratFrame:Hide()
  end
end

function EditBoxMixin:RestoreFocusedAlpha()
  if self.glassyRestoringAlpha or not self:HasFocus() then return end
  local alpha = self:GetAlpha()
  if _G.canaccessvalue and not _G.canaccessvalue(alpha) then return end
  if alpha < 1 then
    self.glassyRestoringAlpha = true
    self:SetAlpha(1)
    self.glassyRestoringAlpha = nil
  end
end

-- Classic hides the box only after its background fades out.
function EditBoxMixin:HookClassicVisibility()
  self.glassyHooks:RawHook(self, "Show", function (frame)
    local wasVisible = frame:IsVisible()
    self.glassyHooks.hooks[frame].Show(frame)
    hideExternalBackgrounds(frame)
    if wasVisible and not self.glassyEntryVisible then
      self:ShowEntry(true)
    end
  end, true)

  self.glassyHooks:RawHook(self, "Hide", function (frame)
    if frame.glassyClearingFocus then
      return
    end

    if not frame:IsVisible() then
      self.glassyHooks.hooks[frame].Hide(frame)
      return
    end

    local messageAreaChanged = self.glassyEntryVisible
    if messageAreaChanged then
      self.glassyEntryVisible = false
      Core:Dispatch(EditBoxVisibilityChanged(false))
    end
    self.header:Hide()
    if self.headerSuffix then
      self.headerSuffix:Hide()
    end
    if frame:HasFocus() then
      frame.glassyClearingFocus = true
      frame:ClearFocus()
      frame.glassyClearingFocus = nil
    end
    self:AnimateBackgroundAlpha(0, function ()
      if not self.glassyEntryVisible then
        self.glassyHooks.hooks[frame].Hide(frame)
      end
    end)
    if messageAreaChanged then
      self:UpdateDynamicMessageArea()
    end
  end, true)
end

-- Nil while the client protects the header text.
function EditBoxMixin:GetHeaderWidth()
  local header, suffix = self.header, self.headerSuffix
  local canAccess = _G.canaccessvalue
  local width = header:GetStringWidth()
  if canAccess and not canAccess(width) then return end
  -- A header that is cut off has a fixed width and is followed by the suffix.
  if suffix and suffix:IsShown() then
    local cutWidth, suffixWidth = header:GetWidth(), suffix:GetWidth()
    if canAccess and not (canAccess(cutWidth) and canAccess(suffixWidth)) then return end
    return cutWidth + suffixWidth
  end
  return width
end

function EditBoxMixin:Init(parent, useParentWidth)
  self.glassyEditBoxInitialized = true
  -- Hide default styling
  hideExternalBackgrounds(self)

  -- Blizzard chat edit boxes default to requiring Alt for cursor movement.
  -- Glassy owns the visible edit box, so use standard arrow-key behavior.
  self:SetAltArrowKeyMode(false)
  self:ConnectCommandHistory()

  for _, suffix in ipairs({"Left", "Mid", "Right"}) do
    Utils.hookPresentation(self.glassyHooks, _G[self:GetName()..suffix], "Show", function (texture)
      texture:Hide()
    end, true)
  end

  -- Retail shows these focus textures again after Show(), using SetShown().
  for _, key in ipairs({"focusLeft", "focusMid", "focusRight"}) do
    local texture = self[key]
    if texture then texture:SetAlpha(0) end
  end

  -- New styling
  self.glassyParent = parent
  self.glassyUseParentWidth = useParentWidth == true
  self:UpdateAnchor()

  self:SetFontObject("GlassyEditBoxFont")
  self:SetWidth(self:GetLayoutWidth())
  self.header:SetFontObject("GlassyEditBoxFont")

  local function updateHeaderAnchor()
    self.header:ClearAllPoints()
    self.header:SetPoint("LEFT", getLeftTextPadding(), 0)
  end
  updateHeaderAnchor()

  self.glassyBackgroundAlpha = 1
  self:UpdateGlassyBackground()

  if self.messageSeparator == nil then
    self.messageSeparator = CreateSeparatorFrame(self)
  end
  self:UpdateMessageSeparator()

  local Ypadding = self.header:GetLineHeight() * getVerticalPadding()
  self:SetHeight(self.header:GetLineHeight() + Ypadding * 2)

  local function applyTextInsets()
    local headerWidth = self:GetHeaderWidth()
    if not headerWidth then return end
    Ypadding = self.header:GetLineHeight() * getVerticalPadding()
    self.glassyHooks.hooks[self].SetTextInsets(
      self,
      headerWidth + getLeftTextPadding(),
      EDIT_BOX_RIGHT_PADDING + (self.glassyEmoteButton and self.glassyEmoteButton:IsShown() and 20 or 0), Ypadding, Ypadding
    )
  end
  self.glassyApplyTextInsets = applyTextInsets
  Utils.hookPresentation(self.glassyHooks, self, "SetTextInsets", applyTextInsets, true)
  applyTextInsets()
  self:InitGlassyAppearance()

  if self.dynamicMessageArea == nil then
    self.dynamicMessageArea = CreateFrame("Frame", nil, self.glassyParent)
    self.dynamicMessageArea:SetPoint("TOPLEFT", self.glassyParent, "BOTTOMLEFT")
  end

  -- Workaround for editbox being open on login
  self.glassyInitialized = false

  super(self).HookScript(self, "OnShow", function ()
    hideExternalBackgrounds(self)
    self:SetAlpha(1)
    self:ShowEntry(false)
  end)

  super(self).HookScript(self, "OnEditFocusGained", function (editBox)
    editBox:RestoreFocusedAlpha()
    if editBox.glassySecondaryChatGroup then
      Core:GetModule("UIManager"):SelectSecondaryTab(editBox.chatFrame)
    end
  end)

  -- Immersion addons can fade the input itself while its native keyboard/controller focus remains active.
  self.glassyHooks:SecureHook(self, "SetAlpha", function () self:RestoreFocusedAlpha() end)

  local altInputWatcher = CreateFrame("Frame")
  altInputWatcher:Hide()
  altInputWatcher:SetScript("OnUpdate", function (watcher)
    if IsAltKeyDown() or not setPropagateKeyboardInput(self, false) then
      return
    end
    watcher:Hide()
    if self:IsVisible() and not GetCurrentKeyBoardFocus() then
      self:SetFocus()
    end
  end)

  super(self).HookScript(self, "OnKeyDown", function (editBox, key)
    setPropagateKeyboardInput(editBox, false)
    -- Key bindings never fire while the box has focus, so look up Glassy's bindings here.
    local action = GetBindingAction(CreateKeyChordStringUsingMetaKeyState(key)) or ""
    local chatTarget = CHAT_BINDINGS[action]
    if chatTarget then
      editBox:SwitchChat(chatTarget, true)
      return
    end
    local tabTarget = TAB_BINDINGS[action]
    if tabTarget then
      _G.GlassySelectTab(tabTarget)
      return
    end
    if IsAltKeyDown() and not IsControlKeyDown() then
      -- Leave native history navigation and modifier presses with the edit box.
      if key ~= "UP" and key ~= "DOWN" and key ~= "LEFT" and key ~= "RIGHT"
        and key ~= "LALT" and key ~= "RALT" and key ~= "LSHIFT" and key ~= "RSHIFT"
        and setPropagateKeyboardInput(editBox, true)
      then
        -- Release text focus before the printable character arrives.
        -- WoW handles the actual binding; the draft never needs SetText.
        editBox.glassyClearingFocus = true
        editBox:ClearFocus()
        editBox.glassyClearingFocus = nil
        altInputWatcher:Show()
      end
      return
    end

    if not IsControlKeyDown() or IsAltKeyDown() then
      return
    end

    if isChatMessagingLocked() and (key == "U" or key == "K" or key == "Y") then
      return
    end

    if key == "E" then
      editBox:SetCursorPosition(editBox:GetNumLetters())
    elseif key == "U" then
      local text = editBox:GetText()
      local cursorPosition = editBox:GetCursorPosition()
      local killedText = text:sub(1, cursorPosition)
      if killedText ~= "" then
        editBox.glassyKillBuffer = killedText
      end
      editBox:SetText(text:sub(cursorPosition + 1))
      editBox:SetCursorPosition(0)
    elseif key == "K" then
      local text = editBox:GetText()
      local cursorPosition = editBox:GetCursorPosition()
      local killedText = text:sub(cursorPosition + 1)
      if killedText ~= "" then
        editBox.glassyKillBuffer = killedText
      end
      editBox:SetText(text:sub(1, cursorPosition))
      editBox:SetCursorPosition(cursorPosition)
    elseif key == "Y" and editBox.glassyKillBuffer then
      local text = editBox:GetText()
      local cursorPosition = editBox:GetCursorPosition()
      local newText = text:sub(1, cursorPosition)
        .. editBox.glassyKillBuffer
        .. text:sub(cursorPosition + 1)
      editBox:SetText(newText)
      editBox:SetCursorPosition(math.min(
        cursorPosition + #editBox.glassyKillBuffer,
        #editBox:GetText()
      ))
    end
  end)

  super(self).HookScript(self, "OnHide", function ()
    -- Retail closes the box when Alt-key bindings take focus; the Hide post-hook reopens it.
    if self.glassyClearingFocus then return end
    self:StopBackgroundAlphaTransition()
    self:SetBackgroundAlpha(1)
    if self.glassyEntryVisible then
      self.glassyEntryVisible = false
      Core:Dispatch(EditBoxVisibilityChanged(false))
      self:UpdateDynamicMessageArea()
    end
  end)

  if Constants.ENV == "retail" then
    -- Blizzard's secure chat code shows and hides this box. Replacing those methods taints that code
    -- (for example Shift-clicking map pins), so Retail closes with the native Hide and skips the fade-out.
    self.glassyHooks:SecureHook(self, "Show", hideExternalBackgrounds)
    self.glassyHooks:SecureHook(self, "Hide", function (frame)
      if frame.glassyClearingFocus then frame:Show() end
    end)
  else
    self:HookClassicVisibility()
  end

  Core:Subscribe(UPDATE_CONFIG, function (key)
    if key == "font" or key == "editBoxFontSize" or key == "editBoxVerticalPadding" then
      Ypadding = self.header:GetLineHeight() * getVerticalPadding()
      self:SetHeight(self.header:GetLineHeight() + Ypadding * 2)
      applyTextInsets()
    end

    if key == "frameWidth" then
      self:SetWidth(self:GetLayoutWidth())
      self:UpdateGlassyBackground()
      self:UpdateMessageSeparator()
    end

    if key == "textLeftPadding" then
      updateHeaderAnchor()
      applyTextInsets()
    end

    if key == "editBoxBackgroundColor" or key == "backgroundFade" then
      self:UpdateGlassyBackground()
      if key == "backgroundFade" then
        self:UpdateMessageSeparator()
      end
      if not hasVisibleBackground() then
        self:StopBackgroundAlphaTransition()
        self:SetBackgroundAlpha(1)
        -- Only Classic keeps a closed box visible while its background fades.
        if Constants.ENV ~= "retail" and not self.glassyEntryVisible and self:IsVisible() then
          self.glassyHooks.hooks[self].Hide(self)
        end
      end
    end

    if key == "editBoxAnchor" then
      self:UpdateAnchor()
      self:UpdateMessageSeparator()
    end

    if key == "editBoxMessageSeparatorColor" then
      self:UpdateMessageSeparator()
    end

    if (
      key == "font" or
      key == "frameWidth" or
      key == "editBoxFontSize" or
      key == "editBoxVerticalPadding" or
      key == "editBoxAnchor" or
      key == "tabBarPosition"
    ) then
      self:UpdateDynamicMessageArea()
    end
  end)

  self.glassyEntryVisible = self:IsShown()
  Core:Dispatch(EditBoxVisibilityChanged(self.glassyEntryVisible))
  self:UpdateDynamicMessageArea()
  C_Timer.After(0, function ()
    self.glassyInitialized = true
  end)
end
