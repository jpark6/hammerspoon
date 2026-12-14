--[[
  Application 열기 (이미 최상단에 있는 앱이면 숨김)
--]]
function openApp(appName)
    return function()
        local frontApp = hs.application.frontmostApplication()
        if frontApp and frontApp:name() == appName then
            frontApp:hide()
        else
            hs.application.launchOrFocus(appName)
        end
    end
end

-- OpenApps Start
hs.hotkey.bind({'⌃', '⌘'}, 'C', openApp('Google Chrome'))
hs.hotkey.bind({'⌃', '⌘'}, 'D', openApp('DBeaver'))
hs.hotkey.bind({'⌃', '⌘'}, 'G', openApp('GitKraken'))
hs.hotkey.bind({'⌃', '⌘'}, 'J', openApp('IntelliJ IDEA'))
hs.hotkey.bind({'⌃', '⌘'}, 'K', openApp('KakaoTalk'))
hs.hotkey.bind({'⌃', '⌘'}, 'M', openApp('Messages'))
hs.hotkey.bind({'⌃', '⌘'}, 'O', openApp('Obsidian'))
hs.hotkey.bind({'⌃', '⌘'}, 'R', openApp('RaonMessenger'))
hs.hotkey.bind({'⌃', '⌘'}, 'S', openApp('Slack'))
hs.hotkey.bind({'⌃', '⌘'}, 'T', openApp('Ghostty'))
hs.hotkey.bind({'⌃', '⌘'}, 'V', openApp('Visual Studio Code'))
hs.hotkey.bind({'⌃', '⌘'}, 'X', openApp('Xcode'))
hs.hotkey.bind({'⌃', '⌘'}, 'Y', openApp('YT Music'))
hs.hotkey.bind({'⌃', '⌘'}, 'Z', openApp('System Preferences'))
hs.hotkey.bind({'⌃', '⌘'}, '[', openApp('Trello'))
hs.hotkey.bind({'⌃', '⌘'}, ']', openApp('Millie'))
hs.hotkey.bind({'⌃', '⌘'}, ';', openApp('Spark'))

hs.hotkey.bind({'⌃', '⇧'}, 'escape', openApp('Activity Monitor'))
-- OpenApps End

