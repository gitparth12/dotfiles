-- Constants
MODIFIERS = { "cmd" } -- Modifiers used for app shortcuts

-- App configuration
APPS = {
	{ shortcut = "1", name = "Ghostty" },
	{ shortcut = "2", name = "Arc" },
	{ shortcut = "3", name = "Visual Studio Code" },
	{ shortcut = "4", name = "Logseq" },
	{ shortcut = "5", name = "Microsoft Outlook" },
	{ shortcut = "6", name = "Slack" },
	{ shortcut = "7", name = "Microsoft Teams" },
	{ shortcut = "8", name = "Spotify" },
	{ shortcut = "9", name = "Zotero" },
}

-- Bind application shortcuts
for _, app in ipairs(APPS) do
	hs.hotkey.bind(MODIFIERS, app.shortcut, function()
		hs.application.launchOrFocus(app.name)
	end)
end
