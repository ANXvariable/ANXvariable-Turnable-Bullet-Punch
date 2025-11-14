-- Turnable Bullet Punch
-- ANXvariable

mods["LuaENVY-ENVY"].auto()
mods["ReturnsAPI-ReturnsAPI"].auto{
    namespace = "anxTBP",
    mp = true
}

-- ========== Main ==========

local initialize = function()
    hotload = true

    Callback.add(ActorState.find("loaderZ2Start", "ror").on_step, function(actor, data)
        --Util.print(actor.local_aim_dir)
        if actor.local_aim_dir ~= 0 then
            actor.image_xscale = actor.local_aim_dir
            actor.image_xscale2 = actor.local_aim_dir
        end
    end)

end
Initialize.add(initialize)

-- ** Uncomment the two lines below to re-call initialize() on hotload **
if hotload then initialize() end
