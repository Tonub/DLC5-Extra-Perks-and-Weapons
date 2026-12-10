#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_weapons;

init()
{
    // Wait one server frame so the map's native .gsc finishes registering its own weapons first
    level thread add_custom_weapons_to_box();
}

add_custom_weapons_to_box()
{
	flag_wait( "initial_players_connected" );
    // List every weapon you have compiled into your .ff here.
    // The helper automatically skips any weapon the current map already has!
    
    // Assault Rifles
    safe_add_box_weapon( "ak47_zm",      "ak47_upgraded_zm" );
    safe_add_box_weapon( "an94_zm",      "an94_upgraded_zm" );
    safe_add_box_weapon( "hk416_zm",     "hk416_upgraded_zm" );
    safe_add_box_weapon( "m16_zm",       "m16_gl_upgraded_zm" );
    safe_add_box_weapon( "mp44_zm",      "mp44_upgraded_zm" );
    safe_add_box_weapon( "saritch_zm",   "saritch_upgraded_zm" );
    safe_add_box_weapon( "scar_zm",      "scar_upgraded_zm" );
    safe_add_box_weapon( "tar21_zm",     "tar21_upgraded_zm" );
    safe_add_box_weapon( "type95_zm",    "type95_upgraded_zm" );
    safe_add_box_weapon( "xm8_zm",       "xm8_upgraded_zm" );

    // SMGs
    //safe_add_box_weapon( "ak74u_extclip_zm", "ak74u_extclip_upgraded_zm" );
    safe_add_box_weapon( "evoskorpion_zm",   "evoskorpion_upgraded_zm" );
    safe_add_box_weapon( "mp5k_zm",          "mp5k_upgraded_zm" );
    //safe_add_box_weapon( "mp40_stalker_zm",  "mp40_stalker_upgraded_zm" );
    safe_add_box_weapon( "pdw57_zm",         "pdw57_upgraded_zm" );
    safe_add_box_weapon( "qcw05_zm",         "qcw05_upgraded_zm" );
    safe_add_box_weapon( "thompson_zm",      "thompson_upgraded_zm" );
    safe_add_box_weapon( "uzi_zm",           "uzi_upgraded_zm" );

    // LMGs
    safe_add_box_weapon( "hamr_zm", "hamr_upgraded_zm" );
    safe_add_box_weapon( "lsat_zm", "lsat_upgraded_zm" );
    safe_add_box_weapon( "mg08_zm", "mg08_upgraded_zm" );
    safe_add_box_weapon( "rpd_zm",  "rpd_upgraded_zm" );

    // Shotguns
    safe_add_box_weapon( "ksg_zm",        "ksg_upgraded_zm" );
    safe_add_box_weapon( "rottweil72_zm", "rottweil72_upgraded_zm" );
    safe_add_box_weapon( "saiga12_zm",    "saiga12_upgraded_zm" );
    safe_add_box_weapon( "srm1216_zm",    "srm1216_upgraded_zm" );

    // Snipers
    safe_add_box_weapon( "ballista_zm",  "ballista_upgraded_zm" );
    safe_add_box_weapon( "barretm82_zm", "barretm82_upgraded_zm" );
    safe_add_box_weapon( "dsr50_zm",     "dsr50_upgraded_zm" );
    safe_add_box_weapon( "svu_zm",       "svu_upgraded_zm" );

    // Pistols & Launchers
    //safe_add_box_weapon( "beretta93r_extclip_zm", "beretta93r_extclip_upgraded_zm" );
    safe_add_box_weapon( "c96_zm",                  "c96_upgraded_zm" );
    safe_add_box_weapon( "judge_zm",                "judge_upgraded_zm" );
    safe_add_box_weapon( "kard_zm",                 "kard_upgraded_zm" );
    safe_add_box_weapon( "python_zm",               "python_upgraded_zm" );
    safe_add_box_weapon( "rnma_zm",                 "rnma_upgraded_zm" );
    safe_add_box_weapon( "m32_zm",                  "m32_upgraded_zm" );
    safe_add_box_weapon( "usrpg_zm",                "usrpg_upgraded_zm" );
}

safe_add_box_weapon( base_weapon, upgraded_weapon )
{
    // 1. If the map already loaded this weapon natively, do nothing
    if ( isDefined( level.zombie_weapons ) && isDefined( level.zombie_weapons[ base_weapon ] ) )
        return;

    // 2. Safety check: only add weapons whose assets exist in memory
    //if ( !weaponExists( base_weapon ) || !weaponExists( upgraded_weapon ) )
        //return;

    // 3. Register into Mystery Box & Pack-a-Punch tables
	include_zombie_weapon( base_weapon, true );
    add_zombie_weapon( base_weapon, upgraded_weapon, &"ZOMBIE_WEAPON_RANDOM_950", 950, "", "", undefined );
    level.zombie_include_weapons[ base_weapon ] = true;
}