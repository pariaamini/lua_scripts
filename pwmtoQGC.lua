local FUNCTION_ID = 94
local PWM_VALUE = 1200

local function update()

    -- set pwm 
    SRV_Channels:set_output_pwm(FUNCTION_ID, PWM_VALUE)

    -- get pwm
    local pwm = SRV_Channels:get_output_pwm(FUNCTION_ID)

    local duty = math.max(0, math.min(1,
    (pwm - 1000) / (2000 - 1000)))

    local percentage = duty * 100
    -- send to QGC
    if pwm then
        gcs:send_text(6, "PWM Output: " .. pwm .. " us")
        gcs:send_text(6, "Duty Cycle Output: " .. percentage .. " %")

    else
        gcs:send_text(4, "PWM channel not found")
    end

    return update, 1000
end

return update()
