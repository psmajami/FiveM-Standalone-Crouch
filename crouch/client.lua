
local crouched = false

RegisterCommand('crouch', function()  -- change command name if you want to
    local ped = PlayerPedId()

    if not DoesEntityExist(ped) or IsEntityDead(ped) then return end
    if IsPedInAnyVehicle(ped, false) then return end

    if crouched then
        crouched = false

        ResetPedMovementClipset(ped, 0.25)
        ResetPedStrafeClipset(ped)
        ResetPedWeaponMovementClipset(ped)
    else
        RequestAnimSet('move_ped_crouched')

        while not HasAnimSetLoaded('move_ped_crouched') do
            Wait(10)
        end

        SetPedMovementClipset(ped, 'move_ped_crouched', 0.25)
        crouched = true
    end
end, false)

RegisterKeyMapping('crouch', 'Crouch / Stand', 'keyboard', 'C')   -- change key if you want to

CreateThread(function()
    while true do
        Wait(0)

        -- This should disable back camera when pressing 'c' key, it should work. If not then change the key in RegisterKeyMapping.
        DisableControlAction(0, 26, true)
        DisableControlAction(0, 79, true)
    end
end)
