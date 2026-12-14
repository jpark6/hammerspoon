--[[
  클립보드 히스토리
  최근 복사한 텍스트/이미지를 저장하고, 단축키로 chooser를 열어 선택한 항목을 붙여넣는다.
  (메모리에만 저장되므로 Hammerspoon reload 시 초기화됨)
--]]
local MAX_ITEMS = 20
local MAX_IMAGES = 5
local FONT_SIZE = 12 -- chooser 텍스트 크기
local history = {} -- { text = string } 또는 { image = hs.image }
local ignoreChangeCount = nil -- 히스토리에서 붙여넣기 하며 발생한 클립보드 변경은 무시

local function trim()
    local images = 0
    for i = #history, 1, -1 do
        if history[i].image then
            images = images + 1
            if images > MAX_IMAGES then table.remove(history, i) end
        end
    end
    while #history > MAX_ITEMS do
        table.remove(history)
    end
end

local function addText(text)
    for i, item in ipairs(history) do
        if item.text == text then
            table.remove(history, i)
            break
        end
    end
    table.insert(history, 1, { text = text })
end

local function onClipboardChange(text)
    if ignoreChangeCount == hs.pasteboard.changeCount() then return end
    if text and text ~= '' then
        addText(text)
    else
        local image = hs.pasteboard.readImage()
        if image then
            table.insert(history, 1, { image = image })
        end
    end
    trim()
end

-- GC 되지 않도록 전역 변수로 유지
clipboard_watcher = hs.pasteboard.watcher.new(onClipboardChange)

local chooser = hs.chooser.new(function(choice)
    if not choice then return end
    local item = history[choice.idx]
    if not item then return end
    if item.image then
        hs.pasteboard.writeObjects(item.image)
        ignoreChangeCount = hs.pasteboard.changeCount()
    else
        hs.pasteboard.setContents(item.text)
    end
    hs.timer.doAfter(0.1, function()
        hs.eventtap.keyStroke({'⌘'}, 'v')
    end)
end)

local function smallText(str)
    return hs.styledtext.new(str, { font = { name = '.AppleSystemUIFont', size = FONT_SIZE } })
end

local function showClipboardHistory()
    local choices = {}
    for idx, item in ipairs(history) do
        if item.image then
            local size = item.image:size()
            table.insert(choices, {
                idx = idx,
                text = smallText(string.format('🖼 이미지 (%dx%d)', size.w, size.h)),
                image = item.image:setSize({ w = 40, h = 40 }),
            })
        else
            table.insert(choices, {
                idx = idx,
                text = smallText(item.text:gsub('%s+', ' '):sub(1, 100)),
            })
        end
    end
    chooser:choices(choices)
    chooser:show()
end

hs.hotkey.bind({'⌥','⇧'}, 'V', showClipboardHistory)
