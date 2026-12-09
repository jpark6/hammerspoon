--[[
 `C-[`, ESC 입력시 입력소스 영어로 전환(이미 영어일겅우 제외)
--]]
function input_eng_and_esc()
    local input_english = "com.apple.keylayout.ABC"
    local input_source = hs.keycodes.currentSourceID()
    if not (input_source == input_english) then
        hs.keycodes.currentSourceID(input_english)
    end
    hs.eventtap.keyStroke({}, 'escape')
end

hs.hotkey.bind({'⌃'}, 33, input_eng_and_esc)
hs.hotkey.bind({}, 'F13', input_eng_and_esc)

-- ESC 키는 hotkey로 바인딩하면 keyStroke('escape')가 다시 자기 자신을 호출할 수 있으므로,
-- eventtap으로 입력소스만 전환하고 ESC 이벤트는 그대로 통과시킨다.
esc_eventtap = hs.eventtap.new({hs.eventtap.event.types.keyDown}, function(event)
    if event:getKeyCode() == hs.keycodes.map.escape then
        local input_english = "com.apple.keylayout.ABC"
        if hs.keycodes.currentSourceID() ~= input_english then
            hs.keycodes.currentSourceID(input_english)
        end
    end
    return false
end):start()
