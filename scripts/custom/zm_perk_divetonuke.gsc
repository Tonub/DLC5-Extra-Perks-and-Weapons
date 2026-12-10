#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_net;
#include maps\mp\zombies\_zm_perks;
#include maps\mp\_visionset_mgr;

enable_divetonuke_perk_for_level()
{
    maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_flakjacket", "divetonuke", 2000, &"ZOMBIE_PERK_DIVETONUKE", "zombie_perk_bottle_nuke");
    maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_flakjacket", ::divetonuke_precache);
    maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_flakjacket", ::divetonuke_register_clientfield, ::divetonuke_set_clientfield);
    maps\mp\zombies\_zm_perks::register_perk_machine("specialty_flakjacket", ::divetonuke_perk_machine_setup, ::divetonuke_perk_machine_think);
    maps\mp\zombies\_zm_perks::register_perk_threads("specialty_flakjacket", ::divetonuke_give_perk, ::divetonuke_take_perk);
}

divetonuke_precache()
{
    if(isDefined(level.divetonuke_precache_override_func))
    {
        [[ level.divetonuke_precache_override_func ]]();
        return;
    }

    precacheItem("zombie_perk_bottle_nuke");
    precacheShader("specialty_divetonuke_zombies");
	precacheModel("p6_zm_al_vending_nuke_off");
    precacheModel("p6_zm_al_vending_nuke_on");
    precacheString(&"ZOMBIE_PERK_DIVETONUKE");
    level._effect["divetonuke_light"] = loadFX("misc/fx_zombie_cola_dtap_on");
    level.machine_assets["divetonuke"] = spawnStruct();
    level.machine_assets["divetonuke"].weapon = "zombie_perk_bottle_nuke";
    level.machine_assets["divetonuke"].off_model = "p6_zm_al_vending_nuke_off";
    level.machine_assets["divetonuke"].on_model = "p6_zm_al_vending_nuke_on";
}

divetonuke_register_clientfield()
{
    
}

divetonuke_set_clientfield(state)
{
    self setClientFieldToPlayer("perk_dive_to_nuke", state);
}

divetonuke_perk_machine_setup(use_trigger, perk_machine, bump_trigger, collision)
{
    use_trigger.script_sound = "mus_phd_jingle";
    use_trigger.script_string = "divetonuke_perk";
    use_trigger.script_label = "mus_phd_sting";
    use_trigger.target = "vending_divetonuke";
    perk_machine.script_string = "divetonuke_perk";
    perk_machine.targetname = "vending_divetonuke";
    if(isDefined(bump_trigger))
    {
        bump_trigger.script_string = "divetonuke_perk";
    }
}

divetonuke_perk_machine_think()
{
    init_divetonuke();

    while(true)
    {
        machine = getEntArray("vending_divetonuke", "targetname");
        machine_triggers = getEntArray("vending_divetonuke", "target");

        for(i = 0; i < machine.size; i++)
        {
            machine[i] setModel(level.machine_assets["divetonuke"].off_model);
        }

        level thread do_initial_power_off_callback(machine, "divetonuke");
        array_thread(machine_triggers, ::set_power_on, 0);

        level waittill("divetonuke_on");

        for(i = 0; i < machine.size; i++)
        {
            machine[i] setModel(level.machine_assets["divetonuke"].on_model);
            machine[i] vibrate((0, -100, 0), 0.3, 0.4, 3);
            machine[i] playSound("zmb_perks_power_on");
            machine[i] thread perk_fx("divetonuke_light");
            machine[i] thread play_loop_on_machine();
        }

        level notify("specialty_flakjacket_power_on");
        array_thread(machine_triggers, ::set_power_on, 1);

        if(isDefined(level.machine_assets["divetonuke"].power_on_callback))
        {
            array_thread(machine, level.machine_assets["divetonuke"].power_on_callback);
        }

        level waittill("divetonuke_off");

        if(isDefined(level.machine_assets["divetonuke"].power_off_callback))
        {
            array_thread(machine, level.machine_assets["divetonuke"].power_off_callback);
        }

        array_thread(machine, ::turn_perk_off);
    }
}

init_divetonuke()
{
    level.zombiemode_divetonuke_perk_cost = 2000;
    level._effect["divetonuke_groundhit"] = loadFX("maps/zombie/fx_zmb_phdflopper_exp");
    set_zombie_var("zombie_perk_divetonuke_radius", 300);
    set_zombie_var("zombie_perk_divetonuke_min_damage", 1000);
    set_zombie_var("zombie_perk_divetonuke_max_damage", 5000);
}

divetonuke_give_perk()
{
    self setPerk("specialty_flakjacket");
	self setClientFieldToPlayer("perk_dive_to_nuke", 1);
    self.divetonuke_has_custom_logic = true;
    self thread divetonuke_watch_dive();
}

divetonuke_take_perk(b_pause, str_perk, str_result)
{
    self unsetPerk("specialty_flakjacket");
	self setClientFieldToPlayer("perk_dive_to_nuke", 0);
    self notify("stop_divetonuke");
}

divetonuke_watch_dive()
{
    self endon("disconnect");
    self endon("stop_divetonuke");

    for(;;)
    {
        if(!self isOnGround() && self getStance() == "prone")
        {
            start_z = self.origin[2];
            while(!self isOnGround())
            {
                wait 0.05;
            }
            fall_dist = start_z - self.origin[2];
            if(fall_dist >= 45)
            {
                self thread divetonuke_explode(self.origin);
            }
        }
        wait 0.05;
    }
}

divetonuke_explode(origin)
{
    players = get_players();
    for(i = 0; i < players.size; i++)
    {
        if(distance(origin, players[i].origin) <= 128)
        {
            players[i] shellShock("explosion", 0.5);
        }
    }

    playFX(level._effect["divetonuke_groundhit"], origin);
    self playSound("zmb_phdflopper_explo");

    radius = level.zombie_vars["zombie_perk_divetonuke_radius"];
    min_dmg = level.zombie_vars["zombie_perk_divetonuke_min_damage"];
    max_dmg = level.zombie_vars["zombie_perk_divetonuke_max_damage"];

    radiusDamage(origin, radius, max_dmg, min_dmg, self, "MOD_GRENADE_SPLASH");
}