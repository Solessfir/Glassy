local Core = unpack(select(2, ...))

local GetLocale = _G.GetLocale

Core.Locale = type(GetLocale) == "function" and GetLocale() or "enUS"

local english = {
  BUTTON_STYLE = "Button style",
  BUTTON_COLOR = "Button color",
  BUTTON_HOVER_COLOR = "Button hover color",
  INBOX_BUTTON_COLOR = "Inbox button color",
  INBOX_BUTTON_HOVER_COLOR = "Inbox button hover color",
  ALIAS_FORMAT = "Format: /shortcut = /command. Example: /rld = /reload",
  SAVED_ALIASES = "Saved aliases",
  NEW_ALIAS = "New alias",
  NO_ALIASES_SAVED = "No aliases saved.",
  ALIAS_DEFINITION = "Alias definition",
  REMOVE_SELECTED_ALIAS = "Remove selected alias",
  CHAT_ALERTS_AND_SOUNDS = "Chat alerts and sounds",
  MENTIONS = "Mentions",
  ALERT_ON_MY_NAME = "Alert on my name",
  CUSTOM_WORDS = "Custom words",
  MENTION_SOUND = "Mention sound",
  SHOW_MENTION_POPUP = "Show mention popup",
  CHANNEL_SOUNDS = "Channel sounds",
  INCOMING_SOUND = "Incoming sound",
  OUTGOING_SOUND = "Outgoing sound",
  CHAT_RULES = "Chat rules",
  SHOW_MAIN_NAMES = "Show main names",
  ALT_MAIN_MAPPINGS = "Alt to main mappings",
  SUBSTITUTE_TEXT = "Substitute text",
  LUA_PATTERN_SUBSTITUTIONS = "Use Lua patterns for substitutions",
  SUBSTITUTIONS = "Substitutions",
  ENABLE_FILTER_RULES = "Enable filter rules",
  FILTER_RULES = "Filter rules",
  CHAT_UTILITIES = "Chat utilities",
  REMEMBER_PUBLIC_CHANNEL_COLORS = "Remember public channel colors",
  WHISPER_TARGET_WITH_TT = "Whisper target with /tt",
  STICKY_CHAT_TYPES = "Sticky chat types",
  LOGGING_TO_DISK = "Logging to disk",
  CHAT_LOGGING = "Chat logging",
  COMBAT_LOGGING = "Combat logging",

  SHADOW = "Shadow",
  SHADOW_OUTLINE = "Shadow Outline",
  SHADOW_THICK = "Shadow Thick",
  TAB_TEXT_COLOR = "Label color",
  TAB_HIGHLIGHT_TEXT_COLOR = "Hover label color",
  TABS = "Tabs",
  TOOLTIPS = "Tooltips",
  GENERAL = "General",
  ABOUT = "About",
  INFO = "Info",
  VERSION = "Version:",
  WHATS_NEW = "What’s new",
  WHATS_NEW_DESC = "Open a summary of new features, improvements, and important fixes.",
  OPEN_CONFIG = "Open settings",
  TOGGLE_MOVER = "Toggle the Glassy frame mover",
  OPEN_DEBUG = "Open a copyable layout debug report",
  OPEN_NEWS_COMMAND = "Open version history",
  TOGGLE_DEMO = "Toggle demo mode",
  DEMO_MODE = "Demo mode",
  DEMO_MODE_DESC = "Fill chat with sample messages to preview styles and animations. Real chat is still recorded and returns when demo mode ends or the UI reloads.",
  COMMANDS = "Commands",
  REPORT_ISSUE = "Report an issue",
  LOCK_FRAME = "Lock frame",
  UNLOCK_FRAME = "Unlock frame",
  LOCK_FRAME_DESC = "Save the current position and hide the draggable Edit Mode overlay.",
  UNLOCK_FRAME_DESC = "Show the draggable Edit Mode overlay used to reposition the Glassy chat frame.",
  APPEARANCE = "Appearance",
  FONT = "Font",
  FONT_DESC = "Choose the font used for chat messages, tabs, Combat Log filters, and the edit box.\nDefault: ",
  FONT_OUTLINE = "Font outline",
  FONT_OUTLINE_DESC = "Choose whether Glassy text has an outline or a monochrome outline.\nDefault: None",
  LEFT_TEXT_PADDING = "Left text padding",
  LEFT_TEXT_PADDING_DESC = "Sets the space, in pixels, between the left edge and Glassy text. Applies to chat messages, tabs, Combat Log filters, and the edit box.\nDefault: ",
  CHAT_TAB_TOOLTIPS = "Chat tab tooltips",
  CHAT_TAB_TOOLTIPS_DESC = "Show interaction hints when hovering over chat tabs.\nDefault: off",
  TAB_MESSAGE_SEPARATOR = "Separator",
  TAB_MESSAGE_SEPARATOR_DESC = "Choose the separator color and opacity between chat tabs and messages. Set opacity to 0 to hide it.\nDefault: gold at 0% opacity.",
  TAB_MESSAGE_SPACING = "Vertical offset",
  TAB_MESSAGE_SPACING_DESC = "Adds space below the chat tabs while keeping the bottom of the message area fixed.\nDefault: ",
  HEADER_BACKGROUND = "Header background",
  HEADER_BACKGROUND_DESC = "Choose the color and opacity behind the chat tabs and Combat Log filter bar.\nDefault: black at 50% opacity.",
  LEFT_FADE_DISTANCE = "Left fade percent",
  LEFT_FADE_DISTANCE_DESC = "Controls how gradually Glassy backgrounds fade at the left edge. Shorter distances create a sharper fade; 0 disables it.\nDefault: ",
  RIGHT_FADE_DISTANCE = "Right fade percent",
  RIGHT_FADE_DISTANCE_DESC = "Controls how gradually Glassy backgrounds fade at the right edge. Shorter distances create a sharper fade; 0 disables it.\nDefault: ",
  FRAME = "Frame",
  WIDTH = "Width",
  WIDTH_DESC = "Sets the width of the chat frame in pixels.\nDefault: ",
  HEIGHT = "Height",
  HEIGHT_DESC = "Sets the height of the chat frame in pixels.\nDefault: ",
  HORIZONTAL_OFFSET = "Horizontal offset",
  FRAME_HORIZONTAL_OFFSET_DESC = "Moves the chat frame horizontally from its selected screen anchor. Positive values move it right; negative values move it left.\nDefault: ",
  COMBAT_HORIZONTAL_OFFSET_DESC = "Moves the Combat Log filter bar horizontally from its docked position. Positive values move it right; negative values move it left.\nDefault: 0 px\nMin: -500\nMax: 500",
  VERTICAL_OFFSET = "Vertical offset",
  FRAME_VERTICAL_OFFSET_DESC = "Moves the chat frame vertically from its selected screen anchor. Positive values move it up; negative values move it down.\nDefault: ",
  EDIT_VERTICAL_OFFSET_DESC = "Moves the chat entry field vertically. Positive values move it up; negative values move it down.\nDefault: -2\nMin: -9999\nMax: 9999",
  COMBAT_VERTICAL_OFFSET_DESC = "Moves the Combat Log filter bar vertically from its docked position. Positive values move it up; negative values move it down.\nDefault: 0 px\nMin: -500\nMax: 500",
  ANCHOR = "Anchor",
  ANCHOR_DESC = "Choose the screen corner used as the reference point for the horizontal and vertical offsets.\nDefault: ",
  TOP_LEFT = "Top left",
  TOP_RIGHT = "Top right",
  BOTTOM_LEFT = "Bottom left",
  BOTTOM_RIGHT = "Bottom right",
  NONE = "None",
  OUTLINE = "Outline",
  OUTLINE_MONOCHROME = "Outline Monochrome",
  ABOVE_TABS = "Above tabs",
  BELOW_TABS = "Below tabs",
  HIDDEN = "Hidden",
  LINEAR = "Linear",
  EASE_IN = "Ease in",
  EASE_OUT = "Ease out",
  EASE_IN_OUT = "Ease in/out",
  OVERSHOOT = "Overshoot",
  BOUNCE = "Bounce",
  ELASTIC = "Elastic",
  EDIT_BOX = "Edit box",
  FONT_SIZE = "Font size",
  EDIT_FONT_SIZE_DESC = "Sets the size of typed chat text and the chat-type label.\nDefault: ",
  EDIT_VERTICAL_PADDING = "Vertical padding",
  EDIT_VERTICAL_PADDING_DESC = "Adds space above and below typed text as a fraction of the line height.\nDefault: ",
  MESSAGE_FONT_SIZE_DESC = "Sets the font size of chat messages.\nDefault: ",
  BACKGROUND = "Background",
  EDIT_BACKGROUND_DESC = "Choose the color and opacity behind the chat entry field.\nDefault: black at 50% opacity.",
  EDIT_BOX_MESSAGE_SEPARATOR = "Separator",
  EDIT_BOX_MESSAGE_SEPARATOR_DESC = "Choose the separator color and opacity between the chat entry field and messages. Set opacity to 0 to hide it.\nDefault: gold at 0% opacity.",
  CHAT_BACKGROUND_DESC = "Choose the color and opacity behind chat messages and the scroll overlay.\nDefault: black at 50% opacity.",
  UNREAD_MESSAGE_SEPARATOR = "Unread-message separator",
  UNREAD_MESSAGE_SEPARATOR_DESC = "Choose the separator color and opacity below the unread-message control. Set opacity to 0 to hide it.\nDefault: gold at 0% opacity.",
  UNREAD_MESSAGE_BACKGROUND = "Unread-message background",
  UNREAD_MESSAGE_BACKGROUND_DESC = "Choose the background color and opacity behind the jump-to-latest row, with or without unread messages.\nDefault: black at 50% opacity.",
  BACKGROUND_EASING = "Background easing",
  BACKGROUND_EASING_DESC = "Controls how the edit-box background fades when chat opens or closes.\nDefault: ",
  PLACEMENT = "Placement",
  ATTACH = "Attach",
  ATTACH_DESC = "Place the chat entry field above or below the main chat frame.\nDefault: Below",
  ABOVE_CHAT = "Above chat",
  BELOW_CHAT = "Below chat",
  MOVEMENT_EASING = "Movement easing",
  EDIT_MOVEMENT_EASING_DESC = "Controls how messages move when the chat entry field opens or closes.\nDefault: ",
  MESSAGE_MOVEMENT_EASING_DESC = "Controls how messages accelerate and decelerate while sliding upward.\nDefault: ",
  SHORTCUTS = "Shortcuts",
  WHILE_TYPING = "While typing",
  SENT_MESSAGE_HISTORY = "Sent-message history",
  WOW_KEYBINDINGS = "WoW keybindings while typing",
  COPYING_CHAT = "Copying chat",
  MOVE_CURSOR = "Move the cursor.",
  JUMP_BEGIN_END = "Jump to the beginning / end.",
  MOVE_BY_WORD = "Move by word.",
  JUMP_END = "Jump to the end.",
  DELETE_PREVIOUS_WORD = "Delete the previous word.",
  DELETE_TO_BEGINNING = "Delete from the cursor to the beginning.",
  DELETE_TO_END = "Delete from the cursor to the end.",
  INSERT_REMOVED_TEXT = "Insert the text last removed by Ctrl+U or Ctrl+K.",
  EDIT_CLIPBOARD = "Select all / copy / cut / paste.",
  LOCKDOWN_SHORTCUTS = "Ctrl+U, K and Y are unavailable during Blizzard's chat messaging lockdown.",
  BROWSE_HISTORY = "Browse older / newer sent messages and commands.",
  USE_WOW_KEYBINDING = "Use your WoW keybinding. Release Alt to resume typing.",
  INSERT_LINK = "Insert its link while chat is active.",
  COPY_TAB = "Open that tab's chat history for copying. Press Ctrl+C to copy it to the clipboard.",
  MESSAGES = "Messages",
  WRAPPED_LINE_SPACING = "Wrapped line spacing",
  WRAPPED_LINE_SPACING_DESC = "Extra vertical space, in pixels, between wrapped lines within the same chat message.\nDefault: ",
  MESSAGE_PADDING = "Message padding",
  MESSAGE_PADDING_DESC = "Adds vertical padding above and below each message as a fraction of the line height. For example, 0.25 adds one-quarter of a line on each side.\nDefault: ",
  INLINE_ICON_OFFSET = "Inline icon offset",
  INLINE_ICON_OFFSET_DESC = "Adjusts the vertical alignment of icons embedded in chat text.\nDefault: ",
  EMOJI_SHORTCODES = "Emotes",
  EMOJI_SHORTCODES_DESC = "Show smileys such as :) and codes such as :smile: as small faces. Chat still sends the original text, so other players see faces only if their chat addon shows them, as Glassy and ElvUI do.\nDefault: off",
  VISIBILITY = "Visibility",
  FADE_OUT_DELAY = "Fade out delay",
  FADE_OUT_DELAY_DESC = "How many seconds Glassy waits after a message arrives before starting its fade out.\nDefault: ",
  SHOW_ON_MOUSE_OVER = "Show on mouse over",
  SHOW_ON_MOUSE_OVER_DESC = "Show faded chat messages again while the pointer is over the chat frame.\nDefault: on",
  SHOW_WHILE_TYPING = "Show while typing",
  SHOW_WHILE_TYPING_DESC = "Reveal faded chat messages and tabs while the chat input is open.\nDefault: on",
  ALWAYS_VISIBLE = "Always visible",
  ALWAYS_VISIBLE_DESC = "Keep chat messages, tabs, and headers visible instead of fading them out.\nDefault: off",
  FADING = "Fading",
  FADE_IN_DURATION = "Fade in duration",
  FADE_IN_DURATION_DESC = "How many seconds new messages and the chat header take to become fully visible. Set to 0 to show them instantly.\nDefault: ",
  FADE_OUT_DURATION = "Fade out duration",
  FADE_OUT_DURATION_DESC = "How many seconds messages and the chat header take to disappear after the fade-out delay. Set to 0 to hide them instantly.\nDefault: ",
  FADE_EASING = "Fade easing",
  FADE_EASING_DESC = "Controls how message and chat-header opacity accelerates and decelerates while fading in and out.\nDefault: ",
  MOVEMENT = "Movement",
  MOVEMENT_DURATION = "Movement duration",
  MOVEMENT_DURATION_DESC = "How many seconds existing messages take to move upward when new text arrives. Set to 0 to disable movement.\nDefault: ",
  PREVIEW_ANIMATIONS = "Preview animations",
  PREVIEW_ANIMATIONS_DESC = "Add a temporary preview message to the selected Glassy tab and play the current movement and fade settings. If necessary, the preview returns that tab to its newest messages.",
  BEHAVIOR = "Behavior",
  INDENT_LINE_WRAP = "Indent on line wrap",
  INDENT_LINE_WRAP_DESC = "Indent continuation lines when a chat message wraps.\nDefault: on",
  MOUSE_OVER_TOOLTIPS = "Mouse over tooltips",
  MOUSE_OVER_TOOLTIPS_DESC = "Show the standard game tooltip when hovering over supported links in chat.\nDefault: on",
  MESSAGE_BLACKLIST = "Message blacklist",
  MESSAGE_BLACKLIST_DESC = "Hide chat messages containing any blocked phrase.\nDefault: off",
  BLOCKED_PHRASES = "Blocked phrases",
  BLOCKED_PHRASES_DESC = "Enter one plain-text phrase per line. Matching ignores letter case and repeated whitespace.",
  IMPORT_EXPORT = "Import and export",
  EXPORT_CURRENT_PROFILE = "Export current profile",
  EXPORT_CURRENT_PROFILE_DESC = "Create a copyable string containing only the current profile's settings.",
  PROFILE_STRING = "Profile string",
  PROFILE_STRING_DESC = "Paste a Glassy profile export. The data is validated before it can be imported.",
  NEW_PROFILE_NAME = "New profile name",
  NEW_PROFILE_NAME_DESC = "Enter a unique name for the imported profile.",
  IMPORT_AS_NEW = "Import as new",
  IMPORT_AS_NEW_DESC = "Create and select a new profile using the imported settings.",
  REPLACE_CURRENT = "Replace current",
  REPLACE_CURRENT_DESC = "Replace the current profile with the imported settings.",
  EXPORT_FAILED = "Could not export the current profile.",
  INVALID_PROFILE_STRING = "Invalid Glassy profile string.",
  ENTER_PROFILE_NAME = "Enter a profile name.",
  PROFILE_ALREADY_EXISTS = "A profile with that name already exists.",
  PROFILE_IMPORTED = "Imported profile: %s",
  REPLACE_PROFILE_CONFIRM = "Replace profile '%s'? Its current settings will be lost.",
  EXPORT_PROFILE_TITLE = "Glassy: Export profile",
  HISTORY = "History",
  SCROLLBACK_LINES = "Scrollback lines",
  SCROLLBACK_LINES_DESC = "Number of recent messages retained in each chat tab for copying. Glassy keeps up to 128 rendered messages for on-screen scrolling.\nDefault: ",
  TIMESTAMPS = "Timestamps",
  SETTINGS = "Settings",
  SHOW_TIMESTAMPS = "Show timestamps",
  SHOW_TIMESTAMPS_DESC = "Adds Glassy-owned timestamps to new and retained chat messages. Enabling this turns off WoW's built-in timestamps to prevent duplicates.\nDefault: Disabled",
  FORMAT = "Format",
  FORMAT_DESC = "Choose the time format used before each message.\nDefault: [23:59:59]",
  OVERRIDE_COLOR = "Override color",
  OVERRIDE_COLOR_DESC = "Apply the selected color to timestamps. Disable this to add no timestamp color code, allowing the chat line's existing color to apply.\nDefault: Enabled",
  COLOR = "Color",
  COLOR_DESC = "Choose the timestamp text color used when Override color is enabled.\nDefault: gray",
  CHAT_WINDOWS = "Chat windows",
  CHAT_WINDOWS_DESC = "Choose which chat windows receive Glassy timestamps.",
  COMBAT_LOG = "Combat Log",
  SHOW_COMBAT_LOG = "Show Combat Log",
  SHOW_COMBAT_LOG_DESC = "Show the Combat Log tab and its Glassy renderer. When hidden, combat events continue to be retained in the background so recent history returns when you show it again.\nDefault: Enabled",
  FILTER_BAR = "Filter bar",
  POSITION = "Position",
  FILTER_BAR_POSITION_DESC = "Places the Combat Log filter bar above or below the main Glassy tabs, or hides it. The bar appears only while the Combat Log tab is selected.\nDefault: Below tabs",
  COMPATIBILITY = "Compatibility",
  PRAT_BOUNDARY = "Glassy owns its renderer, tabs, edit box, scrolling, history, timestamps, copying, and tooltips. Prat remains optional and may format message content before Glassy receives it.",
  SUPPORTED_PRAT_FEATURES = "Supported Prat features",
  PRAT_UI_MODULES = "Prat UI modules",
  PRAT_TIMESTAMPS = "Prat Timestamps",
  PRAT_HISTORY = "Prat History",
  PLAYER_CHANNEL_FORMATTING = "Player and channel name formatting",
  SUBSTITUTIONS_FILTERS = "Text substitutions, filters, and highlights",
  URL_INVITE_LINKS = "URL and invite links",
  LINK_FEATURES = "Link icons, sounds, and popups",
  CHANNEL_COLOR_MEMORY = "Channel color memory",
  PRAT_MODULE_GUIDANCE = "Glassy replaces the native-frame behavior of these modules. Keep them disabled:",
  NOT_DETECTED_PRAT = "Not detected. Glassy is fully functional without Prat.",
  NOT_DETECTED_ELVUI = "Not detected: ElvUI.",
  DETECTED = "Detected:",
  NO_COMPAT_WARNINGS = "No compatibility warnings.",
  NO_CONFLICTING_PRAT = "No conflicting Prat UI modules are enabled.",
  ENABLED_PRAT_MODULES = "Enabled Prat UI modules that Glassy replaces:",
  PRAT_TIMESTAMPS_DISABLED = "Prat Timestamps is disabled. Glassy can add timestamps itself.",
  PRAT_TIMESTAMPS_ENABLED = "Prat Timestamps is enabled. Glassy does not use it for live rendering. Disable it and use Glassy timestamps to prevent Prat from embedding timestamps in retained native history.",
  RESTORED_PRAT_HISTORY = "Restored Prat history is displayed by Glassy.",
  SCROLLBACK_CONTROLS_HISTORY = "Glassy's Scrollback lines setting controls the retained line limit.",
  PRAT_LINES_UNUSED = "Prat's Set Chat Lines value is intentionally not used.",
  CLICK_SELECT = "Click to select",
  DRAG_REORDER = "Drag to reorder",
  SHIFT_CLICK_COPY = "Shift-click to copy",
  RIGHT_CLICK_OPTIONS = "Right-click for chat options",
  JUMP_LATEST = "Jump to latest",
  UNREAD_MESSAGES = "Unread messages",
  MOVER_DESC = "Chat frame unlocked. You can now drag the chat frame to reposition it.",
  LOCK = "Lock",
  PRESS_COPY = "Press Ctrl+C to copy, then close this window.",
  ALL_TEXT_SELECTED = "All text is selected",
  COPY_CHAT_TITLE = "Glassy: Copy chat — ",
  DEBUG_TITLE = "Glassy: Debug report",
  VERSION_HISTORY_TITLE = "Glassy: Version history",
  CHAT = "Chat",
  COPY_LIMIT = "The newest chat message exceeds Glassy's 60,000-character copy limit.",
  NOTHING_TO_COPY = "This chat tab has no messages to copy.",
  UNREAD_COUNT = "Unread count",
  UNREAD_COUNT_DESC = "Show how many messages arrived in a docked tab since you last viewed it.\nDefault: off",
  KEEP_WHISPER_TABS = "Keep whisper tabs",
  KEEP_WHISPER_TABS_DESC = "Reopen character whisper tabs, with their last 100 messages, after a reload or login. Battle.net whispers are not kept.\nDefault: on",
  NEWER_VERSION_AVAILABLE = "A newer version is available: %s",
  SEARCH_MESSAGES = "Search messages",
  TYPE_TO_SEARCH = "Type to search",
  NO_MESSAGES_FOUND = "No messages found",
  MESSAGES_FOUND = "Messages found:",
  SHOWING_NEWEST = "showing the newest",
  SEARCH_HINT = "Results can be selected and copied with Ctrl+C.",
  SEARCH_TITLE = "Glassy: Search — ",
  COPY_NAME_TITLE = "Glassy: Copy name",
  TRACK_RECIPE = "Track Recipe",
  UNTRACK_RECIPE = "Untrack Recipe",
  NOT_DETECTED_EUI = "Not detected: EllesmereUI.",
  EUI_CHAT_ENABLED = "EllesmereUI Chat is enabled.",
  EUI_CHAT_CONFLICT = "It restyles the same chat frames as Glassy. Disable the EllesmereUI Chat addon, then reload.",
  EUI_SKIN_ACTIVE = "Glassy's windows, label colors, and default font follow its style.",
  SAVE_COMMAND_HISTORY = "Save slash-command history",
  KEEP_NAME_BRACKETS = "Keep name brackets",
  SHOW_PLAYER_LEVELS = "Show player levels",
  SHOW_RAID_SUBGROUPS = "Show raid subgroup numbers",
  HIGHLIGHT_PLAYER_MENTIONS = "Highlight your name",
  HIGHLIGHT_GUILD_TAGS = "Highlight guild tags",
  CLICKABLE_TIMESTAMPS = "Clickable timestamps",
  COPY_MESSAGE_TITLE = "Glassy: Copy message",
  WHISPERS = "Whispers",
  EMPTY_WHISPER_INBOX = "No whispers yet.",
  START_WHISPER = "Use /w Name-Realm to start a conversation.",
  WHISPER_SEND = "Send",
  WHISPER_SEND_ERROR = "Unable to send. Your draft was kept. Try /w or /r in chat.",
  WHISPER_ALERT_SOUND = "Whisper notification sound",
  WHISPER_BUBBLES = "Whisper message bubbles",
  CLOSE_CONVERSATION = "Close conversation",
  OPEN_STANDALONE = "Open the standalone settings",
  PROFILE_CHARACTERS = "Characters using this profile",
  PROFILE_NO_CHARACTERS = "No characters currently use this profile.",
  PRAT_UI_DISABLE = "Disable these Prat modules and reload.",
  NOTIFICATION_SETTINGS = "Notifications",
  STYLE_BNET_NOTIFICATIONS = "Style Battle.net notifications",
  STYLE_GAME_ALERTS = "Style game alerts",
  BNET_ALERTS = "Battle.net alerts",
  CHAT_ALERTS = "Chat alerts",
  VOICE_ALERTS = "Voice chat",
  RESET_POSITION = "Reset position",
  MESSAGE_FONT_SIZE = "Message font size",
  EDIT_BOX_FONT_SIZE = "Edit box font size",
  EUI_SKIN_OFF = "Glassy's skin is turned off in EllesmereUI's Third-Party Addons options.",
  LOCKDOWN_CHAT_KEYBINDINGS = "Chat shortcuts are unavailable during chat messaging lockdown. Type /i, /p, or /ra instead.",
  LOCKDOWN_TELL_TARGET = "/tt is unavailable during chat messaging lockdown. Use /w with the player's name instead.",
  STICKY_LOCKDOWN_UNAVAILABLE = "Unavailable on this game version: Blizzard's chat messaging lockdown blocks messages after an addon changes sticky chat types.",
  TAB_NUMBER = "Tab %d",
  PREVIOUS_TAB = "Previous tab",
  NEXT_TAB = "Next tab",
  DEFAULT_VALUE = "\nDefault: ",
  MIN_VALUE = "\nMin: ",
  MAX_VALUE = "\nMax: ",
  SECONDS = " seconds",
  READY_CHECK = "Ready check",
  CHECKBOX_LABEL = "Checkbox",
  CUSTOM_WORDS_DESC = "Case-insensitive whole words or phrases, separated by commas or new lines.",
  CHANNEL_SOUNDS_DESC = "Choose sounds for incoming and outgoing messages. Blizzard retains incoming whisper sounds. Enabled Prat modules take precedence.",
  CHANNEL_LABEL = "Channel",
  CHAT_RULES_DESC = "These features apply to Glassy's chat display. Active Prat AltNames, Substitutions, and CustomFilters modules take precedence for their matching feature.",
  SHOW_MAIN_NAMES_DESC = "Append a main name to mapped player links.",
  ALT_MAIN_MAPPINGS_DESC = "One Alt = Main mapping per line. Names ignore case. Use Name-Realm for a specific realm; an unqualified alt matches that name on any realm. Exact realm mappings take precedence.",
  SUBSTITUTE_TEXT_DESC = "Replace ordinary displayed text while preserving links, textures, and protected names. Original messages remain available for copying and filtering.",
  LUA_PATTERN_SUBSTITUTIONS_DESC = "Interpret searches as case-sensitive Lua patterns with at most one repetition (*, +, -, or ?), without balanced matches or backreferences. Patterns skip text spans longer than 512 bytes. Replacements are always literal text.",
  SUBSTITUTIONS_DESC = "One text => replacement per line, applied in order. Matching is case-sensitive. Empty replacements remove matches. Pipes and control characters are not accepted. At most 100 replacements per rule and text span.",
  ENABLE_FILTER_RULES_DESC = "Filter Glassy's displayed messages using the original visible text, including link labels. Blocked phrases continue to apply.",
  FILTER_RULES_DESC = "One hide|plain|text, keep|plain|text, hide|pattern|pattern, or keep|pattern|pattern rule per line. The first match wins. Plain matches ignore case and repeated whitespace. Patterns are case-sensitive, allow at most one repetition, forbid balanced matches and backreferences, and skip messages longer than 512 visible bytes. Keep rules cannot override blocked phrases. Example: hide|plain|buy gold",
  RULE_SOURCE_LIMIT = "Use at most 16384 bytes.",
  RULE_LINE_PROBLEM = "Line %d: %s",
  RULE_PATTERN_ERROR = "Invalid or unsupported Lua pattern. Use at most one repetition (*, +, -, or ?), without balanced matches or backreferences.",
  RULE_FILTER_SYNTAX = "Use hide|plain|text, keep|plain|text, hide|pattern|pattern, or keep|pattern|pattern.",
  RULE_MATCH_LIMIT = "Use a nonempty match of at most 256 bytes without control characters.",
  RULE_ALT_SYNTAX = "Use Alt = Main, with names up to 256 bytes.",
  RULE_SUBSTITUTION_SYNTAX = "Use text => replacement, with fields up to 256 bytes.",
  RULE_PLAIN_TEXT = "Use plain text without pipes or control characters.",
  RULE_NAMES = "Use nonempty names without brackets.",
  RULE_COUNT_LIMIT = "Use at most 100 rules.",
  LOGGING_TO_DISK_DESC = "These controls change the game's current logging state only. Chat is written to Logs/WoWChatLog.txt and combat to the game's combat log in Logs. Glassy does not start logging at login. Prat's ChatLog takes priority.",
  REMEMBER_PUBLIC_CHANNEL_COLORS_DESC = "Remember colors by the joined channel's name when its number changes. Prat's ChannelColorMemory takes priority.",
  WHISPER_TARGET_WITH_TT_DESC = "Use /tt to open a whisper to a friendly player target, optionally with draft text. Does not send the message. An existing /tt command or Prat's TellTarget takes priority.",
  STICKY_CHAT_TYPES_DESC = "Keep the last chat type after sending, reset it, or leave its current behavior unchanged. Prat's ChannelSticky takes priority.",
  STICKY_KEEP = "Keep chat type",
  STICKY_RESET = "Reset after sending",
  UNCHANGED_LABEL = "Unchanged",
  BNET_WHISPER = "Battle.net whisper",
  PUBLIC_CHANNELS = "Public channels",
  EMOTE_LABEL = "Emote",
  WHISPER_LABEL = "Whisper",
  DRAG_MOVE_WINDOW = "Drag to move the window",
  DRAG_SEPARATE_TAB = "Drag to separate the tab",
  MOVE_TO_SECONDARY = "Move to secondary window",
  GLASSY_SETTINGS = "Glassy settings",
  COPY_URL_TITLE = "Glassy: Copy URL",
  CENTER_LABEL = "Center",
  LEFT_LABEL = "Left",
  RIGHT_LABEL = "Right",
  OFF_LABEL = "Off",
  SLIDE_LABEL = "Slide",
  GROW_LABEL = "Grow",
  CLASSIC_LABEL = "Classic",
  FRAMED_LABEL = "Framed",
  GLOSSY_LABEL = "Glossy",
  MINIMAL_LABEL = "Minimal",
  PILL_LABEL = "Pill",
  SOLID_LABEL = "Solid",
  UNDERLINE_LABEL = "Underline",
  USE_UI_FONT = "Use UI font",
  INSIDE_CHAT = "Inside chat",
  PRAT_CONTROLS_SETTING = "Prat’s %s module controls this setting.",
  CHANNEL_LABEL_LIMIT = "Use plain text without brackets, up to 64 bytes.",
  START_FROM_DESC = "Copy Glassy settings into a separate profile. Chat history and native filters are unchanged. Tab order, selected tab, and per-tab timestamps start from defaults.",
  DEFAULTS_LABEL = "Defaults",
  REPLACE_FROM_CONFIRM = "Replace profile '%s' with settings from '%s'? All characters using the current profile will receive these settings.",
  REPLACE_IMPORT_CONFIRM = "Replace profile '%s'? All characters using it will receive the imported settings.",
  RESET_PROFILE_CONFIRM = "Reset profile '%s'? All characters using it will lose its current settings.",
  USE_EXISTING_PROFILE_DESC = "Use an existing profile directly. Changes are shared with every character using that profile.",
  USE_EXISTING_PROFILE = "Use existing profile",
  REPLACE_CURRENT_FROM_DESC = "Overwrite the current profile with another profile's settings, affecting every character sharing the current profile.",
  REPLACE_CURRENT_FROM = "Replace current from",
  MANAGE_PROFILES = "Manage profiles",
  CREATE_USE_PROFILE = "Create and use profile",
  NEW_PROFILE_DESC = "Enter a unique name. Creating a profile keeps the source profile unchanged.",
  NEW_PROFILE = "New profile",
  START_FROM = "Start from",
  ALIAS_REMOVED = "Alias removed.",
  ALIAS_TARGET_UNAVAILABLE = "Alias target is unavailable.",
  ALIASES_LOCKDOWN = "Aliases are unavailable during chat messaging lockdown.",
  ALIAS_ENTER = "Enter an alias such as /rld = /reload.",
  ALIASES_DISABLED = "Slash aliases are disabled in Glassy settings.",
  ALIAS_IN_USE = "That slash command is already in use.",
  UNALIAS_USAGE = "Usage: /unalias shortcut",
  COPY_NAME = "Copy name",
  INVITE_LABEL = "Invite",
  YOU_LABEL = "You",
  COMBAT_LOG_POSITION_DESC = "Choose where the Combat Log filters appear while the Combat Log tab is selected.",
  COMMAND_ALIAS = "Create a shortcut for a slash command",
  COMMAND_LIST_ALIASES = "List saved shortcuts",
  COMMAND_TELL_TARGET = "Whisper your player target when enabled in Messages",
  COMMAND_UNALIAS = "Remove a shortcut",
  PRAT_SUPPLIES = "Prat currently supplies these features:",
  PRAT_DISABLE_MATCHING = "Disable the matching Prat modules and reload to use Glassy's settings under Messages.",
  PRAT_KEEP_SCROLLBACK = "To keep existing scrollback, turn on Save chat history in Glassy and reload once with Prat History still enabled. Then disable Prat History and reload again.",
  PRAT_CHAT_FEATURES = "Prat chat features",
  ANIMATION_LABEL = "Animation",
  ANIMATIONS_LABEL = "Animations",
  ALIAS_EDIT_DESC = "Select a saved alias to edit it, or New alias to create one. Changing the shortcut name creates a separate alias.",
  SLASH_ALIASES_DESC = "Use shortcuts for slash commands. Turning this off keeps your saved shortcuts.",
  SLASH_ALIASES = "Slash aliases",
  EDIT_STYLE_DESC = "Choose a plain background, faded edges with a chat-colored line, or a rounded chat-colored border.",
  STYLE_LABEL = "Style",
  COMPLETE_NAMES_DESC = "Complete a unique player name from recent chat.",
  COMPLETE_NAMES = "Complete player names with Tab",
  EMOTE_PICKER_DESC = "Add a button that inserts Twemoji codes in the edit box. Enable emotes under Messages first.",
  EMOTE_PICKER = "Emote picker",
  TYPING_LABEL = "Typing",
  SAVE_COMMAND_HISTORY_DESC = "Keep up to 32 recent slash commands for this character. Recall them with Alt+Up or Alt+Down. Turning this off clears saved commands.",
  PRAT_COMMAND_HISTORY = "Prat currently saves slash-command history.",
  GAME_ALERTS_DESC = "Use Glassy's background and font for achievement, loot, and other game alerts. Turn off to restore Blizzard's appearance.",
  BNET_NOTIFICATIONS_DESC = "Use Glassy's background and font for Battle.net notifications. Turn off to restore Blizzard's appearance.",
  SHARED_APPEARANCE = "Shared appearance",
  BLIZZARD_EDIT_MODE_DESC = "Move chat, notifications, and voice indicators and adjust chat settings in the game's Edit Mode.",
  BLIZZARD_EDIT_MODE = "Blizzard Edit Mode",
  ORIGINAL_CHANNEL_LABEL = "Use original channel label",
  CUSTOM_SHORT_NAME_DESC = "Enter the text that goes inside the brackets. Leave blank for Glassy's default abbreviation.",
  CUSTOM_SHORT_NAME = "Custom short label",
  CHANNEL_TO_EDIT = "Channel to edit",
  GUILD_LABEL = "Guild",
  INCOMING_BNET_WHISPER = "Incoming Battle.net whisper",
  INCOMING_WHISPER = "Incoming whisper",
  INSTANCE_LABEL = "Instance",
  INSTANCE_LEADER = "Instance leader",
  OFFICER_LABEL = "Officer",
  OUTGOING_BNET_WHISPER = "Outgoing Battle.net whisper",
  OUTGOING_WHISPER = "Outgoing whisper",
  PARTY_LABEL = "Party",
  PARTY_LEADER = "Party leader",
  RAID_LABEL = "Raid",
  RAID_LEADER = "Raid leader",
  RAID_WARNING = "Raid warning",
  SAY_LABEL = "Say",
  YELL_LABEL = "Yell",
  CHANNEL_ABBREVIATIONS = "Channel abbreviations",
  SHORT_CHANNEL_NAMES_DESC = "Use compact chat labels such as [Y], [P], and [1].",
  SHORT_CHANNEL_NAMES = "Short channel names",
  SHORT_EDIT_BOX_CHANNELS_DESC = "Use the same labels in the edit box, such as [2]: instead of [2. General]:. Whispers keep the full label.",
  SHORT_EDIT_BOX_CHANNELS = "Abbreviate in edit box",
  CLASS_ICONS_DESC = "Show a class icon before player names when available.",
  CLASS_ICONS = "Class icons",
  KEEP_NAME_BRACKETS_DESC = "Keep Blizzard's brackets around formatted player names.",
  SHOW_PLAYER_LEVELS_DESC = "Show player levels when available.",
  RACE_ICONS_DESC = "Show a race icon before player names when available.",
  RACE_ICONS = "Race icons",
  SHOW_RAID_SUBGROUPS_DESC = "Show the sender's subgroup in raid and instance chat while you are in the same raid.",
  EMOTES_DISPLAY_DESC = "Display smileys and codes such as :smile: as icons. Other players receive the original text.",
  FIRST_NAMES_ONLY_DESC = "Shorten multi-word player names in chat. Player links still use the full name.",
  FIRST_NAMES_ONLY = "First names only",
  FORMAT_PLAYER_NAMES_DESC = "Show player names in their class color.",
  FORMAT_PLAYER_NAMES = "Format player names",
  HIGHLIGHT_GUILD_TAGS_DESC = "Highlight text in angle brackets, such as <Guild Name>.",
  HIGHLIGHT_PLAYER_MENTIONS_DESC = "Highlight mentions of your character.",
  CHAT_FORMATTING = "Chat formatting",
  INVITE_LINKS_DESC = "Alt-click a player name or click an invite tag to invite that player.",
  INVITE_LINKS = "Invite links",
  LINK_ICONS_DESC = "Show icons for items, spells, and achievements, with details for equipment.",
  LINK_ICONS = "Link icons",
  CLICKABLE_URLS_DESC = "Click an address in chat to open it in the copy window.",
  CLICKABLE_URLS = "Clickable URLs",
  LINKS_TOOLTIPS = "Links and tooltips",
  TOP_FADE_DESC = "Fade older messages as they move past the top edge while viewing the latest chat. Scrollback stays fully visible.\nDefault: off",
  TOP_FADE = "Fade at the top",
  FILTER_BLOCKED_PHRASES = "Filter blocked phrases",
  FILTERING = "Filtering",
  DATE_SEPARATORS_DESC = "Label each day in Glassy's restored chat history after login or reload.",
  DATE_SEPARATORS = "Date separators",
  SAVE_CHAT_HISTORY_DESC = "Save recent chat per character. If Prat restores your chat, Glassy still saves a copy for when you switch.",
  SAVE_CHAT_HISTORY = "Save chat history",
  SCROLLBACK_KEPT_DESC = "Number of recent messages kept per tab for copying and saved history. Glassy keeps up to 128 rendered messages for on-screen scrolling.\nDefault: ",
  CLICKABLE_TIMESTAMPS_DESC = "Click a timestamp to copy its message. Shift-click to insert it in chat.\nDefault: Disabled",
  TIME_FORMAT = "Time format",
  PRAT_CONTROLS_TIMESTAMPS = "Prat currently controls timestamps.",
  SHOW_TIMESTAMPS_SHORT_DESC = "Show timestamps on new and retained messages. Enabling this turns off WoW's timestamps.",
  SHORTCUT_ALT_KEY = "Alt + key",
  SHORTCUT_CLICK_LINK = "Shift-click a quest or item",
  SHORTCUT_CLICK_TAB = "Shift-click a chat tab",
  SHORTCUT_CLICK_NAME = "Alt-click a player name",
  SHORTCUT_INVITE = "Invite the character to your group.",
  LOCKDOWN_UNAVAILABLE = "Unavailable during Blizzard's chat messaging lockdown.",
  CHAT_ACTIONS = "Chat actions",
  CLASS_ACCENT_DESC = "Use your character's class color for the selected tab accent.",
  CLASS_ACCENT = "Class color accent",
  TAB_ANIMATION_DESC = "Slide the highlight from the previous tab or grow it from the center of the newly selected tab.",
  TAB_ANIMATION = "Selected tab animation",
  TAB_STYLE_DESC = "Choose the appearance of the chat tabs.",
  TAB_STYLE = "Tab style",
  TAB_BEHAVIOR = "Tab behavior",
  CHAT_BUTTONS_DESC = "Show the game's Social, Channels, Voice, and chat menu buttons alongside the tabs where the client provides them.",
  SHOW_CHAT_BUTTONS = "Show chat buttons",
  BUTTON_COLOR_DESC = "Set the Glassy buttons' color and opacity. Uses the tab label color by default.",
  BUTTON_HOVER_COLOR_DESC = "Set the highlight color and opacity. Uses the tab hover label color by default.",
  BUTTON_POSITION = "Button position",
  BUTTON_STYLE_DESC = "Choose Glassy's styling or the game's artwork. Default: Glassy.",
  CHAT_BUTTONS = "Chat buttons",
  LAYOUT_LABEL = "Layout",
  TAB_ALIGNMENT = "Tab alignment",
  TAB_BAR_POSITION = "Tab bar position",
  TAB_GAP_DESC = "Adds space between the tab bar and the messages.\nDefault: ",
  TAB_GAP = "Gap from messages",
  PRESET_DESC = "Add a dedicated tab and keep General's filters.",
  PRESET_CREATE = "Create %s tab",
  PRESETS_LABEL = "Presets",
  PRESET_CLIENT_UNAVAILABLE = "Chat tab creation is unavailable on this client.",
  PRESET_EXISTS = "A dedicated %s tab already exists.",
  PRESET_CREATED = "%s tab created. General's filters are unchanged.",
  PRESET_COMBAT = "Available after combat.",
  PRESET_NO_WINDOWS = "No free chat windows. Close a custom tab first.",
  PRESET_CREATE_FAILED = "The game could not create the chat tab.",
  PRESET_CONFIGURE_FAILED = "The game could not configure the new chat tab.",
  PRESET_PARTIAL = "The game could not configure the new chat tab. Check its chat settings.",
  DEDICATED_WHISPERS_DESC = "Read and reply to character and Battle.net whispers in a separate inbox. Restricted messages stay in game chat. Default: off.",
  DEDICATED_WHISPERS = "Dedicated whisper windows",
  KEEP_WHISPER_TABS_DEDICATED_DESC = "Reopen character whisper tabs with their last 100 messages after a reload or login. Applies when dedicated windows are off. Default: on.",
  INBOX_BUTTON_COLOR_DESC = "Set the whisper inbox icon and unread count color and opacity. Uses the tab label color by default.",
  WHISPER_AUTO_OPEN_DESC = "Open a conversation for a new whisper without focusing the reply box. Default: off.",
  WHISPER_AUTO_OPEN = "Open on incoming whisper",
  WHISPER_BUBBLES_DESC = "Show incoming and outgoing messages in separate left and right bubbles. Default: off.",
  WHISPER_ALERT_SOUND_DESC = "Play an extra notification sound for incoming dedicated whispers. Default: off.",
}

local translations = {}
local replacements = {}
local isTranslation = {}
local sourceToId = {}

for id, source in pairs(english) do
  sourceToId[source] = id
end

local function rebuildReplacements()
  replacements = {}
  for id, translated in pairs(translations) do
    local source = english[id]
    -- IDs ending in _LABEL are short words such as "Off", which would garble longer text that contains them.
    if source and source ~= translated and string.sub(id, -6) ~= "_LABEL" then
      replacements[#replacements + 1] = {source, translated}
    end
  end
  table.sort(replacements, function(left, right)
    return #left[1] > #right[1]
  end)
end

function Core:RegisterTranslations(locale, values)
  if locale ~= Core.Locale then
    return
  end

  for id, value in pairs(values) do
    if english[id] and type(value) == "string" and value ~= "" then
      translations[id] = value
      isTranslation[value] = true
    end
  end
  rebuildReplacements()
end

-- Locale files can provide concise labels and override only descriptions that
-- need more detail.  Every remaining description is still localized instead
-- of silently falling back to English.
function Core:RegisterCompactTranslations(locale, values, describe)
  if locale ~= Core.Locale then
    return
  end

  for id in pairs(english) do
    if values[id] == nil and string.sub(id, -5) == "_DESC" then
      local label = values[string.sub(id, 1, -6)]
      values[id] = describe(label)
      -- The settings append the default value to these descriptions.
      if string.find(english[id], "\nDefault: $") then values[id] = values[id]..(values.DEFAULT_VALUE or "\n") end
    end
  end

  self:RegisterTranslations(locale, values)
end

-- Only whole words match, so "Color" leaves Prat's ChannelColorMemory alone.
local function findWords(text, source, start)
  while true do
    local first, last = string.find(text, source, start, true)
    if first == nil then return end
    -- A color code right before the word is not part of it.
    local before = string.gsub(string.gsub(string.sub(text, 1, first - 1), "|c%x%x%x%x%x%x%x%x$", ""), "|r$", "")
    local joinedLeft = string.find(source, "^%w") and string.find(before, "%w$")
    local joinedRight = string.find(source, "%w$") and string.find(string.sub(text, last + 1, last + 1), "%w")
    if not joinedLeft and not joinedRight then return first, last end
    start = first + 1
  end
end

-- Splits every untranslated part of the text around the source. Finished parts stay as they are, so a shorter entry
-- cannot rewrite a name that a longer translation keeps in English.
local function replaceParts(parts, source, replacement)
  local output = {}
  for _, part in ipairs(parts) do
    local start = 1
    while not part.done do
      local first, last = findWords(part.text, source, start)
      if first == nil then break end
      output[#output + 1] = {text = string.sub(part.text, start, first - 1)}
      output[#output + 1] = {text = replacement, done = true}
      start = last + 1
    end
    output[#output + 1] = start == 1 and part or {text = string.sub(part.text, start)}
  end
  return output
end

function Core:Localize(text)
  if type(text) ~= "string" or text == "" then
    return text
  end

  local exactId = sourceToId[text]
  if exactId then
    return translations[exactId] or text
  end
  -- Localized again, a finished translation would lose names such as "Prat History" that it keeps on purpose.
  if isTranslation[text] then return text end

  local parts = {{text = text}}
  for _, pair in ipairs(replacements) do
    if string.find(text, pair[1], 1, true) then parts = replaceParts(parts, pair[1], pair[2]) end
  end
  local output = {}
  for index, part in ipairs(parts) do output[index] = part.text end
  return table.concat(output)
end

function Core:GetLocalizationCoverage()
  local total = 0
  local translated = 0
  for id in pairs(english) do
    total = total + 1
    if translations[id] then
      translated = translated + 1
    end
  end
  return translated, total
end

function Core:LocalizeOptions(options)
  local visited = {}

  local function localizeFunction(callback)
    return function(...)
      return Core:Localize(callback(...))
    end
  end

  local function localizeNode(node)
    if type(node) ~= "table" or visited[node] then
      return
    end
    visited[node] = true

    for _, field in ipairs({"name", "desc"}) do
      local value = node[field]
      if node[field.."Localized"] then
        -- Consume the internal marker before AceConfig validates the option table.
        node[field.."Localized"] = nil
      elseif type(value) == "string" then
        node[field] = Core:Localize(value)
      elseif type(value) == "function" then
        node[field] = localizeFunction(value)
      end
    end

    if type(node.args) == "table" then
      for _, child in pairs(node.args) do
        localizeNode(child)
      end
    end
  end

  localizeNode(options)
end
