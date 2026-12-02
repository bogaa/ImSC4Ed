   
; expansion consideration: bosses the same as enemies. (may be just have more player slots)
; it would be nice to not break the level flow.. but you could also have both and depending on the project just dont use normal boss setups..

; note for naming convention (rem sprieAnim_)
; animTable_ .. frame timer..
; animArray_ .. frame frame.. 
; animTimer_ .. time time..
; animDMA_ 
; Debris 
 
    !SC4Ed = 1
    !clearCompressedData = 1
    !musicPatching = 1
    !realocateExpandData = 0
    !patches = 1              ; !disabled -- Do not hard-patch to the expansion. Keep it modular by patching expansion with main. 

{ ; labels 

{ ; new assigned
      debuggModIDX = $7E053E

}

{ ; enemy slot
      r_ev_00_sprite = $7E0000
      r_ev_02_pri_attri = $7E0002  
      r_ev_04_flip_mirror_attri = $7E0004 
      r_ev_06_health = $7E0006      
      r_ev_08_xPosSub = $7E0008        
      r_ev_0a_xPos = $7E000A                    
      r_ev_0c_yPosSub = $7E000C        
      r_ev_0e_yPos = $7E000E      
      r_ev_10_ID = $7E0010       
      r_ev_12_state = $7E0012                   
      r_ev_14_subId = $7E0014       
      r_ev_16_hitStunCount = $7E0016       
      r_ev_18_xSpdSub = $7E0018 
      r_ev_1a_xSpd = $7E001A             
      r_ev_1c_ySpdSub = $7E001C                    
      r_ev_1e_ySpd = $7E001E        
      r_ev_20 = $7E0020       
      r_ev_22_aniTime = $7E0022 
      r_ev_24_animFrame = $7E0024                      
      r_ev_26_SpriteAdr = $7E0026          
      r_ev_28_HitboxXpos = $7E0028         
      r_ev_2a_HitboxYpos = $7E002A         
      r_ev_2c_MovFlagXY = $7E002C          
      r_ev_2e_HitboxFlag = $7E002E         
      r_ev_30_mask = $7E0030                
      r_ev_32 = $7E0032                     
      r_ev_34 = $7E0034                    
      r_ev_36 = $7E0036                                       
      r_ev_38 = $7E0038                    
      r_ev_3a = $7E003A 
      r_ev_3c = $7E003C 
      r_ev_3e = $7E003E   
}      
 
{ ; cam0 slot      
      r_bg_00_xPos_scrollOffset = $7E0000       
      r_bg_08_update = $7E0008       
      r_bg_0a_offset = $7E000A     
      r_bg_0c = $7E000C  
      r_bg_0e = $7E000E
      r_bg_12_xSpd = $7E0012       
      r_bg_18_yPos_scrollOffset = $7E0018 
      r_bg_20 = $7E0020      
      r_bg_22_offset = $7E0022       
      r_bg_24 = $7E0024 
      r_bg_26 = $7E0026 
      r_bg_2a_ySpd_scroll = $7E002A      
      r_bg_30_update = $7E0030      
      r_bg_32_offset = $7E0032
      r_bg_3a_scrollDisableFlag = $7E003A       
}      

{ ; zero page
      b_m_00 = $7E0000                                  
      b_m_02 = $7E0002                           
      b_m_04 = $7E0004                     
      b_m_05 = $7E0005                     
      b_m_06 = $7E0006                                
      b_m_08 = $7E0008                                
      b_m_09 = $7E0009                     
      b_m_0a = $7E000A                     
      b_m_0c = $7E000C                     
      b_m_0e = $7E000E                         
      b_m_10 = $7E0010                      
      b_m_11 = $7E0011                     
      b_m_12 = $7E0012                     
      b_m_13 = $7E0013                     
      b_m_14 = $7E0014                     
      b_m_16 = $7E0016                        
      b_m_18 = $7E0018   
      b_m_1a = $7E001A  
      b_m_38 = $7E0038 
      b_bg1CamXpos = $7E001C               
      b_bg1CamYpos = $7E001E 
      b_buttonHold = $7E0020                                  
      b_buttonHoldPlayer2 = $7E0022       
      b_m_24 = $7E0024 
      b_m_26 = $7E0026 
      b_buttonPress = $7E0028 
      b_buttonPressPlayer2 = $7E002A      
      b_m_2c = $7E002C      
      b_m_2e = $7E002E        
      b_m_30 = $7E0030            
      b_gameState = $7E0032        
      b_subGameState = $7E0034 
      b_m_36 = $7E0036        
      b_frameCounter = $7E003A              
      b_m_3c = $7E003C                                        
      b_timer_blankScreen = $7E003E                        
      b_timer_whiteScreen = $7E0040        
      b_transpEffectBG = $7E0042           
      b_transoEffectSprite = $7E0044       
      b_scrollAndMode7_setting = $7E0046   
      b_pointerCG_WRAM = $7E0048           
      b_introScreenIndex = $7E004C         
      b_DMA_Queue_header_2800 = $7E004E           
      b_DMA_Queue_data_2C00 = $7E0050           
      b_SFX_updateCheck_52 = $7E0052       
      b_SFXReadLPtr_Set = $7E0054          
      b_SFXReadLPtr_Active = $7E0056       
      b_SFX_updateFix_5a = $7E005A         
      b_m_5e = $7E005E                     
      b_IRQ_vertical_scanTimer = $7E0062   
      b_pauseFlag = $7E0066                
      b_SFX_updateCheck_6a = $7E006A       
      b_mainGameState = $7E0070  
      b_mainGameSubState = $7E0072       
      b_frameCounter_effectiv = $7E0078    
      b_SFX_Ptr_Repeat = $7E007A           
      b_player_Lifes = $7E007C             
      b_player_PointsTillExtraLife = $7E007E
      b_player_ForceGroundBehavier = $7E0080
      b_level_type = $7E0082               
      b_player_DamageDeBuff = $7E0084      
      b_currentLevel = $7E0086             
      b_setSecondQuest = $7E0088           
      b_disableHUDupdate = $7E008C         
      b_subWeapon = $7E008E         
      b_multiShot = $7E0090         
      b_whipType = $7E0092          
      b_pointerEventTracker01 = $7E0094    
      b_pointerEventTracker02 = $7E0096    
      b_camBuffer_80_eventSpawn = $7E0098  
      b_eventSpawnDirection = $7E009A      
      b_spritePrioManip = $7E009C          
      b_camLockLeft = $7E00A0              
      b_camLockRight = $7E00A2             
      b_camLockTop = $7E00A4               
      b_camLockBottom = $7E00A6            
      b_BG1_XposScrollSpeed = $7E00A8      
      b_BG1_YposScrollSpeed = $7E00AA      
      b_WhipCancleTimer = $7E00AC          
      b_IndexSpecialLevelBehavier = $7E00AE
      b_Cam_yPosTob = $7E00B4              
      b_FlagAllowOutOfBounce = $7E00B6     
      b_FlagBossFight = $7E00B8            
      b_SubweaponCancleTimer = $7E00BA     
      b_player_invulnerable_counter = $7E00BC
      b_buttonMapJump = $7E00BE            
      b_buttonMapWhip = $7E00C0            
      b_buttonMapSubWep = $7E00C2          
      
      b_collusionDataPointer = $7E00C8     
      b_collusionDataPointerBank = $7E00CA 
      b_collusion_01 = $7E00CC             
      b_collusion_02 = $7E00CE             
      b_collusion_03 = $7E00D0             
      b_collusion_04 = $7E00D2             
      b_collusion_05 = $7E00D4             
      b_collusion_06 = $7E00D6             
      b_collusion_07 = $7E00D8             
      b_collusion_08 = $7E00DA             
      b_collusion_09 = $7E00DC             
      b_collusion_0a = $7E00DE             
      b_collusion_0b = $7E00E0             
      b_collusion_0c = $7E00E2             
      b_collusion_0d = $7E00E4             
      b_RNG_1 = $7E00E6                    
      b_RNG_2 = $7E00E8                    
      b_RNG_3 = $7E00EA                    
      b_HUD_RenderFlag = $7E00F0           
      b_updateValue_VRAM = $7E00F2         
      b_textLoad_f4 = $7E00F4              
      b_textLoad_f6 = $7E00F6              
      b_textLoad_f8 = $7E00F8              
      b_textLoad_fa = $7E00FA              
      b_slot_X_current = $7E00FC           
      b_load_rom_event = $7E00FE           
}      
  
{ ; weapon slots and SFXtable        
      
      w_SFX_Buffer100ByteLong = $7E0100  ; SFX slot 
      
      w_whipSlot00 = $7E0200               
      w_whipState = $7E0212                
      w_whipDisableMovement = $7E022E      
      w_whipSlot01 = $7E0240               
      w_whipSlot02 = $7E0280               
      w_SubWep_useTimer = $7E02BC          
      w_whipSlot03 = $7E02C0               
      w_SubWep_slotBackupInit = $7E02FA    
      w_whipSlot04 = $7E0300               
      w_whipLangthOnRing = $7E033C         
      w_whipSlot05 = $7E0340               
      w_whipSlot06 = $7E0380               
      w_whipSlot07 = $7E03C0               
      w_whipSlot08 = $7E0400               
      w_subWepSlot00 = $7E0440             
      w_subWepSlot01 = $7E0480             
      w_subWepSlot02 = $7E04C0             
      w_sparkSlot = $7E0500                
} 

{ ; player main  
      
{     ; playerSlot                          
      r_pl_00                            = $7E0000
      r_pl_02_spritePriority             = $7E0002
      r_pl_04_spriteAttributeFlipMirror  = $7E0004
      r_pl_06_empty00                    = $7E0006
      r_pl_08_xPosSub                    = $7E0008
      r_pl_0a_xPos                       = $7E000a
      r_pl_0c_yPosSub                    = $7E000c
      r_pl_0e_yPos                       = $7E000e
      r_pl_10_empty01                    = $7E0010
      r_pl_12_State                      = $7E0012
      r_pl_14_empty02                    = $7E0014
      r_pl_16_StateBackUp                = $7E0016
      r_pl_18_xSpdSub                    = $7E0018
      r_pl_1a_xSpd                       = $7E001a
      r_pl_1c_ySpdSub                    = $7E001c
      r_pl_1e_ySpd                       = $7E001e
      r_pl_20_AnimationCounter           = $7E0020
      r_pl_22_SubAnimationCounter        = $7E0022
      r_pl_26_SpriteAttributeSub_Pallete = $7E0026
      r_pl_2c_Collusion_Donno00          = $7E002c
      r_pl_2e_forceCrouchFrameCounter    = $7E002e
      r_pl_34_RingSpeed                  = $7E0034
      r_pl_36_Collusion_Donno01          = $7E0036
      r_pl_38_direction                  = $7E0038
}
      
      w_player_00 = $7E0540   
      w_player_02_spritePriority = $7E0542 
      w_player_04_spriteAttributeFlipMirror = $7E0544
      w_player_06_empty00 = $7E0546        
      w_player_08_xPosSub = $7E0548        
      w_player_0a_xPos = $7E054A           
      w_player_0c_yPosSub = $7E054C        
      w_player_0e_yPos = $7E054E           
      w_player_10_empty01 = $7E0550        
      w_player_12_State = $7E0552          
      w_player_14_empty02 = $7E0554        
      w_player_16_StateBackUp = $7E0556    
      w_player_18_xSpdSub = $7E0558        
      w_player_1a_xSpd = $7E055A           
      w_player_1c_ySpdSub = $7E055C        
      w_player_1e_ySpd = $7E055E           
      w_player_20_AnimationCounter = $7E0560
      w_player_22_SubAnimationCounter = $7E0562
      w_player_26_SpriteAttributeSub_Pallete = $7E0566
      w_player_2c_Collusion_Donno00 = $7E056C
      w_player_2e_forceCrouchFrameCounter = $7E056E
      w_player_34_RingSpeed = $7E0574      
      w_player_36_Collusion_Donno01 = $7E0576
      w_player_38_direction = $7E0578      

}

{ ; direct addresses to event slots 
      
      w_ev_S0_00_sprite = $7E0580          
      w_ev_S0_02_pri_attri = $7E0582       
      w_ev_S0_04_flip_mirror_attri = $7E0584
      w_ev_S0_06_health = $7E0586          
      w_ev_S0_08_xPosSub = $7E0588         
      w_ev_S0_0a_xPos = $7E058A            
      w_ev_S0_0c_yPosSub = $7E058C         
      w_ev_S0_0e_yPos = $7E058E            
      w_ev_S0_10_ID = $7E0590              
      w_ev_S0_12_state = $7E0592           
      w_ev_S0_14_subId = $7E0594           
      w_ev_S0_16_hitStunCount = $7E0596    
      w_ev_S0_18_xSpdSub = $7E0598         
      w_ev_S0_1a_xSpd = $7E059A            
      w_ev_S0_1c_ySpdSub = $7E059C         
      w_ev_S0_1e_ySpd = $7E059E            
      w_ev_S0_20 = $7E05A0                 
      w_ev_S0_22 = $7E05A2                 
      w_ev_S0_24 = $7E05A4                 
      w_ev_S0_26_SpriteAdr = $7E05A6       
      w_ev_S0_28_HitboxXpos = $7E05A8      
      w_ev_S0_2a_HitboxYpos = $7E05AA      
      w_ev_S0_2c_MovFlagXY = $7E05AC       
      w_ev_S0_2e_HitboxFlag = $7E05AE      
      w_ev_S0_30_mask = $7E05B0            
      w_ev_S0_32 = $7E05B2                 
      w_ev_S0_34 = $7E05B4                 
      w_ev_S0_36 = $7E05B6                 
      w_ev_S0_38 = $7E05B8                 
      w_ev_S0_3a = $7E05BA                 
      w_ev_S0_3c = $7E05BC                 
      w_ev_S0_3e = $7E05BE                 
      w_ev_S1_00_sprite = $7E05C0          
      w_ev_S1_02_pri_attri = $7E05C2       
      w_ev_S1_04_flip_mirror_attri = $7E05C4
      w_ev_S1_06_health = $7E05C6          
      w_ev_S1_08_xPosSub = $7E05C8         
      w_ev_S1_0a_xPos = $7E05CA            
      w_ev_S1_0c_yPosSub = $7E05CC         
      w_ev_S1_0e_yPos = $7E05CE            
      w_ev_S1_10_ID = $7E05D0              
      w_ev_S1_12_state = $7E05D2           
      w_ev_S1_14_subId = $7E05D4           
      w_ev_S1_16_hitStunCount = $7E05D6    
      w_ev_S1_18_xSpdSub = $7E05D8         
      w_ev_S1_1a_xSpd = $7E05DA            
      w_ev_S1_1c_ySpdSub = $7E05DC         
      w_ev_S1_1e_ySpd = $7E05DE            
      w_ev_S1_20 = $7E05E0                 
      w_ev_S1_22 = $7E05E2                 
      w_ev_S1_24 = $7E05E4                 
      w_ev_S1_26_SpriteAdr = $7E05E6       
      w_ev_S1_28_HitboxXpos = $7E05E8      
      w_ev_S1_2a_HitboxYpos = $7E05EA      
      w_ev_S1_2c_MovFlagXY = $7E05EC       
      w_ev_S1_2e_HitboxFlag = $7E05EE      
      w_ev_S1_30_mask = $7E05F0            
      w_ev_S1_32 = $7E05F2                 
      w_ev_S1_34 = $7E05F4                 
      w_ev_S1_36 = $7E05F6                 
      w_ev_S1_38 = $7E05F8                 
      w_ev_S1_3a = $7E05FA                 
      w_ev_S1_3c = $7E05FC                 
      w_ev_S1_3e = $7E05FE                 
      w_ev_S2_00_sprite = $7E0600          
      w_ev_S2_02_pri_attri = $7E0602       
      w_ev_S2_04_flip_mirror_attri = $7E0604
      w_ev_S2_06_health = $7E0606          
      w_ev_S2_08_xPosSub = $7E0608         
      w_ev_S2_0a_xPos = $7E060A            
      w_ev_S2_0c_yPosSub = $7E060C         
      w_ev_S2_0e_yPos = $7E060E            
      w_ev_S2_10_ID = $7E0610              
      w_ev_S2_12_state = $7E0612           
      w_ev_S2_14_subId = $7E0614           
      w_ev_S2_16_hitStunCount = $7E0616    
      w_ev_S2_18_xSpdSub = $7E0618         
      w_ev_S2_1a_xSpd = $7E061A            
      w_ev_S2_1c_ySpdSub = $7E061C         
      w_ev_S2_1e_ySpd = $7E061E            
      w_ev_S2_20 = $7E0620                 
      w_ev_S2_22 = $7E0622                 
      w_ev_S2_24 = $7E0624                 
      w_ev_S2_26_SpriteAdr = $7E0626       
      w_ev_S2_28_HitboxXpos = $7E0628      
      w_ev_S2_2a_HitboxYpos = $7E062A      
      w_ev_S2_2c_MovFlagXY = $7E062C       
      w_ev_S2_2e_HitboxFlag = $7E062E      
      w_ev_S2_30_mask = $7E0630            
      w_ev_S2_32 = $7E0632                 
      w_ev_S2_34 = $7E0634                 
      w_ev_S2_36 = $7E0636                 
      w_ev_S2_38 = $7E0638                 
      w_ev_S2_3a = $7E063A                 
      w_ev_S2_3c = $7E063C                 
      w_ev_S2_3e = $7E063E                 
      w_ev_S3_00_sprite = $7E0640          
      w_ev_S3_02_pri_attri = $7E0642       
      w_ev_S3_04_flip_mirror_attri = $7E0644
      w_ev_S3_06_health = $7E0646          
      w_ev_S3_08_xPosSub = $7E0648         
      w_ev_S3_0a_xPos = $7E064A            
      w_ev_S3_0c_yPosSub = $7E064C         
      w_ev_S3_0e_yPos = $7E064E            
      w_ev_S3_10_ID = $7E0650              
      w_ev_S3_12_state = $7E0652           
      w_ev_S3_14_subId = $7E0654           
      w_ev_S3_16_hitStunCount = $7E0656    
      w_ev_S3_18_xSpdSub = $7E0658         
      w_ev_S3_1a_xSpd = $7E065A            
      w_ev_S3_1c_ySpdSub = $7E065C         
      w_ev_S3_1e_ySpd = $7E065E            
      w_ev_S3_20 = $7E0660                 
      w_ev_S3_22 = $7E0662                 
      w_ev_S3_24 = $7E0664                 
      w_ev_S3_26_SpriteAdr = $7E0666       
      w_ev_S3_28_HitboxXpos = $7E0668      
      w_ev_S3_2a_HitboxYpos = $7E066A      
      w_ev_S3_2c_MovFlagXY = $7E066C       
      w_ev_S3_2e_HitboxFlag = $7E066E      
      w_ev_S3_30_mask = $7E0670            
      w_ev_S3_32 = $7E0672                 
      w_ev_S3_34 = $7E0674                 
      w_ev_S3_36 = $7E0676                 
      w_ev_S3_38 = $7E0678                 
      w_ev_S3_3a = $7E067A                 
      w_ev_S3_3c = $7E067C                 
      w_ev_S3_3e = $7E067E                 
      w_ev_S4_00_sprite = $7E0680          
      w_ev_S4_02_pri_attri = $7E0682       
      w_ev_S4_04_flip_mirror_attri = $7E0684
      w_ev_S4_06_health = $7E0686          
      w_ev_S4_08_xPosSub = $7E0688         
      w_ev_S4_0a_xPos = $7E068A            
      w_ev_S4_0c_yPosSub = $7E068C         
      w_ev_S4_0e_yPos = $7E068E            
      w_ev_S4_10_ID = $7E0690              
      w_ev_S4_12_state = $7E0692           
      w_ev_S4_14_subId = $7E0694           
      w_ev_S4_16_hitStunCount = $7E0696    
      w_ev_S4_18_xSpdSub = $7E0698         
      w_ev_S4_1a_xSpd = $7E069A            
      w_ev_S4_1c_ySpdSub = $7E069C         
      w_ev_S4_1e_ySpd = $7E069E            
      w_ev_S4_20 = $7E06A0                 
      w_ev_S4_22 = $7E06A2                 
      w_ev_S4_24 = $7E06A4                 
      w_ev_S4_26_SpriteAdr = $7E06A6       
      w_ev_S4_28_HitboxXpos = $7E06A8      
      w_ev_S4_2a_HitboxYpos = $7E06AA      
      w_ev_S4_2c_MovFlagXY = $7E06AC       
      w_ev_S4_2e_HitboxFlag = $7E06AE      
      w_ev_S4_30_mask = $7E06B0            
      w_ev_S4_32 = $7E06B2                 
      w_ev_S4_34 = $7E06B4                 
      w_ev_S4_36 = $7E06B6                 
      w_ev_S4_38 = $7E06B8                 
      w_ev_S4_3a = $7E06BA                 
      w_ev_S4_3c = $7E06BC                 
      w_ev_S4_3e = $7E06BE                 
      w_ev_S5_00_sprite = $7E06C0          
      w_ev_S5_02_pri_attri = $7E06C2       
      w_ev_S5_04_flip_mirror_attri = $7E06C4
      w_ev_S5_06_health = $7E06C6          
      w_ev_S5_08_xPosSub = $7E06C8         
      w_ev_S5_0a_xPos = $7E06CA            
      w_ev_S5_0c_yPosSub = $7E06CC         
      w_ev_S5_0e_yPos = $7E06CE            
      w_ev_S5_10_ID = $7E06D0              
      w_ev_S5_12_state = $7E06D2           
      w_ev_S5_14_subId = $7E06D4           
      w_ev_S5_16_hitStunCount = $7E06D6    
      w_ev_S5_18_xSpdSub = $7E06D8         
      w_ev_S5_1a_xSpd = $7E06DA            
      w_ev_S5_1c_ySpdSub = $7E06DC         
      w_ev_S5_1e_ySpd = $7E06DE            
      w_ev_S5_20 = $7E06E0                 
      w_ev_S5_22 = $7E06E2                 
      w_ev_S5_24 = $7E06E4                 
      w_ev_S5_26_SpriteAdr = $7E06E6       
      w_ev_S5_28_HitboxXpos = $7E06E8      
      w_ev_S5_2a_HitboxYpos = $7E06EA      
      w_ev_S5_2c_MovFlagXY = $7E06EC       
      w_ev_S5_2e_HitboxFlag = $7E06EE      
      w_ev_S5_30_mask = $7E06F0            
      w_ev_S5_32 = $7E06F2                 
      w_ev_S5_34 = $7E06F4                 
      w_ev_S5_36 = $7E06F6                 
      w_ev_S5_38 = $7E06F8                 
      w_ev_S5_3a = $7E06FA                 
      w_ev_S5_3c = $7E06FC                 
      w_ev_S5_3e = $7E06FE                 
      w_ev_S6_00_sprite = $7E0700          
      w_ev_S6_02_pri_attri = $7E0702       
      w_ev_S6_04_flip_mirror_attri = $7E0704
      w_ev_S6_06_health = $7E0706          
      w_ev_S6_08_xPosSub = $7E0708         
      w_ev_S6_0a_xPos = $7E070A            
      w_ev_S6_0c_yPosSub = $7E070C         
      w_ev_S6_0e_yPos = $7E070E            
      w_ev_S6_10_ID = $7E0710              
      w_ev_S6_12_state = $7E0712           
      w_ev_S6_14_subId = $7E0714           
      w_ev_S6_16_hitStunCount = $7E0716    
      w_ev_S6_18_xSpdSub = $7E0718         
      w_ev_S6_1a_xSpd = $7E071A            
      w_ev_S6_1c_ySpdSub = $7E071C         
      w_ev_S6_1e_ySpd = $7E071E            
      w_ev_S6_20 = $7E0720                 
      w_ev_S6_22 = $7E0722                 
      w_ev_S6_24 = $7E0724                 
      w_ev_S6_26_SpriteAdr = $7E0726       
      w_ev_S6_28_HitboxXpos = $7E0728      
      w_ev_S6_2a_HitboxYpos = $7E072A      
      w_ev_S6_2c_MovFlagXY = $7E072C       
      w_ev_S6_2e_HitboxFlag = $7E072E      
      w_ev_S6_30_mask = $7E0730            
      w_ev_S6_32 = $7E0732                 
      w_ev_S6_34 = $7E0734                 
      w_ev_S6_36 = $7E0736                 
      w_ev_S6_38 = $7E0738                 
      w_ev_S6_3a = $7E073A                 
      w_ev_S6_3c = $7E073C                 
      w_ev_S6_3e = $7E073E                 
      w_ev_S7_00_sprite = $7E0740          
      w_ev_S7_02_pri_attri = $7E0742       
      w_ev_S7_04_flip_mirror_attri = $7E0744
      w_ev_S7_06_health = $7E0746          
      w_ev_S7_08_xPosSub = $7E0748         
      w_ev_S7_0a_xPos = $7E074A            
      w_ev_S7_0c_yPosSub = $7E074C         
      w_ev_S7_0e_yPos = $7E074E            
      w_ev_S7_10_ID = $7E0750              
      w_ev_S7_12_state = $7E0752           
      w_ev_S7_14_subId = $7E0754           
      w_ev_S7_16_hitStunCount = $7E0756    
      w_ev_S7_18_xSpdSub = $7E0758         
      w_ev_S7_1a_xSpd = $7E075A            
      w_ev_S7_1c_ySpdSub = $7E075C         
      w_ev_S7_1e_ySpd = $7E075E            
      w_ev_S7_20 = $7E0760                 
      w_ev_S7_22 = $7E0762                 
      w_ev_S7_24 = $7E0764                 
      w_ev_S7_26_SpriteAdr = $7E0766       
      w_ev_S7_28_HitboxXpos = $7E0768      
      w_ev_S7_2a_HitboxYpos = $7E076A      
      w_ev_S7_2c_MovFlagXY = $7E076C       
      w_ev_S7_2e_HitboxFlag = $7E076E      
      w_ev_S7_30_mask = $7E0770            
      w_ev_S7_32 = $7E0772                 
      w_ev_S7_34 = $7E0774                 
      w_ev_S7_36 = $7E0776                 
      w_ev_S7_38 = $7E0778                 
      w_ev_S7_3a = $7E077A                 
      w_ev_S7_3c = $7E077C                 
      w_ev_S7_3e = $7E077E                 
      w_ev_S8_00_sprite = $7E0780          
      w_ev_S8_02_pri_attri = $7E0782       
      w_ev_S8_04_flip_mirror_attri = $7E0784
      w_ev_S8_06_health = $7E0786          
      w_ev_S8_08_xPosSub = $7E0788         
      w_ev_S8_0a_xPos = $7E078A            
      w_ev_S8_0c_yPosSub = $7E078C         
      w_ev_S8_0e_yPos = $7E078E            
      w_ev_S8_10_ID = $7E0790              
      w_ev_S8_12_state = $7E0792           
      w_ev_S8_14_subId = $7E0794           
      w_ev_S8_16_hitStunCount = $7E0796    
      w_ev_S8_18_xSpdSub = $7E0798         
      w_ev_S8_1a_xSpd = $7E079A            
      w_ev_S8_1c_ySpdSub = $7E079C         
      w_ev_S8_1e_ySpd = $7E079E            
      w_ev_S8_20 = $7E07A0                 
      w_ev_S8_22 = $7E07A2                 
      w_ev_S8_24 = $7E07A4                 
      w_ev_S8_26_SpriteAdr = $7E07A6       
      w_ev_S8_28_HitboxXpos = $7E07A8      
      w_ev_S8_2a_HitboxYpos = $7E07AA      
      w_ev_S8_2c_MovFlagXY = $7E07AC       
      w_ev_S8_2e_HitboxFlag = $7E07AE      
      w_ev_S8_30_mask = $7E07B0            
      w_ev_S8_32 = $7E07B2                 
      w_ev_S8_34 = $7E07B4                 
      w_ev_S8_36 = $7E07B6                 
      w_ev_S8_38 = $7E07B8                 
      w_ev_S8_3a = $7E07BA                 
      w_ev_S8_3c = $7E07BC                 
      w_ev_S8_3e = $7E07BE                 
      w_ev_S9_00_sprite = $7E07C0          
      w_ev_S9_02_pri_attri = $7E07C2       
      w_ev_S9_04_flip_mirror_attri = $7E07C4
      w_ev_S9_06_health = $7E07C6          
      w_ev_S9_08_xPosSub = $7E07C8         
      w_ev_S9_0a_xPos = $7E07CA            
      w_ev_S9_0c_yPosSub = $7E07CC         
      w_ev_S9_0e_yPos = $7E07CE            
      w_ev_S9_10_ID = $7E07D0              
      w_ev_S9_12_state = $7E07D2           
      w_ev_S9_14_subId = $7E07D4           
      w_ev_S9_16_hitStunCount = $7E07D6    
      w_ev_S9_18_xSpdSub = $7E07D8         
      w_ev_S9_1a_xSpd = $7E07DA            
      w_ev_S9_1c_ySpdSub = $7E07DC         
      w_ev_S9_1e_ySpd = $7E07DE            
      w_ev_S9_20 = $7E07E0                 
      w_ev_S9_22 = $7E07E2                 
      w_ev_S9_24 = $7E07E4                 
      w_ev_S9_26_SpriteAdr = $7E07E6       
      w_ev_S9_28_HitboxXpos = $7E07E8      
      w_ev_S9_2a_HitboxYpos = $7E07EA      
      w_ev_S9_2c_MovFlagXY = $7E07EC       
      w_ev_S9_2e_HitboxFlag = $7E07EE      
      w_ev_S9_30_mask = $7E07F0            
      w_ev_S9_32 = $7E07F2                 
      w_ev_S9_34 = $7E07F4                 
      w_ev_S9_36 = $7E07F6                 
      w_ev_S9_38 = $7E07F8                 
      w_ev_S9_3a = $7E07FA                 
      w_ev_S9_3c = $7E07FC                 
      w_ev_S9_3e = $7E07FE                 
      w_ev_SA_00_sprite = $7E0800          
      w_ev_SA_02_pri_attri = $7E0802       
      w_ev_SA_04_flip_mirror_attri = $7E0804
      w_ev_SA_06_health = $7E0806          
      w_ev_SA_08_xPosSub = $7E0808         
      w_ev_SA_0a_xPos = $7E080A            
      w_ev_SA_0c_yPosSub = $7E080C         
      w_ev_SA_0e_yPos = $7E080E            
      w_ev_SA_10_ID = $7E0810              
      w_ev_SA_12_state = $7E0812           
      w_ev_SA_14_subId = $7E0814           
      w_ev_SA_16_hitStunCount = $7E0816    
      w_ev_SA_18_xSpdSub = $7E0818         
      w_ev_SA_1a_xSpd = $7E081A            
      w_ev_SA_1c_ySpdSub = $7E081C         
      w_ev_SA_1e_ySpd = $7E081E            
      w_ev_SA_20 = $7E0820                 
      w_ev_SA_22 = $7E0822                 
      w_ev_SA_24 = $7E0824                 
      w_ev_SA_26_SpriteAdr = $7E0826       
      w_ev_SA_28_HitboxXpos = $7E0828      
      w_ev_SA_2a_HitboxYpos = $7E082A      
      w_ev_SA_2c_MovFlagXY = $7E082C       
      w_ev_SA_2e_HitboxFlag = $7E082E      
      w_ev_SA_30_mask = $7E0830            
      w_ev_SA_32 = $7E0832                 
      w_ev_SA_34 = $7E0834                 
      w_ev_SA_36 = $7E0836                 
      w_ev_SA_38 = $7E0838                 
      w_ev_SA_3a = $7E083A                 
      w_ev_SA_3c = $7E083C                 
      w_ev_SA_3e = $7E083E                 
      w_ev_SB_00_sprite = $7E0840          
      w_ev_SB_02_pri_attri = $7E0842       
      w_ev_SB_04_flip_mirror_attri = $7E0844
      w_ev_SB_06_health = $7E0846          
      w_ev_SB_08_xPosSub = $7E0848         
      w_ev_SB_0a_xPos = $7E084A            
      w_ev_SB_0c_yPosSub = $7E084C         
      w_ev_SB_0e_yPos = $7E084E            
      w_ev_SB_10_ID = $7E0850              
      w_ev_SB_12_state = $7E0852           
      w_ev_SB_14_subId = $7E0854           
      w_ev_SB_16_hitStunCount = $7E0856    
      w_ev_SB_18_xSpdSub = $7E0858         
      w_ev_SB_1a_xSpd = $7E085A            
      w_ev_SB_1c_ySpdSub = $7E085C         
      w_ev_SB_1e_ySpd = $7E085E            
      w_ev_SB_20 = $7E0860                 
      w_ev_SB_22 = $7E0862                 
      w_ev_SB_24 = $7E0864                 
      w_ev_SB_26_SpriteAdr = $7E0866       
      w_ev_SB_28_HitboxXpos = $7E0868      
      w_ev_SB_2a_HitboxYpos = $7E086A      
      w_ev_SB_2c_MovFlagXY = $7E086C       
      w_ev_SB_2e_HitboxFlag = $7E086E      
      w_ev_SB_30_mask = $7E0870            
      w_ev_SB_32 = $7E0872                 
      w_ev_SB_34 = $7E0874                 
      w_ev_SB_36 = $7E0876                 
      w_ev_SB_38 = $7E0878                 
      w_ev_SB_3a = $7E087A                 
      w_ev_SB_3c = $7E087C                 
      w_ev_SB_3e = $7E087E                 
      w_ev_SC_00_sprite = $7E0880          
      w_ev_SC_02_pri_attri = $7E0882       
      w_ev_SC_04_flip_mirror_attri = $7E0884
      w_ev_SC_06_health = $7E0886          
      w_ev_SC_08_xPosSub = $7E0888         
      w_ev_SC_0a_xPos = $7E088A            
      w_ev_SC_0c_yPosSub = $7E088C         
      w_ev_SC_0e_yPos = $7E088E            
      w_ev_SC_10_ID = $7E0890              
      w_ev_SC_12_state = $7E0892           
      w_ev_SC_14_subId = $7E0894           
      w_ev_SC_16_hitStunCount = $7E0896    
      w_ev_SC_18_xSpdSub = $7E0898         
      w_ev_SC_1a_xSpd = $7E089A            
      w_ev_SC_1c_ySpdSub = $7E089C         
      w_ev_SC_1e_ySpd = $7E089E            
      w_ev_SC_20 = $7E08A0                 
      w_ev_SC_22 = $7E08A2                 
      w_ev_SC_24 = $7E08A4                 
      w_ev_SC_26_SpriteAdr = $7E08A6       
      w_ev_SC_28_HitboxXpos = $7E08A8      
      w_ev_SC_2a_HitboxYpos = $7E08AA      
      w_ev_SC_2c_MovFlagXY = $7E08AC       
      w_ev_SC_2e_HitboxFlag = $7E08AE      
      w_ev_SC_30_mask = $7E08B0            
      w_ev_SC_32 = $7E08B2                 
      w_ev_SC_34 = $7E08B4                 
      w_ev_SC_36 = $7E08B6                 
      w_ev_SC_38 = $7E08B8                 
      w_ev_SC_3a = $7E08BA                 
      w_ev_SC_3c = $7E08BC                 
      w_ev_SC_3e = $7E08BE                 
      w_ev_SD_00_sprite = $7E08C0          
      w_ev_SD_02_pri_attri = $7E08C2       
      w_ev_SD_04_flip_mirror_attri = $7E08C4
      w_ev_SD_06_health = $7E08C6          
      w_ev_SD_08_xPosSub = $7E08C8         
      w_ev_SD_0a_xPos = $7E08CA            
      w_ev_SD_0c_yPosSub = $7E08CC         
      w_ev_SD_0e_yPos = $7E08CE            
      w_ev_SD_10_ID = $7E08D0              
      w_ev_SD_12_state = $7E08D2           
      w_ev_SD_14_subId = $7E08D4           
      w_ev_SD_16_hitStunCount = $7E08D6    
      w_ev_SD_18_xSpdSub = $7E08D8         
      w_ev_SD_1a_xSpd = $7E08DA            
      w_ev_SD_1c_ySpdSub = $7E08DC         
      w_ev_SD_1e_ySpd = $7E08DE            
      w_ev_SD_20 = $7E08E0                 
      w_ev_SD_22 = $7E08E2                 
      w_ev_SD_24 = $7E08E4                 
      w_ev_SD_26_SpriteAdr = $7E08E6       
      w_ev_SD_28_HitboxXpos = $7E08E8      
      w_ev_SD_2a_HitboxYpos = $7E08EA      
      w_ev_SD_2c_MovFlagXY = $7E08EC       
      w_ev_SD_2e_HitboxFlag = $7E08EE      
      w_ev_SD_30_mask = $7E08F0            
      w_ev_SD_32 = $7E08F2                 
      w_ev_SD_34 = $7E08F4                 
      w_ev_SD_36 = $7E08F6                 
      w_ev_SD_38 = $7E08F8                 
      w_ev_SD_3a = $7E08FA                 
      w_ev_SD_3c = $7E08FC                 
      w_ev_SD_3e = $7E08FE                 
      w_ev_SE_00_sprite = $7E0900          
      w_ev_SE_02_pri_attri = $7E0902       
      w_ev_SE_04_flip_mirror_attri = $7E0904
      w_ev_SE_06_health = $7E0906          
      w_ev_SE_08_xPosSub = $7E0908         
      w_ev_SE_0a_xPos = $7E090A            
      w_ev_SE_0c_yPosSub = $7E090C         
      w_ev_SE_0e_yPos = $7E090E            
      w_ev_SE_10_ID = $7E0910              
      w_ev_SE_12_state = $7E0912           
      w_ev_SE_14_subId = $7E0914           
      w_ev_SE_16_hitStunCount = $7E0916    
      w_ev_SE_18_xSpdSub = $7E0918         
      w_ev_SE_1a_xSpd = $7E091A            
      w_ev_SE_1c_ySpdSub = $7E091C         
      w_ev_SE_1e_ySpd = $7E091E            
      w_ev_SE_20 = $7E0920                 
      w_ev_SE_22 = $7E0922                 
      w_ev_SE_24 = $7E0924                 
      w_ev_SE_26_SpriteAdr = $7E0926       
      w_ev_SE_28_HitboxXpos = $7E0928      
      w_ev_SE_2a_HitboxYpos = $7E092A      
      w_ev_SE_2c_MovFlagXY = $7E092C       
      w_ev_SE_2e_HitboxFlag = $7E092E      
      w_ev_SE_30_mask = $7E0930            
      w_ev_SE_32 = $7E0932                 
      w_ev_SE_34 = $7E0934                 
      w_ev_SE_36 = $7E0936                 
      w_ev_SE_38 = $7E0938                 
      w_ev_SE_3a = $7E093A                 
      w_ev_SE_3c = $7E093C                 
      w_ev_SE_3e = $7E093E                 
      w_ev_SF_00_sprite = $7E0940          
      w_ev_SF_02_pri_attri = $7E0942       
      w_ev_SF_04_flip_mirror_attri = $7E0944
      w_ev_SF_06_health = $7E0946          
      w_ev_SF_08_xPosSub = $7E0948         
      w_ev_SF_0a_xPos = $7E094A            
      w_ev_SF_0c_yPosSub = $7E094C         
      w_ev_SF_0e_yPos = $7E094E            
      w_ev_SF_10_ID = $7E0950              
      w_ev_SF_12_state = $7E0952           
      w_ev_SF_14_subId = $7E0954           
      w_ev_SF_16_hitStunCount = $7E0956    
      w_ev_SF_18_xSpdSub = $7E0958         
      w_ev_SF_1a_xSpd = $7E095A            
      w_ev_SF_1c_ySpdSub = $7E095C         
      w_ev_SF_1e_ySpd = $7E095E            
      w_ev_SF_20 = $7E0960                 
      w_ev_SF_22 = $7E0962                 
      w_ev_SF_24 = $7E0964                 
      w_ev_SF_26_SpriteAdr = $7E0966       
      w_ev_SF_28_HitboxXpos = $7E0968      
      w_ev_SF_2a_HitboxYpos = $7E096A      
      w_ev_SF_2c_MovFlagXY = $7E096C       
      w_ev_SF_2e_HitboxFlag = $7E096E      
      w_ev_SF_30_mask = $7E0970            
      w_ev_SF_32 = $7E0972                 
      w_ev_SF_34 = $7E0974                 
      w_ev_SF_36 = $7E0976                 
      w_ev_SF_38 = $7E0978                 
      w_ev_SF_3a = $7E097A                 
      w_ev_SF_3c = $7E097C                 
      w_ev_SF_3e = $7E097E                 
      w_ev_S10_00_sprite = $7E0980         
      w_ev_S10_02_pri_attri = $7E0982      
      w_ev_S10_04_flip_mirror_attri = $7E0984
      w_ev_S10_06_health = $7E0986         
      w_ev_S10_08_xPosSub = $7E0988        
      w_ev_S10_0a_xPos = $7E098A           
      w_ev_S10_0c_yPosSub = $7E098C        
      w_ev_S10_0e_yPos = $7E098E           
      w_ev_S10_10_ID = $7E0990             
      w_ev_S10_12_state = $7E0992          
      w_ev_S10_14_subId = $7E0994          
      w_ev_S10_16_hitStunCount = $7E0996   
      w_ev_S10_18_xSpdSub = $7E0998        
      w_ev_S10_1a_xSpd = $7E099A           
      w_ev_S10_1c_ySpdSub = $7E099C        
      w_ev_S10_1e_ySpd = $7E099E           
      w_ev_S10_20 = $7E09A0                
      w_ev_S10_22 = $7E09A2                
      w_ev_S10_24 = $7E09A4                
      w_ev_S10_26_SpriteAdr = $7E09A6      
      w_ev_S10_28_HitboxXpos = $7E09A8     
      w_ev_S10_2a_HitboxYpos = $7E09AA     
      w_ev_S10_2c_MovFlagXY = $7E09AC      
      w_ev_S10_2e_HitboxFlag = $7E09AE     
      w_ev_S10_30_mask = $7E09B0           
      w_ev_S10_32 = $7E09B2                
      w_ev_S10_34 = $7E09B4                
      w_ev_S10_36 = $7E09B6                
      w_ev_S10_38 = $7E09B8                
      w_ev_S10_3a = $7E09BA                
      w_ev_S10_3c = $7E09BC                
      w_ev_S10_3e = $7E09BE                
      w_ev_S11_00_sprite = $7E09C0         
      w_ev_S11_02_pri_attri = $7E09C2      
      w_ev_S11_04_flip_mirror_attri = $7E09C4
      w_ev_S11_06_health = $7E09C6         
      w_ev_S11_08_xPosSub = $7E09C8        
      w_ev_S11_0a_xPos = $7E09CA           
      w_ev_S11_0c_yPosSub = $7E09CC        
      w_ev_S11_0e_yPos = $7E09CE           
      w_ev_S11_10_ID = $7E09D0             
      w_ev_S11_12_state = $7E09D2          
      w_ev_S11_14_subId = $7E09D4          
      w_ev_S11_16_hitStunCount = $7E09D6   
      w_ev_S11_18_xSpdSub = $7E09D8        
      w_ev_S11_1a_xSpd = $7E09DA           
      w_ev_S11_1c_ySpdSub = $7E09DC        
      w_ev_S11_1e_ySpd = $7E09DE           
      w_ev_S11_20 = $7E09E0                
      w_ev_S11_22 = $7E09E2                
      w_ev_S11_24 = $7E09E4                
      w_ev_S11_26_SpriteAdr = $7E09E6      
      w_ev_S11_28_HitboxXpos = $7E09E8     
      w_ev_S11_2a_HitboxYpos = $7E09EA     
      w_ev_S11_2c_MovFlagXY = $7E09EC      
      w_ev_S11_2e_HitboxFlag = $7E09EE     
      w_ev_S11_30_mask = $7E09F0           
      w_ev_S11_32 = $7E09F2                
      w_ev_S11_34 = $7E09F4                
      w_ev_S11_36 = $7E09F6                
      w_ev_S11_38 = $7E09F8                
      w_ev_S11_3a = $7E09FA                
      w_ev_S11_3c = $7E09FC                
      w_ev_S11_3e = $7E09FE                
      w_ev_S12_00_sprite = $7E0A00         
      w_ev_S12_02_pri_attri = $7E0A02      
      w_ev_S12_04_flip_mirror_attri = $7E0A04
      w_ev_S12_06_health = $7E0A06         
      w_ev_S12_08_xPosSub = $7E0A08        
      w_ev_S12_0a_xPos = $7E0A0A           
      w_ev_S12_0c_yPosSub = $7E0A0C        
      w_ev_S12_0e_yPos = $7E0A0E           
      w_ev_S12_10_ID = $7E0A10             
      w_ev_S12_12_state = $7E0A12          
      w_ev_S12_14_subId = $7E0A14          
      w_ev_S12_16_hitStunCount = $7E0A16   
      w_ev_S12_18_xSpdSub = $7E0A18        
      w_ev_S12_1a_xSpd = $7E0A1A           
      w_ev_S12_1c_ySpdSub = $7E0A1C        
      w_ev_S12_1e_ySpd = $7E0A1E           
      w_ev_S12_20 = $7E0A20                
      w_ev_S12_22 = $7E0A22                
      w_ev_S12_24 = $7E0A24                
      w_ev_S12_26_SpriteAdr = $7E0A26      
      w_ev_S12_28_HitboxXpos = $7E0A28     
      w_ev_S12_2a_HitboxYpos = $7E0A2A     
      w_ev_S12_2c_MovFlagXY = $7E0A2C      
      w_ev_S12_2e_HitboxFlag = $7E0A2E     
      w_ev_S12_30_mask = $7E0A30           
      w_ev_S12_32 = $7E0A32                
      w_ev_S12_34 = $7E0A34                
      w_ev_S12_36 = $7E0A36                
      w_ev_S12_38 = $7E0A38                
      w_ev_S12_3a = $7E0A3A                
      w_ev_S12_3c = $7E0A3C                
      w_ev_S12_3e = $7E0A3E                
      w_ev_S13_00_sprite = $7E0A40         
      w_ev_S13_02_pri_attri = $7E0A42      
      w_ev_S13_04_flip_mirror_attri = $7E0A44
      w_ev_S13_06_health = $7E0A46         
      w_ev_S13_08_xPosSub = $7E0A48        
      w_ev_S13_0a_xPos = $7E0A4A           
      w_ev_S13_0c_yPosSub = $7E0A4C        
      w_ev_S13_0e_yPos = $7E0A4E           
      w_ev_S13_10_ID = $7E0A50             
      w_ev_S13_12_state = $7E0A52          
      w_ev_S13_14_subId = $7E0A54          
      w_ev_S13_16_hitStunCount = $7E0A56   
      w_ev_S13_18_xSpdSub = $7E0A58        
      w_ev_S13_1a_xSpd = $7E0A5A           
      w_ev_S13_1c_ySpdSub = $7E0A5C        
      w_ev_S13_1e_ySpd = $7E0A5E           
      w_ev_S13_20 = $7E0A60                
      w_ev_S13_22 = $7E0A62                
      w_ev_S13_24 = $7E0A64                
      w_ev_S13_26_SpriteAdr = $7E0A66      
      w_ev_S13_28_HitboxXpos = $7E0A68     
      w_ev_S13_2a_HitboxYpos = $7E0A6A     
      w_ev_S13_2c_MovFlagXY = $7E0A6C      
      w_ev_S13_2e_HitboxFlag = $7E0A6E     
      w_ev_S13_30_mask = $7E0A70           
      w_ev_S13_32 = $7E0A72                
      w_ev_S13_34 = $7E0A74                
      w_ev_S13_36 = $7E0A76                
      w_ev_S13_38 = $7E0A78                
      w_ev_S13_3a = $7E0A7A                
      w_ev_S13_3c = $7E0A7C                
      w_ev_S13_3e = $7E0A7E                
      w_ev_S14_00_sprite = $7E0A80         
      w_ev_S14_02_pri_attri = $7E0A82      
      w_ev_S14_04_flip_mirror_attri = $7E0A84
      w_ev_S14_06_health = $7E0A86         
      w_ev_S14_08_xPosSub = $7E0A88        
      w_ev_S14_0a_xPos = $7E0A8A           
      w_ev_S14_0c_yPosSub = $7E0A8C        
      w_ev_S14_0e_yPos = $7E0A8E           
      w_ev_S14_10_ID = $7E0A90             
      w_ev_S14_12_state = $7E0A92          
      w_ev_S14_14_subId = $7E0A94          
      w_ev_S14_16_hitStunCount = $7E0A96   
      w_ev_S14_18_xSpdSub = $7E0A98        
      w_ev_S14_1a_xSpd = $7E0A9A           
      w_ev_S14_1c_ySpdSub = $7E0A9C        
      w_ev_S14_1e_ySpd = $7E0A9E           
      w_ev_S14_20 = $7E0AA0                
      w_ev_S14_22 = $7E0AA2                
      w_ev_S14_24 = $7E0AA4                
      w_ev_S14_26_SpriteAdr = $7E0AA6      
      w_ev_S14_28_HitboxXpos = $7E0AA8     
      w_ev_S14_2a_HitboxYpos = $7E0AAA     
      w_ev_S14_2c_MovFlagXY = $7E0AAC      
      w_ev_S14_2e_HitboxFlag = $7E0AAE     
      w_ev_S14_30_mask = $7E0AB0           
      w_ev_S14_32 = $7E0AB2                
      w_ev_S14_34 = $7E0AB4                
      w_ev_S14_36 = $7E0AB6                
      w_ev_S14_38 = $7E0AB8                
      w_ev_S14_3a = $7E0ABA                
      w_ev_S14_3c = $7E0ABC                
      w_ev_S14_3e = $7E0ABE                
      w_ev_S15_00_sprite = $7E0AC0         
      w_ev_S15_02_pri_attri = $7E0AC2      
      w_ev_S15_04_flip_mirror_attri = $7E0AC4
      w_ev_S15_06_health = $7E0AC6         
      w_ev_S15_08_xPosSub = $7E0AC8        
      w_ev_S15_0a_xPos = $7E0ACA           
      w_ev_S15_0c_yPosSub = $7E0ACC        
      w_ev_S15_0e_yPos = $7E0ACE           
      w_ev_S15_10_ID = $7E0AD0             
      w_ev_S15_12_state = $7E0AD2          
      w_ev_S15_14_subId = $7E0AD4          
      w_ev_S15_16_hitStunCount = $7E0AD6   
      w_ev_S15_18_xSpdSub = $7E0AD8        
      w_ev_S15_1a_xSpd = $7E0ADA           
      w_ev_S15_1c_ySpdSub = $7E0ADC        
      w_ev_S15_1e_ySpd = $7E0ADE           
      w_ev_S15_20 = $7E0AE0                
      w_ev_S15_22 = $7E0AE2                
      w_ev_S15_24 = $7E0AE4                
      w_ev_S15_26_SpriteAdr = $7E0AE6      
      w_ev_S15_28_HitboxXpos = $7E0AE8     
      w_ev_S15_2a_HitboxYpos = $7E0AEA     
      w_ev_S15_2c_MovFlagXY = $7E0AEC      
      w_ev_S15_2e_HitboxFlag = $7E0AEE     
      w_ev_S15_30_mask = $7E0AF0           
      w_ev_S15_32 = $7E0AF2                
      w_ev_S15_34 = $7E0AF4                
      w_ev_S15_36 = $7E0AF6                
      w_ev_S15_38 = $7E0AF8                
      w_ev_S15_3a = $7E0AFA                
      w_ev_S15_3c = $7E0AFC                
      w_ev_S15_3e = $7E0AFE                
      w_ev_S16_00_sprite = $7E0B00         
      w_ev_S16_02_pri_attri = $7E0B02      
      w_ev_S16_04_flip_mirror_attri = $7E0B04
      w_ev_S16_06_health = $7E0B06         
      w_ev_S16_08_xPosSub = $7E0B08        
      w_ev_S16_0a_xPos = $7E0B0A           
      w_ev_S16_0c_yPosSub = $7E0B0C        
      w_ev_S16_0e_yPos = $7E0B0E           
      w_ev_S16_10_ID = $7E0B10             
      w_ev_S16_12_state = $7E0B12          
      w_ev_S16_14_subId = $7E0B14          
      w_ev_S16_16_hitStunCount = $7E0B16   
      w_ev_S16_18_xSpdSub = $7E0B18        
      w_ev_S16_1a_xSpd = $7E0B1A           
      w_ev_S16_1c_ySpdSub = $7E0B1C        
      w_ev_S16_1e_ySpd = $7E0B1E           
      w_ev_S16_20 = $7E0B20                
      w_ev_S16_22 = $7E0B22                
      w_ev_S16_24 = $7E0B24                
      w_ev_S16_26_SpriteAdr = $7E0B26      
      w_ev_S16_28_HitboxXpos = $7E0B28     
      w_ev_S16_2a_HitboxYpos = $7E0B2A     
      w_ev_S16_2c_MovFlagXY = $7E0B2C      
      w_ev_S16_2e_HitboxFlag = $7E0B2E     
      w_ev_S16_30_mask = $7E0B30           
      w_ev_S16_32 = $7E0B32                
      w_ev_S16_34 = $7E0B34                
      w_ev_S16_36 = $7E0B36                
      w_ev_S16_38 = $7E0B38                
      w_ev_S16_3a = $7E0B3A                
      w_ev_S16_3c = $7E0B3C                
      w_ev_S16_3e = $7E0B3E                
      w_ev_S17_00_sprite = $7E0B40         
      w_ev_S17_02_pri_attri = $7E0B42      
      w_ev_S17_04_flip_mirror_attri = $7E0B44
      w_ev_S17_06_health = $7E0B46         
      w_ev_S17_08_xPosSub = $7E0B48        
      w_ev_S17_0a_xPos = $7E0B4A           
      w_ev_S17_0c_yPosSub = $7E0B4C        
      w_ev_S17_0e_yPos = $7E0B4E           
      w_ev_S17_10_ID = $7E0B50             
      w_ev_S17_12_state = $7E0B52          
      w_ev_S17_14_subId = $7E0B54          
      w_ev_S17_16_hitStunCount = $7E0B56   
      w_ev_S17_18_xSpdSub = $7E0B58        
      w_ev_S17_1a_xSpd = $7E0B5A           
      w_ev_S17_1c_ySpdSub = $7E0B5C        
      w_ev_S17_1e_ySpd = $7E0B5E           
      w_ev_S17_20 = $7E0B60                
      w_ev_S17_22 = $7E0B62                
      w_ev_S17_24 = $7E0B64                
      w_ev_S17_26_SpriteAdr = $7E0B66      
      w_ev_S17_28_HitboxXpos = $7E0B68     
      w_ev_S17_2a_HitboxYpos = $7E0B6A     
      w_ev_S17_2c_MovFlagXY = $7E0B6C      
      w_ev_S17_2e_HitboxFlag = $7E0B6E     
      w_ev_S17_30_mask = $7E0B70           
      w_ev_S17_32 = $7E0B72                
      w_ev_S17_34 = $7E0B74                
      w_ev_S17_36 = $7E0B76                
      w_ev_S17_38 = $7E0B78                
      w_ev_S17_3a = $7E0B7A                
      w_ev_S17_3c = $7E0B7C                
      w_ev_S17_3e = $7E0B7E                
      w_ev_S18_00_sprite = $7E0B80         
      w_ev_S18_02_pri_attri = $7E0B82      
      w_ev_S18_04_flip_mirror_attri = $7E0B84
      w_ev_S18_06_health = $7E0B86         
      w_ev_S18_08_xPosSub = $7E0B88        
      w_ev_S18_0a_xPos = $7E0B8A           
      w_ev_S18_0c_yPosSub = $7E0B8C        
      w_ev_S18_0e_yPos = $7E0B8E           
      w_ev_S18_10_ID = $7E0B90             
      w_ev_S18_12_state = $7E0B92          
      w_ev_S18_14_subId = $7E0B94          
      w_ev_S18_16_hitStunCount = $7E0B96   
      w_ev_S18_18_xSpdSub = $7E0B98        
      w_ev_S18_1a_xSpd = $7E0B9A           
      w_ev_S18_1c_ySpdSub = $7E0B9C        
      w_ev_S18_1e_ySpd = $7E0B9E           
      w_ev_S18_20 = $7E0BA0                
      w_ev_S18_22 = $7E0BA2                
      w_ev_S18_24 = $7E0BA4                
      w_ev_S18_26_SpriteAdr = $7E0BA6      
      w_ev_S18_28_HitboxXpos = $7E0BA8     
      w_ev_S18_2a_HitboxYpos = $7E0BAA     
      w_ev_S18_2c_MovFlagXY = $7E0BAC      
      w_ev_S18_2e_HitboxFlag = $7E0BAE     
      w_ev_S18_30_mask = $7E0BB0           
      w_ev_S18_32 = $7E0BB2                
      w_ev_S18_34 = $7E0BB4                
      w_ev_S18_36 = $7E0BB6                
      w_ev_S18_38 = $7E0BB8                
      w_ev_S18_3a = $7E0BBA                
      w_ev_S18_3c = $7E0BBC                
      w_ev_S18_3e = $7E0BBE                
      w_ev_S19_00_sprite = $7E0BC0         
      w_ev_S19_02_pri_attri = $7E0BC2      
      w_ev_S19_04_flip_mirror_attri = $7E0BC4
      w_ev_S19_06_health = $7E0BC6         
      w_ev_S19_08_xPosSub = $7E0BC8        
      w_ev_S19_0a_xPos = $7E0BCA           
      w_ev_S19_0c_yPosSub = $7E0BCC        
      w_ev_S19_0e_yPos = $7E0BCE           
      w_ev_S19_10_ID = $7E0BD0             
      w_ev_S19_12_state = $7E0BD2          
      w_ev_S19_14_subId = $7E0BD4          
      w_ev_S19_16_hitStunCount = $7E0BD6   
      w_ev_S19_18_xSpdSub = $7E0BD8        
      w_ev_S19_1a_xSpd = $7E0BDA           
      w_ev_S19_1c_ySpdSub = $7E0BDC        
      w_ev_S19_1e_ySpd = $7E0BDE           
      w_ev_S19_20 = $7E0BE0                
      w_ev_S19_22 = $7E0BE2                
      w_ev_S19_24 = $7E0BE4                
      w_ev_S19_26_SpriteAdr = $7E0BE6      
      w_ev_S19_28_HitboxXpos = $7E0BE8     
      w_ev_S19_2a_HitboxYpos = $7E0BEA     
      w_ev_S19_2c_MovFlagXY = $7E0BEC      
      w_ev_S19_2e_HitboxFlag = $7E0BEE     
      w_ev_S19_30_mask = $7E0BF0           
      w_ev_S19_32 = $7E0BF2                
      w_ev_S19_34 = $7E0BF4                
      w_ev_S19_36 = $7E0BF6                
      w_ev_S19_38 = $7E0BF8                
      w_ev_S19_3a = $7E0BFA                
      w_ev_S19_3c = $7E0BFC                
      w_ev_S19_3e = $7E0BFE                
      w_ev_S1A_00_sprite = $7E0C00         
      w_ev_S1A_02_pri_attri = $7E0C02      
      w_ev_S1A_04_flip_mirror_attri = $7E0C04
      w_ev_S1A_06_health = $7E0C06         
      w_ev_S1A_08_xPosSub = $7E0C08        
      w_ev_S1A_0a_xPos = $7E0C0A           
      w_ev_S1A_0c_yPosSub = $7E0C0C        
      w_ev_S1A_0e_yPos = $7E0C0E           
      w_ev_S1A_10_ID = $7E0C10             
      w_ev_S1A_12_state = $7E0C12          
      w_ev_S1A_14_subId = $7E0C14          
      w_ev_S1A_16_hitStunCount = $7E0C16   
      w_ev_S1A_18_xSpdSub = $7E0C18        
      w_ev_S1A_1a_xSpd = $7E0C1A           
      w_ev_S1A_1c_ySpdSub = $7E0C1C        
      w_ev_S1A_1e_ySpd = $7E0C1E           
      w_ev_S1A_20 = $7E0C20                
      w_ev_S1A_22 = $7E0C22                
      w_ev_S1A_24 = $7E0C24                
      w_ev_S1A_26_SpriteAdr = $7E0C26      
      w_ev_S1A_28_HitboxXpos = $7E0C28     
      w_ev_S1A_2a_HitboxYpos = $7E0C2A     
      w_ev_S1A_2c_MovFlagXY = $7E0C2C      
      w_ev_S1A_2e_HitboxFlag = $7E0C2E     
      w_ev_S1A_30_mask = $7E0C30           
      w_ev_S1A_32 = $7E0C32                
      w_ev_S1A_34 = $7E0C34                
      w_ev_S1A_36 = $7E0C36                
      w_ev_S1A_38 = $7E0C38                
      w_ev_S1A_3a = $7E0C3A                
      w_ev_S1A_3c = $7E0C3C                
      w_ev_S1A_3e = $7E0C3E                
      w_ev_S1B_00_sprite = $7E0C40         
      w_ev_S1B_02_pri_attri = $7E0C42      
      w_ev_S1B_04_flip_mirror_attri = $7E0C44
      w_ev_S1B_06_health = $7E0C46         
      w_ev_S1B_08_xPosSub = $7E0C48        
      w_ev_S1B_0a_xPos = $7E0C4A           
      w_ev_S1B_0c_yPosSub = $7E0C4C        
      w_ev_S1B_0e_yPos = $7E0C4E           
      w_ev_S1B_10_ID = $7E0C50             
      w_ev_S1B_12_state = $7E0C52          
      w_ev_S1B_14_subId = $7E0C54          
      w_ev_S1B_16_hitStunCount = $7E0C56   
      w_ev_S1B_18_xSpdSub = $7E0C58        
      w_ev_S1B_1a_xSpd = $7E0C5A           
      w_ev_S1B_1c_ySpdSub = $7E0C5C        
      w_ev_S1B_1e_ySpd = $7E0C5E           
      w_ev_S1B_20 = $7E0C60                
      w_ev_S1B_22 = $7E0C62                
      w_ev_S1B_24 = $7E0C64                
      w_ev_S1B_26_SpriteAdr = $7E0C66      
      w_ev_S1B_28_HitboxXpos = $7E0C68     
      w_ev_S1B_2a_HitboxYpos = $7E0C6A     
      w_ev_S1B_2c_MovFlagXY = $7E0C6C      
      w_ev_S1B_2e_HitboxFlag = $7E0C6E     
      w_ev_S1B_30_mask = $7E0C70           
      w_ev_S1B_32 = $7E0C72                
      w_ev_S1B_34 = $7E0C74                
      w_ev_S1B_36 = $7E0C76                
      w_ev_S1B_38 = $7E0C78                
      w_ev_S1B_3a = $7E0C7A                
      w_ev_S1B_3c = $7E0C7C                
      w_ev_S1B_3e = $7E0C7E                
      w_ev_S1C_00_sprite = $7E0C80         
      w_ev_S1C_02_pri_attri = $7E0C82      
      w_ev_S1C_04_flip_mirror_attri = $7E0C84
      w_ev_S1C_06_health = $7E0C86         
      w_ev_S1C_08_xPosSub = $7E0C88        
      w_ev_S1C_0a_xPos = $7E0C8A           
      w_ev_S1C_0c_yPosSub = $7E0C8C        
      w_ev_S1C_0e_yPos = $7E0C8E           
      w_ev_S1C_10_ID = $7E0C90             
      w_ev_S1C_12_state = $7E0C92          
      w_ev_S1C_14_subId = $7E0C94          
      w_ev_S1C_16_hitStunCount = $7E0C96   
      w_ev_S1C_18_xSpdSub = $7E0C98        
      w_ev_S1C_1a_xSpd = $7E0C9A           
      w_ev_S1C_1c_ySpdSub = $7E0C9C        
      w_ev_S1C_1e_ySpd = $7E0C9E           
      w_ev_S1C_20 = $7E0CA0                
      w_ev_S1C_22 = $7E0CA2                
      w_ev_S1C_24 = $7E0CA4                
      w_ev_S1C_26_SpriteAdr = $7E0CA6      
      w_ev_S1C_28_HitboxXpos = $7E0CA8     
      w_ev_S1C_2a_HitboxYpos = $7E0CAA     
      w_ev_S1C_2c_MovFlagXY = $7E0CAC      
      w_ev_S1C_2e_HitboxFlag = $7E0CAE     
      w_ev_S1C_30_mask = $7E0CB0           
      w_ev_S1C_32 = $7E0CB2                
      w_ev_S1C_34 = $7E0CB4                
      w_ev_S1C_36 = $7E0CB6                
      w_ev_S1C_38 = $7E0CB8                
      w_ev_S1C_3a = $7E0CBA                
      w_ev_S1C_3c = $7E0CBC                
      w_ev_S1C_3e = $7E0CBE                
      w_ev_S1D_00_sprite = $7E0CC0         
      w_ev_S1D_02_pri_attri = $7E0CC2      
      w_ev_S1D_04_flip_mirror_attri = $7E0CC4
      w_ev_S1D_06_health = $7E0CC6         
      w_ev_S1D_08_xPosSub = $7E0CC8        
      w_ev_S1D_0a_xPos = $7E0CCA           
      w_ev_S1D_0c_yPosSub = $7E0CCC        
      w_ev_S1D_0e_yPos = $7E0CCE           
      w_ev_S1D_10_ID = $7E0CD0             
      w_ev_S1D_12_state = $7E0CD2          
      w_ev_S1D_14_subId = $7E0CD4          
      w_ev_S1D_16_hitStunCount = $7E0CD6   
      w_ev_S1D_18_xSpdSub = $7E0CD8        
      w_ev_S1D_1a_xSpd = $7E0CDA           
      w_ev_S1D_1c_ySpdSub = $7E0CDC        
      w_ev_S1D_1e_ySpd = $7E0CDE           
      w_ev_S1D_20 = $7E0CE0                
      w_ev_S1D_22 = $7E0CE2                
      w_ev_S1D_24 = $7E0CE4                
      w_ev_S1D_26_SpriteAdr = $7E0CE6      
      w_ev_S1D_28_HitboxXpos = $7E0CE8     
      w_ev_S1D_2a_HitboxYpos = $7E0CEA     
      w_ev_S1D_2c_MovFlagXY = $7E0CEC      
      w_ev_S1D_2e_HitboxFlag = $7E0CEE     
      w_ev_S1D_30_mask = $7E0CF0           
      w_ev_S1D_32 = $7E0CF2                
      w_ev_S1D_34 = $7E0CF4                
      w_ev_S1D_36 = $7E0CF6                
      w_ev_S1D_38 = $7E0CF8                
      w_ev_S1D_3a = $7E0CFA                
      w_ev_S1D_3c = $7E0CFC                
      w_ev_S1D_3e = $7E0CFE                
      w_ev_S1E_00_sprite = $7E0D00         
      w_ev_S1E_02_pri_attri = $7E0D02      
      w_ev_S1E_04_flip_mirror_attri = $7E0D04
      w_ev_S1E_06_health = $7E0D06         
      w_ev_S1E_08_xPosSub = $7E0D08        
      w_ev_S1E_0a_xPos = $7E0D0A           
      w_ev_S1E_0c_yPosSub = $7E0D0C        
      w_ev_S1E_0e_yPos = $7E0D0E           
      w_ev_S1E_10_ID = $7E0D10             
      w_ev_S1E_12_state = $7E0D12          
      w_ev_S1E_14_subId = $7E0D14          
      w_ev_S1E_16_hitStunCount = $7E0D16   
      w_ev_S1E_18_xSpdSub = $7E0D18        
      w_ev_S1E_1a_xSpd = $7E0D1A           
      w_ev_S1E_1c_ySpdSub = $7E0D1C        
      w_ev_S1E_1e_ySpd = $7E0D1E           
      w_ev_S1E_20 = $7E0D20                
      w_ev_S1E_22 = $7E0D22                
      w_ev_S1E_24 = $7E0D24                
      w_ev_S1E_26_SpriteAdr = $7E0D26      
      w_ev_S1E_28_HitboxXpos = $7E0D28     
      w_ev_S1E_2a_HitboxYpos = $7E0D2A     
      w_ev_S1E_2c_MovFlagXY = $7E0D2C      
      w_ev_S1E_2e_HitboxFlag = $7E0D2E     
      w_ev_S1E_30_mask = $7E0D30           
      w_ev_S1E_32 = $7E0D32                
      w_ev_S1E_34 = $7E0D34                
      w_ev_S1E_36 = $7E0D36                
      w_ev_S1E_38 = $7E0D38                
      w_ev_S1E_3a = $7E0D3A                
      w_ev_S1E_3c = $7E0D3C                
      w_ev_S1E_3e = $7E0D3E                
      w_ev_S1F_00_sprite = $7E0D40         
      w_ev_S1F_02_pri_attri = $7E0D42      
      w_ev_S1F_04_flip_mirror_attri = $7E0D44
      w_ev_S1F_06_health = $7E0D46         
      w_ev_S1F_08_xPosSub = $7E0D48        
      w_ev_S1F_0a_xPos = $7E0D4A           
      w_ev_S1F_0c_yPosSub = $7E0D4C        
      w_ev_S1F_0e_yPos = $7E0D4E           
      w_ev_S1F_10_ID = $7E0D50             
      w_ev_S1F_12_state = $7E0D52          
      w_ev_S1F_14_subId = $7E0D54          
      w_ev_S1F_16_hitStunCount = $7E0D56   
      w_ev_S1F_18_xSpdSub = $7E0D58        
      w_ev_S1F_1a_xSpd = $7E0D5A           
      w_ev_S1F_1c_ySpdSub = $7E0D5C        
      w_ev_S1F_1e_ySpd = $7E0D5E           
      w_ev_S1F_20 = $7E0D60                
      w_ev_S1F_22 = $7E0D62                
      w_ev_S1F_24 = $7E0D64                
      w_ev_S1F_26_SpriteAdr = $7E0D66      
      w_ev_S1F_28_HitboxXpos = $7E0D68     
      w_ev_S1F_2a_HitboxYpos = $7E0D6A     
      w_ev_S1F_2c_MovFlagXY = $7E0D6C      
      w_ev_S1F_2e_HitboxFlag = $7E0D6E     
      w_ev_S1F_30_mask = $7E0D70           
      w_ev_S1F_32 = $7E0D72                
      w_ev_S1F_34 = $7E0D74                
      w_ev_S1F_36 = $7E0D76                
      w_ev_S1F_38 = $7E0D78                
      w_ev_S1F_3a = $7E0D7A                
      w_ev_S1F_3c = $7E0D7C                
      w_ev_S1F_3e = $7E0D7E                
      w_ev_S20_00_sprite = $7E0D80         
      w_ev_S20_02_pri_attri = $7E0D82      
      w_ev_S20_04_flip_mirror_attri = $7E0D84
      w_ev_S20_06_health = $7E0D86         
      w_ev_S20_08_xPosSub = $7E0D88        
      w_ev_S20_0a_xPos = $7E0D8A           
      w_ev_S20_0c_yPosSub = $7E0D8C        
      w_ev_S20_0e_yPos = $7E0D8E           
      w_ev_S20_10_ID = $7E0D90             
      w_ev_S20_12_state = $7E0D92          
      w_ev_S20_14_subId = $7E0D94          
      w_ev_S20_16_hitStunCount = $7E0D96   
      w_ev_S20_18_xSpdSub = $7E0D98        
      w_ev_S20_1a_xSpd = $7E0D9A           
      w_ev_S20_1c_ySpdSub = $7E0D9C        
      w_ev_S20_1e_ySpd = $7E0D9E           
      w_ev_S20_20 = $7E0DA0                
      w_ev_S20_22 = $7E0DA2                
      w_ev_S20_24 = $7E0DA4                
      w_ev_S20_26_SpriteAdr = $7E0DA6      
      w_ev_S20_28_HitboxXpos = $7E0DA8     
      w_ev_S20_2a_HitboxYpos = $7E0DAA     
      w_ev_S20_2c_MovFlagXY = $7E0DAC      
      w_ev_S20_2e_HitboxFlag = $7E0DAE     
      w_ev_S20_30_mask = $7E0DB0           
      w_ev_S20_32 = $7E0DB2                
      w_ev_S20_34 = $7E0DB4                
      w_ev_S20_36 = $7E0DB6                
      w_ev_S20_38 = $7E0DB8                
      w_ev_S20_3a = $7E0DBA                
      w_ev_S20_3c = $7E0DBC                
      w_ev_S20_3e = $7E0DBE                
      w_ev_S21_00_sprite = $7E0DC0         
      w_ev_S21_02_pri_attri = $7E0DC2      
      w_ev_S21_04_flip_mirror_attri = $7E0DC4
      w_ev_S21_06_health = $7E0DC6         
      w_ev_S21_08_xPosSub = $7E0DC8        
      w_ev_S21_0a_xPos = $7E0DCA           
      w_ev_S21_0c_yPosSub = $7E0DCC        
      w_ev_S21_0e_yPos = $7E0DCE           
      w_ev_S21_10_ID = $7E0DD0             
      w_ev_S21_12_state = $7E0DD2          
      w_ev_S21_14_subId = $7E0DD4          
      w_ev_S21_16_hitStunCount = $7E0DD6   
      w_ev_S21_18_xSpdSub = $7E0DD8        
      w_ev_S21_1a_xSpd = $7E0DDA           
      w_ev_S21_1c_ySpdSub = $7E0DDC        
      w_ev_S21_1e_ySpd = $7E0DDE           
      w_ev_S21_20 = $7E0DE0                
      w_ev_S21_22 = $7E0DE2                
      w_ev_S21_24 = $7E0DE4                
      w_ev_S21_26_SpriteAdr = $7E0DE6      
      w_ev_S21_28_HitboxXpos = $7E0DE8     
      w_ev_S21_2a_HitboxYpos = $7E0DEA     
      w_ev_S21_2c_MovFlagXY = $7E0DEC      
      w_ev_S21_2e_HitboxFlag = $7E0DEE     
      w_ev_S21_30_mask = $7E0DF0           
      w_ev_S21_32 = $7E0DF2                
      w_ev_S21_34 = $7E0DF4                
      w_ev_S21_36 = $7E0DF6                
      w_ev_S21_38 = $7E0DF8                
      w_ev_S21_3a = $7E0DFA                
      w_ev_S21_3c = $7E0DFC                
      w_ev_S21_3e = $7E0DFE                
      w_ev_S22_00_sprite = $7E0E00         
      w_ev_S22_02_pri_attri = $7E0E02      
      w_ev_S22_04_flip_mirror_attri = $7E0E04
      w_ev_S22_06_health = $7E0E06         
      w_ev_S22_08_xPosSub = $7E0E08        
      w_ev_S22_0a_xPos = $7E0E0A           
      w_ev_S22_0c_yPosSub = $7E0E0C        
      w_ev_S22_0e_yPos = $7E0E0E           
      w_ev_S22_10_ID = $7E0E10             
      w_ev_S22_12_state = $7E0E12          
      w_ev_S22_14_subId = $7E0E14          
      w_ev_S22_16_hitStunCount = $7E0E16   
      w_ev_S22_18_xSpdSub = $7E0E18        
      w_ev_S22_1a_xSpd = $7E0E1A           
      w_ev_S22_1c_ySpdSub = $7E0E1C        
      w_ev_S22_1e_ySpd = $7E0E1E           
      w_ev_S22_20 = $7E0E20                
      w_ev_S22_22 = $7E0E22                
      w_ev_S22_24 = $7E0E24                
      w_ev_S22_26_SpriteAdr = $7E0E26      
      w_ev_S22_28_HitboxXpos = $7E0E28     
      w_ev_S22_2a_HitboxYpos = $7E0E2A     
      w_ev_S22_2c_MovFlagXY = $7E0E2C      
      w_ev_S22_2e_HitboxFlag = $7E0E2E     
      w_ev_S22_30_mask = $7E0E30           
      w_ev_S22_32 = $7E0E32                
      w_ev_S22_34 = $7E0E34                
      w_ev_S22_36 = $7E0E36                
      w_ev_S22_38 = $7E0E38                
      w_ev_S22_3a = $7E0E3A                
      w_ev_S22_3c = $7E0E3C                
      w_ev_S22_3e = $7E0E3E                
      w_ev_S23_00_sprite = $7E0E40         
      w_ev_S23_02_pri_attri = $7E0E42      
      w_ev_S23_04_flip_mirror_attri = $7E0E44
      w_ev_S23_06_health = $7E0E46         
      w_ev_S23_08_xPosSub = $7E0E48        
      w_ev_S23_0a_xPos = $7E0E4A           
      w_ev_S23_0c_yPosSub = $7E0E4C        
      w_ev_S23_0e_yPos = $7E0E4E           
      w_ev_S23_10_ID = $7E0E50             
      w_ev_S23_12_state = $7E0E52          
      w_ev_S23_14_subId = $7E0E54          
      w_ev_S23_16_hitStunCount = $7E0E56   
      w_ev_S23_18_xSpdSub = $7E0E58        
      w_ev_S23_1a_xSpd = $7E0E5A           
      w_ev_S23_1c_ySpdSub = $7E0E5C        
      w_ev_S23_1e_ySpd = $7E0E5E           
      w_ev_S23_20 = $7E0E60                
      w_ev_S23_22 = $7E0E62                
      w_ev_S23_24 = $7E0E64                
      w_ev_S23_26_SpriteAdr = $7E0E66      
      w_ev_S23_28_HitboxXpos = $7E0E68     
      w_ev_S23_2a_HitboxYpos = $7E0E6A     
      w_ev_S23_2c_MovFlagXY = $7E0E6C      
      w_ev_S23_2e_HitboxFlag = $7E0E6E     
      w_ev_S23_30_mask = $7E0E70           
      w_ev_S23_32 = $7E0E72                
      w_ev_S23_34 = $7E0E74                
      w_ev_S23_36 = $7E0E76                
      w_ev_S23_38 = $7E0E78                
      w_ev_S23_3a = $7E0E7A                
      w_ev_S23_3c = $7E0E7C                
      w_ev_S23_3e = $7E0E7E                
      w_ev_S24_00_sprite = $7E0E80         
      w_ev_S24_02_pri_attri = $7E0E82      
      w_ev_S24_04_flip_mirror_attri = $7E0E84
      w_ev_S24_06_health = $7E0E86         
      w_ev_S24_08_xPosSub = $7E0E88        
      w_ev_S24_0a_xPos = $7E0E8A           
      w_ev_S24_0c_yPosSub = $7E0E8C        
      w_ev_S24_0e_yPos = $7E0E8E           
      w_ev_S24_10_ID = $7E0E90             
      w_ev_S24_12_state = $7E0E92          
      w_ev_S24_14_subId = $7E0E94          
      w_ev_S24_16_hitStunCount = $7E0E96   
      w_ev_S24_18_xSpdSub = $7E0E98        
      w_ev_S24_1a_xSpd = $7E0E9A           
      w_ev_S24_1c_ySpdSub = $7E0E9C        
      w_ev_S24_1e_ySpd = $7E0E9E           
      w_ev_S24_20 = $7E0EA0                
      w_ev_S24_22 = $7E0EA2                
      w_ev_S24_24 = $7E0EA4                
      w_ev_S24_26_SpriteAdr = $7E0EA6      
      w_ev_S24_28_HitboxXpos = $7E0EA8     
      w_ev_S24_2a_HitboxYpos = $7E0EAA     
      w_ev_S24_2c_MovFlagXY = $7E0EAC      
      w_ev_S24_2e_HitboxFlag = $7E0EAE     
      w_ev_S24_30_mask = $7E0EB0           
      w_ev_S24_32 = $7E0EB2                
      w_ev_S24_34 = $7E0EB4                
      w_ev_S24_36 = $7E0EB6                
      w_ev_S24_38 = $7E0EB8                
      w_ev_S24_3a = $7E0EBA                
      w_ev_S24_3c = $7E0EBC                
      w_ev_S24_3e = $7E0EBE                
      w_ev_S25_00_sprite = $7E0EC0         
      w_ev_S25_02_pri_attri = $7E0EC2      
      w_ev_S25_04_flip_mirror_attri = $7E0EC4
      w_ev_S25_06_health = $7E0EC6         
      w_ev_S25_08_xPosSub = $7E0EC8        
      w_ev_S25_0a_xPos = $7E0ECA           
      w_ev_S25_0c_yPosSub = $7E0ECC        
      w_ev_S25_0e_yPos = $7E0ECE           
      w_ev_S25_10_ID = $7E0ED0             
      w_ev_S25_12_state = $7E0ED2          
      w_ev_S25_14_subId = $7E0ED4          
      w_ev_S25_16_hitStunCount = $7E0ED6   
      w_ev_S25_18_xSpdSub = $7E0ED8        
      w_ev_S25_1a_xSpd = $7E0EDA           
      w_ev_S25_1c_ySpdSub = $7E0EDC        
      w_ev_S25_1e_ySpd = $7E0EDE           
      w_ev_S25_20 = $7E0EE0                
      w_ev_S25_22 = $7E0EE2                
      w_ev_S25_24 = $7E0EE4                
      w_ev_S25_26_SpriteAdr = $7E0EE6      
      w_ev_S25_28_HitboxXpos = $7E0EE8     
      w_ev_S25_2a_HitboxYpos = $7E0EEA     
      w_ev_S25_2c_MovFlagXY = $7E0EEC      
      w_ev_S25_2e_HitboxFlag = $7E0EEE     
      w_ev_S25_30_mask = $7E0EF0           
      w_ev_S25_32 = $7E0EF2                
      w_ev_S25_34 = $7E0EF4                
      w_ev_S25_36 = $7E0EF6                
      w_ev_S25_38 = $7E0EF8                
      w_ev_S25_3a = $7E0EFA                
      w_ev_S25_3c = $7E0EFC                
      w_ev_S25_3e = $7E0EFE                
}      

{ ; OAM, Col, etc..        
      w_OAM_Page = $7E0F00                 
      w_FreeRamPage_E0_byte_not_cleard = $7E1120
      w_channel_W_0_paletteAnimation = $7E1200
      w_channel_W_1_paletteAnimation = $7E1210
      w_channel_W_2_paletteAnimation = $7E1220
      w_channel_W_3_paletteAnimation = $7E1230
      w_channel_W_4_paletteAnimation = $7E1240
      w_channel_W_5_paletteAnimation = $7E1250
      w_channel_W_6_paletteAnimation = $7E1260
      w_channel_W_7_paletteAnimation = $7E1270
      w_BG1_00_xPos_scrollOffset = $7E1280 
      w_BG1_18_yPos_scrollOffset = $7E1298 
      w_BG2_00_xPos_scrollOffset = $7E12C0 
      w_BG3_00_xPos_scrollOffset = $7E1300 
      w_enemieIDSlotAssignPPUTable = $7E13A0
      w_counter2StopPlayerMovement = $7E13C0
      w_levelSelect__13c2 = $7E13C2        
      w_levelSelect__13c4 = $7E13C4        
      w_OAM_XY_pos_mask = $7E13CE          
      w_ScrollBG1SyncSpeed = $7E13D0       
      w_ScrollBG3SyncSpeed = $7E13D2       
      w_deathEntrance = $7E13D4    
      w_platformTracking = $7E13C8        
      w_ringTracking = $7E13DC     
      w_OAM_BaseYpos = $7E13DE             
      w_currentMusicTrack = $7E13E2        
      w_levelSelect__13e8 = $7E13E8        
      w_playerStat_whipUpgradDropFlag = $7E13EC
      w_playerStat_Timer = $7E13F0         
      w_playerStat_Hearts = $7E13F2        
      w_playerStat_Health_HUD = $7E13F4    
      w_boss_Health_HUD = $7E13F6          
      w_playerStat_stopWatchTimer = $7E13FA
      w_playerColMask_1400_R1 = $7E1400    
      w_playerColMask_1402_R2 = $7E1402    
      w_playerColMask_1404_R3 = $7E1404    
      w_playerColMask_1406_R4 = $7E1406    
      w_playerColMask_1408_R5 = $7E1408    
      w_playerColMask_140A_R6 = $7E140A    
      w_playerColMask_140C_R7 = $7E140C    
      w_playerColMask_140E_R8 = $7E140E    
      w_playerColMask_1410_L1 = $7E1410    
      w_playerColMask_1412_L2 = $7E1412    
      w_playerColMask_1414_L3 = $7E1414    
      w_playerColMask_1416_L4 = $7E1416    
      w_playerColMask_1418_L5 = $7E1418    
      w_playerColMask_141A_L6 = $7E141A    
      w_playerColMask_141C_L7 = $7E141C    
      w_playerColMask_141E_L8 = $7E141E    
      w_playerColMask_1420_M1_head = $7E1420
      w_playerColMask_1422_M2_sholder = $7E1422
      w_playerColMask_1424_M3_chest = $7E1424
      w_playerColMask_1426_M4_waste = $7E1426
      w_playerColMask_1428_M5_leg = $7E1428
      w_playerColMask_142A_M6_knee = $7E142A
      w_playerColMask_142C_M7_foot = $7E142C
      w_playerColMask_142E_M8_ground = $7E142E
      w_playerColMask_1430_first_R = $7E1430
      w_playerColMask_1432_first_L = $7E1432
      w_playerColMask_1434_first_M = $7E1434
      w_BG_flag = $7E1440                  
      w_BG_H2 = $7E1442                    
      w_channel_DMA_0 = $7E1480            
      w_channel_DMA_1 = $7E1490            
      w_channel_DMA_2 = $7E14A0            
      w_channel_DMA_3 = $7E14B0            
      w_channel_DMA_4 = $7E14C0            
      w_channel_DMA_5 = $7E14D0            
      w_channel_DMA_6 = $7E14E0            
      w_channel_DMA_7 = $7E14F0            
      w_masktTable_respawnEvents = $7E1500 
      w_secretStage6_Floor_Flag = $7E1602  
      w_secret_Flag = $7E1604              
      w_breakableWall_Flags = $7E19C0      
      w_loadingStuff_00 = $7E1A00          
      w_loadingStuff_01 = $7E1A40          
      w_state_Map_Scene = $7E1C00          
      w_konamiScreen__60 = $7E1C60         
      w_konamiScreen__62 = $7E1C62         
      w_konamiScreen_loadedFlag_64 = $7E1C64
      w_konamiScreen_timer_66 = $7E1C66    
      w_konamiScreen__68 = $7E1C68         
      w_konamiScreen__6a = $7E1C6A         
      w_stack_1DFF = $7E1D00               
      w_titleScreen_menuSelect = $7E1E02   
      w_initClearCheck_CA = $7E1E0A        
      w_initClearCheck_ST = $7E1E0C        
      w_initClearCheck_LE = $7E1E0E        
      w_initClearCheck_VA = $7E1E10        
      w_initClearCheck_NI = $7E1E12        
      w_initClearCheck_A4 = $7E1E14        
      w_monoSound_flag = $7E1E16           
      w_freeSpaceTill_1e7f_exeptOptionsMenu = $7E1E18
      w_freeSpaceTill_1e7f = $7E1E2E       
      w_blackFade = $7E1E80                
      w_FlagNMI_81 = $7E1E82               
      w_PPU_Mode = $7E1E84                 
      w_sprite_size_mode = $7E1E86         
      w_mosaicEffect_Value_BG = $7E1E8A    
      w_BG1_transparentValue = $7E1E8C     
      w_BG2_transparentValue = $7E1E8E     
      w_BG3_transparentValue = $7E1E90     
      w_BG_color = $7E1E94                 
      w_BG_colorMath = $7E1E96             
      w_BG_colorData = $7E1E98             
      w_BG_subMaskValue = $7E1E9A          
      w_BG_enable = $7E1E9C                
      w_MOD7_stretch_A_xDir_lo = $7E1E9E
      w_MOD7_stretch_A_xDir_hi = $7E1E9F   
      w_MOD7_shear_B_lo = $7E1EA0
      w_MOD7_shear_B_hi = $7E1EA1          
      w_MOD7_shear_C_lo = $7E1EA2
      w_MOD7_shear_C_hi = $7E1EA3          
      w_MOD7_Stretch_D_yDir_lo = $7E1EA4
      w_MOD7_Stretch_D_yDir_hi = $7E1EA5   
      w_MOD7_scrollXpos_lo = $7E1EA6       
      w_MOD7_scrollXpos_hi = $7E1EA7       
      w_MOD7_scrollYpos_lo = $7E1EA8       
      w_MOD7_scrollYpos_hi = $7E1EA9       
      w_MOD7_x = $7E1EAA         
      w_MOD7_xx = $7E1EAC                  
      w_musicTemp_data_01 = $7E1F10        
      w_musicTemp_data_00 = $7E1F12        
      w_unknown__05 = $7E1F16              
      w_musicTemp_data_03 = $7E1F1C        
      w_unknown__07 = $7E1F2A              
      w_unknown__06 = $7E1F2C              
      w_SFX_FIX_FLAGS = $7E1F2D            
      w_scoreLow = $7E1F40                 
      w_scoreHigh = $7E1F42                
      w_unknown__00 = $7E1F44              
      w_unknown__01 = $7E1F46              
      w_unknown__02 = $7E1F48              
      w_unknown__03 = $7E1F4A              
      w_fatalHitFlag = $7E1F84             
      w_player_Jump_State = $7E1F86        
      w_player_Mud_State = $7E1F88         
      w_playerStat_direction = $7E1F8A     
      w_player_Ypos_Current = $7E1F8C      
      w_player_Xpos_ColuR = $7E1F92        
      w_player_Xpos_ColuL = $7E1F94        
      w_player_Ypos_Colu_M = $7E1F98       
      w_player_Ypos_Colu_H = $7E1F9A       
      w_player_Ypos_Colu_L = $7E1F9C       
      w_playerStat_Stuck = $7E1FA2         
}      

{ ; WRAM

      WRAM_paletteBuffer_HUD = $7E2200     
      WRAM_paletteBuffer_BG_1 = $7E2220    
      WRAM_paletteBuffer_BG_2 = $7E2240    
      WRAM_paletteBuffer_BG_3 = $7E2260    
      WRAM_paletteBuffer_BG_4 = $7E2280    
      WRAM_paletteBuffer_BG_5 = $7E22A0    
      WRAM_paletteBuffer_BG_6 = $7E22C0    
      WRAM_paletteBuffer_BG_7 = $7E22E0    
      WRAM_paletteBuffer_sprite_player = $7E2300
      WRAM_paletteBuffer_sprite_1 = $7E2320
      WRAM_paletteBuffer_sprite_2 = $7E2340
      WRAM_paletteBuffer_sprite_3 = $7E2360
      WRAM_paletteBuffer_sprite_4 = $7E2380
      WRAM_paletteBuffer_sprite_5 = $7E23A0
      WRAM_paletteBuffer_sprite_6 = $7E23C0
      WRAM_paletteBuffer_sprite_7 = $7E23E0
      WRAM_DMA_Table_header = $7E2800          
      WRAM_DMA_Table_data = $7E2C00          
      WRAM_DMA_PPU_DATA = $7E3000          
      WRAM_Collusion_Table = $7E3C00       

      WRAM_blockMap_FG = $7E6000           
      WRAM_scene_FG_0Fx07 = $7E8000        
      WRAM_scene_FG_PPU_Q1 = $7E8400       
      WRAM_scene_FG_PPU_Q2 = $7E8800       
      WRAM_scene_FG_PPU_Q3 = $7E8C00       
      WRAM_blockMap_BG = $7EC000    
      WRAM_blockMap_02 = $7EC002 
      WRAM_blockMap_04 = $7EC004 
      WRAM_blockMap_06 = $7EC006       
      WRAM_scene_BG_0Fx07 = $7EE000        
      WRAM_GFX_PlayerSpriteSheet = $7F0000 

}

{ ; GAME DEFINES 
  JOY_A = $0080
  JOY_B = $8000
  JOY_X = $0040
  JOY_Y = $4000
  
  JOY_L = $0020
  JOY_R = $0010
 
  JOY_SELECT = $2000
  JOY_START = $1000
  
  JOY_LEFT = $0002
  JOY_RIGHT = $0001
  JOY_UP = $0008
  JOY_DOWN = $0004

}

{ ; SNES REGISTER       
      SNES_ScreenDisplayAndBrightness = $7E2100
      SNES_OAM_sizeArea = $7E2101          
      SNES_OAM_adressL = $7E2102           
      SNES_OAM_adressH = $7E2103           
      SNES_OAM_DATA = $7E2104              
      SNES_BG_TileSizeSetP = $7E2105       
      SNES_MOSAIC = $7E2106                
      SNES_BG1_Adr_Size = $7E2107          
      SNES_BG2_Adr_Size = $7E2108          
      SNES_BG3_Adr_Size = $7E2109          
      SNES_BG4_Adr_Size = $7E210A          
      SNES_BG12_NBA = $7E210B              
      SNES_BG34_NBA = $7E210C              
      SNES_BG1_Hscroll_offset = $7E210D    
      SNES_BG1_Vcroll_offset = $7E210E     
      SNES_BG2_Hscroll_offset = $7E210F    
      SNES_BG2_Vcroll_offset = $7E2110     
      SNES_BG3_Hscroll_offset = $7E2111    
      SNES_BG3_Vcroll_offset = $7E2112     
      SNES_BG4_Hscroll_offset = $7E2113    
      SNES_BG4_Vcroll_offset = $7E2114     
      SNES_VM_incrementValue = $7E2115     
      SNES_VM_Adr_L = $7E2116              
      SNES_VM_Adr_H = $7E2117              
      SNES_VM_DATA_L = $7E2118             
      SNES_VM_DATA_H = $7E2119             
      SNES_M7_SEL = $7E211A                
      SNES_M7_A = $7E211B                  
      SNES_M7_B = $7E211C                  
      SNES_M7_C = $7E211D                  
      SNES_M7_D = $7E211E                  
      SNES_M7_X = $7E211F                  
      SNES_M7_Y = $7E2120                  
      SNES_CG_adr = $7E2121                
      SNES_CG_DATA = $7E2122               
      SNES_BG_12_mask = $7E2123            
      SNES_BG_34_mask = $7E2124            
      SNES_BG_OBJ_Color_mask = $7E2125     
      SNES_BG_H0 = $7E2126                 
      SNES_BG_H1 = $7E2127                 
      SNES_BG_H2 = $7E2128                 
      SNES_BG_H3 = $7E2129                 
      SNES_BG_LOGIC = $7E212A              
      SNES_BG_OBJ_LOG = $7E212B            
      SNES_BG_MainEnable = $7E212C         
      SNES_BG_SubEnable = $7E212D          
      SNES_BG_MainMask = $7E212E           
      SNES_BG_SubMask = $7E212F            
      SNES_ColorAdditionSelect = $7E2130   
      SNES_ColorMathDesignation = $7E2131  
      SNES_Color_DATA = $7E2132            
      SNES_ScreenModeVideoSelect = $7E2133 
      SNES_Multiplication_YL = $7E2134     
      SNES_Multiplication_YM = $7E2135     
      SNES_Multiplication_YH = $7E2136     
      SNES_SoftwareLatch_HV = $7E2137      
      SNES_Read_OAM_DATA = $7E2138         
      SNES_Read_VM_DATAL = $7E2139         
      SNES_Read_VM_DATAH = $7E213A         
      SNES_Read_CG_DATA = $7E213B          
      SNES_HorizontalScan_location = $7E213C
      SNES_VerticalScan_location = $7E213D 
      SNES_Status_77 = $7E213E             
      SNES_Status_78 = $7E213F             
      SNES_APU_IO_0 = $7E2140              
      SNES_APU_IO_1 = $7E2141              
      SNES_APU_IO_2 = $7E2142              
      SNES_APU_IO_3 = $7E2143              
      SNES_WORK_RAM_DATA = $7E2180         
      SNES_WORK_RAM_ADDL = $7E2181         
      SNES_WORK_RAM_ADDM = $7E2182         
      SNES_WORK_RAM_ADDH = $7E2183         
      SNES_JOY1 = $7E4016                  
      SNES_JOY2 = $7E4017                  
      SNES_NMI_TIMEN = $7E4200             
      SNES_JOY_IO_port = $7E4201           
      SNES_Multiplication_YA = $7E4202     
      SNES_Multiplication_YB = $7E4203     
      SNES_Devider_IVL = $7E4204           
      SNES_Devider_IVH = $7E4205           
      SNES_Devider_IVB = $7E4206           
      SNES_Horizontal_IRQ_TIME_L = $7E4207 
      SNES_Horizontal_IRQ_TIME_H = $7E4208 
      SNES_Vertical_IRQ_TIME_L = $7E4209   
      SNES_Vertical_IRQ_TIME_H = $7E420A   
      SNES_M_DMA_Enable = $7E420B          
      SNES_H_DMA_Enable = $7E420C          
      SNES_RomAccessSpeed = $7E420D        
      SNES_NMI_flag = $7E4210              
      SNES_IRQ_flag = $7E4211              
      SNES_HVB_JOY = $7E4212               
      SNES_RD_JOY_IO = $7E4213             
      SNES_RD_Devision_IVL = $7E4214       
      SNES_RD_Devision_IVH = $7E4215       
      SNES_RD_Multiplication_PYL = $7E4216 
      SNES_RD_Multiplication_PYH = $7E4217 
      SNES_JOY_NTRL1L = $7E4218            
      SNES_JOY_NTRL1H = $7E4219            
      SNES_JOY_NTRL2L = $7E421A            
      SNES_JOY_NTRL2H = $7E421B            
      SNES_JOY_NTRL3L = $7E421C            
      SNES_JOY_NTRL3H = $7E421D            
      SNES_JOY_NTRL4L = $7E421E            
      SNES_JOY_NTRL4H = $7E421F            
      SNES_DMA_0_PARAM = $7E4300           
      SNES_DMA_0_REG = $7E4301             
      SNES_DMA_0_ADDRL = $7E4302           
      SNES_DMA_0_ADDRM = $7E4303           
      SNES_DMA_0_ADDRH = $7E4304           
      SNES_DMA_0_CNTL = $7E4305            
      SNES_DMA_0_CNTH = $7E4306            
      SNES_HDMA_0_BANK = $7E4307           
      SNES_DMA_0_IDXL = $7E4308            
      SNES_DMA_0_IDXH = $7E4309            
      SNES_HDMA_0_LINES = $7E430A          
      SNES_DMA_1_PARAM = $7E4310           
      SNES_DMA_1_REG = $7E4311             
      SNES_DMA_1_ADDRL = $7E4312           
      SNES_DMA_1_ADDRM = $7E4313           
      SNES_DMA_1_ADDRH = $7E4314           
      SNES_DMA_1_CNTL = $7E4315            
      SNES_DMA_1_CNTH = $7E4316            
      SNES_HDMA_1_BANK = $7E4317           
      SNES_DMA_1_IDXL = $7E4318            
      SNES_DMA_1_IDXH = $7E4319            
      SNES_HDMA_1_LINES = $7E431A          
      SNES_DMA_2_PARAM = $7E4320           
      SNES_DMA_2_REG = $7E4321             
      SNES_DMA_2_ADDRL = $7E4322           
      SNES_DMA_2_ADDRM = $7E4323           
      SNES_DMA_2_ADDRH = $7E4324           
      SNES_DMA_2_CNTL = $7E4325            
      SNES_DMA_2_CNTH = $7E4326            
      SNES_HDMA_2_BANK = $7E4327           
      SNES_DMA_2_IDXL = $7E4328            
      SNES_DMA_2_IDXH = $7E4329            
      SNES_HDMA_2_LINES = $7E432A          
      SNES_DMA_3_PARAM = $7E4330           
      SNES_DMA_3_REG = $7E4331             
      SNES_DMA_3_ADDRL = $7E4332           
      SNES_DMA_3_ADDRM = $7E4333           
      SNES_DMA_3_ADDRH = $7E4334           
      SNES_DMA_3_CNTL = $7E4335            
      SNES_DMA_3_CNTH = $7E4336            
      SNES_HDMA_3_BANK = $7E4337           
      SNES_DMA_3_IDXL = $7E4338            
      SNES_DMA_3_IDXH = $7E4339            
      SNES_HDMA_3_LINES = $7E433A          
      SNES_DMA_4_PARAM = $7E4340           
      SNES_DMA_4_REG = $7E4341             
      SNES_DMA_4_ADDRL = $7E4342           
      SNES_DMA_4_ADDRM = $7E4343           
      SNES_DMA_4_ADDRH = $7E4344           
      SNES_DMA_4_CNTL = $7E4345            
      SNES_DMA_4_CNTH = $7E4346            
      SNES_HDMA_4_BANK = $7E4347           
      SNES_DMA_4_IDXL = $7E4348            
      SNES_DMA_4_IDXH = $7E4349            
      SNES_HDMA_4_LINES = $7E434A          
      SNES_DMA_5_PARAM = $7E4350           
      SNES_DMA_5_REG = $7E4351             
      SNES_DMA_5_ADDRL = $7E4352           
      SNES_DMA_5_ADDRM = $7E4353           
      SNES_DMA_5_ADDRH = $7E4354           
      SNES_DMA_5_CNTL = $7E4355            
      SNES_DMA_5_CNTH = $7E4356            
      SNES_HDMA_5_BANK = $7E4357           
      SNES_DMA_5_IDXL = $7E4358            
      SNES_DMA_5_IDXH = $7E4359            
      SNES_HDMA_5_LINES = $7E435A          
      SNES_DMA_6_PARAM = $7E4360           
      SNES_DMA_6_REG = $7E4361             
      SNES_DMA_6_ADDRL = $7E4362           
      SNES_DMA_6_ADDRM = $7E4363           
      SNES_DMA_6_ADDRH = $7E4364           
      SNES_DMA_6_CNTL = $7E4365            
      SNES_DMA_6_CNTH = $7E4366            
      SNES_HDMA_6_BANK = $7E4367           
      SNES_DMA_6_IDXL = $7E4368            
      SNES_DMA_6_IDXH = $7E4369            
      SNES_HDMA_6_LINES = $7E436A          
      SNES_DMA_7_PARAM = $7E4370           
      SNES_DMA_7_REG = $7E4371             
      SNES_DMA_7_ADDRL = $7E4372           
      SNES_DMA_7_ADDRM = $7E4373           
      SNES_DMA_7_ADDRH = $7E4374           
      SNES_DMA_7_CNTL = $7E4375            
      SNES_DMA_7_CNTH = $7E4376            
      SNES_HDMA_7_BANK = $7E4377           
      SNES_DMA_7_IDXL = $7E4378            
      SNES_DMA_7_IDXH = $7E4379            
      SNES_HDMA_7_LINES = $7E437A          

}      

{ ; TBL letter assigne 

' ' = $00
'_' = $00
'0' = $01
'1' = $02
'2' = $03
'3' = $04
'4' = $05
'5' = $06
'6' = $07
'7' = $08
'8' = $09
'9' = $0A
'A' = $0B
'B' = $0C
'C' = $0D
'D' = $0E
'E' = $0F
'F' = $10
'G' = $11
'H' = $12
'I' = $13
'J' = $14
'K' = $15
'L' = $16
'M' = $17
'N' = $18
'O' = $19
'P' = $1A
'Q' = $1B
'R' = $1C
'S' = $1D
'T' = $1E
'U' = $1F
'V' = $20
'W' = $21
'X' = $22
'Y' = $23
'Z' = $24
'=' = $25
'-' = $26
'+' = $27
'@' = $2E
',' = $30
'.' = $31
''' = $32 ; '
'a' = $00
'b' = $04
'c' = $08
'd' = $0c
'e' = $10
'f' = $14
'g' = $18
'h' = $1c
'i' = $20
'j' = $24
'k' = $28
'l' = $2c
'm' = $30
'n' = $34
'o' = $38
'p' = $3c
'q' = $40
'r' = $44
's' = $48
't' = $4c
'u' = $50
'v' = $54
'w' = $58
'x' = $5c
'y' = $60
'z' = $64
'/' = $68 

}

!CODE_LABELS = 1

if !CODE_LABELS == 1  ; common routines are planned to be added as code to edit..
      
      clearSelectedEventSlotAll         = $808C59 ; slot function           
      getEmptyEventSlot                 = $80D7F1                          
      spriteAnimationRoutine01          = $82D65F 
      YposFallSpeed2000                 = $82D62B 
      swapCurrentSlotPos                = $80D3B1 ;
 
      getPixleOffsetXposAwayFromPlayer  = $82D647 ; player interaction          
      getPixleOffsetYposAwayFromPlayer  = $82D653          

      playSFX_A                         = $8085E3 ; 
      lunchMusicFromAccum               = $8280DD ; 
      muteMusic                         = $808584 ; 
      musicFixFlagCheck                 = $80859E ;
      getPaletteY2_X1200                = $8090E6 ;
      BG_blockUpdater                   = $83D1E7 ;
      afterBossPlayerMovStuff           = $84E5E8 ;   
      miscGFXloadRoutineXPlus81Bank     = $8280E8 ;
      ; miscGFXload_mummyExit             = $81FA77 ; FIXME goes to expansion.asm
      ; miscGFX_tourchLoad                = $81FACC
      ; zapfStairsMiscLoad                = $81FA19   
      layerScrollShake                  = $84E694    
      makeBlockCrumbles                 = $80E7D7 ;  
 
      PPU_load_text                     = $809051 ; menu func 
      UpdateHUDmain                     = $80C69F ;
      levelSelectMenu                   = $809A63
  
      subWeaponUpgradHudSpritePPU       = $81A249 ;
      multiShotUpgradHudSpritePPU       = $81A253 ;
      cogAnim_timer                     = $81FA2B 
      bubble_Spd_waterSlide             = $81FA73   
      cogGear_BGblockAnim               = $81FA4B 
      multiplicationValues              = $8182E5 
      cogGear_xSpdLookUp                = $81FA37 
      cogGear_ySpdLookUp                = $81FA3D 
      cogGear_2_playerYposLookUp        = $81FA31 
      BG_blockUpdateBigGear             = $81FA4F 
      gearPush_xSpd                     = $81FA63 
      gearPush_subSpdX                  = $81FA53   
      deathExitTourchPosX               = $81FA92 
      deathExitTourchPosY               = $81FA94 
      deathExitTourch_blockMapPresist   = $81FAE2 
      spriteFallingBlockXpos            = $81FABA 
      scroll_camUpdate                  = $80AD0F 
      playerMovementMain                = $80A090 
      playerAnimationRoutine03          = $80A808 
      whipStateRoutine                  = $80BD5C  
      endGeneralTileUpdate              = $808D52 
      setSmallUpdateSize                = $808D86 
      setUpdateSize                     = $808D91 
      readCollusionTable7e4000          = $80CF86 
      eventFromA_bridgeAndGoldPil       = $80D37A 
      bubbleSpriteAnimater              = $84FD0A 
      makeControllEvent_2F_FFFF         = $84E619 
      clearEventTableBeforBoss          = $82939F 
      readCollusionTable__08            = $84FEE9 
      mainLevelTypeCamHandler           = $86B8C3 
      
endif                                   

}			
    padbyte $ff 


org $A49000                   ; free space to move code and get extra space for expansions.
pushPC 
 
  if !SC4Ed == 1   

{ ; -- notes -----------------------------------------------------     
    ; This is not a full expand. Code patches been hard to read in the editors-source-code and support multiple games..
    ; Only SC4!! Stuff like (addr = type == 0 ? 0x8286DB : type == 1 ? 0x809538 : 0x809C6B;) is cut as cool as it is..
    ; Could had been resolved with if else but I will just have a other asm when I plan to do a other game..

    ; may be pad them?? FIX?? I let expander to it. I let SC4Core::ExpandROM() do it 
		; // Needed for ending cutscene 
		; //memset(rom + SNESCore::snes2pc(0x85BE08), 0xFF, 0x2 * numLevels);
		; //memset(rom + SNESCore::snes2pc(0x85C138), 0xFF, 0x2 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85BE90), 0xFF, 0x4 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85CB92), 0xFF, 0x4 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85CDB2), 0xFF, 0x4 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85C1C0), 0xFF, 0x2 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85BFA0), 0xFF, 0x4 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85CCA2), 0xFF, 0x4 * numLevels);
		; memset(rom + SNESCore::snes2pc(0x85CEC2), 0xFF, 0x4 * numLevels);

}

{ ; -- data allocation handler collision, cameraLock, 

org $86A3B3  
  colliTab_BlockLoop = $86A3A2 
  colliTabColumnLoop = $86A379 
   
    SC4edNewTableBasedCollusionFirstLevelFIX:
       PHY                                  ;86A3B3|5A      |      ;
       TAY                                  ;86A3B4|A8      |      ;
       LDA.B [b_collusionDataPointer],Y     ;86A3B5|B7C8    |0000C8; writes collusion byte to WRAM table
       PLY                                  ;86A3B7|7A      |      ;
       AND.W #$00FF                         ;86A3B8|29FF00  |      ;
       CMP.W #$0002                         ;86A3BB|C90200  |      ;
       BCC +                                ;86A3BE|9073    |86A433; FIXME!
       CMP.B b_collusion_0d                 ;86A3C0|C5E4    |0000E4;
       BEQ ++                               ;86A3C2|F068    |86A42C;
       CMP.W #$0004                         ;86A3C4|C90400  |      ;
       BCC +++                              ;86A3C7|9068    |86A431;
       CMP.W #$0006                         ;86A3C9|C90600  |      ;
       BCC +                                ;86A3CC|9065    |86A433; FIXME!
       BNE ++++                             ;86A3CE|D005    |86A3D5; FIXME!
       LDA.W #$FFFF                         ;86A3D0|A9FFFF  |      ;
       BRA +++                              ;86A3D3|805C    |86A431; FIXME!

  ++++ CMP.W #$000C                         ;86A3D5|C90C00  |      ;
       BCC +++                              ;86A3D8|9057    |86A431;
       BNE ++++                             ;86A3DA|D04B    |86A427; FIXME!
       LDA.W #$8000                         ;86A3DC|A90080  |      ;
       BRA +++                              ;86A3DF|8050    |86A431; FIXME!
       BCS +++++                            ;86A3E1|B005    |86A3E8; unsed Setup by Redguy or orginal Setup..
       LDA.W #$0005                         ;86A3E3|A90500  |      ;
       BRA +                                ;86A3E6|804B    |86A433;


 +++++ CMP.B b_collusion_05                 ;86A3E8|C5D4    |0000D4;
       BCS +++++                            ;86A3EA|B005    |86A3F1;
       LDA.W #$FFFF                         ;86A3EC|A9FFFF  |      ;
       BRA +++                              ;86A3EF|8040    |86A431;


 +++++ CMP.B b_collusion_06                 ;86A3F1|C5D6    |0000D6;
       BCS +++++                            ;86A3F3|B005    |86A3FA;
       LDA.W #$0007                         ;86A3F5|A90700  |      ;
       BRA +++                              ;86A3F8|8037    |86A431;


 +++++ CMP.B b_collusion_07                 ;86A3FA|C5D8    |0000D8;
       BCS +++++                            ;86A3FC|B005    |86A403;
       LDA.W #$0008                         ;86A3FE|A90800  |      ;
       BRA +++                              ;86A401|802E    |86A431;


 +++++ CMP.B b_collusion_08                 ;86A403|C5DA    |0000DA;
       BCS +++++                            ;86A405|B005    |86A40C;
       LDA.W #$0009                         ;86A407|A90900  |      ;
       BRA +++                              ;86A40A|8025    |86A431;


 +++++ CMP.B b_collusion_09                 ;86A40C|C5DC    |0000DC;
       BCS +++++                            ;86A40E|B005    |86A415;
       LDA.W #$000A                         ;86A410|A90A00  |      ;
       BRA +++                              ;86A413|801C    |86A431;


 +++++ CMP.B b_collusion_0a                 ;86A415|C5DE    |0000DE;
       BCS +++++                            ;86A417|B005    |86A41E;
       LDA.W #$000B                         ;86A419|A90B00  |      ;
       BRA +++                              ;86A41C|8013    |86A431;


 +++++ CMP.B b_collusion_0b                 ;86A41E|C5E0    |0000E0;
       BCS ++++                             ;86A420|B005    |86A427;
       LDA.W #$8000                         ;86A422|A90080  |      ;
       BRA +++                              ;86A425|800A    |86A431;


  ++++ LDA.W #$0006                         ;86A427|A90600  |      ;
       BRA +                                ;86A42A|8007    |86A433;

    ++ LDA.W #$0000                         ;86A42C|A90000  |      ;
       BRA +                                ;86A42F|8002    |86A433;

   +++ EOR.B r_ev_0a_xPos                   ;86A431|450A    |00000A; end collusion table Setup

     + STA.B (r_ev_00_sprite)               ;86A433|9200    |000000;
       LDA.B r_ev_00_sprite                 ;86A435|A500    |000000;
       CLC                                  ;86A437|18      |      ;
       ADC.B r_ev_06_health                 ;86A438|6506    |000006;
       STA.B r_ev_00_sprite                 ;86A43A|8500    |000000;
       INY                                  ;86A43C|C8      |      ;
       INY                                  ;86A43D|C8      |      ;
       CPY.B r_ev_02_pri_attri              ;86A43E|C402    |000002;
       BCS +                                ;86A440|B003    |86A445;
       JMP.W colliTab_BlockLoop             ;86A442|4CA2A3  |86A3A2;


     + TXA                                  ;86A445|8A      |      ;
       CLC                                  ;86A446|18      |      ;
       ADC.W #$000B                         ;86A447|690B00  |      ;
       TAX                                  ;86A44A|AA      |      ;
       CPX.B b_DMA_Queue_header_2800        ;86A44B|E44E    |00004E;
       BCS +                                ;86A44D|B003    |86A452;
       JMP.W colliTabColumnLoop             ;86A44F|4C79A3  |86A379;


     + RTL                                  ;86A452|6B      |      ;            

org $86A4DF  
    SC4ed_seconColluisonTableFIX_00: ; SC4edSeconLevelColluisonTableFIX00
      PHY                                  
      TAY                                  
      LDA.B [b_collusionDataPointer],Y     
      AND.W #$00FF                         
      PLY                                  
      PHA                                  
      CMP.W #$0002                         
      BCC +                                
      CMP.B b_collusion_01                 
      BEQ ++                               
      LDA.W #$0000                         
      BRA +                                
 
   ++ LDA.W #$8000                         
      NOP                                  
      EOR.B r_ev_0a_xPos 
    + STA.B (r_ev_10_ID) 

org $86A50B
    SC4ed_seconColluisonTableFIX_01:
      PLA                     
      CMP.W #$000E            
      BCS +                   
      CMP.B b_collusion_02    
      BEQ ++                  
      BCS +++                 
 
    + LDA.W #$0000            
      BRA +                   
 
   ++ LDA.W #$0001            
      BRA +                   
 
  +++ LDA.W #$8000            
      NOP                     
      NOP                     ; end of patch 
      EOR.B r_ev_0a_xPos   
    + STA.B (r_ev_12_state) 
  
org $86B859    
    NewTableBasedCollusionSettup:
      LDA.W #$0002                         
      STA.B b_collusion_01                 
      INC A                                
      STA.B b_collusion_02                 
      INC A                                
      STA.B b_collusion_03                 
      INC A                                
      STA.B b_collusion_04                 
      INC A                                
      STA.B b_collusion_05                 
      INC A                                
      STA.B b_collusion_06                 
      INC A                                
      STA.B b_collusion_07                 
      INC A                                
      STA.B b_collusion_08                 
      INC A                                
      STA.B b_collusion_09                 
      INC A                                
      STA.B b_collusion_0a                 
      INC A                                
      STA.B b_collusion_0b                 
      INC A                                
      STA.B b_collusion_0c                 
      INC A                                
      STA.B b_collusion_0d                 
      LDA.B b_currentLevel                 
      AND.W #$001F                         
      XBA                                  
      ASL A                                
      ASL A                                
      CLC                                  
      ADC.W #$8000                         
      STA.B b_collusionDataPointer         
      LDA.B b_currentLevel                 
      LSR A                                
      LSR A                                
      LSR A                                
      LSR A                                
      LSR A                                
      CLC                                  
      ADC.W #$00A2                         
      STA.B b_collusionDataPointerBank     
      RTL                                  
      db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;86B89E|        |FFFFFF;
      db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   ;86B8A6|        |FFFFFF;
      db $FF,$FF,$FF,$FF,$FF               ;86B8AE|        |FFFFFF;
    endCamMovment:
      RTL                                  ;86B8B3|6B      |      ;     
org $828B9D
    JML.L NewSC4edCamaraLockSubIDRoutine ;828B9D|5C83B781|81B783;
    db $00
    
org $81B783
    cam_LockDir          = $A58000
    cam_dirAddr          = $A58002
    cam_cmpAddr          = $A58004
    cam_cmpValue         = $A58006
    cam_borderValue      = $A58008
    cam_borderAddr       = $A5800A

    NewSC4edCamaraLockSubIDRoutine:
      STA.B b_m_12,X                     
      LDA.B b_currentLevel               
      XBA                                
      CLC                                
      ADC.B b_m_12,X                     
      STA.B b_m_12,X                     
      LDA.B b_currentLevel               
      XBA                                
      LSR A                              
      CLC                                
      ADC.B b_m_12,X                     
      TAY                                
      PHB                                
      LDA.W #$A5A5                       
      PHA                                
      PLB                                
      PLB                                
      LDA.W cam_LockDir,Y                      
      STA.B b_m_12,X            ; cam_LockDir              
      
      LDA.W cam_dirAddr,Y                   
      STA.B b_subGameState,X    ; dir addr        
      
      LDA.W cam_cmpAddr,Y              
      STA.B b_m_36,X            ; cmp addr         
      
      LDA.W cam_cmpValue,Y              
      STA.B b_m_38,X            ; cmp value         
      
      LDA.W cam_borderValue,Y              
      STA.B b_frameCounter,X    ; border value        
      
      LDA.W cam_borderAddr,Y              
      STA.B b_m_3c,X            ; border addr        
      PLB                                
      RTL                                

pad $81B903      
assert pc() <= $81B903

}
 
{ ; -- block bankcross handler, exit, transit

org $82BAAC
    JML.L newSC4edLevelEntranceRoutine   ;82BAAC ;82BAAC|5C7DC081|81C07D; jump to NEW cameraLock setup
org $81C07D
  newSC4edLevelEntranceRoutine:
    STA.B b_m_12,X                       ;81C07D|9512    |000012; This will make the game use the expanded entrance tables
    LDA.B b_currentLevel                 ;81C07F|A586    |000086;
    XBA                                  ;81C081|EB      |      ;
    CLC                                  ;81C082|18      |      ;
    ADC.B b_m_12,X                       ;81C083|7512    |000012;
    TAY                                  ;81C085|A8      |      ;
    PHX                                  ;81C086|DA      |      ;
    TYX                                  ;81C087|BB      |      ;
    LDA.L $A68000,X                      ;81C088|BF0080A6|A68000;
    AND.W #$00FF                         ;81C08C|29FF00  |      ;
    PLX                                  ;81C08F|FA      |      ;
    STA.B b_m_12,X                       ;81C090|9512    |000012;
    PHX                                  ;81C092|DA      |      ;
    TYX                                  ;81C093|BB      |      ;
    LDA.L $A68001,X                      ;81C094|BF0180A6|A68001;
    AND.W #$00FF                         ;81C098|29FF00  |      ;
    PLX                                  ;81C09B|FA      |      ;
    STA.B b_m_3c,X                       ;81C09C|953C    |00003C;
    PHX                                  ;81C09E|DA      |      ;
    TYX                                  ;81C09F|BB      |      ;
    LDA.L $A68002,X                      ;81C0A0|BF0280A6|A68002;
    PLX                                  ;81C0A4|FA      |      ;
    STA.B b_timer_blankScreen,X          ;81C0A5|953E    |00003E;
    RTL                                  ;81C0A7|6B      |      ; end new entrance routine

    entranceAttribute_value = $81FA15 
    
    entranceDeath_State00_Data    = $A78000 
    entrance_Xpos                 = $A78002
    entrance_Ypos                 = $A78004
    entrance_cam0_Xpos            = $A78006
    entrance_cam0_Ypos            = $A78008
    entrance_cam1_Xpos            = $A7800A
    entrance_cam1_Ypos            = $A7800C
    entrance_state01              = $A7800E
    entrance_LayerPriority        = $A78010
    entrance_borderLeft           = $A78012
    entrance_borderRight          = $A78014
    entrance_borderTop            = $A78016
    entrance_borderBottom         = $A78018
    entrance_scrollSpeed_Xpos     = $A7801A
    entrance_scrollSpeed_Ypos     = $A7801C
    entrance_pointer              = $A7801E
 
org $86B60A 
   BRL CODE_JL_86B6AA                   ;86B60A|829D00  |86B6AA;  
  NewEntranceSecret_SC4edFix:
    LDA.B b_currentLevel                 ;86B60D|A586    |000086;
    CMP.W #$0033                         ;86B60F|C93300  |      ;
    BNE +                                ;86B612|D013    |86B627;
    LDA.W w_secret_Flag                  ;86B614|AD0416  |001604;
    CMP.W #$0001                         ;86B617|C90100  |      ;
    BNE ++                               ;86B61A|D020    |86B63C;
    INC.W w_secret_Flag                  ;86B61C|EE0416  |001604;
    LDA.W #$0002                         ;86B61F|A90200  |      ;
    STA.W w_deathEntrance                ;86B622|8DD413  |0013D4;
    BRA +++                              ;86B625|8018    |86B63F;               
  + CMP.W #$001C                         ;86B627|C91C00  |      ;
    BNE ++                               ;86B62A|D010    |86B63C;
    LDA.W w_secretStage6_Floor_Flag      ;86B62C|AD0216  |001602;
    CMP.W #$0001                         ;86B62F|C90100  |      ;
    BNE ++                               ;86B632|D008    |86B63C;
    INC.W w_secretStage6_Floor_Flag      ;86B634|EE0216  |001602;
    LDA.W #$0002                         ;86B637|A90200  |      ;
    BRA +++                              ;86B63A|8003    |86B63F;

 ++ LDA.W w_deathEntrance                ;86B63C|ADD413  |0013D4;                       
+++ ASL A                                ;86B63F|0A      |      ;
    ASL A                                ;86B640|0A      |      ;
    ASL A                                ;86B641|0A      |      ;
    ASL A                                ;86B642|0A      |      ;
    ASL A                                ;86B643|0A      |      ;
    XBA                                  ;86B644|EB      |      ;
    CLC                                  ;86B645|18      |      ;
    ADC.B b_currentLevel                 ;86B646|6586    |000086;
    XBA                                  ;86B648|EB      |      ;
    TAX                                  ;86B649|AA      |      ;
    LDA.L entranceDeath_State00_Data,X   ;86B64A|BF0080A7|A78000;
    AND.W #$007F                         ;86B64E|297F00  |      ;
    STA.W w_player_12_State              ;86B651|8D5205  |000552;
    LDA.L entranceDeath_State00_Data,X   ;86B654|BF0080A7|A78000;
    ASL A                                ;86B658|0A      |      ;
    ASL A                                ;86B659|0A      |      ;
    XBA                                  ;86B65A|EB      |      ;
    AND.W #$0002                         ;86B65B|290200  |      ;
    STA.W $057A                          ;86B65E|8D7A05  |00057A;
    LDA.L entrance_Xpos,X                ;86B661|BF0280A7|A78002;
    STA.W w_player_0a_xPos               ;86B665|8D4A05  |00054A;
    LDA.L entrance_Ypos,X                ;86B668|BF0480A7|A78004;
    STA.W w_player_0e_yPos               ;86B66C|8D4E05  |00054E;
    LDA.L entrance_cam0_Xpos,X           ;86B66F|BF0680A7|A78006;
    STA.W $128A                          ;86B673|8D8A12  |00128A;
    STA.W w_BG1_00_xPos_scrollOffset     ;86B676|8D8012  |001280;
    LDA.L entrance_cam0_Ypos,X           ;86B679|BF0880A7|A78008;
    STA.W $12A2                          ;86B67D|8DA212  |0012A2;
    STA.W w_BG1_18_yPos_scrollOffset     ;86B680|8D9812  |001298;
    LDA.L entrance_cam1_Xpos,X           ;86B683|BF0A80A7|A7800A;
    STA.W $12CA                          ;86B687|8DCA12  |0012CA;
    STA.W w_BG2_00_xPos_scrollOffset     ;86B68A|8DC012  |0012C0;
    LDA.L entrance_cam1_Ypos,X           ;86B68D|BF0C80A7|A7800C;
    STA.W $12E2                          ;86B691|8DE212  |0012E2;
    STA.W $12D8                          ;86B694|8DD812  |0012D8;
    LDA.L entrance_state01,X             ;86B697|BF0E80A7|A7800E;
    STA.W w_player_38_direction          ;86B69B|8D7805  |000578;
    PHX                                  ;86B69E|DA      |      ;
    TAX                                  ;86B69F|AA      |      ;
    LDA.L entranceAttribute_value,X               
    STA.W w_player_04_spriteAttributeFlipMirror
    PLX                                  
    BRA +                                

  CODE_JL_86B6AA:
    STA.W w_player_38_direction          
    TAX                                  
    LDA.L entranceAttribute_value,X      
    STA.W w_player_04_spriteAttributeFlipMirror
    LDA.W w_deathEntrance                ;86B6B5|ADD413  |0013D4;
    ASL A                                ;86B6B8|0A      |      ;
    ASL A                                ;86B6B9|0A      |      ;
    ASL A                                ;86B6BA|0A      |      ;
    ASL A                                ;86B6BB|0A      |      ;
    ASL A                                ;86B6BC|0A      |      ;
    XBA                                  ;86B6BD|EB      |      ;
    CLC                                  ;86B6BE|18      |      ;
    ADC.B b_currentLevel                 ;86B6BF|6586    |000086;
    XBA                                  ;86B6C1|EB      |      ;
    TAX                                  ;86B6C2|AA      |      ;

  + LDA.L entrance_LayerPriority,X       ;86B6C3|BF1080A7|A78010;
    STA.W w_player_02_spritePriority     ;86B6C7|8D4205  |000542;
    STZ.B b_spritePrioManip              ;86B6CA|649C    |00009C;
    LDA.L entrance_borderLeft,X          ;86B6CC|BF1280A7|A78012;
    STA.B b_camLockLeft                  ;86B6D0|85A0    |0000A0;
    LDA.L entrance_borderRight,X         ;86B6D2|BF1480A7|A78014;
    STA.B b_camLockRight                 ;86B6D6|85A2    |0000A2;
    LDA.L entrance_borderTop,X           ;86B6D8|BF1680A7|A78016;
    STA.B b_camLockTop                   ;86B6DC|85A4    |0000A4;
    LDA.L entrance_borderBottom,X        ;86B6DE|BF1880A7|A78018;
    STA.B b_camLockBottom                ;86B6E2|85A6    |0000A6;
    LDA.L entrance_scrollSpeed_Xpos,X    ;86B6E4|BF1A80A7|A7801A;
    STA.B b_BG1_XposScrollSpeed          ;86B6E8|85A8    |0000A8;
    LDA.L entrance_scrollSpeed_Ypos,X    ;86B6EA|BF1C80A7|A7801C;
    STA.B b_BG1_YposScrollSpeed          ;86B6EE|85AA    |0000AA;
    LDA.L entrance_pointer,X             ;86B6F0|BF1E80A7|A7801E;
    TAX                                  ;86B6F4|AA      |      ;
    BRL CODE_JL_86B79A                   ;86B6F5|82A200  |86B79A; end secret entrance Fix
    ; optional pad $86B79A..
org $86B79A  
  CODE_JL_86B79A:

}

{ ; -- event -----------------------------------------------------

{ ; -- notes -------
    ; original comments from redguy. The creator of the expansion.
    ; // Set the remaining part of memory to FFs
    ; //memset(rom + romAddr + 0x20, 0xFF, romSize - romAddr - 0x20);
    ; 
    ; // fitting in existing space (only ~4 bytes remaining)
    ; // maintaining bank crossing against multiple calls ($00 gets reloaded with base)
    ; // - could only support crossing one bank (<$8000 bytes long).  Probably ok except for full character.
    ; // supporting bank crossing
    ; // - if sum of offset + count == 0, OR in #8000
    ; // - can't change $00 because we will lose that information after <=$400 bytes.  May be able to store it.
    ; // - Don't want to use another piece of memory because it needs to be maintained across frames.
    ; // - Still can't allow bank to cross on first 3 bytes
    ; // - need to increment starting address by 2
    ; // 1F00 address?
    ; // 1F06 compressed bytes read
    ; // 1F08 total compressed bytes
    ; // 1F0C $400 (max bytes to read this frame)
    ; // 1F14 current state of reading (decompression type in progress)
    ; 
    ; // JSL/RTL to handle bank crossing
    ; 
    ; // First check that regions not crossing banks still function.
    ; // Introduce bank change and see if that fixes things.
    ; 
    ; // Verify JMP and BRA targets.
    ; // Verify INC of memory sets Z bit
    ; // Verify bank increment works
    ; // Verify multi-segment decompression/copy still works
}

org $80D6AC 
    writeEvent2RamSlotRight:
      JSR.W costumSC4ed_eventTracker                  ;80D6AC|2030FF  |80FF30;
      NOP                                             ;80D6AF|EA      |      ;
      BCC ++                                          ;80D6B0|9008    |80D6BA;
      RTL                                             ;80D6B2|6B      |      ;
    + JSR.W costumSC4ed_eventTrackerCandleReverse     ;80D6B3|2037FF  |80FF37;
      NOP                                             ;80D6B6|EA      |      ;
      BCC ++                                          ;80D6B7|9001    |80D6BA;        
      RTL                                             ;80D6B9|6B      |      ;
  ++  JSL.L clearSelectedEventSlotAll                 ;80D6BA|22598C80|808C59;

org $80D6FC      
      JSR.W costumSC4ed_eventTracker                  ;80D6FC|2030FF  |80FF30;
      NOP                                             ;80D6FF|EA      |      ;
org $80D771
      JSR.W costumSC4ed_eventTrackerCandleReverse     ;80D771|2037FF  |80FF37;
      NOP                                             ;80D774|EA      |      ;

;org $80D7F1
;    getEmptyEventSlot:
org $80D805
    advanceEventTrackerReverse:
org $8286DB                      
      JML.L handleBankCrossing      
org $8286A2      
      bankChange_end_PLB:
org $8286DF 
      returnDecompress:               ; SC4Ed treads all graphic and map data above bank A0 as decompressed
org $828754
      returnDecompress_80:            ; SC4Ed for bank 80 ??
org $8286AE
      JML.L resloveBankChange_extra   ; 8286AE|5CEEFF83|83FFEE;
    returnBankChangeResolver__00:
      NOP                                  ; 8286B2|EA      |      ;
    returnBankChangeResolver__01:  
                                           ; 8286B3|C902    |      ;
org $82879C
      returnBank_resolveEqual:                       


org $80FF30           ; free space 80  
    costumSC4ed_eventTracker:   ; probably 2 good slowrom fixes here.. 
      JSL.L getEmptyEventSlot         
      BCC checkSecndQuest                  
      RTS                                  
    costumSC4ed_eventTrackerCandleReverse:
      JSL.L advanceEventTrackerReverse     
      BCC checkSecndQuest                  
      RTS                                  
 
    checkSecndQuest:
      LDA.W r_ev_02_pri_attri,Y            
      AND.W #$0003                         
      BEQ +                                
      CMP.W #$0003                         
      BEQ ++                               
      EOR.B b_setSecondQuest               
      AND.W #$0001                         
      BEQ ++                               
     +
      CLC                                  
      PLA                                  
      RTL                                  
   ++ CLC                                  
      RTS   

org $83FF70      ; free space 83  
     handleBankCrossing:
      CMP.B #$A0                        
      BCC +                             
      JML.L returnDecompress         
  
    + CMP.B #$80                           
      BEQ bankChangeResolv__loop                   
      JML.L returnDecompress_80                 

    bankChangeResolv__loop:              
      LDX.B $06                            
      LDY.B $0C                            
      PHP                            ; New code to see if this is the first chunk decompressing     
      REP #$20                             
      LDA.B $14                            
      AND.W #$00FF                   ; check final byte reached                  
      BNE +                                
      JSR.W resloveBankChange        ; FIXME           
      JSR.W resloveBankChange                 
      JSR.W resloveBankChange                 
 
    + LDA.W #$0006                         
      STA.B r_ev_14_subId                  
 
    - LDA.B [r_ev_00_sprite]               
      STA.B ($03),Y                        
      INX                                  
      INY                                  
      INC.B r_ev_00_sprite                 
      CPX.B r_ev_08_xPosSub                
      BCS +                                
      INX                                  
      INY                                  
      INC.B r_ev_00_sprite                 
      BNE ++                               
      JSR.W partialBankChange                 
 
   ++ CPX.B r_ev_08_xPosSub                
      BCS +                                
      CPY.B r_ev_1c_ySpdSub                
      BCS ++                               
      BRA -                                
 
    + STZ.B r_ev_14_subId                  
 
   ++ STX.B r_ev_06_health                 
      STY.B r_ev_0c_yPosSub                
      PLP                                  
      JML.L bankChange_end_PLB              
      db $FF,$FF                           
 
    resloveBankChange:                      ; 83FFC8
      INC.B r_ev_00_sprite                 
      BNE bankNotCrossedYet                             
 
    partialBankChange:
      INC.B r_ev_02_pri_attri              
      SEP #$20                             
      LDA.B #$80                           
      STA.B $01                            
      REP #$20                             
    bankNotCrossedYet:
      RTS                                  
      
      db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF    ; needed as buffer zone to grant modularity across games.. not needed when using assembler..
      db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF   
      db $FF,$FF,$FF,$FF,$FF,$FF,$FF       
 
    resloveBankChange_extra:                ;83FFEE|D004    |83FFF4;
      BNE +                                
      JML.L returnBank_resolveEqual                 
    + CMP.B #$06                           
      BEQ +                                
      JML.L returnBankChangeResolver__01                 
    + JMP.W bankChangeResolv__loop                 
      db $FF                               

}      

{ ; -- general code fixes across game
org $80D419   
    JSL.L deathEntranceEventLoadDirectionSC4ed ;80D419|2292CB85|85CB92;  fix event check FixSC4ed
    NOP   
org $85CB92
  deathEntranceEventLoadDirectionSC4ed:
    PHA                                  ;85CB92|48      |      ;
    LDA.W w_deathEntrance                ;85CB93|ADD413  |8113D4;
    AND.W #$0001                         ;85CB96|290100  |      ;
    BEQ +                                ;85CB99|F006    |85CBA1;
    PLA                                  ;85CB9B|68      |      ;
    EOR.W #$0001                         ;85CB9C|490100  |      ;
    BRA ++                               ;85CB9F|8001    |85CBA2;

  + PLA                                  ;85CBA1|68      |      ;

 ++ STA.B b_eventSpawnDirection          ;85CBA2|859A    |00009A;
    RTL                                  ;85CBA4|6B      |      ; end sc4ed fixes

org $82BB03
    JSR.W sc4edExitHandlerNew01
org $82BB13
    dw sc4edExitHandlerNew00             ;82BB13|        |82BB1B;
    dw sc4edExitHandlerNew00             ;82BB15|        |82BB1B;
    dw sc4edExitHandlerNewCutScene02     ;82BB17|        |82BB4E;
    dw sc4edExitHandlerNewCutScene02     ;82BB19|        |82BB4E;

org $82BB1B
  levelTransitTable = $A0C000
  
  sc4edExitHandlerNew00:
    PHX                                  ;82BB1B|DA      |      ;
    LDA.B b_currentLevel                 ;82BB1C|A586    |000086;
    ASL A                                ;82BB1E|0A      |      ;
    ASL A                                ;82BB1F|0A      |      ;
    ASL A                                ;82BB20|0A      |      ;
    CLC                                  ;82BB21|18      |      ;
    ADC.B r_ev_3c,X                      ;82BB22|753C    |00003C;
    ASL A                                ;82BB24|0A      |      ;
    TAX                                  ;82BB25|AA      |      ;
    LDA.L levelTransitTable,X            ;82BB26|BF00C0A0|A0C000;
    AND.W #$00FF                         ;82BB2A|29FF00  |      ;
    STA.B b_currentLevel                 ;82BB2D|8586    |000086;
    LDA.L levelTransitTable,X            ;82BB2F|BF00C0A0|A0C000;
    XBA                                  ;82BB33|EB      |      ;
    AND.W #$00FF                         ;82BB34|29FF00  |      ;
    PLX                                  ;82BB37|FA      |      ;
    STA.W w_deathEntrance                ;82BB38|8DD413  |8113D4;
    LDA.W #$0006                         ;82BB3B|A90600  |      ;
    STA.B b_mainGameState                ;82BB3E|8570    |000070;
    RTL                                  ;82BB40|6B      |      ;
 
  sc4edExitHandlerNew01:
    CMP.W #$0008                         ;82BB41|C90800  |      ;
    BCS +                                ;82BB44|B003    |82BB49;
    LDA.W #$0000                         ;82BB46|A90000  |      ;

  + AND.W #$0003                         ;82BB49|290300  |      ;
    RTS                                  ;82BB4C|60      |      ;
    db $ED                               ;82BB4D|        |      ;

  sc4edExitHandlerNewCutScene02:
    LDA.B r_ev_3c,X                      ;82BB4E|B53C    |00003C;
    LSR A                                ;82BB50|4A      |      ;
    LSR A                                ;82BB51|4A      |      ;
    LSR A                                ;82BB52|4A      |      ;
    LSR A                                ;82BB53|4A      |      ;
    AND.W #$000F                         ;82BB54|290F00  |      ;
    STA.W $1C02                          ;82BB57|8D021C  |811C02;
    STZ.W w_state_Map_Scene              ;82BB5A|9C001C  |811C00;
    NOP                                  ;82BB5D|EA      |      ; remove increment SC4ed CutScene
    NOP                                  ;82BB5E|EA      |      ;
    LDA.W #$00FC                         ;82BB5F|A9FC00  |      ;
    JSL.L playSFX_A                      ;82BB62|22E38580|8085E3;
    LDA.W #$000B                         ;82BB66|A90B00  |      ;
    JMP.W SC4Ed_LvL_transitHandler       ;82BB69|4CC0FF  |82FFC0;

org $8CFF8C
    LDA.W #$0006                         ;8CFF8C|A90600  |      ; event_ID_14_PillarExit
    JSL.L SC4Ed_LvL_transitHandler       ;8CFF8F|22C0FF82|82FFC0; SC4ed Fix
    NOP                                  ;8CFF93|EA      |      ;
    NOP                                  ;8CFF94|EA      |      ;
    NOP                                  ;8CFF95|EA      |      ;

org $82BB5D
    NOP                                  ;82BB5D|EA      |      ; remove increment SC4ed CutScene
    NOP                                  ;82BB5E|EA      |      ; CutScene

org $82BB69
    JMP.W SC4Ed_LvL_transitHandler       ;82BB69|4CC0FF  |82FFC0;

org $82FFC0
  SC4Ed_LvL_transitHandler:
    STA.B b_mainGameState                ;82FFC0|8570    |000070; put A onto 70 and loads level based on expandet Table
    PHX                                  ;82FFC2|DA      |      ;
    LDA.B b_currentLevel                 ;82FFC3|A586    |000086;
    ASL A                                ;82FFC5|0A      |      ;
    ASL A                                ;82FFC6|0A      |      ;
    ASL A                                ;82FFC7|0A      |      ;
    ASL A                                ;82FFC8|0A      |      ;
    TAX                                  ;82FFC9|AA      |      ;
    LDA.L levelTransitTable,X            ;82FFCA|BF00C0A0|A0C000;
    AND.W #$00FF                         ;82FFCE|29FF00  |      ;
    STA.B b_currentLevel                 ;82FFD1|8586    |000086;
    LDA.L levelTransitTable,X            ;82FFD3|BF00C0A0|A0C000;
    XBA                                  ;82FFD7|EB      |      ;
    AND.W #$00FF                         ;82FFD8|29FF00  |      ;
    STA.W w_deathEntrance                ;82FFDB|8DD413  |8113D4;
    PLX                                  ;82FFDE|FA      |      ;
    RTL                                  ;82FFDF|6B      |      ;

org $83E65F
  NewSC4edRotatingLevelExitTweak:
    JSL.L SC4Ed_LvL_transitHandler       ;83E65F|22C0FF82|82FFC0;

org $85FF38
  NEWcutSceneHandlerSC4ed00:
    LDA.W #$0003                         ;85FF38|A90300  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;85FF3B|5CC0FF82|82FFC0;

org $85FF61
  NEWcutSceneHandlerSC4ed01:
    INC.W w_levelSelect__13e8            ;85FF61|EEE813  |8113E8;
    JMP.W NEWcutSceneHandlerSC4ed02      ;85FF64|4CC0FF  |85FFC0;

org $85FFC0
  NEWcutSceneHandlerSC4ed02:
    PHX                                  ;85FFC0|DA      |      ;
    LDA.B b_currentLevel                 ;85FFC1|A586    |000086;
    ASL A                                ;85FFC3|0A      |      ;
    ASL A                                ;85FFC4|0A      |      ;
    ASL A                                ;85FFC5|0A      |      ;
    ASL A                                ;85FFC6|0A      |      ;
    TAX                                  ;85FFC7|AA      |      ;
    LDA.L levelTransitTable,X            ;85FFC8|BF00C0A0|A0C000;
    AND.W #$00FF                         ;85FFCC|29FF00  |      ;
    STA.B b_currentLevel                 ;85FFCF|8586    |000086;
    LDA.L levelTransitTable,X            ;85FFD1|BF00C0A0|A0C000;
    XBA                                  ;85FFD5|EB      |      ;
    AND.W #$00FF                         ;85FFD6|29FF00  |      ;
    STA.W w_deathEntrance                ;85FFD9|8DD413  |8113D4;
    PLX                                  ;85FFDC|FA      |      ;
    RTL                                  ;85FFDD|6B      |      ; end SC4ed Tweaks
 
org $86C4A7
  NEWbossMedusaSC4Ed_ExitHandler:
    STZ.W w_deathEntrance                ;86C4A7|9CD413  |8113D4;
    LDA.W #$0006                         ;86C4AA|A90600  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;86C4AD|5CC0FF82|82FFC0;
 
org $84E80E
 NEWbossGrakulSC4Ed_ExitHandler:
    STZ.W w_state_Map_Scene              ;84E80E|9C001C  |811C00;
    LDA.W #$0006                         ;84E811|A90600  |      ;
    STA.W $1C02                          ;84E814|8D021C  |811C02;
    LDA.W #$000B                         ;84E817|A90B00  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;84E81A|5CC0FF82|82FFC0;
 
org $83E31A
  NewLevel01SC4Ed_ExitHandler:
    LDA.W #$0006                         ;83E31A|A90600  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;83E31D|5CC0FF82|82FFC0;
 
org $86C51E
  NewBossPuwexilSC4Ed_ExitHandler:
    STZ.W w_deathEntrance                ;86C51E|9CD413  |8113D4;
    LDA.W #$0006                         ;86C521|A90600  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;86C524|5CC0FF82|82FFC0;

org $86C18C
  NewBossMummySC4Ed_ExitHandler:
    STZ.W w_state_Map_Scene              ;86C18C|9C001C  |001C00;
    LDA.W #$0009                         ;86C18F|A90900  |      ;
    STA.W $1C02                          ;86C192|8D021C  |001C02;
    LDA.W #$000B                         ;86C195|A90B00  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;86C198|5CC0FF82|82FFC0;
 
org $86C2EB
  NewBossDeathSC4Ed_ExitHandler:
    STZ.W w_deathEntrance                ;86C2EB|9CD413  |0013D4;
    LDA.W #$0006                         ;86C2EE|A90600  |      ;
    JML.L SC4Ed_LvL_transitHandler       ;86C2F1|5CC0FF82|82FFC0; 

org $86BA3E
    NOP                                  ;86BA3E|EA      |      ; remove Increment On Bat SC4ed Edit
    NOP                                  ;86BA3F|EA      |      ;
 
org $8280AF
  newSC4ed_reversLevelSupport_death:
    JSL.L loadNewDeathEntranceRoutineSC4ed  ;8280AF|2290BE85|85BE90;
    NOP

org $8CFD57
  newSC4edContinueSupport:
    JSL.L loadNewDeathEntranceRoutineSC4ed  ;8CFD57|2290BE85|85BE90;
    NOP                                   ;8CFD5B|EA      |      ;

org $85BE90
  loadNewDeathEntranceRoutineSC4ed:
    PHX                                  ;85BE90|DA      |      ; new death entrance code
    CMP.B b_currentLevel                 ;85BE91|C586    |000086;
    BEQ +                                ;85BE93|F007    |85BE9C;
    STA.B b_currentLevel                 ;85BE95|8586    |000086;
    LDA.W #$0000                         ;85BE97|A90000  |      ;
    BRA ++                               ;85BE9A|8016    |85BEB2;
 
  + LDA.W w_deathEntrance                ;85BE9C|ADD413  |8113D4;
    ASL A                                ;85BE9F|0A      |      ;
    ASL A                                ;85BEA0|0A      |      ;
    ASL A                                ;85BEA1|0A      |      ;
    ASL A                                ;85BEA2|0A      |      ;
    ASL A                                ;85BEA3|0A      |      ;
    XBA                                  ;85BEA4|EB      |      ;
    CLC                                  ;85BEA5|18      |      ;
    ADC.B b_currentLevel                 ;85BEA6|6586    |000086;
    XBA                                  ;85BEA8|EB      |      ;
    TAX                                  ;85BEA9|AA      |      ;
    LDA.L entranceDeath_State00_Data,X   ;85BEAA|BF0080A7|A78000;
    XBA                                  ;85BEAE|EB      |      ;
    AND.W #$00FF                         ;85BEAF|29FF00  |      ;
 
 ++ STA.W w_deathEntrance                ;85BEB2|8DD413  |8113D4;
    PLX                                  ;85BEB5|FA      |      ;
    RTL                                  ;85BEB6|6B      |      ;

org $86B55D
    NOP                                  ;86B55D|EA      |      ;
    NOP                                  ;86B55E|EA      |      ;
org $86B593
    NOP                                  ;86B593|EA      |      ;
    NOP                                  ;86B594|EA      |      ;
    
}

   
   endif 

  if !clearCompressedData == 1 

;org $878000  ; SC4Ed crashes if cleared 
;pad $87ffff

org $888000   ; Simon Sheet 
pad $88ffff

org $898000   ; Simon Sheet 
pad $89ffff
  
org $8a8000   ; Simon Sheet 
pad $8affff   

org $8b8000   ; !player stuff
pad $8bffff

org $8c8000   ; !tile animation 
pad $8cF800   ; some event code toward the end 

org $8d8000   ; expanded music start
pad $8dffff   ;
              ;
org $8e8000   ;
pad $8effff   ;
              ;
org $8f8000   ;
pad $8fffff   ;
              ;
org $908000   ;
pad $90ffff   ;
              ;
org $918000   ;
pad $91ffff   ;
              ;
org $928000   ; expanded music end 92F680
pad $92ffff

org $938000   ; new free space for code till $99fab1 
pad $93ffff

org $948000
pad $94ffff

org $958000
pad $95ffff

org $968000
pad $96ffff

org $978000
pad $97ffff

org $988000
pad $98ffff

org $998000  
pad $99fab1     ; koranot mode7 mapping

org $9a8000
pad $9affff

org $9b8000
pad $9bffff

;org $9c8000    ; used by ImGUI_SC4Ed BRR wave-tables?
;pad $9cffff

org $9d8000
pad $9dffff     ; musicSample_00 MUSIC_1DAD35   - 1ddcb5?? ..unusedSamples??   

org $9e8000
pad $9effff

org $9f8000     ; autoplay data toward the end 
pad $9fef0e

endif 
  
    incsrc "code/realocateData.asm"
  
    incsrc "code/music.asm"   ; expanded realocated at bank 8D - 92  
   
  if !patches == 1  
    incsrc "code/patches.asm"
  endif 
  

pullPC
assert pc() <= $A4ffff



; -- hotFixs WIP ------------------------------------------------  


{ ; move tile animation 
org $8b8000
  { ; files
    GFX_tileAnim_water_00:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_water_00.fig"
    GFX_tileAnim_water_01:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_water_01.fig"
    GFX_tileAnim_water_02:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_water_02.fig"
    GFX_tileAnim_water_03:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_water_03.fig"
    GFX_tileAnim_fance_00:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_fance_00.fig"
    GFX_tileAnim_fance_01:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_fance_01.fig"
    GFX_tileAnim_fance_02:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_fance_02.fig"
    GFX_tileAnim_horse_04:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_horse_04.fig"
    GFX_tileAnim_horse_05:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_horse_05.fig"
    GFX_tileAnim_swamp_06:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_swamp_06.fig"
    GFX_tileAnim_swamp_07:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_swamp_07.fig"
    GFX_tileAnim_swamp_08:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_swamp_08.fig"
    GFX_tileAnim_swamp_09:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_swamp_09.fig"
    GFX_tileAnim_slide_0A:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_slide_0A.fig"
    GFX_tileAnim_slide_0B:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_slide_0B.fig"
    GFX_tileAnim_slide_0C:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_slide_0C.fig"
    GFX_tileAnim_slide_0D:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_slide_0D.fig"
    GFX_tileAnim_waterFall_0E:      : incbin "code/gfxData/tiles/tileAnim/tileAnim_waterFall_0E.fig"
    GFX_tileAnim_waterFall_0F:      : incbin "code/gfxData/tiles/tileAnim/tileAnim_waterFall_0F.fig"
    GFX_tileAnim_aqua_10:           : incbin "code/gfxData/tiles/tileAnim/tileAnim_aqua_10.fig"
    GFX_tileAnim_aqua_11:           : incbin "code/gfxData/tiles/tileAnim/tileAnim_aqua_11.fig"
    GFX_tileAnim_aqua_12:           : incbin "code/gfxData/tiles/tileAnim/tileAnim_aqua_12.fig"
    GFX_tileAnim_aqua_13:           : incbin "code/gfxData/tiles/tileAnim/tileAnim_aqua_13.fig"
    GFX_tileAnim_grass_18:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_grass_18.fig"
    GFX_tileAnim_grass_19:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_grass_19.fig"
    GFX_tileAnim_grass_1A:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_grass_1A.fig"
    GFX_tileAnim_ify_1B:            : incbin "code/gfxData/tiles/tileAnim/tileAnim_ify_1B.fig"
    GFX_tileAnim_ify_1C:            : incbin "code/gfxData/tiles/tileAnim/tileAnim_ify_1C.fig"
    GFX_tileAnim_chainTop_1D:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_chainTop_1D.fig"
    GFX_tileAnim_chainTop_1E:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_chainTop_1E.fig"
    GFX_tileAnim_chainTop_1F:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_chainTop_1F.fig"
    GFX_tileAnim_chainTop_20:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_chainTop_20.fig"
    GFX_tileAnim_blood_21:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_blood_21.fig"
    GFX_tileAnim_blood_22:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_blood_22.fig"
    GFX_tileAnim_sideGear_23:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_sideGear_23.fig"
    GFX_tileAnim_sideGear_24:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_sideGear_24.fig"
    GFX_tileAnim_bigChain_25:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_bigChain_25.fig"
    GFX_tileAnim_bigChain_26:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_bigChain_26.fig"
    GFX_tileAnim_bigChain_27:       : incbin "code/gfxData/tiles/tileAnim/tileAnim_bigChain_27.fig"
    GFX_tileAnim_error_28:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_error_28.fig"
    GFX_tileAnim_error_29:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_error_29.fig"
    GFX_tileAnim_error_2A:          : incbin "code/gfxData/tiles/tileAnim/tileAnim_error_2A.fig"
    
    !size_tileAnim_water_00 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_water_00.fig")
    !size_tileAnim_water_01 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_water_01.fig")
    !size_tileAnim_water_02 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_water_02.fig")
    !size_tileAnim_water_03 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_water_03.fig") 
    !size_tileAnim_fance_04 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_fance_00.fig")
    !size_tileAnim_fance_05 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_fance_01.fig")
    !size_tileAnim_fance_06 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_fance_02.fig")
    !size_tileAnim_horse_07 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_horse_04.fig")
    !size_tileAnim_horse_08 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_horse_05.fig")
    !size_tileAnim_swamp_09 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_swamp_06.fig")
    !size_tileAnim_swamp_0A #= filesize("code/gfxData/tiles/tileAnim/tileAnim_swamp_07.fig")
    !size_tileAnim_swamp_0B #= filesize("code/gfxData/tiles/tileAnim/tileAnim_swamp_08.fig")
    !size_tileAnim_swamp_0C #= filesize("code/gfxData/tiles/tileAnim/tileAnim_swamp_09.fig")
    !size_tileAnim_slide_0D #= filesize("code/gfxData/tiles/tileAnim/tileAnim_slide_0A.fig")
    !size_tileAnim_slide_0E #= filesize("code/gfxData/tiles/tileAnim/tileAnim_slide_0B.fig")
    !size_tileAnim_slide_0F #= filesize("code/gfxData/tiles/tileAnim/tileAnim_slide_0C.fig")
    !size_tileAnim_slide_10 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_slide_0D.fig")
    !size_tileAnim_watFa_11 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_waterFall_0E.fig")
    !size_tileAnim_watFa_12 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_waterFall_0F.fig")
    !size_tileAnim_aqua__10 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_aqua_10.fig")
    !size_tileAnim_aqua__11 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_aqua_11.fig")
    !size_tileAnim_aqua__12 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_aqua_12.fig")
    !size_tileAnim_aqua__13 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_aqua_13.fig")
    !size_tileAnim_grass_17 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_grass_18.fig")
    !size_tileAnim_grass_18 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_grass_19.fig")
    !size_tileAnim_grass_19 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_grass_1A.fig")
    !size_tileAnim_ify___1B #= filesize("code/gfxData/tiles/tileAnim/tileAnim_ify_1B.fig")
    !size_tileAnim_ify___1C #= filesize("code/gfxData/tiles/tileAnim/tileAnim_ify_1C.fig")
    !size_tileAnim_chaTo_1C #= filesize("code/gfxData/tiles/tileAnim/tileAnim_chainTop_1D.fig")
    !size_tileAnim_chaTo_1D #= filesize("code/gfxData/tiles/tileAnim/tileAnim_chainTop_1E.fig")
    !size_tileAnim_chaTo_1E #= filesize("code/gfxData/tiles/tileAnim/tileAnim_chainTop_1F.fig")
    !size_tileAnim_chaTo_1F #= filesize("code/gfxData/tiles/tileAnim/tileAnim_chainTop_20.fig")
    !size_tileAnim_blood_21 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_blood_21.fig")
    !size_tileAnim_blood_22 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_blood_22.fig")
    !size_tileAnim_sidGe_22 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_sideGear_23.fig")
    !size_tileAnim_sidGe_23 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_sideGear_24.fig")
    !size_tileAnim_bigCh_24 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_bigChain_25.fig")
    !size_tileAnim_bigCh_25 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_bigChain_26.fig")
    !size_tileAnim_bigCh_26 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_bigChain_27.fig")
    !size_tileAnim_error_28 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_error_28.fig")
    !size_tileAnim_error_29 #= filesize("code/gfxData/tiles/tileAnim/tileAnim_error_29.fig")
    !size_tileAnim_error_2A #= filesize("code/gfxData/tiles/tileAnim/tileAnim_error_2A.fig")
  }

org $8187BF
  { ; levelTileAnim pointer 
  
  levelTileAnim_Empty: 
      dw $0000,$0000                          ;8187BF|        |      ;
  levelTileAnim_water_01:   
      dw $0001                                ;8187C3|        |      ;
      dw tileAnim_water_SrcDest_00            ;8187C5|        |818807;

  levelTileAnim_fance_02:   
      dw $0001                                ;8187C7|        |      ;
      dw tileAnim_fance_SrcDest_01            ;8187C9|        |818849;
    
  levelTileAnim_horse_03:   
      dw $0001                                ;8187CB|        |      ;
      dw tileAnim_horse_SrcDest_02            ;8187CD|        |81887E;
    
  levelTileAnim_swamp_04:   
      dw $0001                                ;8187CF|        |      ;
      dw tileAnim_swamp_SrcDest_03            ;8187D1|        |8188A2;
      
  levelTileAnim_slide_05:   
      dw $0001                                ;8187D3|        |      ;
      dw tileAnim_slide_SrcDest_04            ;8187D5|        |8188E4;
      
  levelTileAnim_slide_06:   
      dw $0001                                ;8187D7|        |      ;
      dw tileAnim_slide_SrcDest_05            ;8187D9|        |8188F2;
      
  levelTileAnim_waterFall_07:   
      dw $0001                                ;8187DB|        |      ;
      dw tileAnim_waterFall_SrcDest_06        ;8187DD|        |818934;
      
  levelTileAnim_aqua_08:    
      dw $0001                                ;8187DF|        |      ;
      dw tileAnim_aqua_SrcDest_07             ;8187E1|        |818958;
      
  levelTileAnim_aqua_09:    
      dw $0001                                ;8187E3|        |      ;
      dw tileAnim_aqua_SrcDest_08             ;8187E5|        |81899A;
      
  levelTileAnim_grass_10:   
      dw $0001                                ;8187E7|        |      ;
      dw tileAnim_grass_SrcDest_09            ;8187E9|        |8189DC;
      
  levelTileAnim_ify_11:   
      dw $0001                                ;8187EB|        |      ;
      dw tileAnim_ify_SrcDest_0a              ;8187ED|        |818A11;
      
  levelTileAnim_chainTop_12:    
      dw $0001                                ;8187EF|        |      ;
      dw tileAnim_chainTop_SrcDest_0b         ;8187F1|        |818A35;
      
  levelTileAnim_chain_13:   
      dw $0001                                ;8187F3|        |      ;
      dw tileAnim_chain_SrcDest_0c            ;8187F5|        |818A3F;
      
  levelTileAnim_blood_14:   
      dw $0001                                ;8187F7|        |      ;
      dw tileAnim_blood_SrcDest_0d            ;8187F9|        |818A7D;
      
  levelTileAnim_sideGear_15:    
      dw $0001                                ;8187FB|        |      ;
      dw tileAnim_sideGear_SrcDest_0e         ;8187FD|        |818AA1;
      
  levelTileAnim_bigChain_16:    
      dw $0001                                ;8187FF|        |      ;
      dw tileAnim_bigChain_SrcDest_0f         ;818801|        |818AC5;
      
  levelTileAnim_unusedMod7_17:    
      dw $0001                                ;818803|        |      ;
      dw tileAnim_error_SrcDest_10            ;818805|        |818AF8;
  
  }
  
  { ; tileAnimTables 

  tileAnim_water_SrcDest_00:
    dw $0006                                  ;818807|        |      ; frame delay
    dw $8000                                  ;818809|        |      ; donno
    dw tileAnim_water_00                      ;81880B|        |818815;
    dw tileAnim_water_01                      ;81880D|        |818822;
    dw tileAnim_water_02                      ;81880F|        |81882F;
    dw tileAnim_water_03                      ;818811|        |81883C;
    dw $0000                                  ;818813|        |      ; end
 
    tileAnim_water_00:
      dw $0080                                ;818815|        |      ;              00
      dw $1801                                ;818817|        |      ; VRAM_DATA ?? 02
      dw $26A0                                ;818819|        |      ; dest VRAM    04
      dl GFX_tileAnim_water_00                ;81881B|        |7FE000; src          06
      dw !size_tileAnim_water_00              ;81881E|        |      ; size         09  
      dw $0000                                ;818820|        |      ; end
  
    tileAnim_water_01:
      dw $0080,$1801,$26A0                    
      dl GFX_tileAnim_water_01     ; dl $7FE080                              
      dw !size_tileAnim_water_01
      dw $0000                          
    
    tileAnim_water_02:  
      dw $0080,$1801,$26A0                    
      dl GFX_tileAnim_water_02     ; dl $7FE100                              
      dw !size_tileAnim_water_02
      dw $0000                          
    
    tileAnim_water_03:  
      dw $0080,$1801,$26A0                    
      dl GFX_tileAnim_water_03     ; dl $7FE180                              
      dw !size_tileAnim_water_03
      dw $0000                          
  
  tileAnim_fance_SrcDest_01:  
    dw $0006,$8000                            
    dw tileAnim_fance_00                      
    dw tileAnim_fance_01                      
    dw tileAnim_fance_02                      
    dw tileAnim_fance_01                      
    dw $0000                                  
  
    tileAnim_fance_00:  
      dw $0080,$1801,$2370                    
      dl GFX_tileAnim_fance_00     ; $7FED00                              
      dw !size_tileAnim_fance_04
      dw $0000                          
    
    tileAnim_fance_01:
      dw $0080,$1801,$2370                                                
      dl GFX_tileAnim_fance_01     ; $7FEDC0                      
      dw !size_tileAnim_fance_05
      dw $0000                  
    
    tileAnim_fance_02:  
      dw $0080,$1801,$2370            
      dl GFX_tileAnim_fance_02     ; $7FEE80                      
      dw !size_tileAnim_fance_06
      dw $0000                  
  
  tileAnim_horse_SrcDest_02:  
    dw $0018,$8000                    
    dw tileAnim_horse_04              
    dw tileAnim_horse_05              
    dw $0000                          
  
    tileAnim_horse_04:  
      dw $0080,$1801,$22E0            
      dl GFX_tileAnim_horse_04      ; $7FE200                      
      dw !size_tileAnim_horse_07
      dw $0000                  
    
    tileAnim_horse_05:  
      dw $0080,$1801,$22E0            
      dl GFX_tileAnim_horse_05      ; $7FE240                      
      dw !size_tileAnim_horse_08
      dw $0000                  
  
  tileAnim_swamp_SrcDest_03:  
    dw $000C,$8000                    
    dw tileAnim_swamp_06              
    dw tileAnim_swamp_07              
    dw tileAnim_swamp_08              
    dw tileAnim_swamp_09              
    dw $0000                          
 
    tileAnim_swamp_06:
      dw $0080,$1801,$27B0            
      dl GFX_tileAnim_swamp_06      ; $7FE280                      
      dw !size_tileAnim_swamp_09
      dw $0000                  
    
    tileAnim_swamp_07:  
      dw $0080,$1801,$27B0            
      dl GFX_tileAnim_swamp_07      ; $7FE300                      
      dw !size_tileAnim_swamp_0A
      dw $0000                  
    
    tileAnim_swamp_08:  
      dw $0080,$1801,$27B0            
      dl GFX_tileAnim_swamp_08      ; $7FE380                      
      dw !size_tileAnim_swamp_0B
      dw $0000                  
    
    tileAnim_swamp_09:  
      dw $0080,$1801,$27B0            
      dl GFX_tileAnim_swamp_09      ; $7FE400                      
      dw !size_tileAnim_swamp_0C
      dw $0000                  
  
  tileAnim_slide_SrcDest_04:  
    dw $0004,$8000                    
    dw tileAnim_slide_0A              
    dw tileAnim_slide_0B              
    dw tileAnim_slide_0C              
    dw tileAnim_slide_0D              
    dw $0000                          
  
  tileAnim_slide_SrcDest_05:
    dw $0004,$8000                        
    dw tileAnim_slide_0D                  
    dw tileAnim_slide_0C                  
    dw tileAnim_slide_0B                  
    dw tileAnim_slide_0A                  
    dw $0000                              
  
    tileAnim_slide_0A:  
      dw $0080,$1801,$2900                
      dl GFX_tileAnim_slide_0A      ; $7FE480                          
      dw !size_tileAnim_slide_0D
      dw $0000                      
    
    tileAnim_slide_0B:  
      dw $0080,$1801,$2900                
      dl GFX_tileAnim_slide_0B      ; $7FE500                          
      dw !size_tileAnim_slide_0E
      dw $0000                      
    
    tileAnim_slide_0C:  
      dw $0080,$1801,$2900                
      dl GFX_tileAnim_slide_0C      ; $7FE580                          
      dw !size_tileAnim_slide_0F
      dw $0000                      
    
    tileAnim_slide_0D:  
      dw $0080,$1801,$2900                
      dl GFX_tileAnim_slide_0D      ; $7FE600                          
      dw !size_tileAnim_slide_10
      dw $0000                      
  
  tileAnim_waterFall_SrcDest_06:  
    dw $0004,$8000                        
    dw tileAnim_waterFall_0E              
    dw tileAnim_waterFall_0F              
    dw $0000                              
 
    tileAnim_waterFall_0E:
      dw $0080,$1801,$2430              
      dl GFX_tileAnim_waterFall_0E  ; $7FE680                        
      dw !size_tileAnim_watFa_11
      dw $0000                    
    
    tileAnim_waterFall_0F:  
      dw $0080,$1801,$2430              
      dl GFX_tileAnim_waterFall_0F  ; $7FE7C0                        
      dw !size_tileAnim_watFa_12
      dw $0000                    
  
  tileAnim_aqua_SrcDest_07: 
    dw $0008,$8000                      
    dw tileAnim_aqua_10                 
    dw tileAnim_aqua_11                 
    dw tileAnim_aqua_12                 
    dw tileAnim_aqua_13                 
    dw $0000                            
  
    tileAnim_aqua_10: 
      dw $0080,$1801,$26E0              
      dl GFX_tileAnim_aqua_10     ; $7FE920                        
      dw !size_tileAnim_aqua__10
      dw $0000                    
    
    tileAnim_aqua_11: 
      dw $0080,$1801,$26E0              
      dl GFX_tileAnim_aqua_11     ; $7FE940                        
      dw !size_tileAnim_aqua__11
      dw $0000                    
    
    tileAnim_aqua_12: 
      dw $0080,$1801,$26E0              
      dl GFX_tileAnim_aqua_12     ; $7FE900                        
      dw !size_tileAnim_aqua__12
      dw $0000                    
    
    tileAnim_aqua_13: 
      dw $0080,$1801,$26E0              
      dl GFX_tileAnim_aqua_13     ; $7FE960                        
      dw !size_tileAnim_aqua__13
      dw $0000                    
 
  tileAnim_aqua_SrcDest_08:
    dw $0008,$8000                        
    dw tileAnim_aqua_14                   
    dw tileAnim_aqua_15                   
    dw tileAnim_aqua_16                   
    dw tileAnim_aqua_17                   
    dw $0000                              
  
    tileAnim_aqua_14: 
      dw $0080,$1801,$26F0                
      dl GFX_tileAnim_aqua_12     ; $7FE900                          
      dw !size_tileAnim_aqua__12
      dw $0000                      
    
    tileAnim_aqua_15: 
      dw $0080,$1801,$26F0                
      dl GFX_tileAnim_aqua_13     ; $7FE960                          
      dw !size_tileAnim_aqua__13
      dw $0000                      
    
    tileAnim_aqua_16: 
      dw $0080,$1801,$26F0                
      dl GFX_tileAnim_aqua_10     ; $7FE920                          
      dw !size_tileAnim_aqua__10
      dw $0000                      
    
    tileAnim_aqua_17: 
      dw $0080,$1801,$26F0                
      dl GFX_tileAnim_aqua_11     ; $7FE940                          
      dw !size_tileAnim_aqua__11
      dw $0000                      
  
  tileAnim_grass_SrcDest_09:  
    dw $0005,$8000                        
    dw tileAnim_grass_18                  
    dw tileAnim_grass_19                  
    dw tileAnim_grass_1A                  
    dw tileAnim_grass_19                  
    dw $0000                              
 
    tileAnim_grass_18:
      dw $0080,$1801,$2370          
      dl GFX_tileAnim_grass_18    ; $7FE980                    
      dw !size_tileAnim_grass_17
      dw $0000                
    
    tileAnim_grass_19:  
      dw $0080,$1801,$2370          
      dl GFX_tileAnim_grass_19    ; $7FEA00                    
      dw !size_tileAnim_grass_18
      dw $0000                
    
    tileAnim_grass_1A:  
      dw $0080,$1801,$2370          
      dl GFX_tileAnim_grass_1A    ; $7FEA80                    
      dw !size_tileAnim_grass_19
      dw $0000                
  
  tileAnim_ify_SrcDest_0a:  
    dw $000A,$8000                  
    dw tileAnim_ify_1B              
    dw tileAnim_ify_1C              
    dw $0000                        
  
    tileAnim_ify_1B:  
      dw $0080,$1801,$29D0          
      dl GFX_tileAnim_ify_1B      ; $7FEB00                    
      dw !size_tileAnim_ify___1B
      dw $0000                
    
    tileAnim_ify_1C:  
      dw $0080,$1801,$29D0          
      dl GFX_tileAnim_ify_1C      ; $7FEC00                    
      dw !size_tileAnim_ify___1C
      dw $0000                
  
  tileAnim_chainTop_SrcDest_0b: 
    dw $0005,$8000                  
    dw tileAnim_chainTop_1D         
    dw tileAnim_chainTop_1E         
    dw $0000                        
  
  tileAnim_chain_SrcDest_0c:  
    dw $0005,$8000                  
    dw tileAnim_chain_1F            
    dw tileAnim_chain_20            
    dw $0000                        
  
    tileAnim_chainTop_1D: 
      dw $0080,$1801,$2E70          
      dl GFX_tileAnim_chainTop_1D     ; $7FEF40                    
      dw !size_tileAnim_chaTo_1C
      dw $0000                
    
    tileAnim_chainTop_1E: 
      dw $0080,$1801,$2E70          
      dl GFX_tileAnim_chainTop_1E     ; $7FF000                    
      dw !size_tileAnim_chaTo_1D
      dw $0000                
    
    tileAnim_chain_1F:  
      dw $0080,$1801,$2FC0          
      dl GFX_tileAnim_chainTop_1F     ; $7FF0C0                    
      dw !size_tileAnim_chaTo_1E
      dw $0000                
    
    tileAnim_chain_20:  
      dw $0080,$1801,$2FC0          
      dl GFX_tileAnim_chainTop_20     ; $7FF100                    
      dw !size_tileAnim_chaTo_1F
      dw $0000                
  
  tileAnim_blood_SrcDest_0d:  
    dw $0005,$8000                  
    dw tileAnim_blood_21            
    dw tileAnim_blood_22            
    dw $0000                        
  
    tileAnim_blood_21:  
      dw $0080,$1801,$3FC0          
      dl GFX_tileAnim_blood_21        ; $7FF0C0                    
      dw !size_tileAnim_blood_21
      dw $0000                
    
    tileAnim_blood_22:  
      dw $0080,$1801,$3FC0          
      dl GFX_tileAnim_blood_22        ; $7FF100                    
      dw !size_tileAnim_blood_22
      dw $0000                
  
  tileAnim_sideGear_SrcDest_0e: 
    dw $0005,$8000                  
    dw tileAnim_sideGear_23         
    dw tileAnim_sideGear_24         
    dw $0000                        
  
    tileAnim_sideGear_23: 
      dw $0080,$1801,$2260          
      dl GFX_tileAnim_sideGear_23     ; $7FF140                    
      dw !size_tileAnim_sidGe_22
      dw $0000                
    
    tileAnim_sideGear_24: 
      dw $0080,$1801,$2260          
      dl GFX_tileAnim_sideGear_24     ; $7FF1C0                    
      dw !size_tileAnim_sidGe_23
      dw $0000                
  
  tileAnim_bigChain_SrcDest_0f: 
    dw $0004,$8000                  
    dw tileAnim_bigChain_25         
    dw tileAnim_bigChain_26         
    dw tileAnim_bigChain_27         
    dw $0000                        
  
    tileAnim_bigChain_25: 
      dw $0080,$1801,$2BA0          
      dl GFX_tileAnim_bigChain_25       ; $7FF240                    
      dw !size_tileAnim_bigCh_24
      dw $0000                
    
    tileAnim_bigChain_26: 
      dw $0080,$1801,$2BA0          
      dl GFX_tileAnim_bigChain_26       ; $7FF280                    
      dw !size_tileAnim_bigCh_25
      dw $0000                
    
    tileAnim_bigChain_27: 
      dw $0080,$1801,$2BA0          
      dl GFX_tileAnim_bigChain_27       ; $7FF2C0                    
      dw !size_tileAnim_bigCh_26
      dw $0000                
  
  tileAnim_error_SrcDest_10:  
    dw $0005,$8000                  
    dw tileAnim_error_28            
    dw tileAnim_error_29            
    dw tileAnim_error_2A            
    dw $0000                        
 
    tileAnim_error_28:
      dw $0080,$1900,$0100                  
      dl GFX_tileAnim_error_28           ; $7FF800                            
      dw !size_tileAnim_error_28
      dw $0000                        
    
    tileAnim_error_29:                             
      dw $0080,$1900,$0100                        
      dl GFX_tileAnim_error_29           ; $7FF900                            
      dw !size_tileAnim_error_29
      dw $0000                        
    
    tileAnim_error_2A:  
      dw $0080,$1900,$0100                  
      dl GFX_tileAnim_error_2A           ; $7FFA00                            
      dw !size_tileAnim_error_2A
      dw $0000                        
assert pc() <= $818B2B   
}

}


{ ; expand level type 
org $86B543
      nop             
      lda #$0003      ; always 3
org $86B79E
      LDA.B b_currentLevel
      ASL
      TAX 
      LDA.L levelCollusionType,X
      STA.B b_IndexSpecialLevelBehavier    ;86B7C3|85AE    |0000AE;
      bra +
pad $86B7C5   
  +

org $85BD80     ; fixTable
  levelCollusionType:    
      dw $0000    ; 00 level 
      dw $0003    ; 01 level 
      dw $0000    ; 02 level 
      dw $0000    ; 03 level 
      dw $0000    ; 04 level 
      dw $0000    ; 05 level 
      dw $0000    ; 06 level 
      dw $0000    ; 07 level 
      dw $0000    ; 08 level 
      dw $0000    ; 09 level 
      dw $0000    ; 0a level 
      dw $0000    ; 0b level 
      dw $0000    ; 0c level 
      dw $0000    ; 0d level 
      dw $0002    ; 0e level 
      dw $0002    ; 0f level 
      dw $0002    ; 10 level 
      dw $0002    ; 11 level 
      dw $0002    ; 12 level 
      dw $0000    ; 13 level 
      dw $0000    ; 14 level 
      dw $0000    ; 15 level 
      dw $0000    ; 16 level 
      dw $0001    ; 17 level 
      dw $0000    ; 18 level 
      dw $0000    ; 19 level 
      dw $0000    ; 1a level 
      dw $0000    ; 1b level 
      dw $0000    ; 1c level 
      dw $0000    ; 1d level 
      dw $0000    ; 1e level 
      dw $0000    ; 1f level 
      dw $0000    ; 20 level 
      dw $0000    ; 21 level 
      dw $0000    ; 22 level 
      dw $0000    ; 23 level 
      dw $0000    ; 24 level 
      dw $0000    ; 25 level 
      dw $0000    ; 26 level 
      dw $0000    ; 27 level 
      dw $0000    ; 28 level 
      dw $0000    ; 29 level 
      dw $0000    ; 2a level 
      dw $0000    ; 2b level 
      dw $0000    ; 2c level 
      dw $0000    ; 2d level 
      dw $0000    ; 2e level 
      dw $0000    ; 2f level 
      dw $0000    ; 30 level 
      dw $0000    ; 31 level 
      dw $0000    ; 32 level 
      dw $0000    ; 33 level 
      dw $0000    ; 34 level 
      dw $0000    ; 35 level 
      dw $0000    ; 36 level 
      dw $0000    ; 37 level 
      dw $0000    ; 38 level 
      dw $0000    ; 39 level 
      dw $0000    ; 3a level 
      dw $0000    ; 3b level 
      dw $0000    ; 3c level 
      dw $0000    ; 3d level 
      dw $0000    ; 3e level 
      dw $0000    ; 3f level 
      dw $0000    ; 40 level 
      dw $0000    ; 41 level 
      dw $0000    ; 42 level 
      dw $0000    ; 43 level 
assert pc() <= $85BE08
org $8cff77       ; exitPillar hotFix
  nop #$5
org $84A619  
sprite_ID_423_pillarExit:
    db $1A                            
    dd $2E04B000,$2E06B010            
    dd $2E08B020,$2E00C010            
    dd $2E02C020,$2E0CD010            
    dd $2E02D020,$2E00E010            
    dd $2E0EE020,$2E00F010            
    dd $2E20F020,$2E000010            
    dd $2E200020,$2E0C1010            
    dd $2E221020,$2E002010            
    dd $2E202020,$2E003010            
    dd $2E223020,$2E0C4010            
    dd $2E204020,$2EE85000            
    dd $2E245010,$2E265020            
    dd $2EE86010,$2E266020     

}