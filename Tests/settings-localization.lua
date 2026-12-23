-- Loads the settings with a pseudo-locale that turns every catalog string into a marker, so English that is left over
-- has no catalog entry and could not be translated.
unpack = unpack or table.unpack

local MARK = "\194\164"
local modules, core = {}, {
  Version = "1.0.0",
  Libs = {AceConfig = {}, AceConfigDialog = {}, AceDBOptions = {}, AceGUI = {}, LSM = {}},
}
local function newModule()
  return setmetatable({}, {__index = {IsActive = function () return false end}})
end
function core:GetModule(name)
  modules[name] = modules[name] or newModule()
  return modules[name]
end
local pratEnabled = false
function core:IsPratModuleEnabled() return pratEnabled end
function core:Dispatch() end
function core:GetThemeColor() return {r = 0, g = 0, b = 0, a = 0} end

GetLocale = function () return "test" end
local constants = {ENV = "classic", ACTIONS = setmetatable({}, {__index = function () return function () end end}),
  EVENTS = {}}
local addon = {core, constants, {lower = string.lower, notify = function () end}}
assert(loadfile("Glassy/Localization.lua"))("Glassy", addon)

local english
for index = 1, 10 do
  local name, value = debug.getupvalue(core.GetLocalizationCoverage, index)
  if name == "english" then english = value end
end
assert(english, "The English catalog was not found")
local pseudo = {}
for id, source in pairs(english) do
  -- Keep placeholders so string.format still works on the result.
  local marked = MARK
  for placeholder in source:gmatch("%%[sd]") do marked = marked..placeholder end
  pseudo[id] = marked
end
core:RegisterTranslations("test", pseudo)

local initFile = assert(io.open("Glassy/init.lua"))
local initSource = initFile:read("*a")
initFile:close()
local defaults = setmetatable({}, {__index = function (_, key)
  return tonumber(initSource:match("\n    "..key.." = ([%d.-]+),")) or nil
end})
for _, key in ipairs({"positionAnchor", "editBoxAnchor"}) do
  defaults[key] = {point = "BOTTOMLEFT", xOfs = 0, yOfs = 0, position = "BELOW"}
end
for _, key in ipairs({"chatFadeEasing", "chatSlideInEasing", "editBoxEasing", "editBoxBackgroundEasing"}) do
  defaults[key] = "OutCubic"
end
local profile = setmetatable({channelFullNames = {}, channelShortLabels = {}, stickyChatTypes = {}, timestampFrames = {},
  channelColors = {}}, {__index = defaults})
core.defaults = {profile = defaults}
core.db = {profile = profile, char = {}, global = {slashAliases = {}}, sv = {profileKeys = {}}, profiles = {}}
function core.db:GetProfiles() return {} end
function core.db:GetCurrentProfile() return "42" end
core.Libs.LSM.HashTable = function () return {} end
core.Libs.LSM.Fetch = function () end
-- AceDBOptions ships its own translations.
core.Libs.AceDBOptions.GetOptionsTable = function ()
  local args = {}
  for _, key in ipairs({"current", "reset", "choose", "copyfrom", "delete", "new"}) do args[key] = {name = "", desc = ""} end
  return {type = "group", name = "", desc = "", args = args}
end
FCF_GetChatWindowInfo = function () end
-- The client supplies these names in its own language.
for name in ([[SAY YELL EMOTE TEXT_EMOTE PARTY PARTY_LEADER RAID RAID_LEADER RAID_WARNING INSTANCE_CHAT INSTANCE_CHAT_LEADER GUILD
  OFFICER WHISPER BN_WHISPER CHANNEL]]):gmatch("%S+") do _G[name] = MARK end

for _, name in ipairs({"SlashAliases", "Config", "ConfigProfiles", "ConfigChatPages", "ConfigMessagePages", "ConfigSupportPages",
  "TabPresets", "ChatAlerts", "ChatRules", "ChatUtilities"}) do
  assert(loadfile("Glassy/Modules/"..name..".lua"))("Glassy", addon)
end

-- Names, key labels, slash commands and format samples that stay the same in every language.
local UNTRANSLATED = {"Glassy", "Blizzard", "EllesmereUI", "ElvUI", "Prat", "PM", "px", "Ctrl", "Alt", "Home", "End", "Left", "Right",
  "Up", "Down"}
local PRAT_MODULE = {}
for name in ([[AltNames Buttons ChannelColorMemory ChannelNames ChannelSticky ChatLog ChatTabs CopyChat CustomFilters Editbox Fading Font
  Frames Highlight History HoverTips Invites LinkInfoIcons Mentions OriginalButtons Paragraph PlayerNames PopupMessage Scroll
  Search SideTabs Sounds Substitutions TellTarget Timestamps UrlCopy]]):gmatch("%a+") do PRAT_MODULE[name] = true end
local untranslated = {}
for _, word in ipairs(UNTRANSLATED) do untranslated[word] = true end

local missing, seen = {}, {}
local function check(path, text)
  if type(text) ~= "string" then return end
  local rest = text:gsub("|c%x%x%x%x%x%x%x%x", " "):gsub("|r", " "):gsub("/%l+ ?%l*", " ")
  for word in rest:gmatch("%a+") do
    if #word > 1 and not untranslated[word] and not PRAT_MODULE[word] and not seen[text] then
      seen[text] = true
      missing[#missing + 1] = path..": "..text
    end
  end
end

local function evaluate(value, path)
  if type(value) ~= "function" then return value end
  local ok, result = pcall(value, {}, "42")
  assert(ok, path..": "..tostring(result))
  return result
end

local function walk(node, path)
  for _, field in ipairs({"name", "desc", "confirm"}) do check(path.."."..field, evaluate(node[field], path)) end
  -- Fonts, sounds and chat window names come from the game.
  if node.dialogControl == nil then
    local values = evaluate(node.values, path)
    for _, value in pairs(type(values) == "table" and values or {}) do check(path..".values", value) end
  end
  for key, child in pairs(node.args or {}) do walk(child, path.."."..key) end
end

local function walkPages()
  local config = modules.Config
  for name, build in pairs(config.Pages) do
    local page = build()
    core:LocalizeOptions(page)
    walk(page, name)
  end
  for _, name in ipairs({"ChatAlerts", "ChatRules", "ChatUtilities", "TabPresets"}) do
    local build = modules[name].BuildOptions
    if build then
      local page = build(modules[name])
      core:LocalizeOptions(page)
      walk(page, name)
    end
  end
end
walkPages()
-- Other states show other text.
pratEnabled, Prat, ElvUI, EllesmereUI = true, {}, {{}}, {}
profile.tabBarPosition = "bottom"
C_ChatInfo = {InChatMessagingLockdown = function () return false end}
walkPages()

-- Text shown outside the settings, such as menus and notices, must have its own catalog entry.
local files = assert(io.popen("ls Glassy/Components/*.lua Glassy/Modules/*.lua"))
for path in files:lines() do
  local file = assert(io.open(path))
  local source = file:read("*a")
  file:close()
  for _, call in ipairs({"%f[%w]L%(", "Localize%(", "%f[%w]localize%("}) do
    for literal in source:gmatch(call..'"(.-[^\\])"%)') do
      check(path, core:Localize((literal:gsub("\\n", "\n"))))
    end
  end
end
files:close()

table.sort(missing)
assert(#missing == 0, "Settings text without a catalog entry:\n"..table.concat(missing, "\n"))
print("PASS: every settings string and localized literal has a catalog entry")
