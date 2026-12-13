
instance IT_SCROLLSMAKER_S1(C_Item)
{
};

instance MultiPaket(C_Item)
{
	name = "MultiPaket";
	mainflag = ITEM_KAT_NONE;
	flags = ITEM_MISSION;
	value = 1;
	visual = "ItMi_Packet.3ds";
	scemeName = "MAPSEALED";
	on_state[0] = Use_MultiPaket;
	material = MAT_LEATHER;
	description = name;
	text[2] = "Obsahuje všechny pakety";
	text[3] = "";
	text[4] = "Test.";
	text[5] = NAME_Value;
	count[5] = value;
};

func void Use_MultiPaket()
{
	CreateInvItems(self, HelmPaket, 1);
	CreateInvItems(self, ArmPaket, 1);
	CreateInvItems(self, ShieldPaket, 1);
	CreateInvItems(self, ItMi_Gold, 20000);


	PrintScreen("Balíky přidány do inventáře.", -1, -1, FONT_ScreenSmall, 2);
	Snd_Play("Geldbeutel");
};

instance HelmPaket(C_Item)
{
	name = "HelmPaket";
	mainflag = ITEM_KAT_NONE;
	flags = ITEM_MISSION;
	value = 1;
	visual = "ItMi_Packet.3ds";
	scemeName = "MAPSEALED";
	on_state[0] = Use_HelmPaket;
	material = MAT_LEATHER;
	description = name;
	text[2] = "Obsahuje všechny helmy";
	text[3] = "";
	text[4] = "Test.";
	text[5] = NAME_Value;
	count[5] = value;
};

func void Use_HelmPaket()
{
	CreateInvItems(self, ITHL_HELM1, 1);
	CreateInvItems(self, ITHL_HELM2, 1);
	CreateInvItems(self, ITHL_HELM3, 1);
	CreateInvItems(self, ITHL_HELM4, 1);
	CreateInvItems(self, ITHL_HELM5, 1);
	CreateInvItems(self, ITHL_HELM6, 1);
	CreateInvItems(self, ITHL_HELM7, 1);
	CreateInvItems(self, ITHL_HELM8, 1);
	CreateInvItems(self, ITHL_HELM9, 1);
	CreateInvItems(self, ITHL_HELM10, 1);
	CreateInvItems(self, ITHL_HELM11, 1);
	CreateInvItems(self, ITHL_HELM12, 1);
	CreateInvItems(self, ITHL_HELM13, 1);
	CreateInvItems(self, ITHL_HELM14, 1);
	CreateInvItems(self, ITHL_HELM15, 1);
	CreateInvItems(self, ITHL_HELM16, 1);
	CreateInvItems(self, ITHL_HELM17, 1);
	CreateInvItems(self, ITHL_HELM18, 1);
	CreateInvItems(self, ITHL_HELM19, 1);
	CreateInvItems(self, ITHL_HELM20, 1);
	CreateInvItems(self, ITHL_HELM21, 1);
	CreateInvItems(self, ITHL_HELMX21, 1);
	CreateInvItems(self, ITHL_HELMX22, 1);
	CreateInvItems(self, ITHL_HELMX23, 1);

	// Toulce a vaky (WEAR_HEAD)
	CreateInvItems(self, ITHL_T0, 1);
	CreateInvItems(self, ITHL_T1, 1);
	CreateInvItems(self, ITHL_T2, 1);
	CreateInvItems(self, ITHL_T3, 1);
	CreateInvItems(self, ITHL_T4, 1);
	CreateInvItems(self, ITHL_T5, 1);
	CreateInvItems(self, ITHL_B, 1);
	CreateInvItems(self, ITHL_B1, 1);

	PrintScreen("Helmy přidány do inventáře.", -1, -1, FONT_ScreenSmall, 2);
	Snd_Play("Geldbeutel");
};


instance ShieldPaket(C_Item)
{
	name = "ShieldPaket";
	mainflag = ITEM_KAT_NONE;
	flags = ITEM_MISSION;
	value = 1;
	visual = "ItMi_Packet.3ds";
	scemeName = "MAPSEALED";
	on_state[0] = Use_ShieldPaket;
	material = MAT_LEATHER;
	description = name;
	text[2] = "Obsahuje všechny štíty";
	text[3] = "";
	text[4] = "Test.";
	text[5] = NAME_Value;
	count[5] = value;
};

func void Use_ShieldPaket()
{
    CreateInvItems(self, ITWR_TRAKTAT1, 1);
	CreateInvItems(self, ITWR_TRAKTAT2, 1);
	CreateInvItems(self, ITWR_TRAKTAT3, 1);
	CreateInvItems(self, IT_2X2, 1);
    CreateInvItems(self, ItWr_EinhandBuch, 1);
    CreateInvItems(self, ItWr_ZweihandBuch, 1);
	CreateInvItems(self, ITSH_SHIELD, 1);
	CreateInvItems(self, ITSH_SHIELD_SWAMP, 1);
	CreateInvItems(self, ITSH_DRAGON_DS, 1);
	CreateInvItems(self, ITSH_TWR, 1);
	CreateInvItems(self, ITSH_PALADIN_A, 1);
	CreateInvItems(self, ITSH_SHIELD_A_REINFORCED, 1);
	CreateInvItems(self, ITSH_SHIELD_WOLF, 1);
	CreateInvItems(self, ITSH_SHIELD_A_RUNE, 1);
	CreateInvItems(self, ITSH_2SHIELD, 1);
	CreateInvItems(self, ITSH_3SHIELD, 1);
	CreateInvItems(self, ITSH_4SHIELD, 1);
	CreateInvItems(self, ITSH_5SHIELD, 1);
	CreateInvItems(self, ITSH_6SHIELD, 1);
	CreateInvItems(self, ITSH_7SHIELD, 1);
	CreateInvItems(self, ITSH_8SHIELD, 1);
	CreateInvItems(self, ITSH_9SHIELD, 1);
	CreateInvItems(self, ITSH_10SHIELD, 1);
	CreateInvItems(self, ITSH_11SHIELD, 1);
	CreateInvItems(self, ITSH_12SHIELD, 1);

	PrintScreen("Štíty přidány do inventáře.", -1, -1, FONT_ScreenSmall, 2);
	Snd_Play("Geldbeutel");
};

instance ArmPaket(C_Item)
{
	name = "ArmPaket";
	mainflag = ITEM_KAT_NONE;
	flags = ITEM_MISSION;
	value = 1;
	visual = "ItMi_Packet.3ds";
	scemeName = "MAPSEALED";
	on_state[0] = Use_ArmPaket;
	material = MAT_LEATHER;
	description = name;
	text[2] = "Obsahuje všechny zbroje";
	text[3] = "";
	text[4] = "Test.";
	text[5] = NAME_Value;
	count[5] = value;
};

func void Use_ArmPaket()
{
	// Nové zbroje
	CreateInvItems(self, ITAR_LEATHER_L_GRD3, 1);
	CreateInvItems(self, ITAR_HUNARM, 1);
	CreateInvItems(self, ITAR_PCHERO, 1);
	CreateInvItems(self, ITAR_HUNTROLL, 1);
	CreateInvItems(self, ITAR_SLD_H01, 1);
	CreateInvItems(self, ITAR_GERALT_ADDON, 1);
	CreateInvItems(self, ITAR_WMA_ASSN, 1);
	CreateInvItems(self, ITAR_W2_VES, 1);
	CreateInvItems(self, ITAR_HUNTER_LIGHT, 1);
	CreateInvItems(self, ITAR_NADJA_ADDON, 1);
	CreateInvItems(self, ITAR_NOBLE_THIEF, 1);
	CreateInvItems(self, ITAR_PALS_ARMOR, 1);
	CreateInvItems(self, ITAR_KNG_ARMOR, 1);
	CreateInvItems(self, ITAR_W2_TKNIGHT_GRD7, 1);
	CreateInvItems(self, ITAR_MAGICFIGHTER, 1);
	CreateInvItems(self, ITAR_DRAGONSS, 1);
	CreateInvItems(self, ITAR_JACK, 1);
	CreateInvItems(self, ITAR_PALUP, 1);
	CreateInvItems(self, ITAR_CRYPTOARM, 1);
	CreateInvItems(self, ITAR_DEMETORDEMON, 1);
	CreateInvItems(self, ITAR_HAGENPAL, 1);
	CreateInvItems(self, ITAR_HUNTMISTR, 1);
	CreateInvItems(self, ITAR_NOBLES, 1);
	CreateInvItems(self, ITAR_NOBLES2, 1);
	CreateInvItems(self, ITAR_PALINNOS, 1);
	CreateInvItems(self, ITAR_PALINNOS2, 1);

	// Zbroje z IT_Armor
	CreateInvItems(self, ITAR_Governor, 1);
	CreateInvItems(self, ITAR_Judge, 1);
	CreateInvItems(self, ITAR_Smith, 1);
	CreateInvItems(self, ITAR_Barkeeper, 1);
	CreateInvItems(self, ITAR_Vlk_L, 1);
	CreateInvItems(self, ITAR_Vlk_M, 1);
	CreateInvItems(self, ITAR_Vlk_H, 1);
	CreateInvItems(self, ITAR_VlkBabe_L, 1);
	CreateInvItems(self, ITAR_VlkBabe_M, 1);
	CreateInvItems(self, ITAR_VlkBabe_H, 1);
	CreateInvItems(self, ITAR_Mil_L, 1);
	CreateInvItems(self, ItAr_MIL_M, 1);
	CreateInvItems(self, ItAr_PAL_M, 1);
	CreateInvItems(self, ITAR_PAL_HELM, 1);
	CreateInvItems(self, ItAr_PAl_H, 1);
	CreateInvItems(self, ITAR_PAL_HELM2, 1);
	CreateInvItems(self, ITAR_Bau_L, 1);
	CreateInvItems(self, ITAR_Bau_M, 1);
	CreateInvItems(self, ITAR_BauBabe_L, 1);
	CreateInvItems(self, ITAR_BauBabe_M, 1);
	CreateInvItems(self, ItAr_Sld_L, 1);
	CreateInvItems(self, itar_sld_M, 1);
	CreateInvItems(self, ItAr_Sld_H, 1);
	CreateInvItems(self, ITAR_DJG_Crawler, 1);
	CreateInvItems(self, ITAR_DJG_L, 1);
	CreateInvItems(self, ITAR_DJG_M, 1);
	CreateInvItems(self, ITAR_DJG_HELM, 1);
	CreateInvItems(self, ITAR_DJG_H, 1);
	CreateInvItems(self, ITAR_DJG_HELM2, 1);
	CreateInvItems(self, ITAR_DJG_Babe, 1);
	CreateInvItems(self, ItAr_NOV_L, 1);
	CreateInvItems(self, ItAr_KDF_L, 1);
	CreateInvItems(self, ItAr_KDF_H, 1);
	CreateInvItems(self, ITAR_Leather_L, 1);
	CreateInvItems(self, ItAr_BDT_M, 1);
	CreateInvItems(self, ItAr_BDT_H, 1);
	CreateInvItems(self, ITAR_Xardas, 1);
	CreateInvItems(self, ITAR_Lester, 1);
	CreateInvItems(self, ITAR_Diego, 1);
	CreateInvItems(self, ITAR_CorAngar, 1);
	CreateInvItems(self, ITAR_Dementor, 1);
	CreateInvItems(self, ITAR_KDW_H, 1);
	CreateInvItems(self, ITAR_Prisoner, 1);

	PrintScreen("Zbroje přidány do inventáře.", -1, -1, FONT_ScreenSmall, 2);
	Snd_Play("Geldbeutel");
};



