
func void B_RefreshNpcFightOverlays(var C_Npc slf)
{
	if(Npc_IsPlayer(slf))
	{
		return;
	};

	if(slf.aivar[AIV_ShieldEquipped] == 1)
	{
		if(slf.HitChance[NPC_TALENT_1H] >= 90)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_1HST3SH.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_1HST3SH.MDS");
		}
		else if(slf.HitChance[NPC_TALENT_1H] >= 60)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_1HST2SH.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_1HST2SH.MDS");
		}
		else
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_1HST1SH.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_1HST1SH.MDS");
		};
	}
	else if(slf.aivar[AIV_RapierEquipped] == 1)
	{
		if(slf.HitChance[NPC_TALENT_1H] >= 90)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_RAPIER_ST3.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_RAPIER_ST3.MDS");
		}
		else if(slf.HitChance[NPC_TALENT_1H] >= 60)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_RAPIER_ST2.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_RAPIER_ST2.MDS");
		}
		else if(slf.HitChance[NPC_TALENT_1H] >= 30)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_RAPIER_ST1.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_RAPIER_ST1.MDS");
		};
	}
	else
	{
		if(slf.HitChance[NPC_TALENT_1H] >= 60)
		{
			Mdl_RemoveOverlayMds(slf,"Humans_1hST2.mds");
			Mdl_ApplyOverlayMds(slf,"Humans_1hST2.mds");
		}
		else if(slf.HitChance[NPC_TALENT_1H] >= 30)
		{
			Mdl_RemoveOverlayMds(slf,"Humans_1hST1.mds");
			Mdl_ApplyOverlayMds(slf,"Humans_1hST1.mds");
		};
	};

	if(slf.aivar[AIV_StaffEquipped] == 1)
	{
		if(slf.HitChance[NPC_TALENT_2H] >= 90)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_SPST2.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_SPST2.MDS");
		}
		else if(slf.HitChance[NPC_TALENT_2H] >= 60)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_2HST3.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_2HST3.MDS");
		}
		else if(slf.HitChance[NPC_TALENT_2H] >= 30)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_SPST1.MDS");
			Mdl_ApplyOverlayMds(slf,"HUMANS_SPST1.MDS");
		};
	}
	else
	{
		if(slf.HitChance[NPC_TALENT_2H] >= 60)
		{
			Mdl_RemoveOverlayMds(slf,"Humans_2hST2.mds");
			Mdl_ApplyOverlayMds(slf,"Humans_2hST2.mds");
		}
		else if(slf.HitChance[NPC_TALENT_2H] >= 30)
		{
			Mdl_RemoveOverlayMds(slf,"Humans_2hST1.mds");
			Mdl_ApplyOverlayMds(slf,"Humans_2hST1.mds");
		};
	};
};
func void B_SelectWeapon(var C_Npc slf,var C_Npc oth)
{
	if(C_BodyStateContains(slf,BS_FALL) || C_BodyStateContains(slf,BS_SWIM) || C_BodyStateContains(slf,BS_DIVE))
	{
		return;
	};
	if(Npc_IsInFightMode(slf,FMODE_NONE))
	{
		B_RefreshNpcFightOverlays(slf);
	};	
	if(B_SelectSpell(slf,oth))
	{
		return;
	};
	if(Npc_IsInFightMode(slf,FMODE_MAGIC))
	{
		if(!Npc_IsInFightMode(slf,FMODE_NONE))
		{
			AI_RemoveWeapon(slf);
		};
		AI_ReadyMeleeWeapon(slf);
		return;
	};
	if(Npc_IsInFightMode(slf,FMODE_FAR))
	{
		if((Npc_GetDistToNpc(slf,oth) > FIGHT_DIST_RANGED_INNER) || !Npc_HasEquippedMeleeWeapon(slf))
		{
			return;
		};
	};
	if(Npc_IsInFightMode(slf,FMODE_MELEE))
	{
		if((Npc_GetDistToNpc(slf,oth) <= FIGHT_DIST_RANGED_OUTER) || !Npc_HasEquippedRangedWeapon(slf))
		{
			return;
		};
	};
	if(Npc_HasEquippedMeleeWeapon(slf) && (Npc_GetDistToNpc(slf,oth) <= FIGHT_DIST_RANGED_OUTER))
	{
		if(!Npc_IsInFightMode(slf,FMODE_NONE))
		{
			AI_RemoveWeapon(slf);
		};
		AI_ReadyMeleeWeapon(slf);
		return;
	};
	if(Npc_HasEquippedRangedWeapon(slf) && (Npc_GetDistToNpc(slf,oth) > FIGHT_DIST_RANGED_INNER) && C_NpcHasAttackReasonToKill(slf))
	{
		if(!Npc_IsInFightMode(slf,FMODE_NONE))
		{
			AI_RemoveWeapon(slf);
		};
		AI_ReadyRangedWeapon(slf);
		return;
	};
	if(Npc_IsInFightMode(slf,FMODE_NONE))
	{
		if(Npc_HasEquippedMeleeWeapon(slf))
		{
			AI_ReadyMeleeWeapon(slf);
			return;
		};
		if(Npc_HasEquippedRangedWeapon(slf))
		{
			AI_ReadyRangedWeapon(slf);
			return;
		};
		AI_ReadyMeleeWeapon(slf);
		return;
	};
};

