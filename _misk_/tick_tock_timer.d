// Hlavní časovač světa (spouští se přes trigger TICK_TOCK ve Startup.d každých 125 ms)
// Globální proměnné ARMOR_REGEN_HP a ARMOR_REGEN_MANA jsou definované ve Story_Globals.d
func void tick_tock_timer()
{
	TIMER125MS += 1;
	if(TIMER125MS == 8) // 8x 125 ms = 1 sekunda
	{
		TIMER125MS = 0;
		TIMER1S += 1;
	};
	if(TIMER1S == 1)
	{
		// Časovač opilosti hráče (trvá 120 sekund)
		if(FLAGPLAYERDRUNKEN)
		{
			TIMER30SDRUNKEN += 1;
			if(TIMER30SDRUNKEN == 120)
			{
				Mdl_RemoveOverlayMds(hero,"HUMANS_G1DRUNKEN.MDS");
				FLAGPLAYERDRUNKEN = FALSE;
				TIMER30SDRUNKEN = 0;
			};
		};

		// --- REGENERACE ŽIVOTŮ (HP) ---
		// 1. TOP zbroje (mění ATR_REGENERATEHP pod 60 -> dvojitý bonus po ráně: engine + timer)
		if((hero.attribute[ATR_REGENERATEHP] > 0) && (hero.attribute[ATR_REGENERATEHP] < 60))
		{
			hero.aivar[AIV_TAPOSITION] += 1;
			if(hero.aivar[AIV_TAPOSITION] >= hero.attribute[ATR_REGENERATEHP])
			{
				hero.aivar[AIV_TAPOSITION] = 0;
				if((hero.attribute[ATR_HITPOINTS] > 0) && (hero.attribute[ATR_HITPOINTS] < hero.attribute[ATR_HITPOINTS_MAX]))
				{
					Npc_ChangeAttribute(hero,ATR_HITPOINTS,1);
				};
			};
		}
		// 2. Běžné zbroje (nastavují globální proměnnou ARMOR_REGEN_HP ze Story_Globals.d -> čistá regenerace bez zdvojování)
		else if(ARMOR_REGEN_HP > 0)
		{
			hero.aivar[AIV_TAPOSITION] += 1;
			if(hero.aivar[AIV_TAPOSITION] >= ARMOR_REGEN_HP)
			{
				hero.aivar[AIV_TAPOSITION] = 0;
				if((hero.attribute[ATR_HITPOINTS] > 0) && (hero.attribute[ATR_HITPOINTS] < hero.attribute[ATR_HITPOINTS_MAX]))
				{
					Npc_ChangeAttribute(hero,ATR_HITPOINTS,1);
				};
			};
		};

		// --- REGENERACE MANY ---
		// 1. TOP zbroje (mění ATR_REGENERATEMANA pod 60 -> dvojitý bonus po ráně: engine + timer)
		if((hero.attribute[ATR_REGENERATEMANA] > 0) && (hero.attribute[ATR_REGENERATEMANA] < 60))
		{
			hero.aivar[AIV_SelectSpell] += 1;
			if(hero.aivar[AIV_SelectSpell] >= hero.attribute[ATR_REGENERATEMANA])
			{
				hero.aivar[AIV_SelectSpell] = 0;
				if(hero.attribute[ATR_MANA] < hero.attribute[ATR_MANA_MAX])
				{
					Npc_ChangeAttribute(hero,ATR_MANA,1);
				};
			};
		}
		// 2. Běžné zbroje (nastavují globální proměnnou ARMOR_REGEN_MANA ze Story_Globals.d -> čistá regenerace bez zdvojování)
		else if(ARMOR_REGEN_MANA > 0)
		{
			hero.aivar[AIV_SelectSpell] += 1;
			if(hero.aivar[AIV_SelectSpell] >= ARMOR_REGEN_MANA)
			{
				hero.aivar[AIV_SelectSpell] = 0;
				if(hero.attribute[ATR_MANA] < hero.attribute[ATR_MANA_MAX])
				{
					Npc_ChangeAttribute(hero,ATR_MANA,1);
				};
			};
		};
	};
	TIMER1S = 0;
};

