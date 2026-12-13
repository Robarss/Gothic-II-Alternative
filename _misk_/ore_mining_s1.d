
instance ORE_MINING_S1(C_Item)
{
};

func void schuerfen_s1()
{
	var C_Npc her;
	her = Hlp_GetNpc(PC_Hero);
	if(Hlp_GetInstanceID(self) == Hlp_GetInstanceID(her))
	{
		self.aivar[AIV_INVINCIBLE] = TRUE;
		PLAYER_MOBSI_PRODUCTION = MOBSI_SCHUERFEN;
		AI_ProcessInfos(her);
	};
};

instance PC_NOSCHUERFEN(C_Info)
{
	npc = PC_Hero;
	nr = 999;
	condition = pc_noschuerfen_condition;
	information = pc_noschuerfen_info;
	important = 0;
	permanent = 1;
	description = Dialog_Ende;
};

func int pc_noschuerfen_condition()
{
	if(PLAYER_MOBSI_PRODUCTION == MOBSI_SCHUERFEN)
	{
		return TRUE;
	};
};

func void pc_noschuerfen_info()
{
	AI_StopProcessInfos(self);
	self.aivar[AIV_INVINCIBLE] = FALSE;
	PLAYER_MOBSI_PRODUCTION = MOBSI_NONE;
};

instance PC_SCHUERFEN_N(C_Info)
{
	npc = PC_Hero;
	condition = pc_schuerfen_n_condition;
	information = pc_schuerfen_n_info;
	important = 0;
	permanent = 1;
	description = "Začít kopat rudu.";
};

func int pc_schuerfen_n_condition()
{
	if(PLAYER_MOBSI_PRODUCTION == MOBSI_SCHUERFEN)
	{
		return TRUE;
	};
};

func void pc_schuerfen_n_info()
{
	var int rudnazilavytezena;
	var int zufallsmenge;
	var int anzahl;
	var C_Npc he;
	rudnazilavytezena = FALSE;
	if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA1"))
	{
		if(SCHUERFEN1 < 25)  // počet úderů do vyčerpání žíly
		{
			SCHUERFEN1 += 1;
		};
		if(SCHUERFEN1 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA2"))
	{
		if(SCHUERFEN2 < 25)
		{
			SCHUERFEN2 += 1;
		};
		if(SCHUERFEN2 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA3"))
	{
		if(SCHUERFEN3 < 25)
		{
			SCHUERFEN3 += 1;
		};
		if(SCHUERFEN3 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA4"))
	{
		if(SCHUERFEN4 < 25)
		{
			SCHUERFEN4 += 1;
		};
		if(SCHUERFEN4 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA5"))
	{
		if(SCHUERFEN5 < 18)
		{
			SCHUERFEN5 += 1;
		};
		if(SCHUERFEN5 >= 18)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA6"))
	{
		if(SCHUERFEN6 < 25)
		{
			SCHUERFEN6 += 1;
		};
		if(SCHUERFEN6 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA7"))
	{
		if(SCHUERFEN7 < 25)
		{
			SCHUERFEN7 += 1;
		};
		if(SCHUERFEN7 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA8"))
	{
		if(SCHUERFEN8 < 20)
		{
			SCHUERFEN8 += 1;
		};
		if(SCHUERFEN8 >= 20)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA9"))
	{
		if(SCHUERFEN9 < 25)
		{
			SCHUERFEN9 += 1;
		};
		if(SCHUERFEN9 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA10"))
	{
		if(SCHUERFEN10 < 25)
		{
			SCHUERFEN10 += 1;
		};
		if(SCHUERFEN10 >= 25)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else if(Hlp_StrCmp(Npc_GetNearestWP(self),"WP_RUDNAZILA11"))
	{
		if(SCHUERFEN11 < 20)
		{
			SCHUERFEN11 += 1;
		};
		if(SCHUERFEN11 >= 20)
		{
			rudnazilavytezena = TRUE;
		};
	}
	else
	{
		PrintScreen("Tady už nic nevykopu!",-1,30,"font_old_20_white.tga",1);
		return;
	};
	if(rudnazilavytezena == TRUE)
	{
		PrintScreen("Už tu žádná ruda není",-1,30,"font_old_20_white.tga",1);
		return;
	};
	Truemmer_Count = Truemmer_Count + 1;
	zufallsmenge = Hlp_Random(100) + Hero_HackChance;
	if(zufallsmenge < 85)
	{
		anzahl = 0;
	}
	else if(zufallsmenge < 130)
	{
		anzahl = 1;
	}
	else if(zufallsmenge < 170)
	{
		anzahl = 2;
	}
	else
	{
		anzahl = 3;
	};
	he = Hlp_GetNpc(PC_Hero);
	if(Hlp_GetInstanceID(self) == Hlp_GetInstanceID(he))
	{
		CreateInvItems(self,ItMi_Nugget,anzahl);
		if(anzahl == 0)
		{
			PrintScreen("Kousky rudy prolétají kolem!",-1,10,FONT_ScreenSmall,2);
		}
		else if(anzahl == 1)
		{
			PrintScreen("Vykopal jsi 1 hrudku rudy!",-1,30,FONT_ScreenSmall,2);
		}
		else if(anzahl == 2)
		{
			PrintScreen("Vykopal jsi 2 hrudky rudy!",-1,30,FONT_ScreenSmall,2);
		}
		else if(anzahl == 3)
		{
			PrintScreen("Vykopal jsi 3 hrudky rudy!",-1,30,FONT_ScreenSmall,2);
		};
	};
	
};
instance PC_SCHUERFEN_TSCHLAG(C_Info)
{
	npc = PC_Hero;
	nr = 997;
	condition = pc_schuerfen_tschlag_condition;
	information = pc_schuerfen_tschlag_info;
	permanent = TRUE;
	description = "Silný úder";
};

func int pc_schuerfen_tschlag_condition()
{
	if((PLAYER_MOBSI_PRODUCTION == MOBSI_SCHUERFEN) && (Hero_HackChance >= 80) && (Truemmer_Count >= 12) && (Knows_Truemmerschlag == TRUE))
	{
		return TRUE;
	};
};

func void pc_schuerfen_tschlag_info()
{
	var int TruemmerChance;
	TruemmerChance = Hlp_Random(100);
	if(TruemmerChance < 5)
	{
		PrintScreen("Nic ...",-1,-1,FONT_ScreenSmall,2);
	}
	else
	{
		Snd_Play("RAVENS_EARTHQUAKE3");
		Wld_PlayEffect("FX_EarthQuake",self,self,0,0,0,FALSE);
		if(TruemmerChance >= 85)
		{
			CreateInvItems(hero,ItMi_Nugget,3);
			PrintScreen("Vykopal jsi 3 hrudky rudy.",-1,-1,FONT_ScreenSmall,2);
		}
		else if(TruemmerChance >= 50)
		{
			CreateInvItems(hero,ItMi_Nugget,2);
			PrintScreen("Vykopal jsi 2 hrudky rudy.",-1,-1,FONT_ScreenSmall,2);
		}
		else
		{
			CreateInvItems(hero,ItMi_Nugget,1);
			PrintScreen("Vykopal jsi 1 hrudku rudy.",-1,-1,FONT_ScreenSmall,2);
		};
	};
	Truemmer_Count = 0;
};

