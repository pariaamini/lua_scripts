local FUNCTION_ID = 94

local test_values = {
    1000,
    800,
    500,
    250,
    125,
    0
}

local index = 1

local function update()

    local requested = test_values[index]

    SRV_Channels:set_output_pwm(FUNCTION_ID, requested)

    local actual = SRV_Channels:get_output_pwm(FUNCTION_ID)

    gcs:send_text(6, string.format(
        "Requested: %d | Read: %s",
        requested, tostring(actual)
    ))

    index = index + 1

    if index > #test_values then
        return
    end

    return update, 5000
end

return update()
