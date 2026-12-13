
func void B_RefreshAtInsert()
{
	var C_Npc her;
	var int temp_reg;
	if(self.attribute[ATR_HITPOINTS] <= 0)
	{
		return;
	};
	her = Hlp_GetNpc(PC_Hero);
	if(Hlp_GetInstanceID(self) == Hlp_GetInstanceID(her))
	{
		if(self.attribute[ATR_REGENERATEHP] <= 0)
		{
			self.attribute[ATR_REGENERATEHP] = 60;
		};
		if(self.attribute[ATR_REGENERATEMANA] <= 0)
		{
			self.attribute[ATR_REGENERATEMANA] = 60;
		};
		temp_reg = self.attribute[ATR_REGENERATEHP];
		self.attribute[ATR_REGENERATEHP] = 0;
		Npc_ChangeAttribute(self,ATR_REGENERATEHP,temp_reg);
		
		temp_reg = self.attribute[ATR_REGENERATEMANA];
		self.attribute[ATR_REGENERATEMANA] = 0;
		Npc_ChangeAttribute(self,ATR_REGENERATEMANA,temp_reg);
		return;
	};
	if((self.guild < GIL_SEPERATOR_HUM) && (Hlp_GetInstanceID(self) != Hlp_GetInstanceID(her)))
	{
		self.attribute[ATR_HITPOINTS] = self.attribute[ATR_HITPOINTS_MAX];
		if(Npc_HasEquippedWeapon(self) == FALSE)
		{
			if(self.guild == GIL_MIL)
			{
				CreateInvItems(self,ItMw_1h_Bau_Mace,1);
			};
			if(self.guild == GIL_PAL)
			{
				CreateInvItems(self,ItMw_1h_Bau_Mace,1);
			};
			if(self.guild == GIL_SLD)
			{
				CreateInvItems(self,ItMw_1h_Bau_Mace,1);
			};
			if(self.guild == GIL_BAU)
			{
				CreateInvItems(self,ItMw_1h_Bau_Mace,1);
			};
			if(self.guild == GIL_NOV)
			{
				CreateInvItems(self,ItMw_1h_Bau_Mace,1);
			};
		};
	};
};

