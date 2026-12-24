local Core = unpack(select(2, ...))

-- Release notes preserve their authored formatting, so suppress Luacheck's line-length warning for this table.
-- luacheck: push ignore 631
Core.NewsEntries = {
  {
    name = "1.9.18 (2026-12-24)",
    items = {[[
What's new

- Channel abbreviations can now be used in the edit box too, such as [2]: instead of [2. General - Western Plaguelands]:. Turn on Abbreviate in edit box under Messages → Channel abbreviations. Whispers keep the full label.
- New keybindings select docked chat tabs 1-10 or the previous and next tab. They also work while typing.
- All settings text is now translated in every supported language.

Fixes

- Translated settings no longer garble addon and module names such as Prat's ChannelColorMemory.
- Translated descriptions show the default value on its own line again.
- Typed text no longer overlaps the end of a channel label that is too long for the edit box.
    ]]}
  },
  {
    name = "1.9.17 (2026-12-04)",
    items = {[[
What's new

- Detached chat windows can be resized: hover an unlocked detached window and drag the grip just outside its bottom-right corner. Locked windows hide the grip.
- /gl debug now lists detached windows and their resize grips.
    ]]}
  },
  {
    name = "1.9.16 (2026-12-02)",
    items = {[[
Fixes

- Battleground chat no longer repeats a "has joined the battle" message every frame with Lua errors in WoW Forever and Retail. Glassy no longer resizes Blizzard's chat history there, so the Scrollback lines setting is hidden on those clients.
    ]]}
  },
  {
    name = "1.9.15 (2026-12-02)",
    items = {[[
Fixes

- Chat keybindings no longer open the chat box on Say during Blizzard's chat messaging lockdown, such as in battlegrounds. They explain that the lockdown blocks them instead. Type /i once per battleground and the box stays on Instance chat.
- Party and Raid chat keybindings switch to Instance chat in a battleground or Dungeon Finder group when you are not in a group of your own.
- /tt explains that it is unavailable during the chat messaging lockdown instead of opening a whisper that the game would block.
- Sticky chat types are unavailable in WoW Forever and Retail, where they could stop chat messages from sending during the chat messaging lockdown.
- Tabs grouped in a secondary chat window are no longer lost from the saved layout when one of them cannot be restored at login.
    ]]}
  },
  {
    name = "1.9.14 (2026-11-27)",
    items = {[[
What's new

- Restore chat after logging in or reloading. Set the line limit under Messages → History.
- New chat survives a reload during history restoration. A new message with the same text as a saved line does not erase the saved occurrence when their timestamps differ.
- Messages includes channel labels, player formatting, icons, links, and timestamps. Find player-name completion under Edit box → Typing.
- Customize short labels or restore the game's label per channel under Messages → Channel abbreviations.
- See saved slash aliases directly under Edit box → Behavior, and select one to edit or remove it. Try /rld = /reload in the alias editor or /alias rld /reload in chat.
- Turn on Save slash-command history under Edit box → Typing to recall recent commands with Alt+Up or Alt+Down after reloading.
- Resetting Edit box in EllesmereUI clears saved slash commands for the current character.
- Party chat shows available player levels for full character names in WoW Forever. Alt-click a player name to invite them.
- Messages → Chat formatting adds separate name and guild highlights, name brackets, player levels, and raid subgroup numbers.
- Turn on Clickable timestamps to copy a message with a click or insert it into chat with Shift-click.
- Messages adds optional name and keyword alerts, mention popups, and channel sounds.
- Map alts to mains, substitute chat text, or use ordered plain-text and Lua-pattern filters under Messages.
- Messages also adds sticky chat types, channel color memory, /tt to whisper your player target, and controls for Blizzard's chat and combat log files.
- Choose from seven tab styles under Tabs → Appearance. Set the selected highlight to Slide, Grow, or Off. Classic uses the game's tab artwork.
- Styled tabs now have balanced label padding, with extra room for rounded Pill tabs and space above the underline.
- Place or align the tab bar under Tabs → Layout. Use your class color as the selected accent under Tabs → Appearance.
- Create Guild or Party tabs from Tabs → Presets. General keeps its filters.
- Create an independent profile from an existing setup under Profiles → New profile → Start from.
- Tabs → Chat buttons can show the game's Social, Channels, Voice, and chat menu buttons alongside the dock. Choose Glassy (default) or Blizzard under Button style.
- Edit box → Appearance adds Solid, Minimal, and Framed styles. Enable the emote picker under Edit box → Typing. The input stays visible in controller mode and while typing with ForeverImmersion.
- Move chat, notifications, and voice indicators in Blizzard Edit Mode where available. Adjust chat size, fonts, and fades from the Glassy mover.
- Optional Battle.net notification and game alert skins are under General → Notifications.
- Messages adds First names only for multi-word player names and optional Date separators in restored history.
- Fade at the top under Messages → Visibility softens the top edge of live chat. It is off by default and keeps scrollback fully readable.
- Detached chat windows can now hold multiple tabs. Right-click a detached tab and choose Move to secondary window. Regular tab groups are saved per character.
- Repeating Move to New Window for a channel already moved keeps its existing window.
- Details! can display its damage meters in a docked Glassy tab. Enable Chat Tab Embed in Details! and choose the tab there.
- Tabs → Whispers adds an optional inbox and separate windows for character and Battle.net conversations. Enable Open on incoming whisper to show the window without taking keyboard focus.
- Open the inbox from the whisper icon in the tab bar. It shows the unread count. Start a reply with the game's Whisper action, right-click for player actions, or enable optional bubbles and a sound.
- The inbox and replies use EllesmereUI's window styling when enabled. An empty inbox shows how to start a whisper.
- New whispers stay unread while you scroll back in a conversation, and your place is preserved.
- Prat is optional. About → Compatibility shows which enabled Prat modules take precedence and how to move your chat history over.
- Glassy's native EllesmereUI settings use the panel's text and input styling. /gl opens the settings and reveals the selected Glassy entry in the sidebar. Use /gl standalone for the separate settings window.
- Profile selectors show short names, with character assignments in tooltips. About → Compatibility shows detected addons and active conflicts.
    ]]}
  },
  {
    name = "1.9.13 (2026-11-20)",
    items = {[[
What's new

- Pressing the key of the chat you are already in now closes an empty chat box, like Escape. Text you have typed is kept.
    ]]}
  },
  {
    name = "1.9.12 (2026-11-19)",
    items = {[[
Fixes

- Fixed clicks on chat tabs sometimes going to a link in a message hidden underneath, such as opening a guild message instead of switching tabs.
- Fixed hidden messages above or below the chat showing link tooltips and opening links.
- Fixed chat tab labels getting cut off with wider fonts.
    ]]}
  },
  {
    name = "1.9.11 (2026-11-16)",
    items = {[[
Fixes

- Fixed chat tabs disappearing with an anchor error when restoring whisper tabs while the Combat Log tab is hidden.
- Fixed Lua errors when hovering battle-pet links, including messages that have faded or been reused. Retail tooltips now have a valid position before other addons inspect them; clients without a complete battle-pet tooltip skip the hover preview safely.
    ]]}
  },
  {
    name = "1.9.10 (2026-11-15)",
    items = {[[
What's new

- Emotes now use Twemoji, the full-color emoji art, drawn at twice the old resolution.
- New codes for hands and symbols: :thumbsup:, :thumbsdown:, :ok_hand:, :clap:, :pray:, :wave:, :muscle:, :call_me:, :fire:, :skull:, :poop:, :eyes:, :tada:, :100:, :zzz:, :sleeping:, :heart_eyes:, :smirk:, :thinking:, :sweat_smile:, :rofl:, :tears_of_joy: and :facepalm:.
- Emotes are now off by default. Turn them on under Messages > Emotes. If you never changed this setting, emotes turn off with this update.
- The Emote style option is gone, since Twemoji is now the only style.
    ]]}
  },
  {
    name = "1.9.9 (2026-11-15)",
    items = {[[
What's new

- Copying chat now opens at the newest messages, and Escape closes the copy, search and debug report windows.
- Fixed the tab font size not changing on Russian and other non-English game clients.
- Fixed the message blacklist and chat search ignoring letter case only for English letters. Russian and accented letters now match regardless of case too.
- Always visible is now translated.
    ]]}
  },
  {
    name = "1.9.8 (2026-11-11)",
    items = {[[
What's new

- Channel keybindings: set keys for Say, Yell, Party, Raid, Instance, Guild, Officer, Reply and channels 1-5 under Options > Keybindings > Glassy. While typing, they switch the channel and keep the text you have written; otherwise they open chat in that channel. They are unbound by default.
- Glassy tells you when a newer version is available, once per session, when someone in your guild or group already has it.
- Fixed copied chat text taking on the colors of surrounding lines, and showing raw plural codes instead of the right word.
    ]]}
  },
  {
    name = "1.9.7 (2026-11-06)",
    items = {[[
What's new

- EllesmereUI support: Glassy's windows use EllesmereUI's window skin, untouched label and separator colors and Glassy-style emotes use its accent color, and the default font becomes its UI font. Colors and fonts you set in Glassy still take priority.
- Every Glassy setting is also available in EllesmereUI's options panel, in a Glassy section included in its search. Its Reset button restores the defaults of the section you are viewing.
- The Compatibility section under About warns while the EllesmereUI Chat addon is enabled, since it restyles the same chat frames as Glassy.
- "Move to Whisper Window" in a player's right-click menu now moves the conversation's messages into the new whisper tab.
- Fixed chat tabs piling on top of each other when a tab's unread count changed.
- Fixed the unread count overlapping the next tab, and whisper tabs keeping their count after being read.
- Fixed a tab name staying a little higher after it was clicked.
- The whisper tab icon and the new-message glow now line up with the tab name.
    ]]}
  },
  {
    name = "1.9.6 (2026-11-06)",
    items = {[[
What's new

- The mouse wheel now scrolls one message at a time, and Shift+mouse wheel scrolls within a long message. Chat no longer shifts out of place when you scroll during Retail boss encounters.
- Search a tab's messages from its right-click menu. Results update as you type, keep their chat colors, and can be copied.
- Docked tabs can show how many messages arrived since you last viewed them (Tabs → Unread count, off by default).
- Character whisper tabs reopen with their last 100 messages after a reload or login (Tabs → Keep whisper tabs).
- Right-click a recipe someone linked to track or untrack it (Retail and WoW Forever).
- Built-in emotes: smileys such as :) and codes such as :smile: show as small faces, in Glassy's gold style or a classic yellow set (Messages → Emote style). ElvUI is no longer needed for emotes.
- Fixed "blocked action" errors blamed on Glassy, such as when Shift-clicking map pins, on Retail and WoW Forever. The edit box now closes instantly there.
- "Move to New Window" in a channel's right-click menu works again.
- "Copy Character Name" in a player's right-click menu opens Glassy's copy window instead of failing.
- Clicking a link in chat now acts on the chat window it was clicked in, for example when whispering a player.
    ]]}
  },
  {
    name = "1.9.5 (2026-10-22)",
    items = {[[
What's new

- Added WoW Forever support. Glassy now detects Forever's retail-style chat and no longer throws anchor errors when switching tabs.
- Added demo mode (/gl demo or Messages → Demo mode): sample chat to preview styles and animations. Real chat is restored when it ends.
- Korean, Chinese, and Russian text keep the client's native fonts when a custom font lacks those characters.
- Hidden (secret) chat text during Retail encounters no longer breaks message layout or scrolling.
- Default label and separator colors are now #FFD100: tab text at 70% opacity, active/hover text at 100%.
- Updated the addon icon.
    ]]}
  },
  {
    name = "1.9.4 (2026-09-21)",
    items = {[[
What's new

- Glassy settings are now available under Options → AddOns → Glassy, with the same controls as /gl.
- Escape now closes the What's new window.
- Added Shadow, Shadow Outline, and Shadow Thick choices to each section's font-outline dropdown.
- Font outlines default to None in every section, without legacy outline inheritance or automatic message shadows.
- Removed hover brightness controls. Tabs, Combat Log filters, unread messages, and overflow controls use the shared hover label color directly.
- Moved font selection and outlines from General to separate Tabs, Messages, and Edit box controls. Combat Log filters share the Tabs settings; existing choices are preserved.
- Added a shared tab and Combat Log filter font-size control. Messages, the edit box, and tabs now default to size 13.
- Added separate edit-box fade-in and fade-out durations, independent of message fades.
- Message-area resizing when opening or closing the edit box now follows the edit-box durations instead of message fade timing.
- Default tab text is #AB9A1B and active/hover text is #CAB620, both at 100% opacity. All separators default to #AB9A1B at 0% opacity.
- Added shared color and opacity controls under General → Appearance: Label color and Hover label color. They apply to tabs, Combat Log filters, unread messages, and the jump-to-latest control.
- Removed the active-tab brightness slider; selected tabs and Combat Log filters now use the hover label color directly.
- While scrolled back, the bottom control now shows Jump to latest and changes to Unread messages when new chat arrives. The tooltip has been removed.
- Replaced the return-to-latest icon with a white texture that follows the interface colors, including hover, and aligned it with the label.
- Moved Commands into its own section below the About buttons instead of listing them under Shortcuts.
    ]]}
  },
  {
    name = "1.9.3 (2026-09-20)",
    items = {[[
What's new

- Left and right background fade distances now scale with chat width. Existing pixel settings are converted automatically.
- The chat background fills the empty space beneath visible tabs and fades with them.
- Hover and typing transitions preserve message background opacity. The edit box and channel label follow the configured fade timing without overlapping the chat background.
- New profiles now select the active UI font by its actual name after login, including font replacements from other addons, while preserving saved custom font choices.
- Added live snapping to screen edges and corners while dragging the unlocked chat frame.
- Made the message area always reuse the closed input box's space, removing the old static-area mode.
- Expanded Always visible to keep messages, tabs, headers, and the active input box visible together.
- Added one shared hover-highlight control for tabs, Combat Log filters, overflow controls, and the unread-message row.
- Reorganized settings into General, Tabs, Messages, and Edit Box. Combat Log controls now live under Tabs, timestamps under Messages, and Shortcuts and Compatibility under About.
- Refined the default layout to a 600 × 250 frame with zero frame offsets, a 2 px tab offset, and a -2 px input-box offset.
- Added a release-preparation command that generates README, changelog, and in-game notes from one source, with CI checks to catch stale release metadata and notes.

Improvements and fixes

- Kept the unread-message row visible while typing and removed its forced shadow.
- Made Show while typing reveal docked and detached chat tabs together with faded messages.
- Removed gaps, overlaps, and dark seams between tabs, Combat Log filters, messages, the unread-message row, and the input box.
- Made tab vertical offsets reduce the message area instead of pushing messages off-screen.
- Smoothed input-box transitions and return-to-latest scrolling while preserving the latest-message position.
- Prevented profile resets and switches from exhausting the script budget during large layout refreshes.
- Improved normal, temporary, and detached chat-window setup, cleanup, redocking, resizing, and reopening across supported clients.
- Split large UI responsibilities into focused components and expanded regression coverage for chat-window and configuration behavior.
- Centralized shared settings limits, separated edit-box appearance from native input hooks, and separated release-note data from the news window.
- Centered the unread-message arrow, hid its separator by default, and extended its background through negative input-box offsets.
    ]]}
  },
  {
    name = "1.9.2 (2026-09-19)",
    items = {[[
What's new

- Glassy now styles and manages detached chat windows while preserving their Blizzard-managed position and size.
- Added profile export and import, including options to create a new profile or replace the current one.
- Added an optional message blacklist that hides messages containing configured phrases, including restored Prat history.
- Added full interface localization for English, German, Spanish, French, Italian, Korean, Brazilian Portuguese, Russian, Simplified Chinese, and Traditional Chinese.
- Added an option to reveal faded messages while typing.
- Added configurable tab hover highlighting, message and edit-box separators, message spacing, edit-box padding, and unread-message appearance.
- Reorganized settings with dedicated Shortcuts and About pages. Use /gl news to reopen these notes.

Bug fixes

- Chat tabs stay hidden after login or /reload until the chat is hovered.
- Large Prat histories are restored over multiple frames to prevent script timeouts.
- Protected keyboard-input calls are avoided during combat.
- Improved frame bounds, edit-box spacing, unread-message placement, and Combat Log tab behavior.
- Added Classic Forever interface 16001 support.
    ]]}
  },
  {
    name = "1.9.1 (2026-09-14)",
    items = {[[
What's new

- This fork is now Glassy! Open settings with /gl. /glassy and /glass still work.
- Releases are available from GitHub, CurseForge, and Wago Addons.
- Added support for Burning Crusade Anniversary, Mists of Pandaria Classic, and Retail alongside Classic Era and Hardcore.
- Updated the installation guide, addon compatibility notes, and GitHub links.

Bug fixes

- Fixed hidden chat input and conflicts with Prat TellTarget. Keep Prat's Editbox module disabled and reload after changing it.
- Fixed missing Retail tabs and repeated mouse-hover errors.
- Fixed Retail Combat Log protected-action errors when switching tabs or using its filter buttons.
- Protected Retail message text is displayed without parsing and replaced with <protected> when copied.

On Retail, chat tab selection and reordering now work without protected-action errors.
    ]]}
  },
  {
    name = "1.9.0 (2026-08-26)",
    items = {[[
What's new

- New: Shift-click a chat tab to open its contents for copying.
- New: Open a copyable layout report with /gl debug.
- New: Configure how much chat history is retained for copying.
- New: Add Glassy-owned timestamps with format, optional color override, and per-tab controls.
- New: Choose the color, opacity, and left/right fade distances of Glassy backgrounds.
- New: Render Combat Log entries like Glassy messages and style, reposition, or hide its filter bar.
- New: Hide the Combat Log without losing its retained history.
- New: Reorder any chat tab, including General and Combat Log, by dragging it.
- New: Review optional Prat integration and module conflicts on the Compatibility settings page.
- New: Choose separate easing styles for chat-message fades and slide-in movement.
- New: Optionally brighten the active chat tab while preserving the original appearance by default.
- New: Optionally reuse the closed edit box's space for messages, with separate easing controls for message movement and background fades.
- New: Use Ctrl+E, Ctrl+U, Ctrl+K, and Ctrl+Y for terminal-style chat editing.
- New: Use Alt keybindings while typing without losing the current message.
- New: Browse all available chat shortcuts on the Shortcuts settings page.
- New: Show supported emoji shortcodes with ElvUI's emoji textures while ElvUI Chat remains disabled.
- New: Open Channels from a chat tab's right-click menu.

Improvements

- Improved compatibility with WoW Classic Era, temporary chat tabs, the Combat Log, and optional Prat message formatting.
- Improved coexistence with ElvUI when its Chat module is disabled.
- Improved startup, idle, and long-session performance by bounding rendered messages and processing chat only when needed.
- Improved live setting and profile updates for fonts, spacing, icons, dimensions, overlays, and scrollback.
- Improved settings organization with a dedicated Timestamps page and animation preview.
- Improved tab hover, overflow, unread-message, and interrupted-fade feedback.
- Improved dynamic edit-box transitions so the background fades smoothly while the chat label and input caret close immediately.

Bug fixes

- Fixed missing, misaligned, or incorrectly sized chat tabs and Combat Log controls.
- Fixed closed chat-window slots appearing in the timestamp settings.
- Fixed chat and tabs disappearing after an edit-box hook error.
- Fixed invalid font paths, pooled-frame errors, duplicate temporary frames, and stale hooks.
- Fixed profile actions from other addons appearing in Glassy settings.
- Fixed chat editing during Blizzard's messaging lockdown causing protected-command errors.
    ]]}
  },
  {
    name = "1.8.0 (2020-10-14)",
    items = {[[
What's new

- New: Updated for Shadowlands!
    ]]}
  },
  {
    name = "1.7.0 (2020-09-29)",
    items = {[[
What's new

- New: Glassy now indents lines that wrap past the first line. Super helpful for visually distinguishing lines that belong to a single message. Note: If you don't like this new behavior, you can turn it off in the settings.
    ]]}
  },
  {
    name = "1.6.0 (2020-09-23)",
    items = {[[
What's new

- New: Glassy now supports Prat's History module! As long as it's enabled, Glassy now restores your chat message history.

Bug fixes

- Fixed: There was an issue where messages that were received before Glassy initialized were lost (e.g. Guild Message of the Day). This has now been fixed.
    ]]}
  },
  {
    name = "1.5.0 (2020-09-14)",
    items = {[[
What's new

- New: You can now stick the edit box to the top of the chat window! Very useful if you like chat flush to a bottom corner.
- New: You no longer need a 16,000 DPI gaming mouse to move Glassy to the perfect spot. Now you can use sliders for window positioning.
- New: More control over the font, including leading, line padding, and outline.
- New: New options for controlling animations. Now you can adjust how fast messages fade in, fade out, and slide in. You can even set these to zero to disable animations completely if that's not your cup of tea.
- New: This thing! Glassy is getting constant updates with new features and fixes added almost weekly. We thought it would be a good idea to write up changes and new stuff between each release. Watch this space!

Bug fixes

- Fixed: Sometimes messages do not appear. This now happens... even less often!
    ]]}
  },
  {
    name = "1.4.2 (2020-09-09)",
    items = {[[
Bug fixes

- Fixed: Icons in chat messages used to stutter as new messages come in. They now slide smoothly up along with the text. So smooth.
- Fixed: Sometimes messages do not appear. This now happens... less often!
- Fixed: Scrolling used to break just after resizing the chat window. This should no longer happen.
    ]]}
  },
  {
    name = "1.4.1 (2020-09-08)",
    items = {[[
Bug fixes

- Fixed: There was an issue with how Glassy saved the window position that was causing AceDB to throw a fit. This issue has been resolved.
    ]]}
  },
  {
    name = "1.4.0 (2020-09-07)",
    items = {[[
What's new

- New: World of Waracraft Classic is now officially supported!
    ]]}
  },
  {
    name = "1.3.0 (2020-09-06)",
    items = {[[
What's new

- New: Glassy now supports Prat 3.0 URL links! This will now allow you click URL links in chat as long as you have Prat's UrlCopy module enabled.
- New: Much better scrolling experience. The chat no longer snaps to the bottom when a new message arrives while you're scrolling through history. In addition, we've added a little arrow you can click to go back to your most recent messages. It even tells you when you have unread messages!

Bug fixes

- Fixed: Players have been experiencing issues with the edit box being visible even if it's not focused. This is caused by the chat style setting being set to "IM style". From now on, Glassy will automatically set the chat style to "Classic" so that you don't have to do it yourself.
    ]]}
  },
  {
    name = "1.2.1 (2020-09-01)",
    items = {[[
Bug fixes

- Fixed: There was a conflict with the ElvUI mover and Glassy. This has been fixed.
    ]]}
  },
  {
    name = "1.2.0 (2020-08-31)",
    items = {[[
What's new

- New: Glassy now supports the "New tab" whisper mode! Other "temporary" chat windows are also now supported, including the Pet Battle tab.
- New: Major architecture changes for Glassy. You won't see any changes while using the addon, but rest well in knowing that we've given the engine a massive tune up.
    ]]}
  },
  {
    name = "1.1.1 (2020-08-26)",
    items = {[[
Bug fixes:

- Fixed: You will find that animations are now 99% less jittery!
- Fixed: Some players were experiencing issues when using Glassy with other addons. These issues have been addressed and should no longer happen.
    ]]}
  },
  {
    name = "1.1.0 (2020-08-24)",
    items = {[[
What's new

- New: Players have been having a hard time figuring out how to move Glassy around. So we've added a new "Unlock Window" option when right-clicking the "General" tab. This is how the default chat UI unlocked its windows so hopefully this will be more obvious.
- New: Glassy now supports Prat Timestamps! If you're using Prat, you should find that timestamps are now displayed.
    ]]}
  },
  {
    name = "1.0.1 (2020-08-22)",
    items = {[[
Bug fixes

- Fixed: The Battle.net toast used to be out of place. We've given it a nudge and it should now be where it belongs.
- Fixed: Previously, some text icons become "squished". We've removed the Squisher Module so you should now see icons in their full, unsquished glory.
    ]]}
  },
  {
    name = "1.0.0 (2020-08-22)",
    items = {[[
What's new

- New: Glassy exists!
    ]]}
  }
}
-- luacheck: pop
