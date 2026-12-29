-- -- Start listening for key presses
-- eventtap:start()
hs.hotkey.bind({}, "f9", function()
  
  hs.notify.new({title="Hammerspoon", informativeText="Hello World"}):send()
end)

function hello()
  layouts = hs.keycodes.layouts()
  hs.keycodes.setLayout(layouts[2])
end

function bye()
  layouts = hs.keycodes.layouts()
  hs.timer.doAfter(1, function()hs.keycodes.setLayout(layouts[1])end)
end

function again_again()
end

hs.hotkey.new({}, "f20", hello, bye, nil):enable()



-- function blub(event)
--   if event:getFlags()[''] then
--     hs.notify.new({title="BLOBLO", informativeText="BLU BLU"}):send()
--   end
--   hs.notify.new({title="BLOBLO", informativeText="BORING"}):send()
-- end

-- hs.eventtap.new({hs.eventtap.event.types.flahsChanged}, blub)


hs.alert.show("Language toggle script loaded!")
