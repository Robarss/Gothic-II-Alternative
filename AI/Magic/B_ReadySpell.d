
func void B_ReadySpell(var C_Npc slf,var int spell,var int mana)
{
	if(slf.attribute[ATR_MANA_MAX] < mana)
	{
		Npc_ChangeAttribute(slf,ATR_MANA_MAX,mana);
	};
	if(slf.attribute[ATR_MANA] < mana)
	{
		Npc_ChangeAttribute(slf,ATR_MANA,mana);
	};
	if(Npc_IsDrawingSpell(slf) == spell)
	{
		return;
	};
	if(Npc_GetActiveSpell(slf) == spell)
	{
		return;
	};
	// NOVÉ: Pokud je monstrum v magickém módu a kouzlo už má připravené/nabíjí ho, nerestartuj frontu
	if((slf.guild > GIL_SEPERATOR_HUM) && Npc_IsInFightMode(slf, FMODE_MAGIC) && (Npc_GetActiveSpell(slf) != -1))
	{
		return;
	};
	if(Npc_GetActiveSpell(slf) != -1)
	{
		AI_RemoveWeapon(slf);
	};
	AI_ReadySpell(slf,spell,mana);
};

