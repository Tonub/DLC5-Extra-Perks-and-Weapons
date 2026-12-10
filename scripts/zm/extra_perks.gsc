#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_perks;
#include scripts\custom\zm_perk_divetonuke;
#include scripts\custom\zm_perk_electric_cherry;

main()
{
	// Original techniqueSet for PHD and Deadshot: "techniqueSet": "mc_sw4_3d_phong_emissive_fritz_61728967"
	map = getDvar("mapname");
	// Hook perks_register_clientfield (runs at the very start of _zm_perks::init)
    if(map == "zm_prototype" || map == "zm_asylum" || map == "zm_sumpf" || map == "zm_factory" || map == "zm_theater" || map == "zm_pentagon" || map == "zm_cosmodrome" || "zm_temple" || "zm_moon")
    {
        replaceFunc(maps\mp\zombies\_zm_perks::perks_register_clientfield, ::custom_perks_register_clientfield);
    }
}

custom_perks_register_clientfield()
{
    map = getDvar("mapname");
	
	enable_electric_cherry_perk_for_level();
	
    if(map == "zm_asylum" || map == "zm_sumpf" || map == "zm_factory" || map == "zm_theater" || map == "zm_pentagon")
    {
        enable_divetonuke_perk_for_level();
        level.zombiemode_using_divetonuke_perk = true;
        level.zombiemode_using_deadshot_perk = true;
        level.zombiemode_using_marathon_perk = true;
    }
    else if(map == "zm_cosmodrome")
    {
		level.zombiemode_using_divetonuke_perk = false;
        level.zombiemode_using_additionalprimaryweapon_perk = true;
        level.zombiemode_using_deadshot_perk = true;
        level.zombiemode_using_doubletap_perk = true;
    }
	else if(map == "zm_temple" || map == "zm_moon")
	{
		level.zombiemode_using_divetonuke_perk = false;
		level.zombiemode_using_additionalprimaryweapon_perk = true;
	}
    else if(map == "zm_prototype")
    {
        enable_divetonuke_perk_for_level();
        level.zombiemode_using_juggernaut_perk = true;
        level.zombiemode_using_sleightofhand_perk = true;
        level.zombiemode_using_doubletap_perk = true;
        level.zombiemode_using_revive_perk = true;
        level.zombiemode_using_marathon_perk = true;
        level.zombiemode_using_deadshot_perk = true;
        level.zombiemode_using_divetonuke_perk = true;
        level.zombiemode_using_additionalprimaryweapon_perk = true;
    }

    // Alphabetical order matching _zm_perks.csc 1:1
    if(isDefined(level.zombiemode_using_additionalprimaryweapon_perk) && level.zombiemode_using_additionalprimaryweapon_perk)
        registerclientfield("toplayer", "perk_additional_primary_weapon", 1, 2, "int");

    if(isDefined(level.zombiemode_using_deadshot_perk) && level.zombiemode_using_deadshot_perk)
        registerclientfield("toplayer", "perk_dead_shot", 1, 2, "int");

    if(isDefined(level.zombiemode_using_divetonuke_perk) && level.zombiemode_using_divetonuke_perk)
        registerclientfield("toplayer", "perk_dive_to_nuke", 1, 2, "int");

    if(isDefined(level.zombiemode_using_doubletap_perk) && level.zombiemode_using_doubletap_perk)
        registerclientfield("toplayer", "perk_double_tap", 1, 2, "int");

    if(isDefined(level.zombiemode_using_juggernaut_perk) && level.zombiemode_using_juggernaut_perk)
        registerclientfield("toplayer", "perk_juggernaut", 1, 2, "int");

    if(isDefined(level.zombiemode_using_marathon_perk) && level.zombiemode_using_marathon_perk)
        registerclientfield("toplayer", "perk_marathon", 1, 2, "int");

    if(isDefined(level.zombiemode_using_revive_perk) && level.zombiemode_using_revive_perk)
        registerclientfield("toplayer", "perk_quick_revive", 1, 2, "int");

    if(isDefined(level.zombiemode_using_sleightofhand_perk) && level.zombiemode_using_sleightofhand_perk)
        registerclientfield("toplayer", "perk_sleight_of_hand", 1, 2, "int");
		
	if(isDefined(level._custom_perks) && level._custom_perks.size > 0)
    {
        a_keys = getArrayKeys(level._custom_perks);
        for(i = 0; i < a_keys.size; i++)
        {
            if(isDefined(level._custom_perks[a_keys[i]].clientfield_register))
                level [[ level._custom_perks[a_keys[i]].clientfield_register ]]();
        }
    }
}

init()
{
    map = getDvar("mapname");
    precacheModel("zm_collision_perks1");


    // Load native light FX for all custom machines
    level._effect["divetonuke_light"] = loadFX("misc/fx_zombie_cola_dtap_on");
    level._effect["deadshot_light"]   = loadFX("misc/fx_zombie_cola_dtap_on");
    level._effect["marathon_light"]   = loadFX("misc/fx_zombie_cola_dtap_on");
	
	precacheModel("p6_zm_vending_electric_cherry_off");
	precacheModel("p6_zm_vending_electric_cherry_on");
	precacheItem("zombie_perk_bottle_cherry");
	precacheShader("specialty_electric_cherry_zombie");

	level._effect["cherry_light"] = loadFX("misc/fx_zombie_cola_jugg_on");

    switch(map)
    {
		case "zm_prototype":
			precacheModel("zombie_vending_jugg");
			precacheModel("zombie_vending_jugg_on");
			precacheModel("zombie_vending_sleight");
			precacheModel("zombie_vending_sleight_on");
			precacheModel("zombie_vending_doubletap2");
			precacheModel("zombie_vending_doubletap2_on");
			precacheModel("zombie_vending_revive");
			precacheModel("zombie_vending_revive_on");
			precacheModel("p6_zm_al_vending_nuke_off");
            precacheModel("p6_zm_al_vending_nuke_on");
			precacheModel("p6_zm_al_vending_ads_off");
            precacheModel("p6_zm_al_vending_ads_on");
            precacheModel("zombie_vending_marathon");
            precacheModel("zombie_vending_marathon_on");
			
			precacheItem("zombie_perk_bottle_jugg");
			precacheItem("zombie_perk_bottle_sleight");
			precacheItem("zombie_perk_bottle_doubletap");
			precacheItem("zombie_perk_bottle_revive");
            precacheItem("zombie_perk_bottle_nuke");
            precacheItem("zombie_perk_bottle_deadshot");
            precacheItem("zombie_perk_bottle_marathon");
			
			precacheShader("specialty_juggernaut_zombies");
			precacheShader("specialty_fastreload_zombies");
			precacheShader("specialty_doubletap_zombies");
			precacheShader("specialty_quickrevive_zombies");
            precacheShader("specialty_divetonuke_zombies");
            precacheShader("specialty_ads_zombies");
            precacheShader("specialty_marathon_zombies");
			
			level._effect["jugger_light"] = loadFX("misc/fx_zombie_cola_jugg_on");
			level._effect["sleight_light"] = loadFX("misc/fx_zombie_cola_on");
			level._effect["doubletap_light"] = loadFX("misc/fx_zombie_cola_dtap_on");
			level._effect["revive_light"] = loadFX("misc/fx_zombie_cola_revive_on");
			level._effect["revive_light_flicker"] = loadFX("maps/zombie/fx_zmb_cola_revive_flicker");
			level._effect["phd_flopper_exp"] = loadFX("maps/zombie/fx_zmb_phdflopper_exp");
			break;
		case "zm_asylum":
		case "zm_sumpf":
        case "zm_factory":
		case "zm_theater":
        case "zm_pentagon":
			precacheModel("p6_zm_al_vending_nuke_off");
            precacheModel("p6_zm_al_vending_nuke_on");
			precacheModel("p6_zm_al_vending_ads_off");
            precacheModel("p6_zm_al_vending_ads_on");
            precacheModel("zombie_vending_marathon");
            precacheModel("zombie_vending_marathon_on");

            precacheItem("zombie_perk_bottle_nuke");
            precacheItem("zombie_perk_bottle_deadshot");
            precacheItem("zombie_perk_bottle_marathon");

            precacheShader("specialty_divetonuke_zombies");
            precacheShader("specialty_ads_zombies");
            precacheShader("specialty_marathon_zombies");
			
			level._effect["phd_flopper_exp"] = loadFX("maps/zombie/fx_zmb_phdflopper_exp");
            break;

        case "zm_cosmodrome":
			precacheModel("p6_zm_al_vending_ads_off");
            precacheModel("p6_zm_al_vending_ads_on");
            precacheModel("zombie_vending_doubletap2");
            precacheModel("zombie_vending_doubletap2_on");

            precacheItem("zombie_perk_bottle_deadshot");
            precacheItem("zombie_perk_bottle_doubletap");

            precacheShader("specialty_ads_zombies");
            precacheShader("specialty_doubletap_zombies");
            break;
    }

    level.perk_purchase_limit = 11;
    level thread spawn_custom_native_machines();
	//level thread debug_round_state();
}

spawn_custom_native_machines()
{
    flag_wait("initial_blackscreen_passed");
    wait 1;

    // 1. Register PhD, Deadshot, Stamin-Up, and Double Tap in level._custom_perks BEFORE spawning triggers
    scripts\custom\zm_perk_divetonuke::enable_divetonuke_perk_for_level();
    scripts\custom\zm_perk_divetonuke::divetonuke_precache();
	
	//Specialty name: specialty_grenadepulldeath
    level.machine_assets["electric_cherry"] = spawnStruct();
    level.machine_assets["electric_cherry"].weapon = "zombie_perk_bottle_cherry";
    level.machine_assets["electric_cherry"].off_model = "p6_zm_vending_electric_cherry_off";
    level.machine_assets["electric_cherry"].on_model = "p6_zm_vending_electric_cherry_on";
	
    register_extra_native_perks();

    map = getDvar("mapname");
    switch(map)
    {
		case "zm_prototype":
			spawn_truly_native_perk("specialty_armorvest", (1022.85, 920.043, 144.125), (0, -90, 0), "zombie_vending_jugg", "zombie_vending_jugg_on", "vending_jugg", "mus_jugganog_jingle", "mus_jugganog_sting", &"ZOMBIE_PERK_JUGGERNAUT", 2500);
			spawn_truly_native_perk("specialty_fastreload", (167.331, 594.338, 145.125), (0, 0, 0), "zombie_vending_sleight", "zombie_vending_sleight_on", "vending_sleight", "mus_speed_jingle", "mus_speed_sting", &"ZOMBIE_PERK_FASTRELOAD", 3000);
			spawn_truly_native_perk("specialty_quickrevive", (269.663, 161.736, 0.125), (0, -180, 0), "zombie_vending_revive", "zombie_vending_revive_on", "vending_revive", "mus_revive_jingle", "mus_revive_sting", &"ZOMBIE_PERK_QUICKREVIVE", 1500);
			spawn_truly_native_perk("specialty_rof", (167.058, 637.33, 144.125), (0, 180, 0), "zombie_vending_doubletap2", "zombie_vending_doubletap2_on", "vending_doubletap", "mus_doubletap_jingle", "mus_doubletap_sting", &"ZOMBIE_PERK_DOUBLETAP", 2000);
			spawn_truly_native_perk("specialty_flakjacket", (429.358, 994.875, 144.125), (0, 0, 0), "p6_zm_al_vending_nuke_off", "p6_zm_al_vending_nuke_on", "vending_divetonuke", "mus_phd_jingle", "mus_phd_sting", &"ZOMBIE_PERK_DIVETONUKE", 2000);
            spawn_truly_native_perk("specialty_deadshot", (1022.86, 977.18, 1.125), (0, -90, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_longersprint", (-161.615, 604.358, 145.125), (0, 0, 0), "zombie_vending_marathon", "zombie_vending_marathon_on", "vending_marathon", "mus_staminup_jingle", "mus_staminup_sting", &"ZOMBIE_PERK_MARATHON", 2000);
			spawn_truly_native_perk("specialty_grenadepulldeath", (192.334, 369.641, 145.125), (0, -180, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;
		case "zm_asylum":
			spawn_truly_native_perk("specialty_flakjacket", (512.355, 968.356, 226.125), (0, 0, 0), "p6_zm_al_vending_nuke_off", "p6_zm_al_vending_nuke_on", "vending_divetonuke", "mus_phd_jingle", "mus_phd_sting", &"ZOMBIE_PERK_DIVETONUKE", 2000);
            spawn_truly_native_perk("specialty_deadshot", (-606.345, -633.225, 232.639), (0, 90, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_longersprint", (-256.359, -346.516, 226.125), (0, 90, 0), "zombie_vending_marathon", "zombie_vending_marathon_on", "vending_marathon", "mus_staminup_jingle", "mus_staminup_sting", &"ZOMBIE_PERK_MARATHON", 2000);
			spawn_truly_native_perk("specialty_grenadepulldeath", (1314.23, 638.359, 64.125), (0, 0, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;
		case "zm_sumpf":
			spawn_truly_native_perk("specialty_flakjacket", (8886.24, 3245.96, -708.141), (0, 6.3661, 0), "p6_zm_al_vending_nuke_off", "p6_zm_al_vending_nuke_on", "vending_divetonuke", "mus_phd_jingle", "mus_phd_sting", &"ZOMBIE_PERK_DIVETONUKE", 2000);
            spawn_truly_native_perk("specialty_deadshot", (10642.4, 872.641, -528.875), (0, -90, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_longersprint", (11033.7, 3427.4, -660.489), (0, -47.511, 0), "zombie_vending_marathon", "zombie_vending_marathon_on", "vending_marathon", "mus_staminup_jingle", "mus_staminup_sting", &"ZOMBIE_PERK_MARATHON", 2000);
			spawn_truly_native_perk("specialty_grenadepulldeath", (8049.62, -1455.61, -687.705), (0, 135, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;
		case "zm_factory":
			level.zombiemode_using_deadshot_perk = true;
            level.zombiemode_using_marathon_perk = true;

            spawn_truly_native_perk("specialty_flakjacket", (-1139.64, -674.359, 199.125), (0, -90, 0), "p6_zm_al_vending_nuke_off", "p6_zm_al_vending_nuke_on", "vending_divetonuke", "mus_phd_jingle", "mus_phd_sting", &"ZOMBIE_PERK_DIVETONUKE", 2000);
            spawn_truly_native_perk("specialty_deadshot", (1350.6, 367.658, 64.625), (0, 180, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_longersprint", (568.359, -391.849, 64.125), (0, -90, 0), "zombie_vending_marathon", "zombie_vending_marathon_on", "vending_marathon", "mus_staminup_jingle", "mus_staminup_sting", &"ZOMBIE_PERK_MARATHON", 2000);
			spawn_truly_native_perk("specialty_grenadepulldeath", (1232.36, -812.635, 64.125), (0, -90, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;
		
        case "zm_theater":
            level.zombiemode_using_deadshot_perk = true;
            level.zombiemode_using_marathon_perk = true;

            spawn_truly_native_perk("specialty_flakjacket", (-1177.65, 1581.54, 168.125), (0, -89.257, 0), "p6_zm_al_vending_nuke_off", "p6_zm_al_vending_nuke_on", "vending_divetonuke", "mus_phd_jingle", "mus_phd_sting", &"ZOMBIE_PERK_DIVETONUKE", 2000);
            spawn_truly_native_perk("specialty_deadshot", (823.641, 1184.59, -15.875), (0, 89.671526, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_longersprint", (-823.697, -1032.83, 80.125), (0, -87.06, 0), "zombie_vending_marathon", "zombie_vending_marathon_on", "vending_marathon", "mus_staminup_jingle", "mus_staminup_sting", &"ZOMBIE_PERK_MARATHON", 2000);
            spawn_truly_native_perk("specialty_grenadepulldeath", (597.51, 1239.64, -15.875), (0, 180, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;

        case "zm_pentagon":
            level.zombiemode_using_deadshot_perk = true;
            level.zombiemode_using_marathon_perk = true;

            spawn_truly_native_perk("specialty_flakjacket", (-180.315, 5085.36, -712.875), (0, 0, 0), "p6_zm_al_vending_nuke_off", "p6_zm_al_vending_nuke_on", "vending_divetonuke", "mus_phd_jingle", "mus_phd_sting", &"ZOMBIE_PERK_DIVETONUKE", 2000);
            spawn_truly_native_perk("specialty_deadshot", (-1439.15, 3405.6, -712.875), (0, 180, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_longersprint", (-1344.6, 4618.36, -712.875), (0, 0, 0), "zombie_vending_marathon", "zombie_vending_marathon_on", "vending_marathon", "mus_staminup_jingle", "mus_staminup_sting", &"ZOMBIE_PERK_MARATHON", 2000);
            spawn_truly_native_perk("specialty_grenadepulldeath", (-837.582, 1821.64, -543.875), (0, 178.2354, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;

        case "zm_cosmodrome":
            level.zombiemode_using_deadshot_perk = true;
            level.zombiemode_using_doubletap_perk = true;

            spawn_truly_native_perk("specialty_deadshot", (837.359, 1491.27, -172.89), (0, -89.298, 0), "p6_zm_al_vending_ads_off", "p6_zm_al_vending_ads_on", "vending_deadshot", "mus_deadshot_jingle", "mus_deadshot_sting", &"ZOMBIE_PERK_DEADSHOT", 1500);
            spawn_truly_native_perk("specialty_rof", (624.359, -1803.32, -135.679), (0, -89.024, 0), "zombie_vending_doubletap2", "zombie_vending_doubletap2_on", "vending_doubletap", "mus_doubletap_jingle", "mus_doubletap_sting", &"ZOMBIE_PERK_DOUBLETAP", 2000);
			spawn_truly_native_perk("specialty_grenadepulldeath", (-574.642, 1283.23, 29.125), (0, -90, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
            break;
		case "zm_temple":
			spawn_truly_native_perk("specialty_grenadepulldeath", (-879.641, -1079.64, -463.875), (0, -90, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;
		case "zm_moon":
			spawn_truly_native_perk("specialty_grenadepulldeath", (-614.678, 880.321, -213.875), (0, -90, 0), "p6_zm_vending_electric_cherry_off", "p6_zm_vending_electric_cherry_on", "vending_electriccherry", "mus_cherry_jingle", "", &"ZM_PRISON_PERK_CHERRY", 2000);
			break;
    }
	
	wait 1.0;
	
    // 2. Start PhD's native machine think thread
    if(isDefined(level._custom_perks["specialty_flakjacket"]) && isDefined(level._custom_perks["specialty_flakjacket"].perk_machine_thread))
        level thread [[ level._custom_perks["specialty_flakjacket"].perk_machine_thread ]]();
		
	if(isDefined(level._custom_perks["specialty_grenadepulldeath"]) && isDefined(level._custom_perks["specialty_grenadepulldeath"].perk_machine_thread))
		level thread [[ level._custom_perks["specialty_grenadepulldeath"].perk_machine_thread ]]();

    // 3. Bridge power switch to all custom machines
    level thread bridge_native_perk_power();
}

register_extra_native_perks()
{
	if(getDvar("mapname") == "zm_prototype")
    {
        if(!isDefined(level._custom_perks["specialty_armorvest"])  && getDvar("mapname") == "zm_prototype")
        {
            maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_armorvest", "juggernog", 2500, &"ZOMBIE_PERK_JUGGERNAUT", "zombie_perk_bottle_jugg");
            maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_armorvest", ::jugg_dummy_precache);
            maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_armorvest", ::jugg_dummy_cf, ::jugg_set_cf);
            maps\mp\zombies\_zm_perks::register_perk_machine("specialty_armorvest", ::jugg_machine_setup, ::jugg_machine_think);
            maps\mp\zombies\_zm_perks::register_perk_threads("specialty_armorvest", ::jugg_give_perk, ::jugg_take_perk);
        }
        jugg_precache();

        if(!isDefined(level._custom_perks["specialty_fastreload"])  && getDvar("mapname") == "zm_prototype")
        {
            maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_fastreload", "speedcola", 3000, &"ZOMBIE_PERK_FASTRELOAD", "zombie_perk_bottle_sleight");
            maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_fastreload", ::speed_dummy_precache);
            maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_fastreload", ::speed_dummy_cf, ::speed_set_cf);
            maps\mp\zombies\_zm_perks::register_perk_machine("specialty_fastreload", ::speed_machine_setup, ::speed_machine_think);
            maps\mp\zombies\_zm_perks::register_perk_threads("specialty_fastreload", ::speed_give_perk, ::speed_take_perk);
        }
        speed_precache();

        if(!isDefined(level._custom_perks["specialty_quickrevive"])  && getDvar("mapname") == "zm_prototype")
        {
            maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_quickrevive", "revive", 1500, &"ZOMBIE_PERK_QUICKREVIVE", "zombie_perk_bottle_revive");
            maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_quickrevive", ::qr_dummy_precache);
            maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_quickrevive", ::qr_dummy_cf, ::qr_set_cf);
            maps\mp\zombies\_zm_perks::register_perk_machine("specialty_quickrevive", ::qr_machine_setup, ::qr_machine_think);
            maps\mp\zombies\_zm_perks::register_perk_threads("specialty_quickrevive", ::qr_give_perk, ::qr_take_perk);
        }
        qr_precache();
    }
	
    if(!isDefined(level._custom_perks["specialty_deadshot"]))
    {
        maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_deadshot", "deadshot", 1500, &"ZOMBIE_PERK_DEADSHOT", "zombie_perk_bottle_deadshot");
        maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_deadshot", ::deadshot_precache);
        maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_deadshot", ::deadshot_dummy_cf, ::deadshot_set_cf);
        maps\mp\zombies\_zm_perks::register_perk_machine("specialty_deadshot", ::deadshot_machine_setup, ::deadshot_machine_think);
        maps\mp\zombies\_zm_perks::register_perk_threads("specialty_deadshot", ::deadshot_give_perk, ::deadshot_take_perk);
    }
	deadshot_precache();

    if(!isDefined(level._custom_perks["specialty_longersprint"]))
    {
        maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_longersprint", "marathon", 2000, &"ZOMBIE_PERK_MARATHON", "zombie_perk_bottle_marathon");
        maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_longersprint", ::marathon_dummy_precache);
        maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_longersprint", ::marathon_dummy_cf, ::marathon_set_cf);
        maps\mp\zombies\_zm_perks::register_perk_machine("specialty_longersprint", ::marathon_machine_setup, ::marathon_machine_think);
        maps\mp\zombies\_zm_perks::register_perk_threads("specialty_longersprint", ::marathon_give_perk, ::marathon_take_perk);
    }
	marathon_precache();

    if(!isDefined(level._custom_perks["specialty_rof"]) && (getDvar("mapname") == "zm_prototype" || getDvar("mapname") == "zm_cosmodrome"))
    {
        maps\mp\zombies\_zm_perks::register_perk_basic_info("specialty_rof", "doubletap", 2000, &"ZOMBIE_PERK_DOUBLETAP", "zombie_perk_bottle_doubletap");
        maps\mp\zombies\_zm_perks::register_perk_precache_func("specialty_rof", ::dtap_dummy_precache);
        maps\mp\zombies\_zm_perks::register_perk_clientfields("specialty_rof", ::dtap_dummy_cf, ::dtap_set_cf);
        maps\mp\zombies\_zm_perks::register_perk_machine("specialty_rof", ::dtap_machine_setup, ::dtap_machine_think);
        maps\mp\zombies\_zm_perks::register_perk_threads("specialty_rof", ::dtap_give_perk, ::dtap_take_perk);
		
		dtap_precache();
    }
}

jugg_dummy_precache() {}
jugg_dummy_cf() {}
jugg_set_cf(state) { self setClientFieldToPlayer("perk_juggernaut", state); }
jugg_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
jugg_machine_think() {}
jugg_give_perk() { self setPerk("specialty_armorvest"); }
jugg_take_perk(b_pause, str_perk, str_result) { self unsetPerk("specialty_armorvest"); }

speed_dummy_precache() {}
speed_dummy_cf() {}
speed_set_cf(state) { self setClientFieldToPlayer("perk_sleight_of_hand", state); }
speed_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
speed_machine_think() {}
speed_give_perk() { self setPerk("specialty_fastreload"); }
speed_take_perk(b_pause, str_perk, str_result) { self unsetPerk("specialty_fastreload"); }

qr_dummy_precache() {}
qr_dummy_cf() {}
qr_set_cf(state) { self setClientFieldToPlayer("perk_quick_revive", state); }
qr_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
qr_machine_think() {}
qr_give_perk() { self setPerk("specialty_quickrevive"); }
qr_take_perk(b_pause, str_perk, str_result) { self unsetPerk("specialty_quickrevive"); }

deadshot_dummy_precache() {}
deadshot_dummy_cf() {}
deadshot_set_cf(state) { self setClientFieldToPlayer("perk_dead_shot", state); }
deadshot_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
deadshot_machine_think() {}
deadshot_give_perk() { self setPerk("specialty_deadshot"); }
deadshot_take_perk(b_pause, str_perk, str_result) { self unsetPerk("specialty_deadshot"); }

marathon_dummy_precache() {}
marathon_dummy_cf() {}
marathon_set_cf(state) { self setClientFieldToPlayer("perk_marathon", state); }
marathon_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
marathon_machine_think() {}
marathon_give_perk() { self setPerk("specialty_longersprint"); }
marathon_take_perk(b_pause, str_perk, str_result) { self unsetPerk("specialty_longersprint"); }

dtap_dummy_precache() {}
dtap_dummy_cf() {}
dtap_set_cf(state) { self setClientFieldToPlayer("perk_double_tap", state); }
dtap_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
dtap_machine_think() {}
dtap_give_perk() { self setPerk("specialty_rof"); }
dtap_take_perk(b_pause, str_perk, str_result) { self unsetPerk("specialty_rof"); }

cherry_dummy_precache() {}
cherry_dummy_cf() {}
cherry_set_cf(state) {}
cherry_machine_setup(use_trigger, perk_machine, bump_trigger, collision) {}
cherry_machine_think() {}

jugg_precache()
{
    level.machine_assets["jugger"] = spawnStruct();
    level.machine_assets["jugger"].weapon = "zombie_perk_bottle_jugg";
    level.machine_assets["jugger"].off_model = "zombie_vending_jugg";
    level.machine_assets["jugger"].on_model = "zombie_vending_jugg_on";
}

speed_precache()
{
    level.machine_assets["sleight"] = spawnStruct();
    level.machine_assets["sleight"].weapon = "zombie_perk_bottle_sleight";
    level.machine_assets["sleight"].off_model = "zombie_vending_sleight";
    level.machine_assets["sleight"].on_model = "zombie_vending_sleight_on";
}

qr_precache()
{
    level.machine_assets["revive"] = spawnStruct();
    level.machine_assets["revive"].weapon = "zombie_perk_bottle_revive";
    level.machine_assets["revive"].off_model = "zombie_vending_revive";
    level.machine_assets["revive"].on_model = "zombie_vending_revive_on";
}

deadshot_precache()
{
    level.machine_assets["deadshot"] = spawnStruct();
    level.machine_assets["deadshot"].weapon = "zombie_perk_bottle_deadshot";
    level.machine_assets["deadshot"].off_model = "p6_zm_al_vending_ads_off";
    level.machine_assets["deadshot"].on_model = "p6_zm_al_vending_ads_on";
}

marathon_precache()
{
    level.machine_assets["marathon"] = spawnStruct();
    level.machine_assets["marathon"].weapon = "zombie_perk_bottle_marathon";
    level.machine_assets["marathon"].off_model = "zombie_vending_marathon";
    level.machine_assets["marathon"].on_model = "zombie_vending_marathon_on";
}

dtap_precache()
{
    level.machine_assets["doubletap"] = spawnStruct();
    level.machine_assets["doubletap"].weapon = "zombie_perk_bottle_doubletap";
    level.machine_assets["doubletap"].off_model = "zombie_vending_doubletap2";
    level.machine_assets["doubletap"].on_model = "zombie_vending_doubletap2_on";
}

set_phd_model(use_trigger, perk_machine, bump_trigger, collision)
{
    perk_machine setModel("p6_zm_al_vending_nuke_off");
    perk_machine.off_model = "p6_zm_al_vending_nuke_off";
    perk_machine.on_model = "p6_zm_al_vending_nuke_on";
}

set_deadshot_model(use_trigger, perk_machine, bump_trigger, collision)
{
    perk_machine setModel("p6_zm_al_vending_ads_off");
    perk_machine.off_model = "p6_zm_al_vending_ads_off";
    perk_machine.on_model = "p6_zm_al_vending_ads_on";
}

add_native_perk_struct(specialty, origin, angles)
{
    loc = getDvar("ui_zm_mapstartlocation");
    if(!isDefined(loc) || loc == "")
    {
        // Fallback based on mapname if ui_zm_mapstartlocation isn't set yet
        map = getDvar("mapname");
        if(map == "zm_theater")
            loc = "theater";
        else if(map == "zm_pentagon")
            loc = "pentagon";
        else if(map == "zm_cosmodrome")
            loc = "cosmodrome";
    }

    struct = spawnStruct();
    struct.targetname = "zm_perk_vending";
    struct.script_noteworthy = specialty;
    struct.script_string = "zclassic_perks_" + loc; // REQUIRED by perk_machine_spawn_init!
    struct.origin = origin;
    struct.angles = angles;

    if(!isDefined(level.struct))
        level.struct = [];

    if(!isDefined(level.struct_class_names))
        level.struct_class_names = [];
    if(!isDefined(level.struct_class_names["targetname"]))
        level.struct_class_names["targetname"] = [];
    if(!isDefined(level.struct_class_names["targetname"]["zm_perk_vending"]))
        level.struct_class_names["targetname"]["zm_perk_vending"] = [];

    arr = level.struct_class_names["targetname"]["zm_perk_vending"];
    arr[arr.size] = struct;
    level.struct_class_names["targetname"]["zm_perk_vending"] = arr;
}

spawn_truly_native_perk(specialty, origin, angles, off_model, on_model, targetname_str, jingle_snd, sting_snd, hint_str, cost)
{
    perk_machine = spawn("script_model", origin);
    perk_machine.angles = angles;
    perk_machine setModel(off_model);
    perk_machine.targetname = targetname_str;
    perk_machine.script_noteworthy = specialty;
    perk_machine.off_model = off_model;
    perk_machine.on_model = on_model;

    collision = spawn("script_model", origin);
    collision.angles = angles;
    collision setModel("zm_collision_perks1");
    collision disconnectPaths();
	
	bump_trigger = spawn("trigger_radius", origin + (0, 0, 30), 0, 35, 68);
    bump_trigger.script_activated = 1;
    bump_trigger.script_sound = "zmb_perks_bump_bottle";
    bump_trigger.targetname = "audio_bump_trigger";
    bump_trigger thread custom_perk_bump_sound_think();

    use_trigger = spawn("trigger_radius_use", origin + (0, 0, 30), 0, 40, 70);
    use_trigger.targetname = "zombie_vending";
    use_trigger.target = targetname_str;
    use_trigger.machine = perk_machine;
    use_trigger.script_noteworthy = specialty;
    use_trigger.script_sound = jingle_snd;
    use_trigger.script_label = sting_snd;
    use_trigger.script_hint = hint_str;
    use_trigger.perk_cost = cost;
    use_trigger triggerIgnoreTeam();
    use_trigger useTriggerRequireLookAt();
    use_trigger setCursorHint("HINT_NOICON");
    use_trigger setHintString(&"ZOMBIE_NEED_POWER");

    if(specialty == "specialty_flakjacket" || specialty == "specialty_grenadepulldeath")
	{
		use_trigger thread maps\mp\zombies\_zm_perks::vending_trigger_think();
	}
    else
    {
        // Deadshot, Stamin-Up, and Double Tap use Treyarch's native bottle + give_perk functions directly
        use_trigger thread custom_native_vending_think(specialty, cost, hint_str, sting_snd);
    }

    use_trigger thread maps\mp\zombies\_zm_perks::electric_perks_dialog();
}

custom_native_vending_think(specialty, cost, hint_str, sting_snd)
{
    self endon("death");

    // Wait until bridge_native_perk_power() unlocks this trigger
    self waittill("power_on");
    self setHintString(hint_str, cost);

    // Hide trigger prompt per-player while they own the perk (Treyarch's native behavior)
    self thread update_trigger_visibility_per_player(specialty);

    for(;;)
    {
        self waittill("trigger", player);

        if(!isPlayer(player) || !isAlive(player))
            continue;

        if(player hasPerk(specialty))
            continue;

        if(player.score < cost)
        {
            player playSound("zmb_no_cha_ching");
            continue;
        }

        // Check perk limit
        perk_limit = 4;
        if(isDefined(level.perk_purchase_limit))
            perk_limit = level.perk_purchase_limit;

        if(isDefined(player.perks_active) && player.perks_active.size >= perk_limit)
            continue;

        // Deduct points & play bottle dispense + machine sting
        player maps\mp\zombies\_zm_score::minus_to_player_score(cost);
        self playSound("evt_bottle_dispense");
        self playSound(sting_snd);

        // Play Treyarch's native perk bottle drinking animation
        gun = player maps\mp\zombies\_zm_perks::perk_give_bottle_begin(specialty);
        player waittill_any("fake_death", "death", "player_downed", "weapon_change_complete");
        player maps\mp\zombies\_zm_perks::perk_give_bottle_end(gun, specialty);
		
        if(isAlive(player))
        {
			player maps\mp\zombies\_zm_audio::playerexert("burp");
			player SetBlur(4, 0.1);
			wait 0.1;
			player SetBlur(0, 0.1);
			
            player maps\mp\zombies\_zm_perks::give_perk(specialty, false);

            if(specialty == "specialty_deadshot")
                player setClientFieldToPlayer("perk_dead_shot", 1);
            else if(specialty == "specialty_longersprint")
                player setClientFieldToPlayer("perk_marathon", 1);
            else if(specialty == "specialty_rof")
                player setClientFieldToPlayer("perk_double_tap", 1);
			else if(specialty == "specialty_armorvest")
                player setClientFieldToPlayer("perk_juggernaut", 1);
            else if(specialty == "specialty_fastreload")
                player setClientFieldToPlayer("perk_sleight_of_hand", 1);
            else if(specialty == "specialty_quickrevive")
                player setClientFieldToPlayer("perk_quick_revive", 1);

            self setInvisibleToPlayer(player, true);
        }
    }
}

update_trigger_visibility_per_player(specialty)
{
    self endon("death");

    for(;;)
    {
        players = get_players();
        for(i = 0; i < players.size; i++)
        {
            if(players[i] hasPerk(specialty) || (isDefined(players[i].is_drinking) && players[i].is_drinking > 0))
                self setInvisibleToPlayer(players[i], true);
            else
                self setInvisibleToPlayer(players[i], false);
        }
        wait 0.25;
    }
}

custom_perk_bump_sound_think()
{
    self endon("death");

    self.bump_inside = [];

    for(;;)
    {
        self waittill("trigger", player);

        if(!isPlayer(player) || !isAlive(player))
            continue;

        num = player getEntityNumber();

        // Already inside and already played the sound: stay silent until they leave
        if(isDefined(self.bump_inside[num]) && self.bump_inside[num])
            continue;

        self.bump_inside[num] = true;
        self playSound("zmb_perks_bump_bottle");
        self thread bump_wait_for_exit(player, num);
    }
}

bump_wait_for_exit(player, num)
{
    self endon("death");

    while(isDefined(player) && isAlive(player) && player isTouching(self))
        wait 0.3;

    self.bump_inside[num] = false;
}

bridge_native_perk_power()
{
    map = getDvar("mapname");

    // On Shi No Numa and Nacht der Untoten (or if power is already on), skip waiting for a power switch
    if(map != "zm_sumpf" && map != "zm_prototype" && !flag("power_on"))
    {
        level waittill("juggernog_on");
        wait 0.1;
    }else if (map == "zm_prototype")
	{
		level notify("juggernog_on");
		level notify("sleight_on");
		level notify("revive_on");
	}
	
	
	
    level notify("divetonuke_on");
    level notify("deadshot_on");
    level notify("marathon_on");
    level notify("doubletap_on");
	level notify("electric_cherry_on");

    custom_targets = [];
    custom_targets[0] = "vending_divetonuke";
    custom_targets[1] = "vending_deadshot";
    custom_targets[2] = "vending_marathon";
    custom_targets[3] = "vending_doubletap";
	custom_targets[4] = "vending_electriccherry";
	custom_targets[5] = "vending_jugg";
    custom_targets[6] = "vending_sleight";
    custom_targets[7] = "vending_revive";

    for(t = 0; t < custom_targets.size; t++)
    {
        tname = custom_targets[t];
        machines = getEntArray(tname, "targetname");
        triggers = getEntArray(tname, "target");

        for(i = 0; i < machines.size; i++)
        {
            if(isDefined(machines[i].on_model))
                machines[i] setModel(machines[i].on_model);

            machines[i] vibrate((0, -100, 0), 0.3, 0.4, 3);
            machines[i] playSound("zmb_perks_power_on");
			
			if(tname == "vending_jugg")
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("jugger_light");
            else if(tname == "vending_sleight")
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("sleight_light");
            else if(tname == "vending_revive")
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("revive_light");
            else if(tname == "vending_divetonuke")
            {
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("divetonuke_light");
                machines[i] thread spawn_front_machine_glow("divetonuke_light");
            }
            else if(tname == "vending_deadshot")
            {
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("deadshot_light");
                machines[i] thread spawn_front_machine_glow("deadshot_light");
            }
            else if(tname == "vending_marathon")
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("marathon_light");
            else if(tname == "vending_electriccherry")
			{
				machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("cherry_light");
				machines[i] thread spawn_front_machine_glow("cherry_light");
			}
			
			else if(tname == "vending_doubletap")
                machines[i] thread maps\mp\zombies\_zm_perks::perk_fx("doubletap_light");

            machines[i] thread maps\mp\zombies\_zm_perks::play_loop_on_machine();
        }

        for(j = 0; j < triggers.size; j++)
        {
            triggers[j].power_on = true;
            triggers[j] notify("power_on");
            triggers[j] thread maps\mp\zombies\_zm_perks::set_power_on(1);
        }
    }
}


spawn_front_machine_glow(fx_name)
{
    if(!isDefined(fx_name) || !isDefined(level._effect[fx_name]))
        return;

    forward = anglesToForward(self.angles);
    up      = anglesToUp(self.angles);

    // 1. Upper light right in front of the sunburst & PhD/Deadshot logo
    top_pos = self.origin + (forward * 22) + (up * 72);
    top_ent = spawn("script_model", top_pos);
    top_ent.angles = self.angles;
    top_ent setModel("tag_origin");
    playFXOnTag(level._effect[fx_name], top_ent, "tag_origin");

    // 2. Middle light in front of the selection panel & trim
    mid_pos = self.origin + (forward * 18) + (up * 42);
    mid_ent = spawn("script_model", mid_pos);
    mid_ent.angles = self.angles;
    mid_ent setModel("tag_origin");
    playFXOnTag(level._effect[fx_name], mid_ent, "tag_origin");

    self.light_fx_top = top_ent;
    self.light_fx_mid = mid_ent;
}