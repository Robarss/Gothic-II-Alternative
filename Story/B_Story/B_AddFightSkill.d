
func void B_AddFightSkill(var C_Npc slf,var int talent,var int percent)
{
	if(talent == NPC_TALENT_1H)
	{
		slf.HitChance[NPC_TALENT_1H] = slf.HitChance[NPC_TALENT_1H] + percent;
		if(slf.HitChance[NPC_TALENT_1H] >= 0)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_1H,0);
		};
		if(slf.HitChance[NPC_TALENT_1H] >= 30)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_1H,1);
		};
		if(slf.HitChance[NPC_TALENT_1H] >= 60)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_1H,2);
		};
		if(slf.HitChance[NPC_TALENT_1H] >= 90)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_1H,3);
		};

		if(slf.aivar[AIV_ShieldEquipped] == 1)
		{
			if(slf.aivar[AIV_ShieldTactic] == 1)
			{
				Mdl_RemoveOverlayMds(slf,"HUMANS_1HST1SH.MDS");
				Mdl_ApplyOverlayMds(slf,"HUMANS_1HST1SH.MDS");
			}
			else if(slf.aivar[AIV_ShieldTactic] == 2)
			{
				Mdl_RemoveOverlayMds(slf,"HUMANS_1HST2SH.MDS");
				Mdl_ApplyOverlayMds(slf,"HUMANS_1HST2SH.MDS");
			}
			else if(slf.aivar[AIV_ShieldTactic] == 3)
			{
				Mdl_RemoveOverlayMds(slf,"HUMANS_1HST3SH.MDS");
				Mdl_ApplyOverlayMds(slf,"HUMANS_1HST3SH.MDS");
			};
			if(slf.aivar[AIV_AcrobaticsEquipped] == 1)
			{
				Mdl_RemoveOverlayMds(slf,"Humans_Acrobatic2.MDS");
				Mdl_ApplyOverlayMds(slf,"Humans_Acrobatic2.MDS");
			};
		}
		else if(slf.aivar[AIV_RapierEquipped] == 1)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_RAPIER_ST3.MDS");
			Mdl_RemoveOverlayMds(slf,"HUMANS_RAPIER_ST2.MDS");
			Mdl_RemoveOverlayMds(slf,"HUMANS_RAPIER_ST1.MDS");
			if(slf.HitChance[NPC_TALENT_1H] >= 90)
			{
				Mdl_ApplyOverlayMds(slf,"HUMANS_RAPIER_ST3.MDS");
			}
			else if(slf.HitChance[NPC_TALENT_1H] >= 60)
			{
				Mdl_ApplyOverlayMds(slf,"HUMANS_RAPIER_ST2.MDS");
			}
			else if(slf.HitChance[NPC_TALENT_1H] >= 30)
			{
				Mdl_ApplyOverlayMds(slf,"HUMANS_RAPIER_ST1.MDS");
			};
			if(slf.aivar[AIV_AcrobaticsEquipped] == 1)
			{
				Mdl_RemoveOverlayMds(slf,"Humans_Acrobatic2.MDS");
				Mdl_ApplyOverlayMds(slf,"Humans_Acrobatic2.MDS");
			};
		};
	};
	if(talent == NPC_TALENT_2H)
	{
		slf.HitChance[NPC_TALENT_2H] = slf.HitChance[NPC_TALENT_2H] + percent;
		if(slf.HitChance[NPC_TALENT_2H] >= 0)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_2H,0);
		};
		if(slf.HitChance[NPC_TALENT_2H] >= 30)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_2H,1);
		};
		if(slf.HitChance[NPC_TALENT_2H] >= 60)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_2H,2);
		};
		if(slf.HitChance[NPC_TALENT_2H] >= 90)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_2H,3);
		};

		if(slf.aivar[AIV_StaffEquipped] == 1)
		{
			Mdl_RemoveOverlayMds(slf,"HUMANS_SPST2.MDS");
			Mdl_RemoveOverlayMds(slf,"HUMANS_2HST3.MDS");
			Mdl_RemoveOverlayMds(slf,"HUMANS_SPST1.MDS");
			if(slf.HitChance[NPC_TALENT_2H] >= 90)
			{
				Mdl_ApplyOverlayMds(slf,"HUMANS_SPST2.MDS");
			}
			else if(slf.HitChance[NPC_TALENT_2H] >= 60)
			{
				Mdl_ApplyOverlayMds(slf,"HUMANS_2HST3.MDS");
			}
			else if(slf.HitChance[NPC_TALENT_2H] >= 30)
			{
				Mdl_ApplyOverlayMds(slf,"HUMANS_SPST1.MDS");
			};
			if(slf.aivar[AIV_AcrobaticsEquipped] == 1)
			{
				Mdl_RemoveOverlayMds(slf,"Humans_Acrobatic2.MDS");
				Mdl_ApplyOverlayMds(slf,"Humans_Acrobatic2.MDS");
			};
		};
	};
	if(talent == NPC_TALENT_BOW)
	{
		slf.HitChance[NPC_TALENT_BOW] = slf.HitChance[NPC_TALENT_BOW] + percent;
		if(slf.HitChance[NPC_TALENT_BOW] >= 0)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_BOW,0);
		};
		if(slf.HitChance[NPC_TALENT_BOW] >= 30)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_BOW,1);
		};
		if(slf.HitChance[NPC_TALENT_BOW] >= 60)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_BOW,2);
		};
		if(slf.HitChance[NPC_TALENT_BOW] >= 90)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_BOW,3);
		};
	};
	if(talent == NPC_TALENT_CROSSBOW)
	{
		slf.HitChance[NPC_TALENT_CROSSBOW] = slf.HitChance[NPC_TALENT_CROSSBOW] + percent;
		if(slf.HitChance[NPC_TALENT_CROSSBOW] >= 0)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_CROSSBOW,0);
		};
		if(slf.HitChance[NPC_TALENT_CROSSBOW] >= 30)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_CROSSBOW,1);
		};
		if(slf.HitChance[NPC_TALENT_CROSSBOW] >= 60)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_CROSSBOW,2);
		};
		if(slf.HitChance[NPC_TALENT_CROSSBOW] >= 90)
		{
			Npc_SetTalentSkill(slf,NPC_TALENT_CROSSBOW,3);
		};
	};
};

