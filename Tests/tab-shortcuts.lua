-- Run from the repository root with Lua 5.1 and the bundled libraries available.
unpack = unpack or table.unpack
strmatch = string.match
issecurevariable = function () return false end

dofile("libs/LibStub/LibStub.lua")
dofile("libs/AceHook-3.0/AceHook-3.0.lua")
local AceHook = LibStub("AceHook-3.0")

-- Verify Bindings.xml declares unbound tab shortcuts calling GlassySelectTab.
local bindingsFile = assert(io.open("Bindings.xml", "r"))
local bindingsXml = bindingsFile:read("*a")
bindingsFile:close()
for index = 1, 10 do
  local expected = string.format(
    '<Binding name="GLASSY_CHAT_TAB%d" category="BINDING_HEADER_GLASSY">GlassySelectTab(%d)</Binding>',
    index, index
  )
  assert(bindingsXml:find(expected, 1, true), "Missing binding in Bindings.xml: " .. expected)
end
assert(
  bindingsXml:find('<Binding name="GLASSY_CHAT_TAB_PREV" category="BINDING_HEADER_GLASSY">GlassySelectTab("PREV")</Binding>', 1, true),
  "Missing previous-tab binding in Bindings.xml"
)
assert(
  bindingsXml:find('<Binding name="GLASSY_CHAT_TAB_NEXT" category="BINDING_HEADER_GLASSY">GlassySelectTab("NEXT")</Binding>', 1, true),
  "Missing next-tab binding in Bindings.xml"
)
assert(not bindingsXml:find("default=", 1, true), "Glassy shortcuts must remain unassigned by default")

local function newChatFrame(name)
  return {
    isDocked = true,
    GetName = function () return name end,
  }
end

local function newMessage()
  local shown = false
  return {
    Show = function (self) shown = true end,
    IsShown = function () return shown end,
  }
end

local function newSlidingMessageFrame(messages, mouseOver, typing, scrollAtBottom)
  local state = {
    messages = messages,
    mouseOver = mouseOver or false,
    typing = typing or false,
    editBoxVisible = typing or false,
    scrollAtBottom = scrollAtBottom ~= false,
  }
  local calls = {cancel = 0, schedule = 0, overlayShow = 0, overlayHideDelay = nil}
  local smf = {
    state = state,
    calls = calls,
    CancelMessageHideTimer = function () calls.cancel = calls.cancel + 1 end,
    ScheduleVisibleMessageHides = function () calls.schedule = calls.schedule + 1 end,
    overlay = {
      Show = function () calls.overlayShow = calls.overlayShow + 1 end,
      HideDelay = function (_, delay) calls.overlayHideDelay = delay end,
    },
  }
  return smf
end

local Chat1 = newChatFrame("ChatFrame1")
local Chat2 = newChatFrame("ChatFrame2")
local Chat3 = newChatFrame("ChatFrame3")
local Chat4 = newChatFrame("ChatFrame4")
ChatFrame1, ChatFrame2, ChatFrame3, ChatFrame4 = Chat1, Chat2, Chat3, Chat4

GENERAL_CHAT_DOCK = {
  DOCKED_CHAT_FRAMES = {Chat1, Chat2, Chat3, Chat4},
  selected = Chat1,
}
FCFDock_GetSelectedWindow = function (dock) return dock.selected end

local stoppedFlashes = {}
FCF_StopAlertFlash = function (frame) stoppedFlashes[#stoppedFlashes + 1] = frame end
FCF_SelectDockFrame = function (frame) GENERAL_CHAT_DOCK.selected = frame end

local combatLockdown = false
InCombatLockdown = function () return combatLockdown end

local chatMessagingLocked = false
C_ChatInfo = {
  InChatMessagingLockdown = function () return chatMessagingLocked end,
}

local bindingMap = {}
CreateKeyChordStringUsingMetaKeyState = function (key)
  local parts = {}
  if IsAltKeyDown() then parts[#parts + 1] = "ALT" end
  if IsControlKeyDown() then parts[#parts + 1] = "CTRL" end
  if IsShiftKeyDown() then parts[#parts + 1] = "SHIFT" end
  parts[#parts + 1] = key
  return table.concat(parts, "-")
end
GetBindingAction = function (chord) return bindingMap[chord] end

local altDown, ctrlDown, shiftDown = false, false, false
IsAltKeyDown = function () return altDown end
IsControlKeyDown = function () return ctrlDown end
IsShiftKeyDown = function () return shiftDown end
GetCurrentKeyBoardFocus = function () return nil end
C_Timer = {After = function (_, fn) fn() end}
CreateFrame = function ()
  return {
    Hide = function () end,
    Show = function () end,
    SetScript = function () end,
    SetPoint = function () end,
    ClearAllPoints = function () end,
    SetHeight = function () end,
    SetWidth = function () end,
    SetFrameStrata = function () end,
    SetFrameLevel = function () end,
    CreateTexture = function ()
      return {SetColorTexture = function () end, SetPoint = function () end, Hide = function () end, Show = function () end}
    end,
  }
end
ChatFrameUtil = {}

local smfByFrame = {}
local dock
local UIManager = {
  GetSlidingMessageFrame = function (_, frame) return smfByFrame[frame] end,
}

local Core = {
  Libs = {AceHook = AceHook, LibEasing = {}},
  Components = {
    CreateSeparatorFrame = function ()
      return {SetSeparatorColor = function () end, SetPoint = function () end, ClearAllPoints = function () end}
    end,
  },
  db = {
    profile = {
      combatLogHidden = false,
      combatLogTabFirst = false,
      tabOrder = {"ChatFrame3", "ChatFrame1", "ChatFrame2", "ChatFrame4"},
      chatHoldTime = 7,
      chatAlwaysVisible = false,
      editBoxAnchor = {position = "BELOW", yOfs = 0},
      editBoxBackgroundColor = {a = 0.4},
      editBoxMessageSeparatorColor = {a = 0},
      textLeftPadding = 8,
    },
    char = {},
  },
  defaults = {profile = {textLeftPadding = 8}},
  GetModule = function (_, name)
    if name == "UIManager" then return UIManager end
    return {}
  end,
  Subscribe = function () return function () end end,
  Dispatch = function () end,
  Localize = function (_, text) return text end,
}
local Constants = {
  ENV = "classic",
  DOCK_HEIGHT = 20,
  ACTIONS = {EditBoxVisibilityChanged = function (v) return v end},
  EVENTS = {
    MOUSE_ENTER = "MOUSE_ENTER",
    MOUSE_LEAVE = "MOUSE_LEAVE",
    EDIT_BOX_VISIBILITY_CHANGED = "EDIT_BOX_VISIBILITY_CHANGED",
    UPDATE_CONFIG = "UPDATE_CONFIG",
  },
}

Mixin = function (object, ...)
  for i = 1, select("#", ...) do
    for key, value in pairs(select(i, ...)) do object[key] = value end
  end
  return object
end

assert(loadfile("Glassy/Components/ChatDock.lua"))("Glassy", {Core, Constants, {}})
Core.Components.EditBoxMixin = {}
Core.Components.EditBoxHelpers = {
  getVerticalPadding = function () return 0.2 end,
  hasVisibleBackground = function () return true end,
}
assert(loadfile("Glassy/Components/EditBoxNative.lua"))("Glassy", {
  Core, Constants, {
    super = function (obj) return obj end,
    notify = function () end,
    hookPresentation = function () end,
  },
})

-- Binding names must be registered for WoW's Keybindings UI.
for index = 1, 10 do
  assert(_G["BINDING_NAME_GLASSY_CHAT_TAB" .. index] == "Tab " .. index,
    "Missing binding label for tab " .. index)
end
assert(_G.BINDING_NAME_GLASSY_CHAT_TAB_PREV == "Previous tab", "Missing previous-tab binding label")
assert(_G.BINDING_NAME_GLASSY_CHAT_TAB_NEXT == "Next tab", "Missing next-tab binding label")

local dockCalls = {show = 0, quickShow = 0, hideDelay = nil}
dock = Mixin({
  state = {mouseOver = false, typing = false, editBoxVisible = false},
  Show = function () dockCalls.show = dockCalls.show + 1 end,
  QuickShow = function () dockCalls.quickShow = dockCalls.quickShow + 1 end,
  HideDelay = function (_, delay) dockCalls.hideDelay = delay end,
}, Core.Components.ChatDockMixin)
UIManager.dock = dock

local msg1, msg2 = newMessage(), newMessage()
smfByFrame[Chat1] = newSlidingMessageFrame({msg1}, false, false, false)
smfByFrame[Chat3] = newSlidingMessageFrame({msg2}, false, false, true)

-- Tab order is: [1]=Chat3, [2]=Chat1, [3]=Chat2, [4]=Chat4.
assert(GlassySelectTab(1) == true)
assert(GENERAL_CHAT_DOCK.selected == Chat3, "Tab 1 should follow custom Glassy tab order")
assert(SELECTED_CHAT_FRAME == Chat3, "Classic should update SELECTED_CHAT_FRAME")
assert(stoppedFlashes[#stoppedFlashes] == Chat3, "Selecting a tab should stop its alert flash")
assert(dockCalls.show == 1 and dockCalls.hideDelay == 7, "Faded dock should reveal and schedule hide")
assert(msg2:IsShown() and smfByFrame[Chat3].calls.schedule == 1, "Newly selected tab messages should reveal and schedule hide")

-- Selecting a scrolled-back tab should also reveal and schedule hide on its scroll overlay.
assert(GlassySelectTab(2) == true)
assert(GENERAL_CHAT_DOCK.selected == Chat1)
assert(msg1:IsShown() and smfByFrame[Chat1].calls.overlayShow == 1 and smfByFrame[Chat1].calls.overlayHideDelay == 7)

-- While hovered, selecting a tab should not schedule an automatic hide.
dock.state.mouseOver = true
smfByFrame[Chat3].state.mouseOver = true
dockCalls.hideDelay = nil
smfByFrame[Chat3].calls.schedule = 0
assert(GlassySelectTab(1) == true)
assert(dockCalls.hideDelay == nil, "Hovered dock must stay visible")
assert(smfByFrame[Chat3].calls.schedule == 0, "Hovered messages must stay visible")
dock.state.mouseOver = false
smfByFrame[Chat3].state.mouseOver = false

-- Relative navigation wraps in both directions.
assert(GlassySelectTab("PREV") == true and GENERAL_CHAT_DOCK.selected == Chat4, "PREV from first tab should wrap to last")
assert(GlassySelectTab("NEXT") == true and GENERAL_CHAT_DOCK.selected == Chat3, "NEXT from last tab should wrap to first")
assert(GlassySelectTab("NEXT") == true and GENERAL_CHAT_DOCK.selected == Chat1)

-- Hidden Combat Log is skipped when indexing visible tabs.
Core.db.profile.combatLogHidden = true
assert(GlassySelectTab(3) == true and GENERAL_CHAT_DOCK.selected == Chat4, "Hidden Combat Log must not occupy a tab index")
assert(GlassySelectTab(4) == false and GENERAL_CHAT_DOCK.selected == Chat4, "Out-of-range tab index must be ignored")
assert(GlassySelectTab(0) == false and GlassySelectTab(10) == false)
Core.db.profile.combatLogHidden = false

-- Active tab drag blocks shortcut switching.
dock.tabDrag = {}
assert(GlassySelectTab(1) == false and GENERAL_CHAT_DOCK.selected == Chat4, "Tab shortcut should not interrupt a tab drag")
dock.tabDrag = nil

-- Retail safety: do not write SELECTED_CHAT_FRAME, and skip Combat Log during combat lockdown.
Constants.ENV = "retail"
SELECTED_CHAT_FRAME = Chat1
combatLockdown = true
assert(GlassySelectTab(3) == false and GENERAL_CHAT_DOCK.selected == Chat4, "Retail should not select Combat Log in combat")
assert(GlassySelectTab(1) == true and GENERAL_CHAT_DOCK.selected == Chat3, "Retail should still switch normal tabs in combat")
assert(SELECTED_CHAT_FRAME == Chat1, "Retail should not write to global SELECTED_CHAT_FRAME")
combatLockdown = false
assert(GlassySelectTab(3) == true and GENERAL_CHAT_DOCK.selected == Chat2, "Retail should allow Combat Log out of combat")

-- While typing in an edit box, bound tab shortcuts (e.g., Ctrl+Shift+2) work even during chat messaging lockdown.
local scripts = {}
local editBox = Mixin({
  GetName = function () return "GlassyTestEditBox" end,
  SetAltArrowKeyMode = function () end,
  UpdateAnchor = function () end,
  SetFontObject = function () end,
  SetWidth = function () end,
  GetLayoutWidth = function () return 300 end,
  UpdateGlassyBackground = function () end,
  UpdateMessageSeparator = function () end,
  SetHeight = function () end,
  SetTextInsets = function () end,
  InitGlassyAppearance = function () end,
  UpdateDynamicMessageArea = function () end,
  IsShown = function () return true end,
  SetPropagateKeyboardInput = function () end,
  header = {
    SetFontObject = function () end,
    ClearAllPoints = function () end,
    SetPoint = function () end,
    GetLineHeight = function () return 14 end,
    GetStringWidth = function () return 30 end,
  },
  glassyHooks = {
    hooks = {},
    SecureHook = function () end,
    RawHook = function () end,
  },
  HookScript = function (_, name, fn) scripts[name] = fn end,
  SetCursorPosition = function () error("Tab shortcut should not fall through to edit-box shortcuts") end,
}, Core.Components.EditBoxMixin)
editBox.glassyHooks.hooks[editBox] = {SetTextInsets = function () end}
editBox:Init({}, false)

bindingMap["CTRL-SHIFT-2"] = "GLASSY_CHAT_TAB2"
bindingMap["CTRL-E"] = "GLASSY_CHAT_TAB_NEXT"
chatMessagingLocked = true
ctrlDown, shiftDown, altDown = true, true, false
scripts.OnKeyDown(editBox, "2")
assert(GENERAL_CHAT_DOCK.selected == Chat1, "Ctrl+Shift+2 while typing should select the second visible tab")

-- Bound Ctrl+E should run the tab binding and not fall through to Ctrl+E jump-to-end.
ctrlDown, shiftDown, altDown = true, false, false
scripts.OnKeyDown(editBox, "E")
assert(GENERAL_CHAT_DOCK.selected == Chat2, "Bound tab shortcut while typing should take precedence over Ctrl+E")

print("PASS: tab selection shortcuts (numbered, prev/next, custom order, hidden combat log, fade reveal, Retail combat guard, and typing).")
