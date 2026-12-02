Month = os.date("%m")
Day = os.date("%d")

--rebalance part
local MetroLine_BodyExpert_Convert = restoration and restoration.Options:GetValue("OTHER/MetroLineBodyExpertConvert")
local Daring_Target_Enable = restoration and restoration.Options:GetValue("OTHER/DaringTagetingChange")
local Counter_Strike_Revert = restoration and restoration.Options:GetValue("OTHER/CounterStrikeRevert")
--local ViNight_PECM = restoration and restoration.Options:GetValue("OTHER/ViNightWeirdPECM")

local weapon_names = restoration and restoration.Options:GetValue("OTHER/WepNames") or 1
local easterless = restoration and (restoration.Options:GetValue("OTHER/GCGPYPMMSACText") or restoration.Options:GetValue("OTHER/GCGPYPMMSAC"))
    local eggplant = restoration and restoration.Options:GetValue("OTHER/ForceEggs/Upotte")
    local my_wife = restoration and restoration.Options:GetValue("OTHER/ForceEggs/MyWife")
    local bobcat = restoration and restoration.Options:GetValue("OTHER/ForceEggs/CrabBattle")
    local shitpost = restoration and restoration.Options:GetValue("OTHER/ForceEggs/BigMan")
    local registeredloser = restoration and restoration.Options:GetValue("OTHER/ForceEggs/EmberMyBeloved")
-- Here's a NBSP: 
-- ResMod english.json
Hooks:Add("LocalizationManagerPostInit", "ResMod_english_Localization_CSF", function(loc)
    LocalizationManager:add_localized_strings({
        --添加的设置文本--
            --Hao Jing
            ["RestorationModHaoJingOptionsButtonTitleID"] = "空手道昊京音效设置",
            ["RestorationModHaoJingOptionsButtonDescID"] = "空手道反击触发时有概率播放昊京的“任何邪恶终将绳之以法”音效的设置调整。",
            ["RestorationModHaoJingChanceOptionsButtonTitleID"] = "一般反击触发的概率（%）",
            ["RestorationModHaoJingChanceOptionsButtonDescID"] = "反击近战攻击时触发音效的概率，以百分比表示。",
            ["RestorationModHaoJingChanceCLKOptionsButtonTitleID"] = "反击CLK踢触发的概率（%）",
            ["RestorationModHaoJingChanceCLKOptionsButtonDescID"] = "反击幻影特工飞踢跑踢总之就是各种踢时触发音效的概率，以百分比表示。",
            ["RestorationModSelfHaoJingVolumeOptionsButtonTitleID"] = "播放音量（自身）",
            ["RestorationModSelfHaoJingVolumeOptionsButtonDescID"] = "自身触发反击时播放音效的音量调整。",
            ["RestorationModSyncHaoJingVolumeOptionsButtonTitleID"] = "播放音量（别人）",
            ["RestorationModSyncHaoJingVolumeOptionsButtonDescID"] = "其他玩家触发反击时播放音效的音量调整。",
            ["Daring_HaoJing_Enable"] = "对自己启用",
            ["Daring_HaoJing_Enable_desc"] = "勾选以在自己触发反击时播放音效。",
            ["Daring_HaoJing_Sync"] = "启用玩家同步",
            ["Daring_HaoJing_Sync_desc"] = "勾选以在其他玩家触发反击时于他们的位置播放音效。",
            --肯德基龙的近战反击回调
            ["Counter_Strike_Revert"] = "近战反击回调",
		    ["Counter_Strike_Revert_desc"] = "回调近战反击的效果分配，节省你宝贵的技能点。\n由肯德基龙756支持。",

        --Advanced Movement Stuff
        ["advmov_dashcontrols"] = "侧闪设置",
        ["advmov_dashcontrols_1"] = "禁用侧闪",
        ["advmov_dashcontrols_2"] = "按键绑定触发",
        ["advmov_dashcontrols_3"] = "双击移动键触发",
        ["advmov_dashcontrols_4"] = "双击绑定键触发",
        ["advmov_dash"] = "侧闪按键绑定",
        ["advmov_dashcontrols_desc"] = "决定侧闪（左/右迅速侧移一小段距离）是通过按键绑定、双击还是两者兼有进行控制。\n注意：按键绑定需要安装 HoldTheKey 才能正常工作。默认值：4",

        -- some vanilla and mod stuff
        ["menu_warp_health_init_desc"] = "突进后玩家将恢复##0##至##3##血量，具体取决于消耗的耐力值。每##5##秒最多只能恢复##50##血量。",
        ["bm_wp_upg_a_crossbow_explosion_desc"] = "带有爆炸效果的弩箭，接触目标时爆炸。\n\n爆炸伤害不受任何衰减影响。",
        ["achievement_frog_1"] = "返璞归真（Tabula Rasa）",
        ["achievement_trai_10_desc"] = "全队成员在无任何技能，身穿两件套西装，携带Castigo_.44左轮手枪和Mosconi_21G霰弹枪的情况下以强袭途径完成\"迷途纵横\"任务，难度为枪林弹雨或以上。",
        ["sm_17_obj"] = "完成\"石油大亨\"任务，难度为非常困难或以上。\n要完成此任务，你必须从头开始劫案。\n完成后要领取奖励，请使用鼠标滑轮滑下去点击奖励图标。\n\n注意事项：你将需要在第二天的豪宅中找到并收集正确的引擎。\n判断正确引擎的方法：（您可以使用截图或拍照记下该方法和需要搜集的线索）\n1.首先，搜集我们需要的线索。\n在豪宅中找到2个写有可识别英文字母的纸质笔记本，并在地下室楼梯前的墙上找到一块写有三个等于号的白板，以及在地下室的房间中找到一台写有5783psi或5812psi的计算机电脑。\n2.然后，分析辨别我们需要的线索。\n记住白板等于号左边的三个单词，检查笔记本和电脑，其中一个笔记本上写有三个单词中的一个，对应的是白板上等于号右边英文描述的颜色；另一个笔记本上写有H,2xH或3xH；电脑的数字左边会写有大于等于或小于等于的符号。\n3.再来，我们了解引擎的构成。\n引擎由1个斜着放的不同颜色的管子、1个正着放的大蓝管和1个气压表组成。\n4.最后，我们找出正确的引擎。\n单词和白板对应的颜色是斜管的颜色；H,2xH,3xH分别代表正大蓝管的顶部接着1,2,3条线；大于等于和小于等于分别代表气压大于等于或小于等于表上的红色线值。\n若有气压远大于或远小于红线的，那就一定不可能是气压接近红线的引擎。",
        ["dialog_err_failed_joining_lobby"] = "加入游戏失败。\n\n可能的原因：\n——您未能连接上房主的网络或房间不存在\n——您的恢复MOD版本与对方不同\n——您与好友未共同启用或禁用-steamMM/-epicMM启动项",
        ["dialog_remove_dead_peer"] = "与一位或多位玩家的网络连接无法建立。\n\n可能的原因：\n——您未能连接上房主或房间内其它玩家的网络",
        ["dialog_authentication_fail"] = "Steam无法验证你的Steam ID。\n\n可能的原因：\n——您或房主连接到Steam服务器的网络异常",
        ["bm_menu_dlc_locked"] = "无法获取，或连接到STEAM的网络异常",
        ["menu_infamy_go_infamous"] = "选择恶名晋级的方式 ",
        ["menu_infamy_go_infamous_error_crime_spree"] = "罪无止境生效时无法晋升，请先结束或获取奖励",
        ["menu_infamy_go_inf_rep"] = "使用声望（晋升至下一转的0级）",
        ["menu_infamy_go_inf_prestige"] = "使用恶名池（晋升至下一转的100级）",
        ["menu_st_spec_23"] = "模仿者",

        ["bm_wp_wpn_fps_lmg_sasha_australium"] = "澳元素",
        ["bm_wp_wpn_fps_lmg_sasha_blue"] = "建设者联合会",
        ["bm_wp_wpn_fps_lmg_sasha_red"] = "可靠挖掘爆破队",
        ["bm_wp_wpn_fps_lmg_sasha_body"] = "萨沙",
        ["bm_wp_wpn_fps_lmg_iron_curtain_body"] = "铁幕",
        ["bm_wp_wpn_fps_lmg_natascha_body"] = "娜塔莎",
        ["bm_wp_wpn_fps_lmg_gatling_gun_body"] = "黄铜猛兽",
        ["bm_wp_wpn_fps_lmg_tomislav_body"] = "汤姆斯拉夫",

        ["bm_wp_wpn_fps_ass_akilo_2022_optic_rail_akilo105"] = "顶部导轨支具",

        ["bm_menu_drag_handle"] = "拉机柄",
        ["bm_menu_optic_rail"] = "光学导轨",
        ["bm_menu_grip_tape"] = "握把缠带",
        ["bm_menu_material"] = "材料",
        ["bm_menu_team"] = "选队",
        ["bm_wp_wpn_fps_lmg_festivizer_body"] = "彩灯",
        ["bm_menu_folded_irons"] = "可折叠瞄具",
        ["bm_menu_gas_block"] = "气体阻滞器",
        ["bm_menu_rail_cover"] = "导轨护套",
        ["bm_wp_upg_a_grenade_launcher_hornet"] = "蜂巢榴弹",
        ["bm_menu_gadget_placement"] = "附件位置",
        ["bm_wp_wpn_fps_upg_xr2_fl_lr"] = "左侧",
        ["bm_wp_wpn_fps_upg_xr2_fl_rr"] = "右侧",

        ["bm_w_car9"] = "ACAR-9冲锋枪",
        ["bm_w_ak5s"] = "Automat-5冲锋枪",
        ["bm_w_bs23"] = "Hammer 23霰弹枪",
        ["bm_w_amr12"] = "AMR-12G霰弹枪",
        ["bm_w_beck"] = "Reinbeck M1霰弹枪",
        ["bm_w_minibeck"] = "雷因贝克自动霰弹枪",
        ["bm_w_lewis"] = "刘易斯重机枪",
        ["bm_w_sasha"] = "TF2加特林机枪",
        ["bm_w_g36k"] = "JP36K步枪",
        ["bm_w_xeno"] = "M41A Pulse步枪",
        ["bm_w_sg416"] = "SG-416步枪",
        ["bm_w_bdgr"] = "Hornet .300步枪",
        ["bm_w_spike"] = "Spiker 7.62步枪",
        ["bm_w_sgs"] = "Guerilla .308狙击步枪",
        ["bm_w_hmcar"] = "魔改CAR4步枪",

        ["hud_h_watchdogs_stage2_mission6_hl"] = "挺过突袭", -- vanilla game wrong string fix

        ["menu_es_boost"] = "最佳数据",
        ["menu_es_crew"] = "全队数据",
        ["menu_es_personal"] = "个人数据",
        ["menu_es_bad"] = "不良数据",
        ["menu_es_other"] = "其他数据",
        ["RestorationPDTHHudNeeded"] = "需要先使用PD:TH HUD REBORN！",
        ["menu_paygrade"] = "薪酬等级：",
        ["menu_diffgrade"] = "难度等级：",
        ["menu_utility_radial_menu_name"] = "多功能菜单",
        ["menu_utility_radial_menu_desc"] = "打开多功能菜单",

        ["res_credits"] = "恢复MOD制作人员表",
        ["res_credits_help"] = "查看恢复MOD的制作人员",

        ["Warning_overhaul_title"] = "警告: 游戏正在关闭以保存数据",
        ["dialog_show_overhaul_dialog"] = "你正在关闭恢复MOD。一般不推荐这样做，如果你不想继续体验大修，正确的做法是把恢复MOD移出你的mods文件夹。\n\n你的游戏将会在 $TIME 秒后自动关闭，或在你点击\"确认\"时关闭。",
        ["dialog_enable_overhaul_dialog"] = "你正在启用恢复MOD。恢复MOD在安装后通常是永远启用的，它只能通过被移除你的mods文件夹来关闭。\n\n你的游戏将会在 $TIME 秒后自动关闭，或在你点击\"确认\"时关闭。",

        ["res_saveboost"] = "按住 $BTN_INTERACT 以一键升到100级",

        ["RestorationModOptionsButtonTitleID"] = "恢复MOD设置",
        ["RestorationModOptionsButtonDescID"] = "恢复MOD的设置",
        ["RestorationModHUDOptionsButtonTitleID"] = "恢复HUD和UI设置",
        ["RestorationModHUDOptionsButtonDescID"] = "设置恢复MOD的HUD和UI界面",
        ["RestorationModOTHEROptionsButtonTitleID"] = "其它设置",
        ["RestorationModOTHEROptionsButtonDescID"] = "设置额外的功能",
        ["RestorationModWeaponHandlingOptionsButtonTitleID"] = "额外设置",
        ["RestorationModWeaponHandlingOptionsButtonDescID"] = "内含有关你武器使用习惯的设置。\n包含瞄准习惯、操作习惯等。",
        ["RestorationModUIOptionsButtonTitleID"] = "Alpha UI",
        ["RestorationModUIOptionsButtonDescID"] = "Alpha UI的设置",
        ["RestorationModTimeOfDayTitleID"] = "自定义劫案时间",
        ["RestorationModTimeOfDayDescID"] = "你可以自定义劫案一天的时间，该项也添加了新的劫案时间",

        ["restoration_level_data_unknown"] = "时间未知，地点未知",
        ["RestorationModEnv_BanksTitleID"] = "丰信银行",
        ["RestorationModEnv_BanksDescID"] = "为 银行劫案 选择一种环境",
        ["RestorationModEnv_RVD1TitleID"] = "落水狗劫案 Day 1",
        ["RestorationModEnv_RVD1DescID"] = "为 落水狗劫案 第一天 选择一种环境",
        ["RestorationModEnv_RVD2TitleID"] = "落水狗劫案 Day 2",
        ["RestorationModEnv_RVD2DescID"] = "为 落水狗劫案 第二天 选择一种环境",
        ["RestorationModEnv_FSD1TitleID"] = "纵火者 Day 1",
        ["RestorationModEnv_FSD1DescID"] = "为 纵火者 第一天 选择一种环境",
        ["RestorationModEnv_PBR2TitleID"] = "天之诞辰",
        ["RestorationModEnv_PBR2DescID"] = "为 天之诞辰 选择一种环境",
        ["RestorationModEnv_CJ2TitleID"] = "炸弹劫案: 船坞",
        ["RestorationModEnv_CJ2DescID"] = "为 炸弹劫案: 船坞 选择一种环境",
        ["RestorationModEnv_UnderPassTitleID"] = "武装押运: 地下通道",
        ["RestorationModEnv_UnderPassDescID"] = "为 武装押运: 地下通道 选择一种环境",
        ["RestorationModEnv_MallCrasherTitleID"] = "商城拆迁队",
        ["RestorationModEnv_MallCrasherDescID"] = "为 商城拆迁队 选择一种环境",
        ["RestorationModEnv_Mia_1TitleID"] = "火线迈阿密 Day 1",
        ["RestorationModEnv_Mia_1DescID"] = "为 迈阿密热线 第一天 选择一种环境",
        ["RestorationModEnv_FSD3TitleID"] = "纵火者 Day 3",
        ["RestorationModEnv_FSD3DescID"] = "为 纵火者 第三天 选择一种环境",
        ["RestorationModEnv_WDD1NTitleID"] = "看门狗 Day 1 (夜晚)",
        ["RestorationModEnv_WDD1NDescID"] = "为 看门狗 第一天 (夜晚) 选择一种环境",
        ["RestorationModEnv_WDD1DTitleID"] = "看门狗 Day 1 (白天)",
        ["RestorationModEnv_WDD1DDescID"] = "为 看门狗 第一天 (白天) 选择一种环境",
        ["RestorationModEnv_WDD2DTitleID"] = "看门狗 Day 2 (白天)",
        ["RestorationModEnv_WDD2DDescID"] = "为 看门狗 第二天 (白天) 选择一种环境",
        ["RestorationModEnv_Alex3TitleID"] = "鼠辈 Day 3",
        ["RestorationModEnv_Alex3DescID"] = "为 鼠辈 第三天 选择一种环境",
        ["RestorationModEnv_BigTitleID"] = "大银行",
        ["RestorationModEnv_BigDescID"] = "为 大银行 选择一种环境",
        ["RestorationModEnv_FSTitleID"] = "四家商店",
        ["RestorationModEnv_FSDescID"] = "为 四家商店 选择一种环境",
        ["RestorationModEnv_UkraTitleID"] = "乌克兰劫案",
        ["RestorationModEnv_UkraDescID"] = "为 乌克兰劫案 选择一种环境",
        ["RestorationModEnv_KosugiTitleID"] = "暗影突袭",
        ["RestorationModEnv_KosugiDescID"] = "为 暗影突袭 选择一种环境",
        ["RestorationModEnv_PetaTitleID"] = "模拟山羊 Day 1",
        ["RestorationModEnv_PetaDescID"] = "为 模拟山羊 第一天 选择一种环境",
        ["RestorationModEnv_FRIENDTitleID"] = "疤面山庄",
        ["RestorationModEnv_FRIENDDescID"] = "为 疤面山庄 选择一种环境",
        ["RestorationModINFOHUDOptionsButtonTitleID"] = "Buff追踪器",
        ["RestorationModINFOHUDOptionsButtonDescID"] = "在屏幕左侧显示当前技能及其具体信息数据。不需要启用 Alpha UI。",
        ["RestorationModInfo_HudTitleID"] = "启用 Buff追踪器",
        ["RestorationModInfo_HudDescID"] = "Enables or disables the entire buff tracking UI.",
        ["RestorationModInfo_SizeTitleID"] = "图标大小",
        ["RestorationModInfo_SizeDescID"] = "Controls the size of icons on the buff tracker.",
        ["RestorationModInfo_CountTitleID"] = "每行技能数量",
        ["RestorationModInfo_CountDescID"] = "Controls the number of rows the buff tracker displays before adding a new column.",
        ["RestorationModInfo_single_shot_fast_reloadTitleID"] = "迅猛装填",
        ["RestorationModInfo_single_shot_fast_reloadDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_ammo_efficiencyTitleID"] = "弹无虚发",
        ["RestorationModInfo_ammo_efficiencyDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_bloodthirst_reload_speedTitleID"] = "血之渴望",
        ["RestorationModInfo_bloodthirst_reload_speedDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_bullet_stormTitleID"] = "子弹风暴",
        ["RestorationModInfo_bullet_stormDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_revive_damage_reductionTitleID"] = "医疗兵",
        ["RestorationModInfo_revive_damage_reductionDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_desperadoTitleID"] = "亡命之徒",
        ["RestorationModInfo_desperadoDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_grinderTitleID"] = "组织胺 (冰球手)",
        ["RestorationModInfo_grinderDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_infiltratorTitleID"] = "生命汲取 (渗透者)",
        ["RestorationModInfo_infiltratorDescID"] = "开启或关闭对此技能的追踪",
        ["RestorationModInfo_sociopathTitleID"] = "连击条（反社会者）",
        ["RestorationModInfo_sociopathDescID"] = "开启或关闭对此天赋牌组的追踪。",
        ["RestorationModInfo_body_expertiseTitleID"] = "血花四溅", --人体解析
        ["RestorationModInfo_body_expertiseDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_body_expertise_kills_to_head_shotTitleID"] = "血花四溅（全头部分1）", --全头
        ["RestorationModInfo_body_expertise_kills_to_head_shotDescID"] = "开启或关闭对此技能的追踪",
        ["RestorationModInfo_body_expertise_fire_to_head_shotTitleID"] = "血花四溅（全头部分2）", --全头
        ["RestorationModInfo_body_expertise_fire_to_head_shotDescID"] = "开启或关闭对此技能的追踪",
        ["RestorationModInfo_long_dis_reviveTitleID"] = "领袖鼓舞（冷却）",
        ["RestorationModInfo_long_dis_reviveDescID"] = "开启或关闭对此技能冷却时间的追踪。",
        ["RestorationModInfo_messiahTitleID"] = "弥赛亚（冷却）",
        ["RestorationModInfo_messiahDescID"] = "开启或关闭对此技能冷却时间的追踪。",
        ["RestorationModInfo_overkill_damage_multiplierTitleID"] = "疯狂杀戮",
        ["RestorationModInfo_overkill_damage_multiplierDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_revived_damage_reductionTitleID"] = "止疼药",
        ["RestorationModInfo_revived_damage_reductionDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_first_aid_damage_reductionTitleID"] = "快速包扎",
        ["RestorationModInfo_first_aid_damage_reductionDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_rogueTitleID"] = "杀手本能 (浪人)",
        ["RestorationModInfo_rogueDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_increased_movement_speedTitleID"] = "死里逃生",
        ["RestorationModInfo_increased_movement_speedDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_headshot_fire_rate_multTitleID"] = "神枪手",
        ["RestorationModInfo_headshot_fire_rate_multDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_trigger_happyTitleID"] = "乱枪狂人",
        ["RestorationModInfo_trigger_happyDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_dmg_multiplier_outnumberedTitleID"] = "落水狗",
        ["RestorationModInfo_dmg_multiplier_outnumberedDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_unseen_strikeTitleID"] = "掩其无备",
        ["RestorationModInfo_unseen_strikeDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_survive_one_hitTitleID"] = "鬼之刺青 (极道)",
        ["RestorationModInfo_survive_one_hitDescID"] = "开启或关闭对此天赋生效状态的追踪。",
        ["RestorationModInfo_doctor_bag_health_regenTitleID"] = "医疗箱血量恢复",
        ["RestorationModInfo_doctor_bag_health_regenDescID"] = "Enables or disables tracking of doctor bag health regen.",

        ["RestorationModWEAPONSOptionsButtonTitleID"] = "武器设置",  -- V14: 已核对并更新
        ["RestorationModWEAPONSOptionsButtonDescID"] = "恢复MOD中与武器有关的设置。",
            ["RestorationModWeaponHandlingOptionsButtonTitleID"] = "额外设置",
            ["RestorationModWeaponHandlingOptionsButtonDescID"] = "在此可以调节一些与武器使用手感有关的额外设置。",

        ["RestorationModAltLastDownColorTitleID"] = "更改被逮捕前最后一次倒地的颜色",
        ["RestorationModAltLastDownColorDescID"] = "将被逮捕前最后一次倒地时角色边框的颜色设置为 color_sin_classic*.",
        ["RestorationModNoBleedoutTiltTitleID"] = "取消倒地视角的倾斜",
        ["RestorationModNoBleedoutTiltDescID"] = "倒地后玩家的视角将不再倾斜",
        ["RestorationModGOTTAGETAGRIPTitleID"] = "隐藏所有前握把",  -- V14: 已核对并更新
        ["RestorationModGOTTAGETAGRIPDescID"] = "Hides *all* attachments of the \"vertical_grip\" type from appearing in menus; ones already attached to weapons are unaffected. Requires restart.",
        ["RestorationModADSTransitionStyleTitleID"] = "瞄准风格",
        ["RestorationModADSTransitionStyleDescID"] = "改变你使用瞄准的动作风格。",
        ["KFCdragon_stable"] = "点射后坐力弱化",
        ["KFCdragon_stable_desc"] = "部分突击步枪前几枪的后坐力会被极大降低，便于你在点射时不需要过度压枪。\n由肯德基龙756支持。",
		["KFCdragon_stable_test"] = "点射后坐力弱化测试",
        ["KFCdragon_stable_test_desc"] = "新版本点射后坐力弱化的测试，加强了点射的射击次数。\n由肯德基龙756支持。",
        ["Daring_Tageting_Change"] = "允许自动标记精英单位",
        ["Daring_Tageting_Change_desc"] = "让诡雷感应模式和瞄准自动标记技能也可以标记精英单位和普通敌人。\n瞄准自动标记普通敌人仅适用于轻重型突击步枪，详见技能描述。由LR_Daring支持。",
        ["MetroLine_BodyExpert_Convert"] = "恢复全头",
        ["MetroLine_BodyExpert_Convert_desc"] = "给冲锋枪四阶的精通加回全头技能效果。\n由MetroLine支持。",
        --["ViNight_Weird_PECM"] = "完美PPECM",
        --["ViNight_Weird_PECM_desc"] = "多人游戏不建议使用。一种奇怪的PECM数值调整，勾选后重启以从天赋界面查看PECM数值的改动。\n源于Vi.Night的脑洞和需求，同步上存在已知BUG，短期暂不打算解决，建议房主多人游戏中不要启用。",
        ["RestorationModGCGPYPMMSACTitleID"] = "禁用星战武器", -- may need improved
        ["RestorationModGCGPYPMMSACDescID"] = "关闭来自遥远银河系的武器配件及其机制。\n重启劫案生效。", -- may need improved
        ["RestorationModGCGPYPMMSACTextTitleID"] = "禁用彩蛋文本",
        ["RestorationModGCGPYPMMSACTextDescID"] = "关闭极低概率出现的彩蛋文本。\n重启劫案生效。",
        ["RestorationModForceEggsOptionsButtonTitleID"] = "强制使用彩蛋文本",
        ["RestorationModForceEggsOptionsButtonDescID"] = "无视禁用，强制显示彩蛋文本。\n重启劫案生效。",
            ["RestorationModUpotteTitleID"] = "游戏的梗",  --eggplant
            ["RestorationModUpotteDescID"] = "原友觉醒！\n有关三国杀、守望先锋、战地、原神、CF、CSGO、Apex等游戏的梗。",
            ["RestorationModMyWifeTitleID"] = "G Less Than 3",
            ["RestorationModMyWifeDescID"] = "The inner machinations of DMC's mind are an enigma",
            ["RestorationModCrabBattleTitleID"] = "国外的梗",  --bobcat
            ["RestorationModCrabBattleDescID"] = "左轮山猫",
            ["RestorationModEmberMyBelovedTitleID"] = "鹰姐的梗",  --registeredloser
            ["RestorationModEmberMyBelovedDescID"] = "鹰姐自己写的一些难登大雅之堂但是似乎有趣甚至是有用的梗。",
            ["RestorationModBigManTitleID"] = "其它梗:^)",  --shitpost
            ["RestorationModBigManDescID"] = "其它难以分类的梗。",
        ["RestorationModStaticAimTitleID"] = "瞄准时武器无变向",
        ["RestorationModStaticAimDescID"] = "勾选以关闭你在瞄准时，武器会随着你屏幕的移动而变向的效果，参考PDTH。会替换Viewmodel Movement的效果。\n重启以生效。警告：取消勾选将导致某些选项不可用。",
        ["RestorationModBigScopeOffsetTitleID"] = "大瞄具武器模型偏移",  -- V14: 已核对并更新
                ["RestorationModBigScopeOffsetDescID"] = "使用大型瞄具时，将腰射武器模型略微倾斜并向右下方移动，以减少视野遮挡。",
        ["RestorationModViewmodelMovementTitleID"] = "武器模型运动效果", -- tra
        ["RestorationModViewmodelMovementDescID"] = "在此设置你的武器模型在你视角移动时如何运动。\n瞄准时的效果会被\"瞄准时武器无变向\"设置覆盖。重启以生效。",
        ["vm_vanilla"] = "同原版",
        ["vm_drag"] = "武器延后移动",
        ["vm_lead"] = "武器先于移动",
        ["vm_static"] = "静止（无动作）",
        ["RestorationModCarpalTunnelTitleID"] = "自动压枪",
        ["RestorationModCarpalTunnelDescID"] = "选择原版中自动压枪机制的效果程度。\n即在完成射击后，准星会自动下移一部分后坐力抬升的角度。",
        ["RestorationModWpnCatTitleID"] = "购买菜单分类方式",
        ["RestorationModWpnCatDescID"] = "改变武器在购买菜单的分类方式。重启游戏生效。",
        ["RestorationModAutoDMRsTitleID"] = "DMR步枪全自动模式开局",
        ["RestorationModAutoDMRsDescID"] = "选择是否让所有可调节射击模式的精确射手步枪以全自动射击模式开局。",
        ["RestorationModWpnFireDescopeTitleID"] = "允许部分武器射击时退出瞄准",-- V14: 已核对并更新
                ["RestorationModWpnFireDescopeDescID"] = "设置部分武器射击时是否退出瞄准，以减少模型穿插。关闭后，部分瞄具可能穿模。\n若武器说明将退出瞄准列为机制，则不受此设置影响。",
        ["RestorationModSprintCancelTitleID"] = "紧急回避专精起跑打断换弹",
        ["RestorationModSprintCancelDescID"] = "选择在你专精了\"紧急回避\"技能后，跑步是否会打断换弹。\n勾选以打断换弹来应对按R召唤敌人的情况。",
        ["RestorationModSevenHoldTitleID"] = "轻按互动切换 (Press2Hold)",
        ["RestorationModSevenHoldDescID"] = "只需要按一下互动键，就会自动保持互动。\n再按一次互动键取消互动。",
        ["RestorationModSevenHoldDeployCancelTitleID"] = "用放置随身装备键取消互动",
        ["RestorationModSevenHoldDeployCancelDescID"] = "勾选以使用放置随身装备的按键取消互动。需要先开启轻按互动切换。",
        ["RestorationModQueuedShootingTitleID"] = "连点射击辅助输入",
        ["RestorationModQueuedShootingDescID"] = "半自动武器在连续点鼠标两下时，可能因为射击间隔还没到，第二发没射出来。\n勾选此选项帮助你在射击间隔期间按鼠标也会等待间隔结束自动帮你开火。",
        ["RestorationModQueuedShootingWindowTitleID"] = "单发辅助输入的灵敏度",
        ["RestorationModQueuedShootingWindowDescID"] = "以百分比决定你在间隔达到之前什么时候点鼠标可以让下一发射出来，值高意味着更早。\n例：3秒间隔+0.2值=射击后等2.4秒再点鼠标就会让第二发在又0.6秒后自动射出来",
        ["RestorationModQueuedShootingExcludeTitleID"] = "单发辅助输入的武器限制",
        ["RestorationModQueuedShootingExcludeDescID"] = "只为高于此选项所设射速(RPM)的武器启用辅助输入。",
        ["RestorationModQueuedShootingMidBurstTitleID"] = "速射辅助输入",--Burstfire Mid-Burst Input Buffer",
        ["RestorationModQueuedShootingMidBurstDescID"] = "缓存连发过程中按下的开火指令。\n提示：不适用于自动连发武器。", -- V14: 已核对并更新
        ["RestorationModQueuedShootingBurstExcludeTitleID"] = "Mid-Burst Input Buffer Limit",
        ["RestorationModQueuedShootingBurstExcludeDescID"] = "Limits the buffering of fire inputs made *during* a burst to weapons that have a burst delay *below* the value (ms) set by this option.",
        ["RestorationModNoADSRecoilAnimsTitleID"] = "取消瞄准后坐力动作",
        ["RestorationModNoADSRecoilAnimsDescID"] = "勾选以取消你在瞄准时射击产生的后坐力动画。\n有些武器不受此选项影响（换言之即手动操作的枪械，弓弩，火焰喷射器）",
        ["RestorationModNoSwapOnReviveTitleID"] = "被救起时不强制切换武器",
        ["RestorationModNoSwapOnReviveDescID"] = "勾选以避免在“苟延残喘”技能未专精且使用主武器倒地时，\n被救起后强行切换出主武器。",
        ["RestorationModManualReloadsTitleID"] = "换弹方式",
        ["RestorationModManualReloadsDescID"] = "改变换弹行为。\n悬停在下方选项上可查看各方式的说明。",  -- V14: 已核对并更新
        ["RestorationModSecondSightSprintTitleID"] = "使用冲刺按键切换次要瞄具",
        ["RestorationModSecondSightSprintDescID"] = "使用冲刺按键而不是附件按键来在瞄准时切换为次要瞄具。\n这将导致你无法在瞄准时即刻切换为奔跑状态。", -- try
        ["RestorationModAimDeploysBipodTitleID"] = "瞄准时自动用脚架",
        ["RestorationModAimDeploysBipodDescID"] = "勾选以在一个可用平面瞄准时自动架起脚架。",
        ["RestorationModMoveCancelBipodTitleID"] = "移动时自动收脚架",
        ["RestorationModMoveCancelBipodDescID"] = "勾选以在你移动时自动收起脚架。",
        ["RestorationModSeparateBowADSTitleID"] = "分离弓的瞄准",
        ["RestorationModSeparateBowADSDescID"] = "勾选以关闭拉弓时强制进入瞄准状态。\n启用后，你的换弹按键将用于停止拉弓。",
        ["RestorationModClassicMoviesTitleID"] = "PD:TH经典界面",
        ["RestorationModClassicMoviesDescID"] = "选择是否在任务简报界面采用PD:TH的经典页面(仅适用于经典劫案)",
        ["RestorationModPerPelletShotgunsTitleID"] = "Per-Pellet Shotgun Damage (WIP)", -- tra  --seems to be abandoned
        ["RestorationModPerPelletShotgunsDescID"] = "Shotgun damage is calculated per pellet as opposed to the standard \"1 pellet = full damage, headshots prioritized\". Non-slug shotgun damage is increased to compesate for lower consistency. Requires restart.",


        --tra
        ["RestorationModPerformanceOptionsButtonTitleID"] = "命中特效设置",
            ["RestorationModPerformanceOptionsButtonDescID"] = "改变命中特效播放方式的额外设置。",
                ["RestorationModQueuedImpactFXLimitEnabledTitleID"] = "启用命中特效队列限制",
                ["RestorationModQueuedImpactFXLimitEnabledDescID"] = "开启或关闭下方的命中特效队列上限，仅影响排队播放的特效。\n默认关闭。",
                    ["RestorationModQueuedImpactFXLimitTitleID"] = "命中特效队列上限",
                    ["RestorationModQueuedImpactFXLimitDescID"] = "限制同时排队的命中特效数量，默认值为24。\n过高可能延迟播放，过低可能使部分命中不显示特效。",

                ["RestorationModQueuedImpactFXTypeTitleID"] = "命中特效播放方式",
                ["RestorationModQueuedImpactFXTypeDescID"] = "改变命中特效队列的工作方式。\n悬停在下方选项上可查看说明。",
                    ["impactfx_type_default"] = "原版/混合",
                    ["RestorationModQueuedImpactFXDEFAULTTitleID"] = "原版/混合－悬停查看说明",
                    ["RestorationModQueuedImpactFXDEFAULTDescID"] = "默认一次射出多颗弹丸的武器（如霰弹枪）及使用大黄蜂弹的发射器立即播放特效；其它武器排队播放。",
                    ["impactfx_type_immediate"] = "全部即时",
                    ["RestorationModQueuedImpactFXIMMEDIATETitleID"] = "即时－悬停查看说明",
                    ["RestorationModQueuedImpactFXIMMEDIATEDescID"] = "命中特效立即播放。\n同时播放过多特效可能导致性能下降。",
                    ["impactfx_type_queued"] = "全部排队",
                    ["RestorationModQueuedImpactFXQUEUEDTitleID"] = "排队－悬停查看说明",
                    ["RestorationModQueuedImpactFXQUEUEDDescID"] = "命中特效进入队列，依次播放。\n较少造成性能下降，但短时间排入大量特效可能延迟播放。",


        ["RestorationModOtherModsTitleID"] = "===其它模组的设置===",
        ["RestorationModOtherModsDescID"] = "其它模组的额外设置；部分设置需要安装原模组才会生效。",
            ["RestorationModAdVMovResOptOptionsButtonTitleID"] = "\"Advanced Movement Standalone\"的设置",
            ["RestorationModAdVMovResOptOptionsButtonDescID"] = "针对SoloQueuePixy的“AdvancedMovementStandalone”提供的额外设置。\n提示：需要安装原模组。",
                ["RestorationModAdvMovBackstepTitleID"] = "只按前进时向后侧闪",
                ["RestorationModAdvMovBackstepDescID"] = "只输入前进方向时，允许向后侧闪。",
                ["RestorationModAdvMovDashScreenEffectAlphaTitleID"] = "侧闪屏幕效果强度",
                ["RestorationModAdvMovDashScreenEffectAlphaDescID"] = "设置侧闪时的屏幕效果透明度，设为0以禁用。\n默认值：0.8",
                ["RestorationModAdvMovSlideScreenEffectAlphaTitleID"] = "滑行屏幕效果强度",
                ["RestorationModAdvMovSlideScreenEffectAlphaDescID"] = "设置滑行/滑铲时的屏幕效果透明度，设为0以禁用。\n默认值：0.8",
                ["RestorationModDisableAdvMovTFTitleID"] = "禁用蹬墙跑酷",
                ["RestorationModDisableAdvMovTFDescID"] = "禁用蹬墙跳、滑墙跑的功能。",
                ["RestorationModAdvMovMeleeTitleID"] = "近战踢击的行为选项",
                ["RestorationModAdvMovMeleeDescID"] = "设置在跑跳、滑行、侧闪等行为进行时，碰撞到敌人的踢击行为如何生效。",
                    ["resmod_advmov_melee_on"] = "默认",
                    ["resmod_advmov_melee_loud_only"] = "仅强袭生效",
                    ["resmod_advmov_melee_off"] = "禁用",
        ["bm_melee_advmov"] = "踢击",  --kick近战？


        -- not anymore?(non-note)
        ["RestorationModQuietRainTitleID"] = "减轻雨声",
        ["RestorationModQuietRainDescID"] = "在下雨的劫案中雨声不会那么嘈杂",

        ["rr_off"] = "关闭",
        ["rr_per_weapon"] = "依武器而定",
        ["rr_full"] = "全额",

        ["vanilla_on_rails"] = "默认/原版",
        ["kf_mw_style"] = "瞄具滞后",
        ["tilt_in"] = "倾斜过渡",

        ["base_wpn_cat"] = "基本分类方式",
        ["sub_wpn_cat"] = "细节分类方式",

        ["RestorationModWepNamesTitleID"] = "武器名称显示方式",
        ["RestorationModWepNamesDescID"] = "改变武器名字的显示风格。\n重启以生效。",
        ["resmod_res_names"] = "原名（默认）",
        ["resmod_no_nicknames"] = "恢复Mod原来的游戏名称显示",
        ["dmcwo_reelnames"] = "真实武器名（DMCWO Port - WIP）",
        ["resmod_no_renames"] = "现实中的武器名字（或使用你自己的武器重命名Mod）\n注意：本项自带内容没有汉化",

        ["default"] = "默认",
        ["random"] = "随机",
        ["mellowday"] = "晴天",
        ["xbox_bank"] = "E3 2013",
        ["bank_day"] = "默认加强版",
        ["env_trailer_bank"] = "预告片",
        ["rvd1_alt1"] = "清晨",
        ["rvd1_alt2"] = "粉色烟幕",
        ["rvd2_alt"] = "朦胧黄昏",
        ["fsd1_eve"] = "傍晚",
        ["bos_alt"] = "战争时代",
        ["dockyard_alt"] = "网抑云时刻",
        ["underpass_foggyday"] = "迷雾重重",
        ["mall_alt"] = "午后享购",
        ["hlm_morn"] = "凌晨",
        ["funny_and_epic_synthwave_very_eighties"] = "理查德回归",
        ["brightnight"] = "月圆之夜",
        ["docks"] = "大海的阴郁",
        ["bank_green"] = "清新淡绿",
        ["cloudy_day"] = "多云",
        ["shadowraid_day"] = "暗影突袭白天",
        ["shadowraiud_darker"] = "暗影突袭黑夜",
        ["friend_pink"] = "绚丽彩霞",
        ["friend_night"] = "迈阿密之夜",
        ["off"] = "Off",
        ["windowofoppurtunity"] = "Window Of Opportunity",
        ["wheresthevan"] = "Where's The Van",
        ["menu_jukebox_heist_ponr"] = "Point Of No Return",
        ["RestorationModPaintingsTitleID"] = "生成未被使用的画",
        ["RestorationModPaintingsDescID"] = "允许或禁止在 美术馆-画廊 中生成原版未被使用的画作。仅作为房主时有效。",
        ["RestorationModMainHUDTitleID"] = "启用 Alpha HUD",
        ["RestorationModMainHUDDescID"] = "完全启用或停用 Alpha HUD",
        ["RestorationModWaypointsTitleID"] = "Alpha路径点",
        ["RestorationModWaypointsDescID"] = "启用或停用 Alpha路径点",
        ["RestorationModAssaultPanelTitleID"] = "Alpha突击横幅",
        ["RestorationModAssaultPanelDescID"] = "启用或停用贴条形的 Alpha突击横幅",
        ["RestorationModAltAssaultTitleID"] = "早期Alpha突击指示器",
        ["RestorationModAltAssaultDescID"] = "启用或停用早期的 \"Alpha突击指示器\" 以替换 \"突击横幅\"",
        ["RestorationModObjectivesPanelTitleID"] = "Alpha 任务指示器",
        ["RestorationModObjectivesPanelDescID"] = "启用或停用 Alpha任务指示器",
        ["RestorationModPresenterTitleID"] = "Alpha 提示框",
        ["RestorationModPresenterDescID"] = "启用或停用 Alpha提示框，提示框用于显示新的任务目标和劫获的战利品",
        ["RestorationModInteractionTitleID"] = "Alpha 互动圈",
        ["RestorationModInteractionDescID"] = "启用或停用 Alpha互动圈",
        ["RestorationModStealthTitleID"] = "Alpha 警戒条",
        ["RestorationModStealthDescID"] = "启用或停用 Alpha潜入警戒条",
        ["RestorationModDownTitleID"] = "Alpha 倒地计时器",
        ["RestorationModDownDescID"] = "启用或停用 Alpha倒地计时器",
        ["RestorationModBagTitleID"] = "Alpha 战利品面板",
        ["RestorationModBagDescID"] = "启用或停用 Alpha战利品面板",
        ["RestorationModHostageTitleID"] = "隐藏人质面板",
        ["RestorationModHostageDescID"] = "如果选中，人质面板会在警方突击开始时被隐藏，只在选中突击横幅或突击指示器时有效",
        ["RestorationModDifficultyMarkersTitleID"] = "测试版难度指示器",
        ["RestorationModDifficultyMarkersDescID"] = "启用或停用 测试版难度指示器",
        ["RestorationModStaminaIndicatorTitleID"] = "Debug耐力指示器",
        ["RestorationModStaminaIndicatorDescID"] = "启用或禁用 Debug耐力指示器",
        ["RestorationModBlackScreenTitleID"] = "恢复Mod黑屏界面",
        ["RestorationModBlackScreenDescID"] = "启用或禁用 恢复Mod黑屏界面",
        ["RestorationModLoadoutsTitleID"] = "Alpha 简报界面",
        ["RestorationModLoadoutsDescID"] = "启用或停用 Alpha简报界面",
        ["RestorationModDistrictTitleID"] = "CRIME.NET地区详情",
        ["RestorationModDistrictDescID"] = "启用或禁用 CRIME.NET上地区的详情。也许与游戏描述不相符。",
        ["RestorationModSCOptionsButtonTitleID"] = "恢复大修设置",
        ["RestorationModSCOptionsButtonDescID"] = "恢复MOD的大修的设置",
        ["RestorationModSCTitleID"] = "完全大修(DEBUG)",
        ["RestorationModSCDescID"] = "启用或禁用恢复mod的完全游戏更改。切换此选项将自动退出游戏，以防止存档损坏。",
        ["RestorationModHolidayTitleID"] = "节日活动",
        ["RestorationModHolidayDescID"] = "开启或关闭 节日活动 对大修的影响",
        ["RestorationModCloakerTurnTitleID"] = "幻影特工飞踢时视角转向",
        ["RestorationModCloakerTurnDescID"] = "开启或关闭幻影特工飞踢你时，你的视角自动转向它的效果。",
        ["RestorationModDisableMutatorColorsTitleID"] = "禁用突变的突击横幅颜色", -- V14: 已核对并更新
        ["RestorationModDisableMutatorColorsDescID"] = "Disable the color change to the Assault Banner when using mutators (仅用于Vanilla HUD).",            
        ["RestorationModDisableSoloBoonsTitleID"] = "Disable Solo Boons",
        ["RestorationModDisableSoloBoonsDescID"] = "Disable the additional boons the player receives in solo play (Crime.net offline).",
        ["RestorationModRestoreHitFlashTitleID"] = "恢复Mod受击闪屏",
        ["RestorationModRestoreHitFlashDescID"] = "启用或禁用恢复Mod的受击闪屏",
        ["RestorationModBotsNoDropTitleID"] = "禁用Bot队友丢包",
        ["RestorationModBotsNoDropDescID"] = "勾选以禁止AI队友在任何情况下丢掉身上的包",
        ["RestorationModNotifyTitleID"] = "功能及特色提示",
        ["RestorationModNotifyDescID"] = "启用或禁用对模组特色的通知和提示",
        ["RestorationModPauseTitleID"] = "Alpha 暂停菜单",
        ["RestorationModPauseDescID"] = "启用或停用 Alpha暂停菜单",

        ["menu_support"] = "恢复MOD大修指南",
        ["menu_support_help"] = "查看恢复MOD的大修指南，获取帮助，寻找同好。",
        ["menu_manual_header"] = "占位符文本",
        ["hud_assault_alpha"] = "警方突击",
        ["hud_loot_secured_title"] = "劫获战利品！",
        ["debug_none"] = "目标",

        -- These should not be used until Chinese font is supported.
        ["restoration_level_data_welcome_to_the_jungle_1"] = "傍晚6:24, 'Overkill MC' 飞车党总部",
        ["restoration_level_data_welcome_to_the_jungle_1_night"] = "凌晨1:32, 'Overkill MC' 飞车党总部",
        ["restoration_level_data_welcome_to_the_jungle_2"] = "傍晚6:00, 维瓦尔第别墅",
        ["restoration_level_data_framing_frame_1"] = "晚上11:30 , 国家级美术馆",
        ["restoration_level_data_framing_frame_2"] = "中午12:30 , 废弃的火车场",
        ["restoration_level_data_framing_frame_3"] = "凌晨2:20 , 高层公寓",
        ["restoration_level_data_election_day_1"] = "中午12:37 , 39号码头",
        ["restoration_level_data_election_day_2"] = "早晨8:10 , 仓库",
        ["restoration_level_data_election_day_3"] = "嘿! 如果你在正常游戏时见到这行文字, 反馈给Restoration官方! 谢谢你!",
        ["restoration_level_data_election_day_3_skip1"] = "下午4:25 , 国家储蓄银行",
        ["restoration_level_data_election_day_3_skip2"] = "下午3:25 , 国家储蓄银行",
        ["restoration_level_data_watchdogs_1"] = "下午4:10 , 运肉车",
        ["restoration_level_data_watchdogs_1_res"] = "傍晚9:10 , 运肉车",
        ["restoration_level_data_watchdogs_2"] = "凌晨12:25 , 阿尔门迪亚船坞",
        ["restoration_level_data_watchdogs_2_res"] = "凌晨12:25 , 阿尔门迪亚船坞",
        ["restoration_level_data_watchdogs_1_night"] = "晚上11:10 , 运肉车",
        ["restoration_level_data_watchdogs_2_day"] = "傍晚6:05 , 阿尔门迪亚船坞",
        ["restoration_level_data_watchdogs_3_res"] = "凌晨12:20 , 华盛顿正义大桥",
        ["restoration_level_data_alex_1"] = "凌晨3:30 , 寂静岭",
        ["restoration_level_data_alex_2"] = "清晨5:55 , 计策",
        ["restoration_level_data_alex_3"] = "清晨7:20 , 华盛顿正义大桥",
        ["restoration_level_data_alex_1_res"] = "凌晨3:30 , 寂静岭",
        ["restoration_level_data_alex_2_res"] = "清晨5:55 , 交易",
        ["restoration_level_data_alex_3_res"] = "清晨7:20 , 华盛顿正义大桥",
        ["restoration_level_data_firestarter_1"] = "傍晚7:25 , 私人机场",
        ["restoration_level_data_firestarter_1_res"] = "傍晚7:25 , 私人机场",
        ["restoration_level_data_firestarter_2"] = "上午10:05 , 联邦调查局分局",
        ["restoration_level_data_firestarter_2_res"] = "上午10:05 , 联邦调查局分局",
        ["restoration_level_data_firestarter_3"] = "中午12:15 , 丰信银行",
        ["restoration_level_data_firestarter_3_res"] = "中午12:15 , 丰信银行",
        ["restoration_level_data_ukrainian_job"] = "下午2:50 , 珍贵往事",
        ["restoration_level_data_ukrainian_job_res"] = "下午2:50 , 珍贵往事",
        ["restoration_level_data_jewelry_store"] = "下午2:50 , 珍贵往事",
        ["restoration_level_data_four_stores"] = "下午1:20 , 店面",
        ["restoration_level_data_mallcrasher"] = "中午12:50 , 购物中心",
        ["restoration_level_data_nightclub"] = "晚上8:00 , 极具雅致的俱乐部",
        ["restoration_level_data_branchbank"] = "中午12:15 , 丰信银行",
        ["restoration_level_data_escape_cafe"] = "撤离！",
        ["restoration_level_data_escape_park"] = "撤离！",
        ["restoration_level_data_escape_cafe_day"] = "撤离！",
        ["restoration_level_data_escape_park_day"] = "撤离！",
        ["restoration_level_data_escape_street"] = "撤离！",
        ["restoration_level_data_escape_overpass"] = "撤离！",
        ["restoration_level_data_escape_garage"] = "撤离！",
        ["restoration_level_data_escape_overpass_night"] = "撤离！",
        ["restoration_level_data_safehouse"] = "中午12:00 , 安全屋",
        ["restoration_level_data_arm_fac"] = "晚上9:30 , 港口",
        ["restoration_level_data_arm_par"] = "下午2:25 , 市中心",
        ["restoration_level_data_arm_hcm"] = "下午2:15 , 市中心",
        ["restoration_level_data_arm_cro"] = "中午12:55 , 麦卡丝街与詹姆斯街的交叉口",
        ["restoration_level_data_arm_und"] = "晚上8:15 , 地下通道",
        ["restoration_level_data_arm_for"] = "中午12:25 , 穿山甲列车",
        ["restoration_level_data_family"] = "上午11:25 , 一家欢乐颂",
        ["restoration_level_data_family_res"] = "上午11:25 , 一家欢乐颂",
        ["restoration_level_data_big"] = "下午2:15 , 大银行",
        ["restoration_level_data_big_res"] = "下午2:15 , 大银行",
        ["restoration_level_data_roberts"] = "早晨8:47 , 罗伯特储蓄银行",
        ["restoration_level_data_roberts_v2"] = "早晨8:47 , 罗伯特储蓄银行",
        ["restoration_level_data_mia_1"] = "晚上9:30 , 政委的汽车旅馆",
        ["restoration_level_data_mia_2"] = "中午11:45 , 政委的公寓迷宫",
        ["restoration_level_data_mia2_new"] = "中午11:45 , 政委的公寓迷宫",
        ["restoration_level_data_kosugi"] = "凌晨4:00 , 码头边的仓库",
        ["restoration_level_data_gallery"] = "晚上11:45 , 国家级美术馆",
        ["restoration_level_data_hox_1"] = "上午10:30 , 地下执法通道",
        ["restoration_level_data_hox_2"] = "下午4:10 , J. Edgar Hoover的大厦",
        ["restoration_level_data_pines"] = "傍晚5:52 , 森林深处...",
        ["restoration_level_data_mus"] = "晚上8:15 , McKendrick的古代艺术博物馆",
        ["restoration_level_data_crojob2"] = "傍晚6:10 , 华盛顿港口",
        ["restoration_level_data_crojob3"] = "下午3:35 , 丛林郊区",
        ["restoration_level_data_crojob3_night"] = "晚上8:35 , 丛林郊区",
        ["restoration_level_data_cage"] = "晚上7:55 , Teuer4S店",
        ["restoration_level_data_hox_3"] = "晚上11:55 , FBI安全屋",
        ["restoration_level_data_rat"] = "晚上7:55 , 寂静岭",
        ["restoration_level_data_shoutout_raid"] = "早晨9:00 , 码头仓库",
        ["restoration_level_data_arena"] = "晚上9:00 , GENSEC活动广场",
        ["restoration_level_data_kenaz"] = "晚上8:00 , 拉斯维加斯大道-金牙大赌场",
        ["restoration_level_data_jolly"] = "下午4:00 , 洛杉矶-灾区",
        ["restoration_level_data_red2"] = "下午2:15 , 市中心-第一世界银行",
        ["restoration_level_data_dinner"] = "早晨8:01 , 屠宰场-埋伏！",
        ["restoration_level_data_nail"] = "0:00 , 寂静岭",
        ["restoration_level_data_haunted"] = "??:?? , 不安全屋",
        ["restoration_level_data_pbr"] = "凌晨4:40 , 内华达-黑山岭设施",
        ["restoration_level_data_pbr2"] = "未知时间, Z-170型'宙斯'-黑水货运飞机",
        ["restoration_level_data_cane"] = "下午3:15 , 圣诞老人的工坊",
        ["restoration_level_data_peta"] = "中午12:00 , 市中心",
        ["restoration_level_data_peta2"] = "清晨5:43 , 事发突然-谷仓",
        ["restoration_level_data_man"] = "清晨6:00 , 废弃的建筑区",
        ["restoration_level_data_pal"] = "中午12:00 , 郊区-博迪的水管维修计划",
        ["restoration_level_data_short1_stage1"] = "未知时间，秘密地点",
        ["restoration_level_data_short1_stage2"] = "未知时间，秘密地点",
        ["restoration_level_data_short2_stage1"] = "未知时间，秘密地点",
        ["restoration_level_data_short2_stage2"] = "未知时间，秘密地点",
        ["restoration_level_data_short2_stage2b"] = "未知时间，秘密地点",
        ["restoration_level_data_dark"] = "凌晨2:21 , 隐蔽的列车场",
        ["restoration_level_data_mad"] = "未知时间，俄罗斯某地...",
        ["restoration_level_data_born"] = "上午10:15 , OVERKILL MC 俱乐部 & 吧台",
        ["restoration_level_data_chew"] = "下午5:25 , 华盛顿外围-正在行进中的火车！",
        ["restoration_level_data_flat"] = "下午4:02 , 计划-查韦斯的据点",
        ["restoration_level_data_chill"] = "下午1:00 , 安全屋",
        ["restoration_level_data_chill_combat"] = "下午1:00 , 安全屋-警方突袭！",
        ["restoration_level_data_help"] = "别 碰 那 个 表 盘 ， 我 们 才 刚 刚 开 始 呢 ！",
        ["restoration_level_data_friend"] = "下午4:30 , 迈阿密-疤面庄园",
        ["restoration_level_data_fish"] = "傍晚7:30 , 纽约市外围-'Lethe'游艇",
        ["restoration_level_data_spa"] = "傍晚7:00 , 纽约市-埋伏！",
        ["restoration_level_data_moon"] = "晚上11:00 , 穆里卡购物中心",
        ["restoration_level_data_run"] = "上午11:00 , 住宅区-双交叉口",
        ["restoration_level_data_glace"] = "晚上10:45 , 格林大桥-南桥",
        ["restoration_level_data_dah"] = "凌晨1:30 , 22楼-加内特所处的摩天大楼",
        ["restoration_level_data_hvh"] = "叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。叮，咚。",
        ["restoration_level_data_wwh"] = "未知时间, 阿拉斯加某处...",
        ["restoration_level_data_rvd1"] = "秘密的时间，秘密的地点",
        ["restoration_level_data_rvd2"] = "秘密的时间，秘密的地点",
        ["restoration_level_data_brb"] = "傍晚6:53 , 纽约, 布鲁克林-丰信银行",
        ["restoration_level_data_des"] = "秘密的时间, 内华达州-亨利之石",
        ["restoration_level_data_sah"] = "秘密的时间, 马萨诸塞州-沙克索恩拍卖园",
        ["restoration_level_data_tag"] = "凌晨12:43 , J. Edgar Hoover的大厦",
        ["restoration_level_data_bph"] = "秘密的时间, 克拉索普堡监狱",
        ["restoration_level_data_nmh"] = "晚上8:24 , 仁慈医院-隔离病房区",
        ["restoration_level_data_nmh_res"] = "晚上8:24 , 仁慈医院-隔离病房区",
        ["restoration_level_data_vit"] = "下午1:07 , 华盛顿哥伦比亚特区-白宫",
        ["restoration_level_data_mex"] = "秘密的时间, 美国-南部边界",
        ["restoration_level_data_mex_cooking"] = "秘密的时间, 墨西哥-Coyopa复合物",
        ["restoration_level_data_bex"] = "秘密的时间, 墨西哥-圣马丁银行",
        ["restoration_level_data_pex"] = "秘密的时间, 墨西哥-警察局",
        ["restoration_level_data_fex"] = "秘密的时间, 墨西哥-布鲁克庄园",
        ["restoration_level_data_chas"] = "下午8:30, 旧金山-唐人街",
        ["restoration_level_data_sand"] = "下午10:30, 旧金山-船坞",
        ["restoration_level_data_chca"] = "下午9:24, 圣弗朗西斯海湾-黑猫号",
        ["restoration_level_data_pent"] = "夜晚11:30, 旧金山 - 渔夫王的顶楼",
        ["restoration_level_data_ranc"] = "傍晚6:24, 德克萨斯 - 米德兰牧场",
        ["restoration_level_data_trai"] = "傍晚7:40, 沃斯堡 - 道尔顿庭院",
        ["restoration_level_data_corp"] = "傍晚8:35, 达拉斯 - SERA研究所",
        ["restoration_level_data_deep"] = "晚9:00，墨西哥湾－SERA钻井油轮", -- V14: 已核对并更新
        ["restoration_level_data_wetwork"] = "秘密的时间, 秘密的地点",
        ["restoration_level_data_junk"] = "秘密的时间, 秘密的地点",
        ["restoration_level_data_holly"] = "下午5:00 , 洛杉矶-卢卡斯的庄园",
        ["restoration_level_data_lvl_friday"] = "下午5:00 , 大型购物中心",
        ["restoration_level_data_skm_nightmare_lvl"] = "一家洗衣店？你是来洗脱你的罪恶的吗？",
        ["restoration_level_data_bluewave"] = "TIME CLASSIFIED, Aurelian Warehouse",  --tra
        ["restoration_level_data_secret_stash"] = "6:00 PM, The District - Abandoned Building",
        ["restoration_level_data_bridge"] = "10:45 PM, Green Bridge - Southbound",
        ["restoration_level_data_four_stores_remixed"] = "1:20 PM, Storefronts",

        -- custom heists
        ["restoration_level_data_flatline_lvl"] = "10:26 PM, Больница им. Н.И. Пирогова",
        ["restoration_level_data_flatline_lvl"] = "10:26 PM, Больница им. Н.И. Пирогова", -- Flatline
        ["restoration_level_data_ahopl"] = "9:06 PM, Yuri's Private Club", -- A House of Pleasure
        ["restoration_level_data_atocl"] = "7:03 PM, Penthouse Party", -- A Touch of Class
        ["restoration_level_data_rusdl"] = "10:23 AM, Garnet Group Jewelery Store", -- Cold Stones
        ["restoration_level_data_crimepunishlvl"] = "1:19 PM, Correctional Facility Somewhere in Russia", -- Crime and Punishment
        ["restoration_level_data_deadcargol"] = "8:36 PM, Sewers Under The Depot", -- Deadly Cargo
        ["restoration_level_data_hunter_party"] = "3:56 PM, Nikolai's Penthouse", -- Hunter and Hunted d1
        ["restoration_level_data_hunter_departure"] = "10:13 PM, Aleksandr's Private Airport", -- Hunger and Hunted d2
        ["restoration_level_data_hunter_fall"] = "1:36 AM, Somewhere Over International Waters", -- Hunter and Hunted d3
        ["restoration_level_data_ruswl"] = "11:50 AM, Somewhere in Russia", -- Scorched Earth
        ["restoration_level_data_jambank"] = "11:59 AM, Harvest & Trustee Bank", -- Botched Bank
        ["restoration_level_data_2Fort"] = "Overime, Somewhere in Teufort", -- 2fort
        ["restoration_level_data_anlh"] = "2:35 PM, Jian Liang's Villa", -- An End to Liang
        ["restoration_level_data_lvl_fourmorestores"] = "3:12 PM, Storefronts", -- Four More Stores
        ["restoration_level_data_TonCont"] = "11:01 AM, Atrium", -- AT: Atrium
        ["restoration_level_data_amsdeal1"] = "9:49 PM, Alleyways", -- Armsdeal Alleyway
        ["restoration_level_data_ascension_III"] = "10:53 PM, Eclipse Research Facility", -- Ascension
        ["restoration_level_data_hwu"] = "11:03 PM, Avalon Logistics Safehouse", -- Avalon's Shadow
        ["restoration_level_data_vrc1"] = "2:35 PM, Downtown District", -- A Very Richie Christmas d1
        ["restoration_level_data_vrc2"] = "6:46 PM, Storage Warehouse", -- A Very Richie Christmas d2
        ["restoration_level_data_vrc3"] = "11:04 PM, GenSec Tower", -- A Very Richie Christmas d3
        ["restoration_level_data_btms"] = "4:40 AM, Nevada - Black Ridge Facility", -- Blackridge Facility
        ["restoration_level_data_BloodMoney"] = "8:00 PM, Downtime Offices", -- Blood Money
        ["restoration_level_data_brb_rant"] = "6:53 PM, New York, BROOKLYN - Harvest & Trustee Branch Bank", -- Brooklyn Bank Ranted
        ["restoration_level_data_lit1"] = "4:20 PM, California Green Store", -- California Heat
        ["restoration_level_data_lit2"] = "4:20 PM, Almir's Games Store", -- California Heat - Almir's Games
        ["restoration_level_data_dwn1"] = "7:12 PM, California Green depot", -- Deep Inside
        ["restoration_level_data_the_factory"] = "9:37 PM, Eclipse Research Facility", -- Eclipse Research Facility
        ["restoration_level_data_Election_Funds"] = "10:29 PM, Electoral Headquarter", -- Election Funds
        ["restoration_level_data_constantine_mex_level"] = "3:46 PM, Somewhere in Mexico", -- End of an Era
        ["restoration_level_data_battlearena"] = "11:14 PM, Georgetown", -- FiveG
        ["restoration_level_data_funbank"] = "Something doesn't look right...", -- Funbank
        ["restoration_level_data_RogueCompany"] = "8:20 PM, Jackals Territory", -- Rogue Company
        ["restoration_level_data_bnktower"] = "TIME CLASSIFIED, GenSec H.I.V.E.", -- GenSec HIVE
        ["restoration_level_data_glb"] = "11:19 AM, Golden Lotus Bank", -- Golden Lotus Bank
        ["restoration_level_data_constantine_harbor_lvl"] = "9:12 PM, Dockyard Warehouses", -- Harboring a Grudge
        ["restoration_level_data_tonmapjam22l"] = "4:49 PM, Harvest & Trustee Bank", -- Hard Cash
        ["restoration_level_data_hardware_store"] = "7:36 PM, Hardware Store", -- Hardware Store
        ["restoration_level_data_tj_htsb"] = "1:10 PM, Harvest & Trustee Bank", -- H&T Southern Branch
        ["restoration_level_data_tj_htsb_escape_level"] = "Escape!", -- H&T Southern Branch escape day? probably unused, dunno
        ["restoration_level_data_hntn"] = "9:16 AM, Harvest & Trustee Bank", -- H&T Northern Branch
        ["restoration_level_data_hidden_vault"] = "11:08 PM, Kranich facility downtown", -- Hidden Vault
        ["restoration_level_data_crumch_returns"] = "12:50 PM, Shield Mall", -- Mallcrasher Ranted
        ["restoration_level_data_mansion_stage1"] = "2:13 AM, Sir Elmsworth's Mansion", -- Elmsworth Mansion
        ["restoration_level_data_skm_nmh"] = "9:12 PM, Mercy Hospital - Roof", -- No Mercy SKM
        ["restoration_level_data_office_strike"] = "1:57 PM, Downtown FBI Offices", -- Office Strike 
        ["restoration_level_data_highrise_stage1"] = "1:03 AM, Tremblay's Apartment", -- Out of Frame
        ["restoration_level_data_constantine_bank_lvl"] = "12:00 PM, Pacific Bank", -- Pacific Bank
        ["restoration_level_data_sh_raiders"] = "5:16 PM, Outskirts Warehouse", -- Safehouse Raiders
        ["restoration_level_data_santas_hardware_store"] = "3:47 PM, Hardware Store", -- Santa's Hardware Store
        ["restoration_level_data_schl"] = "9:57 PM, The Scarlet Club", -- Scarlet Club
        ["restoration_level_data_skm_wd2_x"] = "6:09 PM, Almendia Logistics Dockyard", -- Watchdogs d2 SKM revamp
        ["restoration_level_data_Skyscraper"] = "2:13 AM, GenSec Corporate Headquarters", -- Skyscraper Heist
        ["restoration_level_data_tonisl1"] = "3:31 PM, Harvest & Trustee Bank", -- Grand Harvest
        ["restoration_level_data_ttr_yct_lvl"] = "2:19 PM, Wei Cheng's Yacht", -- Triad Takedown Remastered
        ["restoration_level_data_Tonis2"] = "1:31 PM, Harbor Warehouses", -- Triple Threat
        ["restoration_level_data_trop"] = "11:48 AM, Somewhere Over International Waters", -- Tropical Treasure
        ["restoration_level_data_Gambling_room"] = "9:29 PM, Twenty Four Seven Store", -- Underground Bargains
        ["restoration_level_data_finsternis"] = "5:24 PM, Germany - Schwarzwald", -- Projekt Finsternis

        ["heist_greattrain_name"] = "Time Window",  --dont translate
        ["heist_easystore_name"] = "全年无休",
        ["heist_sin_villa_name"] = "SCORE: Villa Vivaldi",
        ["heist_dragon_name"] = "铁拳",
        ["heist_jkl_base_name"] = "胡狼的安全屋",
        ["heist_junger_name"] = "扭曲天使",
        ["heist_deep_name"] = "置之不理",
        ["heist_blood_name"] = "\"尸山\"",
        ["heist_crystal_name"] = "恐惧之奴",
        ["heist_gold_name"] = "Remains of Nothing",
        ["heist_titanium_name"] = "主权之争",
        ["heist_airport_name"] = "航位推测",
        ["heist_platinum_name"] = "表面张力",
        ["heist_cursed_name"] = "大丰收",
        ["heist_holly_name"] = "成名之夜",

        ["heist_platinum_brief"] = "船上闹翻天",
        ["heist_jackal_surface_tension_name"] = "OMNIA研究船，型号SN-XR-LETHE",
        ["heist_jackal_surface_tension_brief"] = "占位符",

        ["heist_vivinite_name"] = "原爆日",

        ["heist_contact_shatter"] = "胡狼",
        ["heist_contact_akashic"] = "尼可",

        ["menu_contacts_shatter"] = "CRIMENET成员",

        ["heist_contact_jackal_description"] = "胡狼起初为Gensec工作，但很快在一次牵扯到Gensec和OMNIA的人口贩卖事件后辞职。\n\n现在他为CRIMENET效力，将战斗带到它们的地盘上。",

        ["heist_contact_akashic_description"] = "曾在赫克特·莫拉莱斯手下工作的高级中尉，尼古拉斯·\"尼可\"·雷内现在指挥着锡那罗亚贩毒集团在美国的残部。\n他们数量较少，因此规模更大的哥伦比亚贩毒集团不愿帮助他们，也不愿改善同CRIMNET的关系。\n\n于是尼可拉拢了在东海岸活动的各种小规模帮派并同CRIMENET结盟，他会提供他的资源以换取CRIME.NET的服务。",

        ["bm_msk_shatter_true"] = "刺眼火花",
        ["bm_msk_shatter_true_desc"] = "只被人们隐晦提及的传奇面具。\n\n当然了，这只是件复制品。\n\n原品实在是过于珍贵，以至于我认为这件复制品就足以满足你的收藏欲望。\n\n凤凰，重生的象征，无法真正死亡的永生之物。若是试图将其抹杀，它将在火光与烈焰中给予反击。",

        ["menu_l_global_value_veritas"] = "恢复MOD",
        ["menu_l_global_value_veritas_desc"] = "这是一件恢复MOD物品！",

        ["menu_l_global_value_helldivers2_mod"] = "这是一件来自超级地球的物品！",

        ["menu_alex_1_zipline"] = "运包滑索",

        ["menu_asset_wet_intel"] = "情报",
        ["menu_asset_risk_murky"] = "黑水雇佣兵",
        ["menu_asset_risk_bexico"] = "联邦警察",
        ["menu_asset_risk_zombie"] = "僵尸部队",
        ["menu_asset_wet_boat"] = "快艇",
        ["menu_asset_wet_boat_desc"] = "购买一个额外的运包与撤离快艇",

        ["bm_msk_canada"] = "冰球炼狱",
        ["bm_msk_canada_desc"] = "不要落下任何战利品——即使大军压境了也不行！当你真的对此有所追求的时候，即便条子的进攻如铝热炸弹一般势不可挡，你也必须为之而战。",
        ["bm_msk_jsr"] = "涂鸦女士",
        ["bm_msk_jsr_desc"] = "由一位真正的艺术家制作。清理涂鸦就像烧掉一本书，对吧？\n\n艺术就是艺术，尊重它。",
        ["bm_msk_jsrf"] = "涂鸦先生",
        ["bm_msk_jsrf_desc"] = "涂鸦生涯就是一种传说。在冷酷的城市中做一名艺术家是一个痛苦的故事。\n\n涂鸦就像书一样讲述着这些传说。你最好读一读它们。",
        ["bm_msk_courier_stash"] = "战利品",
        ["bm_msk_courier_stash_desc"] = "万一你想多带几百美元，而你口袋里又没有地儿，这个面具就派上用场了。",

        ["bm_msk_female_mask"] = "标准分发面具（女性）",
        ["bm_msk_female_mask_desc"] = "一个由CRIMENET提供的标准分发面具。\n\n由致密材料制成，不容易坏，但是也没那么容易戴上。",
        ["bm_msk_female_mask_blood"] = "补好的面具（女性）",
        ["bm_msk_female_mask_blood_desc"] = "一个由CRIMENET提供的标准分发面具。\n\n由致密材料制成，不容易坏，但是也没那么容易戴上。\n\n这是在对OMNIA仓库一次血肉横飞的拙劣抢劫后发现的面具。\n\n保安在失联前留下的最后一条消息是\"紧急警报\"。",
        ["bm_msk_female_mask_clown"] = "罗茜",
        ["bm_msk_female_mask_clown_desc"] = "一个由CRIMENET提供的标准分发面具。\n\n由致密材料制成，不容易坏，但是也没那么容易戴上。\n\n这个面具曾由一个绰号叫罗茜的劫匪佩戴，虽然她这几天戴上新的面具了...\n\n监控录像显示，她手无寸铁地撂倒了一队特警。",
        ["bm_msk_male_mask"] = "标准分发面具（男性）",
        ["bm_msk_male_mask_desc"] = "一个由CRIMENET提供的标准分发面具。\n\n由致密材料制成，不容易坏，但是也没那么容易戴上。",
        ["bm_msk_male_mask_blood"] = "补好的面具（男性）",
        ["bm_msk_male_mask_blood_desc"] = "一个由CRIMENET提供的标准分发面具。\n\n由致密材料制成，不容易坏，但是也没那么容易戴上。\n\n这是在对OMNIA仓库一次血肉横飞的拙劣抢劫后发现的面具。\n\n船员在失联前留下的最后一条消息是\"紧急警报\"。",
        ["bm_msk_male_mask_clown"] = "克罗斯",
        ["bm_msk_male_mask_clown_desc"] = "一个由CRIMENET提供的标准分发面具。\n\n由致密材料制成，不容易坏，但是也没那么容易戴上。\n\n这个面具曾由一个绰号叫克罗斯的劫匪佩戴，虽然他这几天戴上新的面具了...\n\n一个天赋异禀的神枪手，他曾在五秒内干掉了四个装甲运钞车司机。",

        ["bm_msk_twister_mask"] = "神秘人",
        ["bm_msk_twister_mask_desc"] = "这个面具背后的人是个谜。\n\n他可能是素昧相识的人，也可能是天天与你说笑的好朋友。",
        ["bm_msk_voodoo_mask"] = "黑魔法",
        ["bm_msk_voodoo_mask_desc"] = "这个面具于遭受过轰炸的丛林废墟中找到，它经受住了大屠杀和自然界的考验，现在它以预兆为人所知。\n\n在你最需要它的时候它很可能找到你，给你带来好运以度过灾厄。不过，仔细想想——代价是什么呢？",

        ["bm_msk_f1"] = "X1头盔",
        ["bm_msk_f1_desc"] = "当沿着高速公路与拥挤街道疾驰而过时，确保你做好了防护。\n\n它可能可以保护你免于严重摔伤——但肯定无法挡住子弹。",
        ["bm_msk_f1_b"] = "X1头盔（纯净版）",
        ["bm_msk_f1_b_desc"] = "当沿着高速公路与拥挤街道疾驰而过时，确保你做好了防护。\n\n它可能可以保护你免于严重摔伤——但肯定无法挡住子弹。\n\n这是一个和一堆花哨摩托一起在扣留所被发现的，没有那些品牌贴纸贴着的头盔的复制品。\n\n把这个放在手边，你有可能会自己骑摩托。",
        ["bm_msk_sweettooth"] = "甜蜜之牙",
        ["bm_msk_sweettooth_desc"] = "蜜牙，真名马库斯·\"尖针\"·凯恩，一个来自变态金属电子游戏系列的角色。蜜牙因做一个驾驶冰淇凌战斗卡车的杀手小丑而出名。\n\n据说他曾从一个精神病院逃出来。现在他过着犯罪的生活。",

        ["bm_msk_wolf_stone"] = "铁心沃尔夫",  --tra
        ["bm_msk_wolf_stone_desc"] = "沃尔夫最初的面具源自于他第一次犯罪时实施他最喜欢的媒体上的犯罪行为。这个灵感来源于电子游戏\"急速劫掠\"的面具被认为在一次抢劫中丢失。\n\n在团伙早期干了一些合约后，这个面具再次出现并被贝恩的一个联系人带到了安全屋。\n\n这个面具原本的图案已经随着时间部分磨损，也许反映了沃尔夫精神稳定的下降。",

        ["bm_msk_thespian"] = "戏剧演员",  -- V14: 已核对并更新
        ["bm_msk_thespian_desc"] = "Thespian is a superhuman solider of fortune. In the future, space marines like Thespian protect the world of mankind and its space colonies from forces of evil\n\nHis helmet is a popular gift in the criminal underworld and is given to thieves, thugs and career criminals who show their loyalty and patience to the syndicate.",

        ["bm_msk_dallas_aged"] = "远古达拉斯",
        ["bm_msk_dallas_aged_desc"] = "你和你的团队在猎宝奇兵的诡异埃及宝箱中找到的这些面具。宝箱在随后的运输中被截获，里面剩下的东西被交给你们。\n\n关于这些面具的事情…很不寻常。没有关于它们来自哪里的情报。\n\n胡狼推测这可能就是个笑话，或者是某种吓跑四人组的尝试。\n\n不过你又能知道啥呢？它们看起来非常，非常古老。",
        ["bm_msk_chains_aged"] = "远古钱恩斯",
        ["bm_msk_chains_aged_desc"] = "你和你的团队在猎宝奇兵的诡异埃及宝箱中找到的这些面具。宝箱在随后的运输中被截获，里面剩下的东西被交给你们。\n\n关于这些面具的事情…很不寻常。没有关于它们来自哪里的情报。\n\n胡狼推测这可能就是个笑话，或者是某种吓跑四人组的尝试。\n\n不过你又能知道啥呢？它们看起来非常，非常古老。",
        ["bm_msk_hoxton_aged"] = "远古霍斯顿",
        ["bm_msk_hoxton_aged_desc"] = "你和你的团队在猎宝奇兵的诡异埃及宝箱中找到的这些面具。宝箱在随后的运输中被截获，里面剩下的东西被交给你们。\n\n关于这些面具的事情…很不寻常。没有关于它们来自哪里的情报。\n\n胡狼推测这可能就是个笑话，或者是某种吓跑四人组的尝试。\n\n不过你又能知道啥呢？它们看起来非常，非常古老。",
        ["bm_msk_wolf_aged"] = "远古沃尔夫",
        ["bm_msk_wolf_aged_desc"] = "你和你的团队在猎宝奇兵的诡异埃及宝箱中找到的这些面具。宝箱在随后的运输中被截获，里面剩下的东西被交给你们。\n\n关于这些面具的事情…很不寻常。没有关于它们来自哪里的情报。\n\n胡狼推测这可能就是个笑话，或者是某种吓跑四人组的尝试。\n\n不过你又能知道啥呢？它们看起来非常，非常古老。",

        ["bm_msk_beef_dallas"] = "怨念达拉斯",
        ["bm_msk_beef_dallas_desc"] = "四人组在大闹屠宰场时戴的就是这些面具。\n\n达拉斯选择继续保持他那标志性的小丑面具设计。",
        ["bm_msk_beef_chains"] = "怨念钱恩斯",
        ["bm_msk_beef_chains_desc"] = "四人组在大闹屠宰场时戴的就是这些面具。\n\n作为暴徒的钱恩斯想要一种骇人的动物作为自己的面具设计。还有什么会比一只该死的恐龙更骇人呢？",
        ["bm_msk_beef_hoxton"] = "怨念霍斯顿",
        ["bm_msk_beef_hoxton_desc"] = "四人组在大闹屠宰场时戴的就是这些面具。\n\n霍斯顿对于他的面具设计要求简单明了：\n-有保护！\n-很高效！\n-够时髦！\n\n于是，这个面具诞生了。",
        ["bm_msk_beef_wolf"] = "怨念沃尔夫",
        ["bm_msk_beef_wolf_desc"] = "四人组在大闹屠宰场时戴的就是这些面具。\n\n沃尔夫的面具设计灵感源于他在游戏开发时期所喜欢的角色设计之一。",

        ["bm_msk_vyse_dallas"] = "起源",
        ["bm_msk_vyse_dallas_desc"] = "维斯与胡椒魔鬼相视而立并活了下来，这个面具就是用那个魔鬼的骨头做的。",
        ["bm_msk_vyse_chains"] = "天真童稚",
        ["bm_msk_vyse_chains_desc"] = "尽管维斯偷了诺克斯堡都装不下的钱和黄金，他仍有资助患病的孩子们的高尚行为。\n\n据说贝恩见了一些受资助的孩子们，这个面具就是他们对维斯的谢礼。",
        ["bm_msk_vyse_hoxton"] = "活宝三人组",
        ["bm_msk_vyse_hoxton_desc"] = "他们说当你搞砸了的时候，你应该直面苦难并再次尝试。但维斯不是这样。每次搞砸他就会被前军人掌挝，然后继续干。即使是拉里、柯利和莫也受不了这样的毒打。",
        ["bm_msk_vyse_wolf"] = "贝尔·格里尔斯",
        ["bm_msk_vyse_wolf_desc"] = "维斯向贝尔·格里尔斯挑战喝尿比赛…维斯赢了，然后格里尔斯先生用他的生存技能帮忙制作这个面具。",

        ["bm_msk_secret_old_hoxton"] = "惊世之秘 涅槃霍斯顿",
        ["bm_msk_secret_old_hoxton_desc"] = "霍斯顿离开故土前往他乡加入PAYDAY。当贝恩第一次告诉他惊世之秘的时候，他畅想于为了远古之物的潜在价值而追寻，一点也不在乎贝恩所谈论的传说之力真实与否。",

        ["bm_msk_secret_clover"] = "惊世之秘 克洛芙",
        ["bm_msk_secret_clover_desc"] = "当贝恩告诉克洛芙惊世之秘的时候，她对此很怀疑；贝恩对有着神秘力量的远古之物的谈论在她看来总是无稽之谈，但是当她面对着由三个秘宝里的物品所组装的东西时，心头的疑惑便烟消云散了。",

        ["bm_msk_secret_dragan"] = "惊世之秘 德拉甘",
        ["bm_msk_secret_dragan_desc"] = "作为一名前警察，德拉甘有着对证据的鉴别能力。当贝恩向他展示了他关于惊世之秘的研究时，他已经做好了寻找有着神秘力量的远古之物了。",

        ["bm_msk_secret_bonnie"] = "惊世之秘 邦妮",
        ["bm_msk_secret_bonnie_desc"] = "邦妮在贝恩告诉她惊世之秘后，立马灌了一大口她最爱的威士忌，并急不可耐地要去干翻\"共盟会\"了。",

        ["bm_msk_secret_sydney"] = "惊世之秘 希妮",
        ["bm_msk_secret_sydney_desc"] = "当贝恩告诉她惊世之秘的时候，希妮不信远古力量的传说。但就算有机会挑战未知，能骑在当权者的头上也足以让她入伙了。",

        ["bm_msk_secret_richard"] = "惊世之秘 理查德",
        ["bm_msk_secret_richard_desc"] = "在犯罪地下世界流传着关于启发了夹克男的杀手的传言：一个有着出自未知组织之手的阴暗结局的杀手。当贝恩告诉夹克男惊世之秘后，他随即戴着那个似乎灵感源自于那个杀手的面具出现了。",

        ["bm_all_seeing"] = "全视之锚",
        ["bm_all_seeing_desc"] = "骇人之景，梦魇之象。\n\n存在之力已注视着你，确保你的付出有所回报。",

        ["bm_msk_classic_helmet"] = "经典执法者",
        ["bm_msk_classic_helmet_desc"] = "一个前特警执法者赠送的礼物。在他退休前他找到了胡狼…并只提供了他能搞到的装备来助胡狼一臂之力。\n\n他那令人好奇的帮助只因一个理由：他亲眼看到了OMNIA的暗中所为。可是他拒绝透露那些秘密并随后快速离开，自此之后再也没看见过他。\n\n胡狼把这些头盔送了出去。这是对你所做贡献的奖励。",

        ["bm_cube"] = "devmask.model",
        ["bm_cube_desc"] = "打个占位符，我们会抽出时间做这个的。",

        ["bm_j4"] = "J-4",
        ["bm_j4_desc"] = "胡狼的面具，或者说是个重制品。\n\n真的那个面具对胡狼来说很重要，有些人说那个正品有敏感数据。\n\n但是这个运行显示器的重制品的系统非常简陋，仅仅是想复制那个正品。\n\n为你的努力所给的礼物。",

        ["bm_msk_finger"] = "格里弗",
        ["bm_msk_finger_desc"] = "格里弗是神话中很久以前就在这个世界上的野兽。它会故意追逐并骚扰城镇与乡村的平民百姓，用意想不到的方式猎杀他们。格里弗以这些行为取乐并威胁到了和平，最终国王的手下找到并消灭了它。",

        ["bm_msk_instinct"] = "直觉",
        ["bm_msk_instinct_desc"] = "这个面具属于一个来自遥远地方的神秘战士。他行走于世，在直觉引导下在世界各地猎捕邪恶势力。最终，他归于宁静，因为他知道他的事业后继有人。",

        ["bm_msk_unforsaken"] = "矢志不渝",
        ["bm_msk_unforsaken_desc"] = "这个传奇面具象征着我们对社区的奉献、理解和始终支持的赞赏。来自我们在OVERKILL的组员——我们向您致敬。\n\n风雨同舟，打爆条子狗头。",

        ["bm_msk_chains_halloween"] = "破裂之盾",
        ["bm_msk_chains_halloween_desc"] = "作为一名雇佣兵，你会见到许多痛苦，以及死亡。即使你觉得自己刀枪不入、无人能挡…有时它也会挥之不去地缠着你。\n\n在2008年10月的一个明朗愉快的雪天下午，钱恩斯正在睡懒觉。他刚刚为黑水完成了一项暗杀工作，干了难活、拿了报酬、开了个舒适的酒店房间来睡觉。\n\n这么多年来他第一次做了噩梦，他想不起来是什么了，但他记得他半睡半醒鬼压床，一个更似骷髅而非人类的人影紧盯着他，可他却动弹不得。\n\n自那天之后，每次当他举枪杀人，接下来的那个夜晚就会躁动不安、糟糕可怕。\n\n最后，他不得不说：\"够了。\"他金盆洗手，看心理医生，吃药来治疗。那一年的生活是那么的美好…\n\n就在一年后的2009年10月31日，黑水确信那个不干了去修复自己生活的人会泄密、试图重伤公司，他们不能让那发生。\n\n钱恩斯被逼开始犯罪生活以保护自己，再一次成为一个斗士。\n\n但是这一次呢？和之前完全不同。噩梦和睡眠瘫痪没有再找上门。他不是为了伤害他人而伤害他人。\n\n这次，他是为了保护自己。",

        ["bm_msk_dallas_halloween"] = "怪物倒影",
        ["bm_msk_dallas_halloween_desc"] = "花了这么多年伪造身份、编织谎言、虚构故事，你开始失去真实的自己。\n\n你开始不断切换身份，从你的朋友、爱人和炮友那里学来特点和怪癖。也许它们开始融合在一起，你感觉自己就是个缝合怪。\n\n达拉斯在十月的一个清晨醒来，走向镜子——染成了丑陋金色的头发和拉碴的胡子、一套沾染了可怖噩梦和汗水的俗气西装、在周末喝了一顿又一顿酒后的头痛欲裂。\n\n他凝视着镜中的自己，感觉自己更像是弗兰肯斯坦的怪物而非一个人：就是一堆零七碎八足以在犯罪道路上进一步发展的拼凑起来的东西。\n\n那是一个转折点，但是有时他仍止不住地感觉到部分灵魂本不属于他。",

        ["bm_msk_hoxton_halloween"] = "万圣节之梦",
        ["bm_msk_hoxton_halloween_desc"] = "霍斯顿的万圣节记忆之一是十月份和他的亲戚去美国旅行，把去纽约看作一种特殊的短途旅行。\n\n他从来不是狂热的糖果爱好者，但他却酷爱亲戚家派对上的南瓜派。\n\n当他在聚会大厅外的门厅闲逛时，他看到了一个巨大的金库大门，各种珠宝财富正在被推进去。\n\n自此，他总是热衷于在假日里席卷各地。",

        ["bm_msk_wolf_halloween"] = "恶魔尖啸",
        ["bm_msk_wolf_halloween_desc"] = "在2010年一个寒冷的10月夜晚，沃尔夫还在从公司倒闭的财政余波中恢复过来。\n\n他独自躺在汽车旅馆里，想起了他的家人，想起了他如何辜负了他们，以及怎么再也见不到他们——在他最后的生命之柱离他而去后全世界都抛弃了他。\n\n为了筹到足够的钱重新开始成家立业而花光了所有积蓄前往美国后，他仍被现实所击垮。\n\n来回奔波于朋友、汽车旅馆和收容所几周后，他收到了几个星期以来第一个重要的电话。\n\n合作关系结束了，\"我不再看好这件事了。\"\n\n此刻，也许是一个崭新的开始，亦或有了一个新的职业来追求吧。",

        ["pattern_jkl_patt01_title"] = "豺狼",
        ["pattern_jkl_patt02_title"] = "陪伴",
        ["material_jkl_matt01_title"] = "战斗之羽",
        ["material_jkl_matt02_title"] = "真理之金",

        ["menu_scores"] = "得分",

        ["RestorationModColorOption"] = "根据您的偏好设置HUD各对象的颜色",
        ["RestorationModColorsOptionsButtonTitleID"] = "颜色设置",
        ["RestorationModColorsOptionsButtonDescID"] = "设置HUD各对象的颜色",
        ["RestorationModObjectivesBGTitleID"] = "任务指示器背景颜色",
        ["RestorationModObjectivesFGTitleID"] = "任务指示器字体颜色",
        ["RestorationModAssaultBGTitleID"] = "突击横幅背景颜色",
        ["RestorationModAssaultFGTitleID"] = "突击横幅字体颜色",
        ["RestorationModNoReturnTitleID"] = "任务即将失败字体颜色",
        ["RestorationModTimerTextTitleID"] = "劫案计时器字体颜色",
        ["RestorationModAssaultEndlessBGTitleID"] = "队长突击横幅背景颜色",
        ["RestorationModAssaultSurvivedBGTitleID"] = "突击存活横幅背景颜色",
        ["RestorationModStaminaTitleID"] = "耐力指示器颜色",
        ["RestorationModStaminaThresholdTitleID"] = "奔跑耐力下限",
        ["RestorationModBagBitmapTitleID"] = "包图形颜色",
        ["RestorationModBagTextTitleID"] = "包字体颜色",
        ["RestorationModNoReturnTextTitleID"] = "任务即将失败字体颜色",
        ["RestorationModHostagesTextTitleID"] = "人质数量颜色",
        ["RestorationModHintTextTitleID"] = "提示字体颜色",
        ["RestorationModMaskOnTextTitleID"] = "佩戴面具字体颜色",
        ["RestorationModDownsThreePlusTitleID"] = "倒地计数器（剩余3+倒地次数）",
        ["RestorationModDownsTwoTitleID"] = "倒地计数器（剩余2次）",
        ["RestorationModDownsOneTitleID"] = "倒地计数器（剩余1次）",
        ["RestorationModDownsZeroTitleID"] = "倒地计数器（剩余0次）",
        ["RestorationModStopAllBotsTitleID"] = "停下全部AI",
        ["RestorationModStopAllBotsDescID"] = "长按AI停止键以停下全部AI。",
        ["RestorationModPONRTrackTitleID"] = "任务即将失败音乐",
        ["RestorationModPONRTrackDescID"] = "改变当任务即将失败开始时专业劫案的音乐。",
        ["RestorationModPONRTracksTitleID"] = "任务即将失败音乐",
        ["RestorationModPONRTracksDescID"] = "选择当任务即将失败开始时专业劫案的音乐。",
        ["RestorationModMusicShuffleTitleID"] = "音乐切换",
        ["RestorationModMusicShuffleDescID"] = "突击结束后切换音乐。",
        ["RestorationModOldEconomyTitleID"] = "Old Economy (Beta)",
        ["RestorationModOldEconomyDescID"] = "Enables the old economy from pre update 11.",
        ["RestorationModScaleTitleID"] = "HUD缩放",
        ["RestorationModScaleDescID"] = "调整HUD缩放。可能需要重新开始劫案才能生效。",
        ["RestorationModSizeOnScreenTitleID"] = "HUD屏幕中大小",
        ["RestorationModSizeOnScreenDescID"] = "调整HUD于屏幕中大小。可能需要重新开始劫案才能生效。",
        ["RestorationModScreenEffectAlphaTitleID"] = "Screen Effect Strength",
        ["RestorationModScreenEffectAlphaDescID"] = "Set the transparency of the screen effect when hit with slowdown or knockback. Default: 1",
        ["RestorationModTeammateTitleID"] = "alpha队友面板",
        ["RestorationModTeammateDescID"] = "开启或关闭显示你与你的小队的统计数据的alpha队友面板。",
        ["RestorationModHeistTimerTitleID"] = "alpha劫案计时器",
        ["RestorationModHeistTimerDescID"] = "开启或关闭alpha劫案计时器。",
        ["RestorationModMaskOnTitleID"] = "alpha佩戴面具文字",
        ["RestorationModMaskOnDescID"] = "开启或关闭alpha佩戴面具文字。",
        ["RestorationModNameLabelsTitleID"] = "alpha姓名标签",
        ["RestorationModNameLabelsDescID"] = "开启或关闭alpha姓名标签。",
        ["RestorationModHintTitleID"] = "alpha提示框",
        ["RestorationModHintDescID"] = "开启或关闭alpha提示框。",
        ["RestorationModExtraOptionsButtonTitleID"] = "更多HUD选项",
        ["RestorationModExtraOptionsButtonDescID"] = "甚至更多选项！",
        ["RestorationModRealAmmoTitleID"] = "真实弹药数量",
        ["RestorationModRealAmmoDescID"] = "总弹药计数忽略当前武器中弹药。",
        ["RestorationModStealthOrigPosTitleID"] = "原版警觉度指示器位置",
        ["RestorationModStealthOrigPosDescID"] = "将警觉度指示器设置于原版位置。",
        ["RestorationModLibertyArmorTitleID"] = "破甲免疫特效",
        ["RestorationModLibertyArmorDescID"] = "某些护甲的[要害防护]触发时，在屏幕边缘使用光效提示。\n勾选以在免疫破甲伤害时显示特效。",
        ["RestorationModLibertyHealthTitleID"] = "致命免疫特效",
        ["RestorationModLibertyHealthDescID"] = "某些护甲的[要害防护]触发时，在屏幕边缘使用光效提示。\n勾选以在免疫致命伤害时显示特效。",
        ["RestorationModLowerBagTitleID"] = "降低背包弹出栏",
        ["RestorationModLowerBagDescID"] = "降低背起包时弹出框位置。",
        ["RestorationModAssaultStyleTitleID"] = "突击横幅风格",
        ["RestorationModAssaultStyleDescID"] = "允许您选择一种您想用的突击横幅风格。",
        ["RestorationModCasingTickerTitleID"] = "Alpha踩点类型",
        ["RestorationModCasingTickerDescID"] = "开启或关闭Alpha踩点类型（需要Alpha类型风格）。",
        ["RestorationModCustodyTitleID"] = "Alpha拘留",
        ["RestorationModCustodyDescID"] = "开启或关闭Alpha拘留面板。",
        ["RestorationModCrimenetTitleID"] = "Alpha CRIMENET (WIP)",
        ["RestorationModCrimenetDescID"] = "开启或关闭Alpha CRIMENET。",
        ["RestorationModProfileTitleID"] = "Alpha个人资料栏",
        ["RestorationModProfileDescID"] = "开启或关闭Alpha个人资料栏。",
        ["RestorationModNewsfeedTitleID"] = "Alpha新闻速览",
        ["RestorationModNewsfeedDescID"] = "开启或关闭Alpha新闻速览。",
        ["RestorationModUppercaseNamesTitleID"] = "姓名大写",
        ["RestorationModUppercaseNamesDescID"] = "开启或关闭姓名大写。",
        ["RestorationModPeerColorsTitleID"] = "Alpha同伴颜色",
        ["RestorationModPeerColorsDescID"] = "开启或关闭Alpha同伴颜色。",
        ["RestorationModPocoCrimenetAlignSortTitleID"] = "Poco对齐排序CRIMENET",
        ["RestorationModPocoCrimenetAlignSortDescID"] = "按照难度对齐排序CRIMENET。",
        ["RestorationModPocoCrimenetScaleTitleID"] = "Poco CRIMENET尺寸",
        ["RestorationModPocoCrimenetScaleDescID"] = "允许您设置CRIMENET尺寸。",
        ["RestorationModBriefingFontSizeTitleID"] = "Loadout Menu Briefing Font Size",
        ["RestorationModBriefingFontSizeDescID"] = "Allows you to set the font size of the loadout menu briefing.",
        ["RestorationModVoiceIconTitleID"] = "语音聊天图标",
        ["RestorationModVoiceIconDescID"] = "当玩家使用游戏内语音聊天时显示。",
        ["RestorationModNewsFeedStyleTitleID"] = "Alpha Newsfeed Style",
        ["RestorationModNewsFeedStyleDescID"] = "Allows you to choose to show both newsfeed and newheists box or just the newsfeed.",
        ["alpha_assault"] = "早期Alpha类型",
        ["beta_assault"] = "Alpha类型",
        ["show_both"] = "默认",  --check
        ["show_classic_newsfeed"] = "经典",

        ["RestorationModDodgeDisplayTitleID"] = "闪避条显示方式",
        ["RestorationModDodgeDisplayDescID"] = "选择显示闪避条的最大上限为多少。重启劫案以应用更改。",
        ["dd_scale"] = "150 -闪避等级",
        ["dd_150"] = "150",
        ["dd_100"] = "100",

        ["menu_ingame_manual"] = "-",--大修指南",
        ["menu_ingame_manual_help"] = "",--阅览关于Restoration大修的指南。",

        ["menu_asset_wet_add_saw"] = "额外电锯",
        ["menu_asset_wet_add_saw_desc"] = "购买一个额外电锯",
        ["menu_rush_asset_sentrygun"] = "哨戒机枪包",
        ["menu_rush_asset_sentrygun_desc"] = "购买一个哨戒机枪包",

        ["heist_junker_name"] = "不速之客",
        ["heist_junker_brief"] = "这是为弗拉德干的活。很显然，一次拙劣的交易让他的手下和他们带的货陷入了糟糕境地——联邦警察正在赶来的路上。我们准备好了一辆车送你去交易地点，接下来你可以给他们提供支援。我们会通过直升机把你和那堆东西带走。\n\n这应该很快就能完，但不要小看了条子。带上你的战斗装备。",
        ["heist_junk_name"] = "警惕守卫",
        ["heist_junk_brief"] = "建筑工地就在前头，条子们虽然还没到但是也快了。弗拉德的人能给你些支援但他们恐怕也撑不了那么久。\n\n汇报显示现场显然有一个冰毒实验室，所以如果你能保证弗拉德的东西安然无恙的话可以顺便搞点额外小钱。",
        ["junk_01"] = "守住钱和毒品",
        ["junk_01_desc"] = "让那些条子离东西远点！冰毒和钱都要守住了。",
        ["junk_02"] = "放置并射击点燃每一个汽油桶",
        ["junk_02_desc"] = "生个火，这会让飞行员注意到你的位置。",
        ["junk_03"] = "守住钱和毒品",
        ["junk_03_desc"] = "别让条子拿走弗拉德任何的货！如果丢了太多包那么行动就失败了！",
        ["junk_04"] = "运走弗拉德的货",
        ["junk_04_desc"] = "运走弗拉德的可卡因。他的人会把钱运走的。",
        ["junk_05"] = "可以撤离",
        ["junk_05_desc"] = "拿够了战利品就可以撤。",

        ["heist_int_dock_name"] = "虎口拔牙",
        ["heist_int_dock_brief"] = "这个仓库由黑水后勤所有，至少说，是现在。他们已经用这个地方当作物品收留所一段时间了，但是最近发现他们在运送一些\"机密\"服务器。情报显示它们有一些关于他们和OMNIA的联盟的信息。\n\n不论强袭或潜入，找到并带走那些数据是唯一的目标。无论采用何种方式，做好对方抵抗的准备。",
        ["heist_wetwork_name"] = "虎口拔牙",
        ["heist_wetwork_brief"] = "这个仓库由黑水后勤所有，至少说，是现在。他们已经用这个地方当作物品收留所一段时间了，但是最近发现他们在运送一些\"机密\"服务器。情报显示它们有一些关于他们和OMNIA的联盟的信息。\n\n不论强袭或潜入，找到并带走那些数据是唯一的目标。无论采用何种方式，做好对方抵抗的准备。",
        ["obj1_enterwarehouse"] = "进入仓库",
        ["obj1_enterwarehouse_desc"] = "进入仓库。",
        ["obj2_findsecuritydoor"] = "找到服务器机房",
        ["obj2_findsecuritydoor_desc"] = "找到服务器机房，它应该在仓库里某扇上锁的门后。",
        ["obj3_getsecuritydooropen"] = "打开门",
        ["obj3_getsecuritydooropen_desc"] = "想办法打开门。",
        ["obj4_openseconddoor"] = "进入服务器机房",
        ["obj4_openseconddoor_desc"] = "进入服务器机房，钥匙卡或者钻机可能排得上用场。",
        ["obj5_hack"] = "骇入笔记本",
        ["obj5_hack_desc"] = "胡狼提供的软件骇入笔记本。",
        ["obj5b_explode"] = "拆除C4！",
        ["obj5b_explode_desc"] = "C4！拆除它们或者赶快跑！",
        ["obj6_wait"] = "发送数据",
        ["obj6_wait_desc"] = "骇入完成，将数据发送给胡狼。",
        ["obj7_escapeorloot"] = "可以撤离",
        ["obj7_escapeorloot_desc"] = "拿够了战利品就离开这里。",

        ["heist_int_dock_burn_name"] = "火上眉梢",
        ["heist_int_dock_burn_brief"] = "没时间详细计划了，他们要把额外的主服务器运走了。\n司机会把一辆载着全副武装的小丑的卡车停到他们的门口。",
        ["heist_wetwork_burn_name"] = "火上眉梢",
        ["heist_wetwork_burn_brief"] = "好了，我们就要到现场了。你曾经来过这里，但这次我们要一路杀进去。\n也许还有些值钱的东西留在附近，但那是次要的。\n\n留意任何能帮你知道那些关着的集装箱里有什么的东西，摄像头、集装箱边上的东西、白板等等。",
        ["wwburn_01"] = "寻找摄像头监控入口",  -- V14: 已核对并更新
        ["wwburn_01_desc"] = "Find a computer with security access. You'll use it to locate the servers.",
        ["wwburn_02"] = "运走服务器",  --check
        ["wwburn_02_desc"] = "使用摄像头找到三个装有主服务器的集装箱，将服务器运走。",
        ["wwburn_03"] = "烧掉备份",
        ["wwburn_03_desc"] = "烧掉和主服务器在同一个集装箱的主服务器备份。",
        ["wwburn_04"] = "可以撤离",
        ["wwburn_04_desc"] = "撤离，或者运走更多的战利品。",

        ["wwburn_serverpku"] = "运走",
        ["wwburn_whiteboard"] = "可能的线索",  -- V14: 已核对并更新
        ["wwburn_laptop"] = "Camera Access",
        ["wwburn_gaspku"] = "搜集",
        ["wwburn_defend"] = "守卫",
        ["wwburn_container"] = "集装箱",

        ["menu_jukebox_resmusic_wetwork"] = "Spectre Shark",
        ["menu_jukebox_screen_resmusic_wetwork"] = "Spectre Shark",
        ["menu_jukebox_resmusic_bluewave"] = "Spectre Shark 2020",
        ["menu_jukebox_screen_resmusic_bluewave"] = "Spectre Shark 2020",
        ["menu_jukebox_resmusic_burnout"] = "Brute Force",
        ["menu_jukebox_screen_resmusic_burnout"] = "Brute Force",
        ["menu_jukebox_resmusic_doghouse"] = "Bleeding Edge",
        ["menu_jukebox_screen_resmusic_doghouse"] = "Bleeding Edge",
        ["menu_jukebox_resmusic_lethalforce"] = "Lethal Force",
        ["menu_jukebox_screen_resmusic_lethalforce"] = "Lethal Force",
        ["menu_jukebox_resmusic_redmarks"] = "Red Marks",
        ["menu_jukebox_screen_resmusic_redmarks"] = "Red Marks",
        ["menu_jukebox_resmusic_ticktockalpha"] = "Tick Tock (Alpha Version)",
        ["menu_jukebox_screen_resmusic_ticktockalpha"] = "Tick Tock (Alpha Version)",
        ["menu_jukebox_resmusic_doublecrossbeta"] = "Double Cross (Beta Version)",
        ["menu_jukebox_screen_resmusic_doublecrossbeta"] = "Double Cross (Beta Version)",
        ["menu_jukebox_resmusic_gunmetalgreybeta"] = "Gun Metal Grey (Beta Version)",
        ["menu_jukebox_screen_resmusic_gunmetalgreybeta"] = "Gun Metal Grey (Beta Version)",
        ["menu_jukebox_resmusic_thetakeoriginal"] = "Phoney Money / The Take (Old Version)",
        ["menu_jukebox_screen_resmusic_thetakeoriginal"] = "Phoney Money / The Take (Old Version)",
        ["menu_jukebox_resmusic_razormindbeta"] = "Razormind (Beta Version)",
        ["menu_jukebox_screen_resmusic_razormindbeta"] = "Razormind (Beta Version)",
        ["menu_jukebox_resmusic_ponr"] = "Window of Opportunity",
        ["menu_jukebox_screen_resmusic_ponr"] = "Window of Opportunity",
        ["menu_jukebox_resmusic_speciesnova"] = "Species Nova",
        ["menu_jukebox_screen_resmusic_speciesnova"] = "Species Nova",
        ["menu_jukebox_resmusic_madvlad"] = "Mad Vlad",
        ["menu_jukebox_screen_resmusic_madvlad"] = "Mad Vlad",
        ["menu_jukebox_resmusic_proto"] = "Jackknife",
        ["menu_jukebox_screen_resmusic_proto"] = "Jackknife",
        ["menu_jukebox_screen_m1"] = "Criminal Intent (Old Version)",
        ["menu_jukebox_screen_m2"] = "Preparations (Old Version)",
        ["menu_jukebox_screen_m3"] = "Blueprints (Prototype Version)",
        ["menu_jukebox_screen_m4"] = "Resistance",
        ["menu_jukebox_screen_m5"] = "Fortress",
        ["menu_jukebox_screen_m6"] = "Payday Royale Theme",
        ["menu_jukebox_screen_m7"] = "Pre-Planning",
        ["menu_jukebox_screen_m8"] = "Economy",
        ["menu_jukebox_screen_m_holiday"] = "The Headless Bulldozer",

        ["menu_color_plus"] = "E3 PAYDAY+",
        ["menu_color_rvd1"] = "Inverted",
        ["menu_color_e3nice"] = "E3 Nice",
        ["menu_color_force"] = "E3 BHD",
        ["menu_color_halloween"] = "Change",
        ["menu_color_halloween2"] = "Pumpkin Spice",

        ["color_plus"] = "E3 PAYDAY+",
        ["color_rvd1"] = "Inverted",
        ["color_e3nice"] = "E3 Nice",
        ["color_force"] = "E3 BHD",
        ["color_halloween"] = "Change",
        ["color_halloween2"] = "Pumpkin Spice",

        ["gm_gms_purchase"] = "通过大陆币购买",
        ["gm_gms_purchase_window_title"] = "你确定？",
        ["gm_gms_purchase_window_message"] = "你真的要购买'{1}'？\n\n这会花费{2} {3}。",
        ["gm_gms_purchase_failed"] = "无法购买",
        ["gm_gms_free_of_charge_message"] = "{1}免费且不限数量。",
        ["gm_gms_cannot_afford_message"] = "由于您没有足够的{3}，因此您无法购买{1}。您需要{2} {3}以购买{1}。",

        ["bm_menu_amount_locked"] = "库存不足",

        ["resmod_challenges"] = "挑战",
        ["resmod_challenges_hint"] = "查看已完成和进行中的挑战。",
        ["resmod_active_challenges"] = "进行中的挑战",
        ["resmod_active_challenges_hint"] = "现在正在进行的挑战。",
        ["resmod_completed_challenges"] = "已完成的挑战",
        ["resmod_completed_challenges_hint"] = "已经完成并获取了奖励的挑战。",

        -- ["ch_vs_desc"] = "Using $weapon s, defeat $count $eneType. Using melee does not contribute to this challenge.",
        -- ["ch_vs_head_shots_desc"] = "Using the $weapon s, defeat $count $eneType with Headshots.",
        -- ["ch_vs"] = "$weapon s VS. $eneType $no",
        -- ["ch_vs_head_shots"] = "$weapon s VS. $eneType HEADSHOTS $no",

        -- ["ene_law"] = "执法人员",
        -- ["ene_law_desc"] = "敌对单位",

        ["ch_vs_desc"] = "使用指定的 $weapon 击杀 $count 个 $eneType。使用近战武器不计入在内。",
        ["ch_vs_head_shots_desc"] = "使用指定的 $weapon 爆头击杀 $count 个 $eneType。",
        ["ch_vs"] = "$weapon VS. $eneType $no",
        ["ch_vs_head_shots"] = "$weapon VS. $eneType 爆头 $no",

        ["ene_law"] = "执法人员",
        ["ene_law_desc"] = "敌方单位",

        ["menu_me"] = "劫匪",

        ["RestorationModPDTHChallengesTitleID"] = "显示 收获日：掠夺 挑战",
        ["RestorationModPDTHChallengesDescID"] = "设置 收获日：掠夺 挑战在菜单与HUD上是否可见",

        ["RestorationModRaidLockPickingTitleID"] = "撬锁调整",
        ["RestorationModRaidLockPickingDescID"] = "模组应该调整撬锁？这会改变与撬锁有关的游戏玩法",
        ["RestorationModRaidLockPickingVOTitleID"] = "播放语音",
        ["RestorationModRaidLockPickingVODescID"] = "模组应该在撬锁时播放语音？",
        ["hud_legend_lockpicking_interact"] = "$BTN_INTERACT撬锁",
        ["hud_legend_persuade_interact"] = "$BTN_INTERACT说服",
        ["hud_legend_exit"] = "$BTN_CANCEL退出",
        ["RestorationModArmorFixTitleID"] = "护甲闪烁修复",
        ["RestorationModArmorFixDescID"] = "开启或关闭护甲闪烁修复。",

        -- /// Challenges Below ///

        -- no font again lol
        -- ["ch_deploy_ammobag_hl"] = "最后一发！",
        -- ["ch_deploy_ammobag"] = "部署$count个弹药包。",
        -- ["ch_plant_tripmine_hl"] = "激光秀",
        -- ["ch_plant_tripmine"] = "部署$count个诡雷。",
        -- ["ch_deploy_medicbag_hl"] = "保险福利",
        -- ["ch_deploy_medicbag"] = "部署$count个医疗箱。",
        -- ["ch_deploy_ecm_hl"] = "系统摧毁者",
        -- ["ch_deploy_ecm"] = "部署$count个电子干扰器。",
        -- ["ch_deploy_fak_hl"] = "生命线",
        -- ["ch_deploy_fak"] = "部署$count个急救包。",
        -- ["ch_deploy_sentry_hl"] = "白山基地爱好者",
        -- ["ch_deploy_sentry"] = "部署$count个哨戒机枪。",

        -- ["ch_watchdogs_d1_heavy_wpn1_hl"] = "重甲配大枪",
        -- ["ch_watchdogs_d1_heavy_wpn1"] = "身穿改良型复合战术背心，仅使用Vulcan转轮机枪、Thanatos.50 cal狙击步枪或HRL-7火箭筒完成\"看门狗\"任务第一天，难度为枪林弹雨或以上。要完成此挑战，你必须从头开始劫案。",

        ["ch_deploy_ammobag_hl"] = "最后一颗子弹！",
        ["ch_deploy_ammobag"] = "部署$count个弹药包。",
        ["ch_plant_tripmine_hl"] = "激光秀",
        ["ch_plant_tripmine"] = "部署$count个诡雷。",
        ["ch_deploy_medicbag_hl"] = "保险红利",
        ["ch_deploy_medicbag"] = "部署$count个医疗箱。",
        ["ch_deploy_ecm_hl"] = "系统崩盘王",
        ["ch_deploy_ecm"] = "部署$count个电子干扰器。",
        ["ch_deploy_fak_hl"] = "生命线",
        ["ch_deploy_fak"] = "部署$count个急救包。",
        ["ch_deploy_sentry_hl"] = "白山狂热者",
        ["ch_deploy_sentry"] = "部署$count个哨戒机枪。",

        ["ch_watchdogs_d1_heavy_wpn1_hl"] = "更厚的甲，更猛的枪",
        ["ch_watchdogs_d1_heavy_wpn1"] = "完成看门狗劫案的第一天，装备改良型联合战术防弹衣，同时使用加特林机枪、Thanatos狙击步枪或者RPG。要求OVERKILL难度及以上。要完成此挑战你必须从头开始进行劫案。",

        ["ch_melee_test"] = "Cloak and Dagger",
        ["ch_melee_test_desc"] = "只用拳头击杀秋队。", -- V14: 已核对并更新
        ["ch_pro_job_test"] = "Not Even The Army Could Stop Us",
        ["ch_pro_job_test_desc"] = "Complete Firestarter Pro Job on Mayhem or above",
        ["ch_summers_test"] = "Old Gens Are Better",
        ["ch_summers_test_desc"] = "Kill Captain Summers with only using the Mk.1 Flamethrower",
        ["ch_winters_test"] = "Injustice Served",
        ["ch_winters_test_desc"] = "Kill Captain Winters while he holding shield with only using Switchblade or Wing Butterfly Knife",
        ["ch_spring_test"] = "Mine's Bigger Than Yours",
        ["ch_spring_test_desc"] = "Kill Captain Spring with only using Vulcan Minigun or XL 5.56 Microgun",

        ["ch_pdth_style_fwb"] = "Old School: First World Bank",
        ["ch_pdth_style_fwb_desc"] = "Complete First World Bank on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_heat"] = "Old School: Heat Street",
        ["ch_pdth_style_heat_desc"] = "Complete Heat Street on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_panic"] = "Old School: Panic Room",
        ["ch_pdth_style_panic_desc"] = "Complete Panic Room on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_bridge"] = "Old School: Green Bridge",
        ["ch_pdth_style_bridge_desc"] = "Complete Green Bridge on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_diamond"] = "Old School: Diamond Heist",
        ["ch_pdth_style_diamond_desc"] = "Complete Diamond Heist on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_slaughterhouse"] = "Old School: Slaughterhouse",
        ["ch_pdth_style_slaughterhouse_desc"] = "Complete Slaughterhouse on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_counterfeit"] = "Old School: Counterfeit",
        ["ch_pdth_style_counterfeit_desc"] = "Complete Counterfeit on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_undercover"] = "Old School: Undercover",
        ["ch_pdth_style_undercover_desc"] = "Complete Undercover on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH",
        ["ch_pdth_style_nomercy"] = "Old School: No Mercy",
        ["ch_pdth_style_nomercy_desc"] = "Complete No Mercy on OVERKILL difficuly or above, wearing Two-piece Suit or LBV, having no skills, using Innatae or Tabula Rasa perk decks, Weapon Butt melee and weapons from PD:TH ",

        ["test_net"] = "Fast.Net",
        ["menu_test"] = "",
        ["state_filter"] = "状态",
        ["menu_state_filter"] = "状态筛选",
        ["menu_state_filter_help"] = "显示房间状态",
        ["menu_state_lobby"] = "大厅中",
        ["menu_state_loading"] = "加载中",
        ["menu_state_ingame"] = "游戏中",

        ["menu_description"] = "作战计划", -- V14: 已核对并更新

        -- ///Stuff ripped from the various locale files we had ///

        ["menu_l_global_value_halloween_sword"] = "这是一件Halloween 2013物品！",

        -- S&W .500
        ["bm_w_shatters_fury"] = "Phoenix .500左轮手枪",

        ["bm_wp_wpn_fps_pis_shatters_fury_b_comp1"] = "荷鲁斯枪管",
        ["bm_wp_wpn_fps_pis_shatters_fury_b_comp2"] = "粉碎枪管",
        ["bm_wp_wpn_fps_pis_shatters_fury_b_long"] = "哈索尔枪管",
        ["bm_wp_wpn_fps_pis_shatters_fury_b_short"] = "火鸟枪管",

        ["bm_wp_wpn_fps_pis_shatters_fury_g_ergo"] = "人体工学握把",

        ["bm_wp_wpn_fps_pis_shatters_fury_body_smooth"] = "丝滑弹巢",

        ["menu_l_global_value_shatters_fury"] = "这是一件VERITAS物品！",

        -- MK-23
        -- Semi-automatic pistol. Hold down ■ to aim. Release to fire.
        ["bm_w_socom"] = "Anubis .45手枪",
        ["bm_w_x_socom"] = "双持Anubis .45手枪",
        ["bm_wp_wpn_fps_upg_fl_pis_socomlam"] = "Ra复合模块",
        ["bm_wp_wpn_fps_upg_fl_pis_socomlam_desc"] = "按$BTN_GADGET开启/关闭。",

        -- Ranted NMH
        ["heist_no_mercy_ranted_name"] = "冷血无情",
        ["heist_no_mercy_ranted_brief"] = "我们要去仁慈医院抢血样。有个患者携带有某种罕见病毒而我们要从他身上弄出来。什么也不会阻止咱们因为这单报酬给的实在是太多了。为了这么多钱去抽点血可不会是世界末日。",

        ["heist_nmh_res_name"] = "仁慈医院",
        ["heist_nmh_res_brief"] = "我们的客户要一个在仁慈医院隔离病房的患者的血样。你进到医院，弄掉监控、控制平民，然后把我接到患者数据库这样我就能找到这个人。就这个地方的安保水平而言，这会是一次干净利落的工作。等你们干完我就从屋顶把你们弄走。这一票有点可疑，经过一些有较重军事企业影子公司味道的第三方斡旋，但这值得冒险。报酬是我们将来需要的东西，再加上一笔可观的酬金。",

        ["heist_nmh_new"] = "抽取并化验患者血液",
        ["heist_nmh_new_desc"] = "你需要找到一台离心机来化验血液样本。",

        ["heist_nmh_new2"] = "呼叫电梯",
        ["heist_nmh_new2_desc"] = "按下按钮，等待电梯",

        ["heist_nmh_new3"] = "呼叫电梯",
        ["heist_nmh_new3_desc"] = "按下按钮，等待电梯",

        -- OICW--
        ["bm_w_osipr"] = "SABR步枪",
        ["bm_w_osipr_gl"] = "SABR榴弹发射器",

        -- GO Bank remastered
        ["menu_nh_mod_gobank_v2"] = "GO银行重制版",

        ["heist_gobank_v2_name"] = "GO银行重制版",
        ["heist_gobank_v2_brief"] = "这算是场经典银行劫案。流程跟以往基本一致：设法弄开金库大门，撬开或锯开保险箱，然后拿东西走人。简直不能再简单。从贝恩所获取的情报来看，这家分行的被劫率为全国最低，现在轮到你们来打脸了。\n\n»寻找钥匙卡，需要两张卡来打开金库大门\n»如不慎触发警报，就使用钻机钻开大门\n»撬开或锯开保险箱\n»组装好笼子和钩索\n»拿钱走人",

        ["heist_roberts_v2_name"] = "罗伯特银行",
        ["heist_roberts_v2_brief"] = "这里有家银行。并不算太大，不过我听说这的金库里存有大量现金，国际外汇什么的。\n\n总之你们知道该怎么做——看你们了。悄悄溜进去，或者大闹一通。不管哪种方法，我都有办法把钱运走。你们到时候就会明白了，你们绝对会为我的机智所折服。",

        ["csgo_plane_timer_text"] = "等待飞机&&TIMER",
        ["csgo_plane_timer_desc"] = "等待飞机&&TIMER",

        ["hud_equipment_pickup_spraycan"] = "按$BTN_INTERACT捡起喷罐",
        ["hud_action_spraypaint"] = "按$BTN_INTERACT喷涂",
        ["hud_action_spraypaint_none"] = "需要喷罐",
        ["spraycan_obtained"] = "已取得喷罐",
        ["hud_equipment_obtained_spraycan"] = "已取得喷罐",

        ["trophy_csgo01"] = "涂鸦盒",
        ["trophy_csgo01_desc"] = "你甚至不需要买这个",
        ["trophy_csgo01_objective"] = "找到喷罐并在\"GO银行重制版\"的金库里喷涂鸦。",

        ["END"] = "END",

        -- Whurr Heat Street Edit
        ["heist_heat_street_new_name"] = "热火街头经典·真",
        ["heist_heat_street_new_brief"] = "有人说世事无常，但这一单看起来真的很容易：进去，拿公文包，出来。你可靠的司机马特会在小巷里等你而且只要你到了撤离车你就不可能失败。可能失败吗？",
        ["heist_street_new_name"] = "热火街头：掠夺",
        ["heist_street_new_brief"] = "有人说世事无常，但这一单看起来真的很容易：进去，拿公文包，出来。你可靠的司机马特会在小巷里等你而且只要你到了撤离车你就不可能失败。可能失败吗？",

        -- Heat Street, Skirmish edition
        ["heist_skm_heat_street_name"] = "住宅区-英克韦尔工业区",
        ["heist_skm_heat_street_brief"] = "条子最近审问了一个声称曾看见过贝恩的脸而且可以认出他的囚犯。我们知道这不是真的，但条子们不知道，我们的对手也不知道，所以我们就用这个机会捞些钱。在警察转移他到靠近那个想逃走的傻逼马特撞了他的车的旧工厂仓库区的证人保护屋时，拦下他们。",
        ["heist_skm_street_name"] = "遭遇战：住宅区-英克韦尔工业区",
        ["heist_skm_street_brief"] = "条子最近审问了一个声称曾看见过贝恩的脸而且可以认出他的囚犯。我们知道这不是真的，但条子们不知道，我们的对手也不知道，所以我们就用这个机会捞些钱。在警察转移他到靠近那个想逃走的傻逼马特撞了他的车的旧工厂仓库区的证人保护屋时，拦下他们。",

        -- Xmas Hoxout and Breaking Feds
        ["heist_xmn_hox"] = "霍斯顿越狱记圣诞版",
        ["heist_xmn_hox1"] = "越狱圣诞版",
        ["heist_xmn_hox_1_brief"] = "牙医为霍斯顿安排了一次重新审判。呃，不是你，小霍，我是说老的那个...嗯，名字的事以后再说。审判会很快的。按他的犯罪记录来看他就甭想再出来了，不过这不是关键。关键是他现在要被转监，而我们可以在听证会结束之后的半路上把他救出来，就当是对联邦法律系统说句小小的\"去你妈的\"。$NL;$NL;计划听起来就很火爆：我们把法院的墙炸开，带上老霍撤退。$NL;$NL;整个区域都被封锁了。他们肯定知道事情会有变故。都给我备好家伙，再另外多带点弹药。",
        ["heist_xmn_hox2"] = "证物搜寻圣诞版",
        ["heist_xmn_hox_2_brief"] = "好啊，姑娘小伙们，感谢你们把爷从那救出来，但打一开始老子就不该进去。是有人下了套，我非常肯定。他们不应该会了解那么多，傻帽条子做事不可能有那么精明。我们中有内鬼，有人想搞死我。而我一定要找出来是谁。这可不是简单的活，但不入虎穴焉得虎子对吧？别跟我说什么要靠秘密交易或者合约之类的废话，我们要直捣黄龙，去联邦干预局最大的安乐窝。老子要看看到底是谁搞的我。",
        ["heist_xmn_hox_brief"] = "牙医为霍斯顿安排了一次重新审判，而我们可以在听证会结束之后的半路上把他救出来。计划听起来就很火爆：我们把法院的墙炸开，带上老霍撤退。$NL;$NL;»救出霍斯顿$NL;$NL;»将霍斯顿带上武装卡车$NL;$NL;»护送武装卡车前进$NL;$NL;»与霍斯顿一同撤离",

        ["heist_xmn_tag_name"] = "虎口夺食圣诞版",

        -- Rats Zipline
        ["menu_alex_1_zipline_desc"] = "用于快速运包的滑索",

        -- Watchdogs Holdout
        ["heist_skm_watchdogs_stage2_briefing"] = "劫持Mia Calienté是个真正的活，朋友。她已经在幕后主使黑水在特区的行动好几年了。就在不久之前，黑水接管了码头的一个仓库作为额外的分配点。我们的目标正在那里清点从船上刚掠夺不久的货。我们将突入这里，抓住这小崽子作为人质。黑水的人无法接受失去她，他们将会愿意去花钱赎人，没准在上述条件下我们还能要价更高，伙计们你们觉得呢？",
        
        --Side Jobs
        ["menu_challenge_menu_challenge_moon_6_obj"] = "以枪林弹雨或以上难度下，完成屠宰场且不击杀春日队长。",
        
        
        --Generic Captain Text
        ["hud_assault_vip"] = "击败队长以结束突击",
        
        --Boiling Point RU text tweaks
        ["mad_txt_005"] = "КОМНАТА МЕДОСМОТРА", --医务室
        ["mad_txt_006"] = "ОПЕРАЦИОННАЯ"  --手术室
        
        
    
        ,
        -- V14: dev-64bit localization additions.
        ["resmod_1st_time_title"] = "提示标题（占位）",
        ["resmod_1st_time_desc"] = "提示内容（占位）",
        ["resmod_message_confirm"] = "确定",
        ["RestorationModmastermind_buffsTitleID"] = "===黑手===",
        ["RestorationModmastermind_buffsDescID"] = "追踪黑手技能树中的技能效果。",
        ["RestorationModInfo_uppersTitleID"] = "急救大师",
        ["RestorationModInfo_uppersDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModInfo_hostage_takerTitleID"] = "人质解救",
        ["RestorationModInfo_hostage_takerDescID"] = "开启或关闭对此技能冷却时间的追踪。",
        ["RestorationModenforcer_buffsTitleID"] = "===暴徒===",
        ["RestorationModenforcer_buffsDescID"] = "追踪暴徒技能树中的技能效果。",
        ["RestorationModInfo_bullseyeTitleID"] = "靶心",
        ["RestorationModInfo_bullseyeDescID"] = "开启或关闭对此技能的追踪。",
        ["RestorationModtechnician_buffsTitleID"] = "===技师===",
        ["RestorationModtechnician_buffsDescID"] = "追踪技师技能树中的技能效果。",
        ["RestorationModghost_buffsTitleID"] = "===幽灵===",
        ["RestorationModghost_buffsDescID"] = "追踪幽灵技能树中的技能效果。",
        ["RestorationModInfo_sneaky_bastardTitleID"] = "狡诈恶徒（冷却）",
        ["RestorationModInfo_sneaky_bastardDescID"] = "开启或关闭对此技能冷却时间的追踪。",
        ["RestorationModfugitive_buffsTitleID"] = "===亡命徒===",
        ["RestorationModfugitive_buffsDescID"] = "追踪亡命徒技能树中的技能效果。",
        ["RestorationModperk_buffsTitleID"] = "===天赋===",
        ["RestorationModperk_buffsDescID"] = "追踪天赋牌组的效果。",
        ["RestorationModInfo_crew_chiefTitleID"] = "人质局势（领队）",
        ["RestorationModInfo_crew_chiefDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_muscleTitleID"] = "巨力（肌肉男）",
        ["RestorationModInfo_muscleDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_crookTitleID"] = "沉着与释放（骗子）",
        ["RestorationModInfo_crookDescID"] = "开启或关闭对这些天赋效果的追踪。",
        ["RestorationModInfo_gamblerTitleID"] = "医疗补给（赌徒）",
        ["RestorationModInfo_gamblerDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_intelligenceTitleID"] = "情报（渗透者）",
        ["RestorationModInfo_intelligenceDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_sicarioTitleID"] = "生命汲取（杀手）",
        ["RestorationModInfo_sicarioDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModInfo_stoicTitleID"] = "持续治疗（斯多葛）",
        ["RestorationModInfo_stoicDescID"] = "开启或关闭对该天赋剩余治疗量的追踪。",
        ["RestorationModInfo_cohesionTitleID"] = "凝聚力（骑手）",
        ["RestorationModInfo_cohesionDescID"] = "开启或关闭对该天赋凝聚力层数的追踪。\n绿色数字表示每8层凝聚力。",
        ["RestorationModInfo_heisters_in_auraTitleID"] = "附近队员（骑手）",
        ["RestorationModInfo_heisters_in_auraDescID"] = "开启或关闭对该天赋范围内队员人数的追踪。",
        ["RestorationModInfo_dig_in_your_heelsTitleID"] = "寸步不让！（骑手）",
        ["RestorationModInfo_dig_in_your_heelsDescID"] = "开启或关闭对此天赋效果的追踪。",
        ["RestorationModother_buffsTitleID"] = "===其它===",
        ["RestorationModother_buffsDescID"] = "追踪未直接关联技能或天赋的其它效果。",
        ["RestorationModProjectileMagnetismTitleID"] = "弹丸吸附",
        ["RestorationModProjectileMagnetismDescID"] = "开启或关闭非爆炸弹丸的吸附/追踪效果。",
        ["RestorationModMeleeChargeFlashTitleID"] = "近战蓄力闪光",
        ["RestorationModMeleeChargeFlashDescID"] = "近战武器完全蓄力时，在屏幕上下边缘短暂闪光。",
        ["RestorationModMeleeChargeATitleID"] = "效果强度",
        ["RestorationModMeleeChargeADescID"] = "",
        ["RestorationModMeleeChargeRTitleID"] = "红色",
        ["RestorationModMeleeChargeRDescID"] = "",
        ["RestorationModMeleeChargeGTitleID"] = "绿色",
        ["RestorationModMeleeChargeGDescID"] = "",
        ["RestorationModMeleeChargeBTitleID"] = "蓝色",
        ["RestorationModMeleeChargeBDescID"] = "",
        ["RestorationModWEAPONINPUTSOptionsButtonTitleID"] = "武器操作设置",
        ["RestorationModWEAPONINPUTSOptionsButtonDescID"] = "武器输入操作的相关设置。",
        ["RestorationModFULLYSEMIAUTOMATICTitleID"] = "半自动/连发武器自动开火",
        ["RestorationModFULLYSEMIAUTOMATICDescID"] = "按住开火键时，让半自动或连发武器持续射击。\n仍可通过手动连续按键获得更快的射速。",
        ["reload_type_default"] = "原版",
        ["RestorationModManualReloadsDEFAULTTitleID"] = "原版－悬停查看说明",
        ["RestorationModManualReloadsDEFAULTDescID"] = "弹匣打空时自动换弹；若自动换弹被打断或无法开始，需要按换弹键或开火键重新开始。",
        ["reload_type_automatic"] = "自动",
        ["RestorationModManualReloadsAUTOMATICTitleID"] = "自动－悬停查看说明",
        ["RestorationModManualReloadsAUTOMATICDescID"] = "弹匣为空时，始终尝试自动换弹。",
        ["reload_type_manual"] = "手动",
        ["RestorationModManualReloadsMANUALTitleID"] = "手动－悬停查看说明",
        ["RestorationModManualReloadsMANUALDescID"] = "必须手动按换弹键才能开始换弹。\n提示：启用“换弹马拉松”突变时，强制使用此设置。",
        ["RestorationModWEAPONSOUNDSOptionsButtonTitleID"] = "武器音效设置",
        ["RestorationModWEAPONSOUNDSOptionsButtonDescID"] = "武器音效的相关设置。",
        ["RestorationModResSoundscapingTitleID"] = "替换武器混响效果",
        ["RestorationModResSoundscapingDescID"] = "采用更响亮的武器混响效果。\n关闭后使用原版效果，或采用原版混响配置的其它音效模组。",
        ["RestorationModComboSoundsTitleID"] = "===武器音效===",
        ["RestorationModComboSoundsDescID"] = "替换武器音效的相关设置。\n重启游戏后生效。",
        ["RestorationModComboSoundsRafficaTitleID"] = "Bernetti93R（M93Raffica）",
        ["RestorationModComboSoundsRafficaDescID"] = "替换Bernetti93R的音效。",
        ["snd_raffica_vanilla"] = "原版音效",
        ["snd_raffica_b92fs"] = "Bernetti9",
        ["snd_raffica_combo"] = "Bernetti9＋原版",
        ["RestorationModComboSoundsSW500TitleID"] = "Phoenix.500（SW500）",
        ["RestorationModComboSoundsSW500DescID"] = "替换Phoenix.500的音效。",
        ["snd_sw500_vanilla"] = "默认音效（Bronco.44）",
        ["snd_sw500_peacemaker"] = "Peacemaker.45",
        ["snd_sw500_combo"] = "Peacemaker＋Joceline",
        ["RestorationModComboSoundsRSH12TitleID"] = "RUS-12（RSh-12）",
        ["RestorationModComboSoundsRSH12DescID"] = "替换RUS-12的音效。\n提示：RUS-12没有消音音效；安装消音器后，无论此项如何设置，均使用M1Galant的消音音效。",
        ["snd_rsh_vanilla"] = "原版音效（消音时为M1Galant）",
        ["snd_rsh_garand"] = "M1Galant",
        ["snd_rsh_combo"] = "Galant＋Joceline",
        ["RestorationModComboSoundsSHAK12TitleID"] = "KS12（ShAK-12）",
        ["RestorationModComboSoundsSHAK12DescID"] = "替换KS12的音效。",
        ["snd_shak_vanilla"] = "仅原版",
        ["snd_shak_combo"] = "原版＋Compact-5",
        ["RestorationModComboSoundsRPKTitleID"] = "RPK",
        ["RestorationModComboSoundsRPKDescID"] = "替换RPK的音效。",
        ["snd_rpk_vanilla"] = "原版音效",
        ["snd_rpk_akmDMR"] = "AK.762精确射手套件",
        ["RestorationModComboSoundsAttachmentsTitleID"] = "===配件音效===",
        ["RestorationModComboSoundsAttachmentsDescID"] = "替换特定配件带来的武器音效。\n重启游戏后生效。",
        ["RestorationModComboSoundsFMGCKTitleID"] = "Wasp-DS",
        ["RestorationModComboSoundsFMGCKDescID"] = "替换Wasp-DS使用专属套件时的音效。",
        ["snd_fmg_vanilla"] = "原版音效",
        ["snd_fmg_g17"] = "Chimano88",
        ["RestorationModComboSoundsPatriotTitleID"] = "AMCAR",
        ["RestorationModComboSoundsPatriotDescID"] = "替换AMCAR使用“爱国者”配件时的音效。",
        ["snd_patriot_vanilla"] = "原版音效",
        ["snd_patriot_fal"] = "Falcon",
        ["RestorationModComboSoundsKrink74TitleID"] = "Krinkov",
        ["RestorationModComboSoundsKrink74DescID"] = "替换Krinkov使用“AK5.45套件”时的音效。",
        ["snd_krink74_vanilla"] = "原版音效",
        ["snd_krink74_ak74"] = "AK（AK74）",
        ["RestorationModComboSoundsJiisuriTitleID"] = "Gewehr-3",
        ["RestorationModComboSoundsJiisuriDescID"] = "替换Gewehr-3使用“精密内部组件”时的音效。",
        ["snd_jiisuri_vanilla"] = "仅原版",
        ["snd_jiisuri_combo"] = "原版＋Galant",
        ["RestorationModComboSoundsRPK74TitleID"] = "RPK",
        ["RestorationModComboSoundsRPK74DescID"] = "替换RPK使用“AK5.45套件”时的音效。\n若RPK设置为使用AK.762音效，则采用精确射手套件的音效。",
        ["snd_rpk74_vanilla"] = "原版音效",
        ["snd_rpk74_ak74"] = "AK（AK74）",
        ["RestorationModWEAPONANIMSOptionsButtonTitleID"] = "武器模型与动画设置",
        ["RestorationModWEAPONANIMSOptionsButtonDescID"] = "第一人称武器模型与动画的相关设置。",
        ["RestorationModRunAndShootAnimsTitleID"] = "奔跑射击时的奔跑动画",
        ["RestorationModRunAndShootAnimsDescID"] = "拥有“奔跑时开火”类技能时，开启或关闭武器的奔跑动画。",
        ["RestorationModToggleAnimsTitleID"] = "===动画替换===",
        ["RestorationModToggleAnimsDescID"] = "开启或关闭武器动画替换。关闭后使用原版或自定义BeardLib动画。\n重启游戏后生效。",
        ["RestorationModm1911_foleyTitleID"] = "M1911换弹动作音效",
        ["RestorationModm1911_foleyDescID"] = "让M1911（CrosskillChunky）的换弹动画使用Jericho941（BabyDeagle）的动作音效。",
        ["RestorationModg3_niphenTitleID"] = "G3的U65换弹动画",
        ["RestorationModg3_niphenDescID"] = "让G3（Gewehr3）使用更新65时的换弹动画。",
        ["RestorationModGCGPYPMMSACCrewTitleID"] = "禁用AI队友面具彩蛋",
        ["RestorationModGCGPYPMMSACCrewDescID"] = "禁用AI队友基于面具触发的随机彩蛋。\n劫案中修改后，需要重启劫案。",
        ["bm_melee_advmov_slidekick"] = "滑铲踢击",
        ["bm_melee_advmov_wallkick"] = "蹬墙踢击",
        ["RestorationModBWAResOptOptionsButtonTitleID"] = "“BetterWeaponAnimations”设置",
        ["RestorationModBWAResOptOptionsButtonDescID"] = "针对return的“BetterWeaponAnimations”定制版本提供的额外设置。",
        ["RestorationModBWAResmodTitleID"] = "启用“BetterWeaponAnimations”",
        ["RestorationModBWAResmodDescID"] = "启用return的“BetterWeaponAnimations”定制版武器晃动效果。\n会覆盖“武器模型与动画设置”中的部分选项。",
        ["RestorationModBWAResADSTransitionStyleTitleID"] = "开镜过渡方式",
        ["RestorationModBWAResADSTransitionStyleDescID"] = "改变进入瞄准状态时的过渡方式。",
        ["RestorationModBWAResmodCamViewbobTitleID"] = "镜头晃动强度",
        ["RestorationModBWAResmodCamViewbobDescID"] = "移动时镜头的晃动强度。",
        ["RestorationModBWAResmodCamViewbobRunTitleID"] = "奔跑镜头晃动强度",
        ["RestorationModBWAResmodCamViewbobRunDescID"] = "奔跑时镜头的晃动强度。",
        ["RestorationModBWAResmodBobTitleID"] = "武器模型晃动",
        ["RestorationModBWAResmodBobDescID"] = "开启移动时的第一人称武器晃动。",
        ["RestorationModBWAResmodBobADSTitleID"] = "瞄准时武器模型晃动",
        ["RestorationModBWAResmodBobADSDescID"] = "开启瞄准状态下移动时的武器晃动。",
        ["RestorationModBWAResmodSwayTitleID"] = "转向时武器滞后",
        ["RestorationModBWAResmodSwayDescID"] = "让武器的转向略微滞后于镜头。",
        ["RestorationModBWAResmodSwayStrTitleID"] = "最大偏移量",
        ["RestorationModBWAResmodSwayStrDescID"] = "设置转动视角时武器的偏移量。\n默认值：0.45",
        ["RestorationModBWAResmodADSSwayStrTitleID"] = "瞄准偏移倍率",
        ["RestorationModBWAResmodADSSwayStrDescID"] = "设置瞄准时的转向偏移相对于基础偏移的倍率。\n默认值：0.05",
        ["RestorationModDebugOptionsTitleID"] = "===调试设置===",
        ["RestorationModDebugOptionsDescID"] = "调试用途的设置，请勿长期启用！",
        ["RestorationModLogOutfitStringsTitleID"] = "记录装备字符串更新",
        ["RestorationModLogOutfitStringsDescID"] = "记录通过NetworkPeer更新装备字符串的调用。\n会导致性能下降。",
        ["RestorationModLogHuskAttentionTitleID"] = "记录客机索敌状态",
        ["RestorationModLogHuskAttentionDescID"] = "在房主的SuperBLT日志中记录客机死亡和单位注销时的索敌登记。",
        ["RestorationModLogRatsStaticUnitsTitleID"] = "记录鼠辈第一天缺失单位",
        ["RestorationModLogRatsStaticUnitsDescID"] = "客机进入鼠辈第一天时，在SuperBLT日志中记录缺失的地图单位。",
        ["RestorationModLogEffectCleanupTitleID"] = "记录烟雾、毒气和尸体清理",
        ["RestorationModLogEffectCleanupDescID"] = "在SuperBLT日志中记录烟雾/毒气的生命周期和尸体清理状态。",
        ["RestorationModHearNonLocalPECMTitleID"] = "播放其他玩家的便携式ECM音效",
        ["RestorationModHearNonLocalPECMDescID"] = "其他玩家激活便携式ECM时，播放相应音效。",
        ["RestorationModEnemySpawnSoundsTitleID"] = "敌人登场音效",
        ["RestorationModEnemySpawnSoundsDescID"] = "开启敌人登场时的音效。\n默认开启。",
        ["RestorationModExtraUnmuteablesTitleID"] = "保留额外语音（开发中）",
        ["RestorationModExtraUnmuteablesDescID"] = "使部分非必要但有帮助的联系人语音无法被静音。\n默认开启，修改后需重启劫案。",
        ["RestorationModStaminaBGTitleID"] = "耐力条背景",
        ["RestorationModDodgeBarTitleID"] = "闪避条",
        ["RestorationModDodgeBarBGTitleID"] = "闪避条背景",
        ["RestorationModDodgeBarThresholdTitleID"] = "闪避条显示阈值",
        ["RestorationModNVGColorTitleID"] = "夜视面具颜色",
        ["RestorationModNVGColorDescID"] = "在两种夜视面具颜色之间切换。",
        ["RestorationModHostagePONRActiveTitleID"] = "同时显示人质数与撤离倒计时",
        ["RestorationModHostagePONRActiveDescID"] = "同时显示人质计数和最后撤离倒计时。",
        ["resmod_nvg_default"] = "默认",
        ["resmod_nvg_blue"] = "蓝色",
    })

    local difficulty = Global.game_settings and Global.game_settings.difficulty or "normal"
    local difficulty_index = tweak_data:difficulty_to_index(difficulty)
    local job = Global.level_data and Global.level_data.level_id
    local captain_type = job and restoration.captain_spawns[job]
    local random_captain = math.rand(1)
    if captain_type == restoration.captain_types.winter and job == "crojob3" or job == "crojob3_night" then
        LocalizationManager:add_localized_strings({ 
            ["hud_assault_vip"] = "毋需恐惧，冬日队长在此！！",
        })
    elseif captain_type == restoration.captain_types.winter then
        LocalizationManager:add_localized_strings({
            ["hud_assault_vip"] = "凛冬盾阵来袭"
        })
    elseif captain_type == restoration.captain_types.summer then
        if random_captain < 0.05 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "一股赤辣辣的热浪袭面而来"
            })
        elseif random_captain < 0.07 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "天干物燥，小心火烛！"
            })
        else
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "夏日小队来袭"
            })
        end
    elseif captain_type == restoration.captain_types.spring and difficulty_index <= 5 then
        LocalizationManager:add_localized_strings({
            ["hud_assault_vip"] = "春日队长来袭"
        })
    elseif captain_type == restoration.captain_types.spring then
        if random_captain < 0.05 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "勃勃生机，万物竞发！"
            })
        elseif random_captain < 0.1 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "春日行刑队来袭"
            })
        else
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "惊蛰战术攻坚小组来袭"
            })
        end
    elseif captain_type == restoration.captain_types.autumn and difficulty_index <= 5 then
        LocalizationManager:add_localized_strings({
            ["hud_assault_vip"] = "秋日队长来袭"
        })
    elseif captain_type == restoration.captain_types.autumn then
        if random_captain < 0.25 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "秋天悄然而至......"
            })
        elseif random_captain < 0.5 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "你感到后背一阵凉意......"
            })
        elseif random_captain < 0.75 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "阵阵袭来的寒意......"
            })
        else
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "秋风萧瑟，万物凋零"
            })
        end
    elseif captain_type == restoration.captain_types.hvh then
        if random_captain < 0.25 then
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "地狱呼唤着你......"
            })
        else
            LocalizationManager:add_localized_strings({
                ["hud_assault_vip"] = "直面你的噩梦......快醒来......"
            })
        end
    end

end)

Hooks:Add("LocalizationManagerPostInit", "SC_Localization_CSF", function(loc)
    LocalizationManager:add_localized_strings({
        ["bm_sc_blank"] = "", -- assumedly this is a debug thing, but I'm not going to touch it--

        -- Menu Stuff--
        ["menu_hud_cheater"] = "",
        ["menu_inspect_player"] = "查看玩家",
        ["menu_inspect_player_desc"] = "查看玩家信息",
        ["menu_toggle_one_down_lobbies"] = "允许检索\"专家模式\"房间",

        ["heist_safehouse"] = "安全屋——基础",

        -- Events

        -- Anniversary Event
        ["menu_pda8_1_prog_obj_desc"] = "在珠宝店，四商店，夜总会，银行劫案和商场拆迁队当中找到并拾获2座不同的周年庆雕像。必须完成劫案后雕像才会计入统计。",
        ["menu_pda8_2_prog_obj_desc"] = "社区全体玩家共同使用喷钱枪累计喷射 $5,000,000,000 来贿赂（消灭）敌人，并且在珠宝店，四商店，夜总会，银行劫案和商场拆迁队当中找到并拾获3座不同的周年庆雕像。必须完成劫案后雕像才会计入统计。",
        ["menu_pda8_3_prog_obj_desc"] = "社区全体玩家共同使用喷钱枪累计喷射 $10,000,000,000 来贿赂（消灭）敌人，并且在珠宝店，四商店，夜总会，银行劫案和商场拆迁队当中找到并拾获4座不同的周年庆雕像。必须完成劫案后雕像才会计入统计。",
        ["menu_pda8_item_1_desc"] = "社区全体玩家共同使用喷钱枪累计喷射 $15,000,000,000 来贿赂（消灭）敌人，并且在珠宝店，四商店，夜总会，银行劫案和商场拆迁队当中找到并拾获5座不同的周年庆雕像。必须完成劫案后雕像才会计入统计",

        ["menu_pda8_2_prog_obj"] = "找到并拾获3座不同的周年庆雕像。",
        ["menu_pda8_3_prog_obj"] = "找到并拾获4座不同的周年庆雕像。",

        -- Holdout--
        ["menu_cn_skirmish"] = "遭遇战",
        ["menu_skirmish"] = "遭遇战——狭路相逢",
        ["menu_skirmish_random"] = "随机地点",
        ["menu_random_skirmish_subtitle"] = "随机作战地点\n\n无每周奖励，无初始难度因子",
        ["menu_weekly_skirmish"] = "指定地点",
        ["menu_weekly_skirmish_progress"] = "本波结束，可获取的总收益已提高",
        ["menu_skirmish_random_briefing"] = "在此选项中，你被放置到随机的遭遇战地图进行作战\n\n遭遇战将最多持续9波，难度将随波数增加而上升。\n\n每波结束都将使你获得极大的金钱和经验奖励，但失败会使你丢失所有已获得的奖励\n\n##一旦你或你的队友被逮捕入狱，你们将无法被换出来。##\n##当所有劫匪倒下或人质被救走时，遭遇战就会失败##",
        ["menu_weekly_skirmish_desc"] = "在此选项中，你被放置到指定的遭遇战地图进行作战\n\n遭遇战将最多持续9波，有额外的调节器，难度将随波数增加而上升。\n\n完成所有的波数会使你获得额外的每周奖励和更多的金钱\n\n##一旦你或你的队友被逮捕入狱，你们将无法被换出来。##\n##当所有劫匪倒下或人质被救走时，遭遇战就会失败##",
        ["menu_weekly_skirmish_tab_description"] = "行动描述",
        ["menu_weekly_skirmish_rewards"] = "完成的总波数 & 获得的奖励",
        ["hud_skirmish"] = "遭遇战",
        ["hud_weekly_skirmish"] = "每周遭遇战",
        ["heist_contact_skirmish"] = "遭遇战",
        ["menu_skirmish_pick_heist"] = "胡狼公司委托你完成这项任务",
        ["menu_skirmish_map_selection"] = "目标地点",
        ["menu_skirmish_selected_briefing"] = "在此选项中，你和你队友可以选择任何遭遇战地图进行作战\n\n遭遇战将最多持续9波，难度将随波数增加而上升。\n\n每波结束都将使你获得极大的金钱和经验奖励，但失败会使你丢失所有已获得的奖励\n\n一旦你或你的队友被逮捕入狱，你们将无法被换出来。\n当所有劫匪倒下或人质被救走时，遭遇战就会失败",
        ["menu_skirmish_selected"] = "遭遇战",

        -- Skirmish Heists--
        ["heist_skm_mallcrasher"] = "商城拆迁队",
        ["heist_skm_mallcrasher_h1"] = "商城拆迁队",
        ["heist_skm_arena"] = "Alesso音乐劫",
        ["heist_skm_arena_h1"] = "Alesso音乐劫",
        ["heist_skm_big2"] = "大银行",
        ["heist_skm_big2_h1"] = "大银行",
        ["heist_skm_watchdogs_stage2"] = "快艇装载",
        ["heist_skm_watchdogs_stage2_h1"] = "快艇装载",
        ["heist_skm_mus"] = "钻石魅影",
        ["heist_skm_mus_h1"] = "钻石魅影",
        ["heist_skm_run"] = "热火街头",
        ["heist_skm_run_h1"] = "热火街头",
        ["heist_skmc_fish_name"] = "游艇劫案",
        ["heist_skmc_ovengrill_name"] = "Ovengrill硬件公司",
        ["heist_skmc_mad_name"] = "DRAK R&D实验室",
        ["heist_skm_friend_name"] = "疤面庄园",
        ["heist_skm_nightmare_name"] = "安全屋梦魇",
        ["heist_skm_nightmare_lvl_name"] = "我们的安全屋？",

        -- Heist Breifings--
        ["heist_pines_briefing"] = "你们得赶紧过去，不过那地方根本没法着陆，所以你们得空降下去。找到坠机的飞行员————可能就在坠机地点附近————然后我们会派一架直升机过去接他。待在他身边保护他的安全，直到他被护送离开。此外，弗拉德还说飞机上装满了货物。在森林里找找，能拿多少拿多少，圣诞节总是要挣点零花钱的。\n\n胡狼的提示：\n坠机引起的爆炸引来了附近的收割者小队，他们贿赂了当地的治安部门，别指望着警察对此作出回应了。",
        -- The Bomb: Forest Breifing
        ["heist_crojob3_briefing"] = "一批温压炸弹今晨被装上列车并启运。其目的地为诺福克。在那里它们将会被出售或销毁——这无关紧要，它们注定无法抵达那儿。要想截停一辆行进中的列车，一般方式是行不通的。这时候，传统的西部方式就派上了用场——在列车经过时将一段铁路桥炸毁，然后整辆列车就会从桥上顺势滚下。虽然简单粗暴，但却不失为最有效的方式。爆炸产生的冲击波将会冲散车厢，同时也会把不该来的人招来。因此，行动要迅速。\n\n胡狼的提示：\n看样子阿肯也想就此事掺一脚，他贿赂了当地的治安部门，并派遣了一批收割者小队，别指望着警察来解决这件事了。",

        ----Custom Achievements----

        -- Scarface Mansion--
        ["skm_friend_name"] = "坚守模式：疤面庄园",
        ["friend_3"] = "来碰硬骨头",
        ["friend_3_desc"] = "从第1波开始，完成坚守模式疤面庄园的第3波。",
        ["friend_3_obj"] = "从第1波开始，完成坚守模式疤面庄园的第3波。",
        ["friend_5"] = "人质属于你",
        ["friend_5_desc"] = "从第1波开始，完成坚守模式疤面庄园的第5波。",
        ["friend_5_obj"] = "从第1波开始，完成坚守模式疤面庄园的第5波。",
        ["friend_7"] = "区区子弹焉能伤我？",
        ["friend_7_desc"] = "从第1波开始，完成坚守模式疤面庄园的第7波。",
        ["friend_7_obj"] = "从第1波开始，完成坚守模式疤面庄园的第7波。",
        ["friend_9"] = "看他们抱头鼠窜！",
        ["friend_9_desc"] = "从第1波开始，完成坚守模式疤面庄园的第9波。",
        ["friend_9_obj"] = "从第1波开始，完成坚守模式疤面庄园的第9波。",

        -- Safehouse Nightmare--
        ["skm_nightmare_name"] = "坚守模式：安全屋梦魇",
        ["nightmare_3"] = "我否认一切虚幻物",
        ["nightmare_3_desc"] = "从第1波开始，完成坚守模式安全屋梦魇的第3波。",
        ["nightmare_3_obj"] = "从第1波开始，完成坚守模式安全屋梦魇的第3波。",
        ["nightmare_5"] = "我置信龙诗与神话",
        ["nightmare_5_desc"] = "从第1波开始，完成坚守模式安全屋梦魇的第5波。",
        ["nightmare_5_obj"] = "从第1波开始，完成坚守模式安全屋梦魇的第5波。",
        ["nightmare_7"] = "我深信所思即所在",
        ["nightmare_7_desc"] = "从第1波开始，完成坚守模式安全屋梦魇的第7波。",
        ["nightmare_7_obj"] = "从第1波开始，完成坚守模式安全屋梦魇的第7波。",
        ["nightmare_9"] = "梦境噩梦，此刻谁言无妄？",
        ["nightmare_9_desc"] = "从第1波开始，完成坚守模式安全屋梦魇的第9波。",
        ["nightmare_9_obj"] = "从第1波开始，完成坚守模式安全屋梦魇的第9波。",

        ----Weapons + Mods Descriptions/names----

        -- Reinfield--
        ["bm_wp_r870_s_folding_ext"] = "折叠枪托(展开)",

        -- Bernetti--
        ["bm_wp_upg_i_93r"] = "Bernetti 93R改装套件",
        ["bm_wp_upg_i_93r_desc"] = "为武器增加射速为每分钟1100发的#{risk}#三连发速射模式##，以更高后坐力为代价换取更高输出。",
        --Glock
        ["bm_wp_upg_i_csglock"] = "匪方连发套件",  -- V14: 已核对并更新
        ["bm_wp_upg_i_csglock_desc"] = "#{risk}#Adds a fire selector##, permitting this weapon to switch to a #{skill_color}#1200 RPM 3-round burst## setting, at the cost of a lower semi-auto fire rate.",
        --AK12
        ["bm_wp_upg_i_abakan"] = "Abakan Kit",
        ["bm_wp_upg_i_abakan_desc"] = "Allows this weapon to fire a #{risk}#hyperburst## with each trigger pull at the cost of a slower base fire rate.",

        -- 10-0
        ["bm_wp_upg_i_tekna"] = "Tekna速射改装套件",
        ["bm_wp_upg_i_tekna_desc"] = "锁定武器的射击模式为#{risk}#三连发速射模式##，也许与#{skill_color}#长戟##搭配更加？", -- ?
        ["bm_wally_desc"] = "#{important_2}#嘿，小子...##",

        -- AMR16--
        ["bm_wp_upg_i_m16a2"] = "AMR-16 A4型改装套件",
        ["bm_wp_upg_i_m16a2_desc"] = "A4型改装将使枪械的理论射速提高至每分钟950发，但相对应的，枪械只能使用半自动与#{risk}#三连发速射模式##。",
        --G3A3--
        ["bm_wp_upg_i_g3"] = "SG-3 Kit",
        ["bm_wp_upg_i_g3_desc"] = "Adds a 4-position fire selector, granting the weapon a #{skill_color}#3-round burst## setting.",

        -- Bernetti Auto--
        ["bm_wp_upg_i_b93o"] = "Bernetti OVERKILL改装套件",
        ["bm_wp_upg_i_b93o_desc"] = "在93R改装基础上增加了全自动射击模式，代价是后坐力的进一步增大。",

        -- 2006M Hailstorm
        --["bm_w_hailstorm_2006m"] = "Hailstorm-9", --name?
        --["bm_w_hailstorm_rsh12"] = "Hailstorm-12",
        ["bm_wp_upg_i_iw_hailstorm"] = "Hailstorm改装套件",
        ["bm_wp_upg_i_iw_hailstorm_desc"] = "一个由Fujiwara重工制造的原型武器套件。\n\n将该枪改装为特殊的三重堆叠弹药。",
        ["bm_wp_upg_i_iw_hailstorm_no_pen_desc"] = "由Fujiwara重工打造的原型武器套件。\n\n将该武器改为装载特殊的#{risk}#三重堆叠##弹药以#{skill_color}#一枪连续射出三发子弹##但是#{important_1}#穿透护甲只能造成50%的伤害且不能穿盾##。",

        -- M200 WIDOWMAKER
        --["bm_w_m200_iw"] = "Widowmaker", --name?
        ["bm_wp_upg_i_iw_widowmaker"] = "Widowmaker改装套件",
        ["bm_wp_upg_i_iw_widowmaker_desc"] = "一个由Kendall兵工厂制造的原型武器套件。\n\n将该枪改装为特殊的#{risk}#双重堆叠##弹药以#{skill_color}#一枪连续射出两发子弹##。",

        -- M32 MK32 Kit
        ["bm_wp_upg_i_ghosts_mk32"] = "MK32改装套件",
        ["bm_wp_upg_i_ghosts_mk32_desc"] = "一个来自特遣部队：鬼魂的原型武器套件。\n\n启用并锁定武器为二连发速射模式。",

        -- Shotgun Generic Mods--
        ["bm_wp_ns_duck_desc_sc"] = "使弹丸散布面呈横向扩散，而非缩小散布。",
        ["bm_wp_ns_ultima_desc_sc"] = "增加75%的弹丸扩散。",
        ["bm_wp_upg_a_slug_sc"] = "独头弹",
        ["bm_wp_upg_a_slug_desc"] = "射出一发精准的弹头，可以#{skill_color}#穿透护甲、敌人、盾牌和薄墙壁##。",--\n对敌人的基础爆头倍率减少至#{important_1}#65%##。",
        ["bm_wp_upg_a_slug_spam_desc"] = "射出一发精准的弹头，可以#{skill_color}#穿透护甲、敌人和薄墙壁##，但穿透护甲时仅造成#{skill_color}#75%##的伤害。",
        ["bm_wp_upg_a_slug_titan_desc"] = "射出一发精准的弹头，可以#{skill_color}#穿透护甲、敌人、盾牌、泰坦盾牌和薄墙壁##.",
        ["bm_wp_upg_a_explosive_desc_sc"] = "射出爆炸半径为#{skill_color}#2##米的#{heat_warm_color}#高爆弹头##，爆炸伤害不受距离衰减。\n\n直接命中会额外造成#{skill_color}#50%##的伤害，判定为子弹伤害。",
        ["bm_wp_upg_a_custom_desc"] = "发射更少量但更大号的共#{important_1}#6##发自制弹丸以牺牲#{important_1}#弹丸密度和有效射程##来换取#{skill_color}#高额伤害##。\n\n此弹种能在命中敌人护甲时以强大的冲击力仍造成#{skill_color}#80%##的伤害，可与其它穿甲伤害叠加至最高#{skill_color}#100%##。",
        ["bm_wp_upg_a_custom_4_desc"] = "发射更少量但更大号的共#{important_1}#4##发自制弹丸以牺牲#{important_1}#弹丸密度和有效射程##来换取#{skill_color}#高额伤害##。\n\n此弹种能在命中敌人护甲时以强大的冲击力仍造成#{skill_color}#80%##的伤害，可与其它穿甲伤害叠加至最高#{skill_color}#100%##。",  --where is it?
        ["bm_menu_buck_daring"] = "#{skill_color}#命中敌人护甲时以强大的冲击力仍造成85%的伤害##",
        ["bm_wp_upg_a_dragons_breath_auto_desc_sc"] = "发射带有燃烧效果的弹丸，在#{skill_color}#2##秒内造成#{heat_warm_color}#60##点燃烧伤害，并有概率使敌人失去行动能力。\n\n#{risk}#点燃概率随距离增加而降低。##",
        ["bm_wp_upg_a_dragons_breath_semi_desc_sc"] = "发射带有燃烧效果的弹丸，在#{skill_color}#2##秒内造成#{heat_warm_color}#120##点燃烧伤害，并有概率使敌人失去行动能力。\n\n#{risk}#点燃概率随距离增加而降低。##",--\n\n#{important_1}#任何攻击都不再被计为一般实弹的攻击##",
        ["bm_wp_upg_a_dragons_breath_pump_desc_sc"] = "发射带有燃烧效果的弹丸，在#{skill_color}#2##秒内造成#{heat_warm_color}#120##点燃烧伤害，并有概率使敌人失去行动能力。\n\n#{risk}#点燃概率随距离增加而降低。##",--\n\n#{important_1}#任何攻击都不再被计为一般实弹的攻击##",
        ["bm_wp_upg_a_dragons_breath_heavy_desc_sc"] = "发射带有燃烧效果的弹丸，在#{skill_color}#2##秒内造成#{heat_warm_color}#120##点燃烧伤害，并有概率使敌人失去行动能力。\n\n#{risk}#点燃概率随距离增加而降低。##",--\n\n#{important_1}#任何攻击都不再被计为一般实弹的攻击##",
        ["bm_wp_upg_a_rip_auto_desc_sc"] = "发射带有毒素效果的弹丸，在#{skill_color}#1##秒内造成#{stats_positive}#180##点毒素伤害，并有概率使敌人失去行动能力。\n\n#{risk}#持续时间随距离增加而缩短。##",
        ["bm_wp_upg_a_rip_semi_desc_sc"] = "发射带有毒素效果的弹丸，在#{skill_color}#1.2##秒内造成#{stats_positive}#200.04##点毒素伤害，并有概率使敌人失去行动能力。\n\n#{risk}#持续时间随距离增加而缩短。##",
        ["bm_wp_upg_a_rip_pump_desc_sc"] = "发射带有毒素效果的弹丸，在#{skill_color}#2##秒内造成#{stats_positive}#300##点毒素伤害，并有概率使敌人失去行动能力。\n\n#{risk}#持续时间随距离增加而缩短。##",
        ["bm_wp_upg_a_rip_heavy_desc_sc"] = "发射带有毒素效果的弹丸，在#{skill_color}#3##秒内造成#{stats_positive}#400##点毒素伤害，并有概率使敌人失去行动能力。\n\n#{risk}#持续时间随距离增加而缩短。##",
        ["bm_wp_upg_a_rip"] = "墓石大铅弹",
        --[[
        ["bm_wp_upg_a_piercing_auto_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，#{skill_color}#8##秒内对敌人造成#{skill_color}#96##点流血伤害。",
        ["bm_wp_upg_a_piercing_semi_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，#{skill_color}#8##秒内对敌人造成#{skill_color}#120##点流血伤害。",
        ["bm_wp_upg_a_piercing_pump_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，#{skill_color}#8##秒内对敌人造成#{skill_color}#180##点流血伤害。",
        ["bm_wp_upg_a_piercing_heavy_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，#{skill_color}#8##秒内对敌人造成#{skill_color}#240##点流血伤害。",
        --]]
        ["bm_wp_upg_a_piercing_auto_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲。",
        ["bm_wp_upg_a_piercing_9_auto_desc_sc"] = "发射#{skill_color}#9##发箭形弹，可以击穿敌人护甲。",
        ["bm_wp_upg_a_piercing_semi_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲。",
        ["bm_wp_upg_a_piercing_pump_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲。",
        ["bm_wp_upg_a_piercing_heavy_desc_sc"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲。",
        ["bm_wp_upg_a_piercing_auto_desc_per_pellet"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，爆头造成的伤害额外增加#{skill_color}#100%##且对敌人的基础爆头倍率没有减少。",
        ["bm_wp_upg_a_piercing_9_auto_desc_per_pellet"] = "发射#{skill_color}#9##发箭形弹，可以击穿敌人护甲，爆头造成的伤害额外增加#{skill_color}#100%##且对敌人的基础爆头倍率没有减少。",
        ["bm_wp_upg_a_piercing_semi_desc_per_pellet"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，爆头造成的伤害额外增加#{skill_color}#100%##且对敌人的基础爆头倍率没有减少。",
        ["bm_wp_upg_a_piercing_pump_desc_per_pellet"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，爆头造成的伤害额外增加#{skill_color}#100%##且对敌人的基础爆头倍率没有减少。",
        ["bm_wp_upg_a_piercing_heavy_desc_per_pellet"] = "发射#{skill_color}#12##发箭形弹，可以击穿敌人护甲，爆头造成的伤害额外增加#{skill_color}#100%##且对敌人的基础爆头倍率没有减少。",

        -- Generic Mods--
        ["bm_wp_upg_vg_afg"] = "水平前握把",
        ["bm_wp_upg_vg_stubby"] = "短型垂直握把",
        ["bm_wp_upg_vg_tac"] = "TAC 战术前握把",

        ["fucktheatf"] = "罪犯优选。", -- tra check

        ["bm_wp_upg_ns_ass_smg_stubby"] = "短粗枪火消除器",
        ["bm_wp_upg_flash_hider"] = "#{skill_color}#消除枪口火焰##并#{risk}#降低敌人在被你瞄准时进行躲避的概率##。",
        ["bm_wp_upg_suppressor"] = "使你的武器#{skill_color}#消音##并#{risk}#降低敌人在被你瞄准时进行躲避的概率##。",
        ["bm_wp_upg_suppressor_warn"] = "使你的武器#{skill_color}#消音##并#{risk}#降低敌人在被你瞄准时进行躲避的概率##。\n\n#{important_1}#可能会阻挡瞄具的视野##",

        --AR-15 Mods
        ["bm_wp_upg_s_saintvictor_hera"] = "杀手本能枪托",  -- V14: 已核对并更新
        ["bm_wp_upg_vintage_fal_sc"] = "背背弹匣",  --Ridgeback Mag
        ["bm_wp_upg_vintage_sc"] = "复古弹匣",
        ["bm_wp_upg_mil_sc"] = "军标弹匣",
        ["bm_wp_upg_tac_sc"] = "战术弹匣",

        ["bm_wp_upg_mil_desc"] = "", -- These didn't do anything when edited, maybe they aren't actually called?--
        ["bm_wp_upg_drum_desc"] = "",
        ["bm_wp_upg_drum2_desc"] = "",
        ["bm_wp_upg_quad_desc"] = "",
        ["bm_wp_upg_quad2_desc"] = "",
        ["bm_wp_upg_vintage_desc"] = "",

        ["bm_wp_upg_o_m4_irons_dmc"] = "CAR-4翻折式机械瞄具",  
        ["bm_wp_upg_o_ozark_irons_dmc"] = "ZR翻折式机械瞄具",  
        ["bm_wp_upg_o_dd_irons_dmc"] = "多功能固定式机械瞄具",  
        ["bm_wp_upg_o_ecp_irons_dmc"] = "机械瞄具", 

        -- Scorpion (get in-game-name later)--
        ["bm_wp_scorpion_m_extended_sc"] = "并联弹匣",
        ["bm_sc_scorpion_double_mag"] = "", -- Unsure what this one is?--

        -- RPK--
        ["bm_wp_rpk_m_ban_sc"] = "特制弹\"钾\"",
        ["bm_wp_ak_m_drum"] = "弹鼓",
        ["bm_wp_upg_i_rpk74"] = "AK 5.45套件",

        -- Saw--
        ["bm_ap_saw_sc_desc"] = "#{skill_color}#破甲锯片##。\n\n可以从敌人掉落的弹药盒中获取锯片弹药。",
        ["bm_ap_saw_blade_sc_desc"] = "更锋利的锯片足以锯开敌人护甲。",
        ["bm_fast_motor_sc_desc"] = "增加 #{skill_color}#15%## 电锯转速。",
        ["bm_slow_motor_sc_desc"] = "#{important_1}#减少## #{skill_color}#15%## 电锯转速。",

        -- Weapon Sights--  not anymore?
        -- ["bm_wp_upg_o_leupold_desc_sc"] = "开镜时自动标记特殊敌人，潜入时则会标记警卫。", --I believe all sights/objects with this effect call this same line, rather than having a unique one. Will need to be decoupled later when we add zoom to all of the sight descriptions.

        --Generic Optic Zoom Descriptions--  --tra
        ["bm_wp_upg_o_1_1"] = "红点瞄准镜。\n#{risk}#1.1倍放大倍率##",  --原反射式瞄具
        ["bm_wp_upg_o_1_1_health"] = "此红点瞄准镜能#{skill_color}#显示被瞄准的敌人的血量##。\n#{risk}#1.1倍放大倍率##",
        ["bm_wp_upg_o_1_1_ammo"] = "Red dot sight that #{skill_color}#displays the weapon's current ammo count##.\n#{risk}#1.1x magnification.##",  
        ["bm_wp_upg_o_1_1_generic"] = "#{risk}#1.1x magnification.##",
        ["bm_wp_upg_o_1_2"] = "红点瞄准镜。\n#{risk}#1.2倍放大倍率##",
        ["bm_wp_upg_o_1_5"] = "全息瞄准镜。\n#{risk}#1.5倍放大倍率##",
        ["bm_wp_upg_o_1_5_pris"] = "棱镜瞄准具\n#{risk}#1.5倍放大倍率##",
        ["bm_wp_upg_o_1_5_scope"] = "低功率瞄准仪.\n#{risk}#1.5倍放大倍率##",
        ["bm_wp_upg_o_1_8"] = "红点瞄准镜。\n#{risk}#1.8倍放大倍率##",
        ["bm_wp_upg_o_1_8_laser"] = "Red dot sight with a built-in laser sight.\n#{risk}#1.8x magnification.##\n\nToggle the laser on/off by pressing #{skill_color}#$BTN_GADGET.##",
        -- ["bm_wp_upg_o_1_8_irons"] = "带有次要铁瞄镜的红点瞄准具。\n#{risk}#1-1.8倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_2"] = "低功率瞄准仪。\n#{risk}#2倍放大倍率##",
        ["bm_wp_upg_o_2_szholot"] = "Thermal holographic sight.\n#{risk}#2x magnification.##\n#{skill_color}#Automatically marks## guards, elites and special enemies when you aim at them.\n\n#{risk}#NOTE: Guards can only be marked during stealth.##",
        ["bm_wp_upg_o_2_5"] = "低功率瞄准仪。\n#{risk}#2.5倍放大倍率##",
        ["bm_wp_upg_o_3"] = "中距瞄准仪。\n#{risk}#3倍放大倍率##",
        ["bm_wp_upg_o_3_range"] = "内置#{skill_color}#测距仪##的中距瞄准器。\n#{risk}#3倍放大倍率##\n瞄准时#{skill_color}#自动标记##保安、精英和特殊敌人。\n\n#{risk}#提示：保安只能在潜入时被标记。##",
        ["bm_wp_upg_o_3_rds"] = "顶部装有红点次瞄具的中距瞄准仪。\n#{risk}#1.1-3倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_3_4"] = "中距瞄准仪。\n#{risk}#3.4倍放大倍率##",
        ["bm_wp_upg_o_3_5"] = "中距瞄准仪。\n#{risk}#3.5倍放大倍率##",
        ["bm_wp_upg_o_3_7"] = "中距瞄准仪。\n#{risk}#3.7x倍放大倍率##",
        ["bm_wp_upg_o_4"] = "中距瞄准仪。\n#{risk}#4倍放大倍率##",
        ["bm_wp_upg_o_4_cod"] = "中距瞄准仪。\n哪儿来的#{skill_color}#威力加成##？\n#{risk}#4倍放大倍率##",
        -- ["bm_wp_upg_o_4_default"] = "该武器的默认瞄镜。\n#{risk}#4倍放大倍率##\n\n#{item_stage_2}#这个瞄准镜不能被移除，但可以被其它瞄准镜替换##。",
        ["bm_wp_upg_o_4_range"] = "内置#{skill_color}#测距仪##的中距瞄准器。\n#{risk}#4倍放大倍率##\n瞄准时#{skill_color}#自动标记##保安、精英和特殊敌人。\n\n#{risk}#提示：保安只能在潜入时被标记。##",
        ["bm_wp_upg_o_4_irons"] = "带有次要铁瞄镜的红点瞄准具。\n#{risk}#1-4倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_4_rds"] = "带有整合型红点次瞄具的中距瞄准仪。\n#{risk}#1.1-4倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_4_rds_mount"] = "顶部装有反射次瞄具的中距瞄准仪。\n#{risk}#1.1-4倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_4_vari"] = "变焦瞄准镜。\n#{risk}#4-8倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_4_valentine"] = "\"我为你们准备了个活儿！\"\n\n可调节缩放瞄具。\n#{risk}#4-8倍放大倍率##\n\n瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和次要瞄具之间切换。",
        ["bm_wp_upg_o_4_valentine_x"] = "杂鱼，杂鱼！\n阿米诺斯，草拟吗憋！\n我一点也不在乎，我一点也不在意！\n我才不会关心呢，哼！",
        ["bm_wp_upg_o_5"] = "长距瞄准仪。\n#{risk}#5倍放大倍率##",
        ["bm_wp_upg_o_5_range"] = "内置#{skill_color}#测距仪##的长距瞄准器。\n#{risk}#5倍放大倍率##",
        ["bm_wp_upg_o_5_vari"] = "Variable zoom scope.\n#{risk}#5-8x magnification.##\n\nPress #{skill_color}#$BTN_GADGET## while aiming to switch between zoom levels.",
        ["bm_wp_upg_o_6"] = "长距瞄准仪。\n#{risk}#6倍放大倍率##",
        ["bm_wp_upg_o_6_range"] = "内置#{skill_color}#测距仪##的长距瞄准器。\n#{risk}#6倍放大倍率##\n瞄准时#{skill_color}#自动标记##保安、精英和特殊敌人。\n\n#{risk}#提示：保安只能在潜入时被标记。##",
        ["bm_wp_upg_o_6_rds_mount"] = "Long-range scope with a top-mounted red-dot sight.\n#{risk}#1.1-6x magnification.##",
        ["bm_wp_upg_o_8"] = "长距瞄准仪。\n#{risk}#8倍放大倍率##",
        ["bm_wp_upg_o_8_range"] = "内置#{skill_color}#测距仪##的长距瞄准器。\n#{risk}#8倍放大倍率##\n瞄准时#{skill_color}#自动标记##保安、精英和特殊敌人。\n\n#{risk}#提示：保安只能在潜入时被标记。##",

        ["bm_wp_upg_o_iwelo"] = "光明浮动十字瞄具。\n#{risk}#1.1倍放大倍率##",
        ["bm_wp_upg_o_iwrds"] = "精准红点瞄准镜。\n#{risk}#1.5倍放大倍率##",
        ["bm_wp_raygun_o_waw"] = "OG Iron Sight Alignment",
		["bm_wp_raygun_o_waw_desc"] = "将机械瞄具的对齐方式改为《使命召唤：黑色行动II》以前的样式。", -- V14: 已核对并更新

        ["bm_wpn_fps_upg_o_hamr"] = "Trigonom SCRW瞄具", -- try Trigonom SCRW Scope

        ["bm_wp_upg_o_shortdot_dmc"] = "短点瞄具",
        ["bm_wp_upg_o_5_default"] = "长距离瞄具。\n装备后可以修改默认狙击镜的准星。\n#{risk}#3至5倍放大倍率。##\n\n瞄准时按#{skill_color}#$BTN_GADGET##切换倍率。",

        ["bm_wp_upg_fl_flashlight"] = "按下#{skill_color}#$BTN_GADGET##以开关手电筒。",
        ["bm_wp_upg_fl_laser"] = "按下#{skill_color}#$BTN_GADGET##以开关镭射。",
        ["bm_wp_upg_fl_dual"] = "按下#{skill_color}#$BTN_GADGET##以在镭射和手电筒之间切换或开关它们。",
        ["bm_wp_upg_fl_vmp_marker"] = "瞄准时#{skill_color}#自动标记##距你#{skill_color}#40##米以内的保安和特殊敌人。\n\n#{risk}#提示：保安只能在潜入中被标记##。",
        ["bm_wp_upg_fl_second_sight_warning"] = "\n\n#{important_1}#装备次要瞄具后，你不能在瞄准时开关此附件。##",

        ["bm_wp_upg_o_angled_desc"] = "瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和斜角铁瞄之间切换。",
        ["bm_wp_upg_o_angled_1_1_desc"] = "瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和斜角红点瞄具之间切换。\n#{skill_color}#1.1倍放大倍率##",
        ["bm_wp_upg_o_angled_1_2_desc"] = "瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和斜角红点瞄具之间切换。\n#{skill_color}#1.2倍放大倍率##",
        ["bm_wp_upg_o_angled_laser_desc"] = "瞄准时按#{skill_color}#$BTN_GADGET##，在瞄具瞄准和#{risk}#抵肩射击##之间切换。\n抵肩射击使开镜速度加快#{skill_color}#25%##，瞄准移速惩罚减少#{skill_color}#40%##，代价是#{important_1}#瞄准精准度大幅下降##。\n\n#{risk}#强烈建议尽可能安装激光瞄准器。##", 
        --["bm_wp_upg_o_angled_laser_desc"] = "瞄准时按下 #{skill_color}#$BTN_GADGET## 在主瞄具和斜角激光瞄准之间切换。\n\n#{risk}#非常建议使用一个镭射配件##", -- VMP Point Shoot Laser  --check -- V14: 已核对并更新
        ["bm_wp_upg_o_angled_aim_desc"] = "Press #{skill_color}#$BTN_GADGET## while aiming to switch between standard and canted aiming.##", --VMP Point Shoot Laser

        ["bm_wp_upg_o_magnifier_desc"] = "瞄准时按下 #{skill_color}#$BTN_GADGET## 来升起/放下瞄具放大镜。\n#{risk}#3倍放大倍率##",

        -- 'Nade Launchers--
        --Incendiary UGL Nades
        ["bm_wp_upg_a_grenade_launcher_incendiary_desc_sc"] = "受到撞击时释放半径为#{skill_color}#3.75##米的#{heat_warm_color}#火焰##，持续#{skill_color}#5##秒。\n火焰上的敌人每秒受到#{skill_color}#120##点伤害，并有概率被点燃，使多数敌人陷入恐慌，在#{skill_color}#3##秒内受到额外#{heat_warm_color}#180##点燃烧伤害。",
        ["bm_wp_upg_a_grenade_launcher_incendiary_arbiter_desc_sc"] = "受到撞击时释放半径为#{skill_color}#3.75##米的#{heat_warm_color}#火焰##，持续#{skill_color}#5##秒。\n火焰上的敌人每秒受到#{skill_color}#48##点伤害，并有概率被点燃，使多数敌人陷入恐慌，在#{skill_color}#3##秒内受到额外#{heat_warm_color}#180##点燃烧伤害。",
        ["bm_wp_upg_a_grenade_launcher_incendiary_ms3gl_desc_sc"] = "受到撞击时释放半径为#{skill_color}#3.75##米的#{heat_warm_color}#火焰##，持续#{skill_color}#5##秒。\n火焰上的敌人每秒受到#{skill_color}#60##点伤害，并有概率被点燃，使多数敌人陷入恐慌，在#{skill_color}#3##秒内受到额外#{heat_warm_color}#180##点燃烧伤害。",
        --Frag UGL Nade
        ["bm_wp_upg_a_grenade_launcher_frag_desc_sc"] = "受到撞击时产生半径为5米的#{risk}#爆炸##，对敌人造成#{skill_color}#720##点伤害。",
        ["bm_wp_upg_a_grenade_launcher_electric_desc_sc"] = "受到撞击时释放#{ghost_color}#高压电流##，对#{skill_color}#5##米半径内的敌人造成#{skill_color}#360##点伤害，并使多数敌人#{ghost_color}#触电##。",
        ["bm_wp_upg_a_grenade_launcher_electric_ms3gl_desc_sc"] = "受到撞击时释放#{ghost_color}#高压电流##，对#{skill_color}#5##米半径内的敌人造成#{skill_color}#200##点伤害，并使多数敌人#{ghost_color}#触电##。",
        ["bm_wp_upg_a_grenade_launcher_electric_arbiter_desc_sc"] = "受到撞击时释放#{ghost_color}#高压电流##，对#{skill_color}#3##米半径内的敌人造成#{skill_color}#180##点伤害，并使多数敌人#{ghost_color}#触电##。",
        
        ["bm_wp_upg_a_grenade_launcher_poison"] = "Manticore-6毒气弹",
        ["bm_wp_upg_a_grenade_launcher_poison_desc_sc"] = "受到撞击时释放一团#{stats_positive}#有毒气体##，蔓延半径#{skill_color}#6##米，气体持续#{skill_color}#6##秒。\n单次中毒在#{skill_color}#8.5##秒内造成最多#{skill_color}#255##点伤害，并使多数被波及的敌人#{stats_positive}#硬直一次##。\n\n#{risk}#同一片毒气对每名敌人只施加一次中毒。##",
        ["bm_wp_upg_a_grenade_launcher_poison_arbiter_desc_sc"] = "受到撞击时释放一团#{stats_positive}#有毒气体##，蔓延半径#{skill_color}#6##米，气体持续#{skill_color}#3##秒。\n单次中毒在#{skill_color}#6.5##秒内造成最多#{skill_color}#195##点伤害，并使多数被波及的敌人#{stats_positive}#硬直一次##。\n\n#{risk}#同一片毒气对每名敌人只施加一次中毒。##",
        ["bm_wp_upg_a_grenade_launcher_poison_ms3gl_desc_sc"] = "受到撞击时释放一团#{stats_positive}#有毒气体##，蔓延半径#{skill_color}#6##米，气体持续#{skill_color}#4##秒。\n单次中毒在#{skill_color}#4.5##秒内造成最多#{skill_color}#135##点伤害，并使多数被波及的敌人#{stats_positive}#硬直一次##。\n\n#{risk}#同一片毒气对每名敌人只施加一次中毒。##",

        -- Flamethrowers--
        ["bm_wp_fla_mk2_mag_rare_sc"] = "稀有",
        ["bm_wp_fla_mk2_mag_rare_desc_sc"] = "燃烧时间#{skill_color}#翻倍##，燃烧持续伤害#{important_1}#减半##。",
        ["bm_wp_fla_mk2_mag_well_desc_sc"] = "燃烧时间#{important_1}#减半##，燃烧持续伤害#{skill_color}#翻倍##。",
        ["bm_ap_flamethrower_sc_desc"] = "五十度灰，二百度黑，三千度焦？\n喷火器可以#{skill_color}#烧穿敌人的护甲##但对熊的面甲和炮塔的装甲#{important_1}#收效甚微##。", -- used by both flamethrowers, decouple later?--
        ["bm_ap_money_sc_desc"] = "只需轻轻打开阀门，成千上万白花花的票子就喷涌而出。\n票子不光可以打通关节，也可以#{skill_color}#打穿护甲##。", -- used by both flamethrowers, decouple later?--

        -- LMGs/Miniguns--
        ["bm_wp_upg_a_halfthatkit"] = "巨无霸套餐", -- lol
        ["bm_wp_m134_body_upper_light"] = "轻量化枪身",
        ["bm_wp_upg_a_halfthatkit_desc"] = "装备此武器改装时移速惩罚增加10%。\n捡弹量增加20%。",
        ["bm_wp_upg_a_halfthatkit_tecci_desc"] = "装备此武器改装时移速惩罚增加25%\n捡弹量增加50%。",

        -- Phoenix .500--
        ["bm_wp_shatters_fury_desc"] = "一把.500超大号口径，同时拥有超强后坐力和停止力的左轮手枪，Shatter的最爱。\n\n可以#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",--，对泰坦盾和熊面甲额外造成#{skill_color}#100%##的伤害。",

        -- CSS Deagle
        ["bm_cssdeagle_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",--对泰坦盾和熊面甲额外造成#{skill_color}#20%##的伤害。",

        -- OICW--
        -- ["bm_w_osipr_desc_pc"] = "次世代高科技武器，配备20毫米空爆榴弹发射器。\n按下 $BTN_BIPOD 切换榴弹发射器。",
        -- ["bm_w_osipr_desc"] = "次世代高科技武器，配备20毫米空爆榴弹发射器。\n按住 $BTN_BIPOD 切换榴弹发射器。",

        -- socom deez nuts--
        -- ["bm_w_socom_desc"] = "Jackal的专属武器，经典.45 ACP口径与时尚设计的完美结合。",  

        -- Legendary Skins--
        ["bm_menu_legendary"] = "武器皮肤套装",  -- V14: 已核对并更新
        ["bm_menu_sc_legendary_ak"] = "弗拉德的母国",
        ["bm_menu_sc_legendary_flamethrower"] = "龙之领主",
        ["bm_menu_sc_legendary_deagle"] = "生财之道",
        ["bm_menu_sc_legendary_m134"] = "半缺不残",
        ["bm_menu_sc_legendary_r870"] = "大巫师",
        ["bm_wskn_ak74_rodina_desc_sc"] = "无论是战争还是犯罪，这把特种AK都充满了对血的渴望。",
        ["bm_wskn_deagle_bling_desc_sc"] = "这把手工打造的工艺品手枪是所有游戏界的头号玩家梦寐以求的武器。",

        -- Exclusive Sets--
        ["bm_wp_upg_ultima_body_kit_desc_sc"] = "这个专有装置添加了一个独特的\"三重威胁\"镭射附件，与其它配件冲突。",
        ["bm_wp_upg_fmg9_conversion_desc_sc"] = "这个专有装置添加了一个高科技弹药计数器和一个镭射附件，与其它配件冲突。",

        -- Modifiers--
        ["bm_wp_upg_bonus_sc_none"] = "无增强",
        ["bm_wp_upg_bonus_sc_none_desc"] = "用于禁用皮肤的增强属性",

        -- Little Friend--
        -- ["bm_m203_weapon_sc_desc_pc"] = "按下 $BTN_BIPOD 切换到榴弹发射器。",
        -- ["bm_m203_weapon_sc_desc"] = "按住 $BTN_BIPOD 切换到榴弹发射器。",

		["bm_welrod_sc_desc"] = "这种伪装成打气筒的小巧武器尤其适合悄无声息地暗杀孤立目标。\n\n\n配备 #{skill_color}#一体式消音器##。",

        --Medical Bullets
        -- Bronco.44 Medic bullet
        ["dr_wei_MR"] = "治疗弹",
        ["dr_wei_MR_desc"] = "使用新型技术特制的#{risk}#双层供弹##型#{stats_positive}#治疗子弹##用#{important_1}#伤害##换取在#{skill_color}#射击队友时为他们提供治疗##的能力，每一枪可以提供#{stats_positive}#6##点治疗量。\n#{important_1}#治疗仅对玩家队友有效，射击队友不会造成伤害。##\n\n#{heat_warm_color}#治疗双方须使用支持此配件的同版CN补丁。##",
        -- Saw
        ["dr_wei_MR_saw"] = "治疗锯片",
        ["dr_wei_MR_saw_desc"] = "装备魔法锯片后，#{skill_color}#瞄准队友使用电锯##，每次攻击可为其回复#{stats_positive}#0.8##点血量。\n\n#{important_1}#治疗仅对玩家队友有效，电锯不会伤害队友。##\n\n#{heat_warm_color}#治疗双方须使用支持此配件的同版CN补丁。##",


        -- Gecko Pistol  --tra
        --弃用["bm_tranq_maxim_sc_desc"] = "世界上第一把一体化消音手枪,其易操作性与高隐蔽性正适合打出镇静弹虚弱目标。\n\n这把枪使用#{skill_color}#镇静弹##在短时间内造成#{skill_color}#持续伤害##。",
        --弃用["bm_tranq_x_maxim_sc_desc"] = "世界上第一把一体化消音手枪,其易操作性与高隐蔽性正适合打出镇静弹虚弱目标。\n\n这把枪使用#{skill_color}#镇静弹##在短时间内造成#{skill_color}#持续伤害##。",
        ["bm_tranq_maxim_sc_desc"] = "世界首款商业化的一体式#{skill_color}#消音##半自动手枪，良好的操控性与隐蔽性配上镇静弹十分合适。\n\n#{stats_positive}#镇静弹在2.5秒内造成最多75点毒素伤害。##\n#{risk}#持续时间随距离增加而缩短。##",
        ["bm_tranq_maxim_auto_sc_desc"] = "一对世界首款商业化的一体式#{skill_color}#消音##半自动手枪，良好的操控性与隐蔽性配上镇静弹十分合适。\n\n#{stats_positive}#镇静弹在1.5秒内造成最多45点毒素伤害。##\n#{risk}#持续时间随距离增加而缩短。##",

        ["bm_tranq_x_maxim_sc_desc"] = "一对世界首款商业化的一体式#{skill_color}#消音##半自动手枪，良好的操控性与隐蔽性配上镇静弹十分合适。\n\n#{stats_positive}#镇静弹在2.5秒内造成最多75点毒素伤害。##\n#{risk}#持续时间随距离增加而缩短。##",
        

        -- Igor (APS)
        ["bm_stech_sc_desc"] = "由于这款冲锋手枪相对更重，射速也更慢使其不幸失宠。它的笨重使其以隐蔽性为代价换来了更好的可控性。",
        ["bm_x_stech_sc_desc"] = "由于这款冲锋手枪相对更重，射速也更慢使其不幸失宠。它们的笨重使其以隐蔽性为代价换来了更好的可控性。",
        -- Chimano Compact
        ["bm_jowi_sc_desc"] = "一款为了极致的隐蔽性几乎牺牲了其余一切性能的芝加哥手枪。\n\n有传言道威克曾手持这把枪向俄罗斯黑帮寻仇。",
        ["bm_x_jowi_sc_desc"] = "既然都这么小只了，为什么不干脆双持呢？虽然双持是种致敬威克个人偏好的错误选择。",
        -- Glock 18c
        ["bm_g18c_sc_desc"] = "全自动澳洲滋水枪。虽然难于操控，但在近距离作战极具杀伤力。",
        ["bm_x_g18c_sc_desc"] = "单持火力爽，双持火葬场。小心后坐力！",
        -- CZ 75
        ["bm_czech_sc_desc"] = "曾被誉为“奇迹之九”，一种有着优秀的人体工程学设计与良好手感的手枪。广泛应用于世界各大反恐组织。",
        ["bm_x_czech_sc_desc"] = "又一个劝退冲锋手枪的例子。你怎么可能轻松给这俩玩意换弹？",
        -- PPK (Gruber)
        ["bm_ppk_sc_desc"] = "更大，更危险的袖珍武器替代品，经典武器，经典用法。",
        ["bm_x_ppk_sc_desc"] = "如果你想比特工看起来更像个绅士就用它。",
		--Makarov (Strix)
		["bm_pmm_sc_desc"] = "这把苏联时代的手枪直到今天还在世界各地的战场上亮相。虽然小巧隐蔽，但一旦拔出枪套，威力一样十足。",
		["bm_x_pmm_sc_desc"] = "",			
        -- M13
        ["bm_legacy_sc_desc"] = "西德人的设计最终被Bernetti否决，但在一场战斗中，它仍能发挥出自己的力量。",
        ["bm_x_legacy_sc_desc"] = "两支被历史遗忘的手枪，将使你所及之屋留遍子弹。",
        -- Glock 17
        ["bm_g17_sc_desc"] = "拥有易于掌控的后坐力且十分可靠。是能助你踏上劫匪生涯的完美配枪。",
        ["bm_x_g17_sc_desc"] = "以绝对的数量来弥补9毫米的弱小火力，并且依然占有低后坐力的优势\n\n在我们捞霍斯顿出来那段时间里是他的爱枪。",
        -- Bernetti 9
        ["bm_b92fs_sc_desc"] = "一款因其弹容出色且伤害像样而流行的武器。尤其在与众多敌人对峙时十分便利。",
        ["bm_x_b92fs_sc_desc"] = "两把总比一把强。以一种不同的方式将战斗化为9毫米手枪的派对。",
        -- White Streak
        ["bm_pl14_sc_desc"] = "使用西方后苏联技术的现代俄罗斯手枪。\n因其可靠性和未来风格而深受收割者的欢迎。",
        ["bm_x_pl14_sc_desc"] = "使用西方后苏联技术的现代俄罗斯手枪。\n因其可靠性和未来风格而深受收割者的欢迎。",
        -- Holt 9mm
        ["bm_holt_sc_desc"] = "一款陷入研发困境中的原型枪，采用了创新设计，有助于减少后坐力。",
        ["bm_x_holt_sc_desc"] = "不是一个，而是两个被遗忘的艺术品组成的原型枪。",
        -- FMG-9
        ["bm_fmg9_sc_desc"] = "可作为STRYK-18c的载体的武器平台，采用未来折叠技术的原型枪。",
        -- 93R
        ["bm_beer_sc_desc"] = "一块临界于幻想之间的爆发速射武器，使得它的子弹们争先恐后地从枪口里爬出来去寻找它们的目标。是死是活，你我来定。",
        ["bm_beer_auto_desc"] = "一块临界于幻想之间的全自动武器，使得它的子弹们争先恐后地从枪口里爬出来去寻找它们的目标。是死是活，你我来定。",
        -- Contractor Pistols 
        ["bm_packrat_sc_desc"] = "威克之所以选择它，是因为它的可靠性和综合易用性，据说他在他位临红圈时使用的就是这把枪。",
        ["bm_x_packrat_sc_desc"] = "当你想用血腥和复仇来净空俄罗斯人拥有的夜总会时，就带上它吧。",
        -- Breech (Luger) 
        ["bm_breech_sc_desc"] = "几乎两次主宰世界的手枪。这把德国工艺品优雅、精致，遗憾的是过时了。",
        -- Chimano Custom
        ["bm_g22c_sc_desc"] = "在最好的战术手枪中，这把武器是高容量和高威力的代名词。",
        ["bm_x_g22c_sc_desc"] = "如果一张选票是免费的枪支，那么当你能得到两把这样的便携式防身武器时，投票欺诈似乎很有吸引力.",
        -- Baby Deagle
        ["bm_sparrow_sc_desc"] = "\n后会有期，星际牛仔......",
        ["bm_w_sparrow_sc_g_cowboy_desc"] = "\n“#{heat_warm_color}#欲擎此枪必承其重##”",
        -- Signature .40
        ["bm_p226_sc_desc"] = "无论是截停武装押运还是银行抢劫，这个经典的警察杀手都永远不会让人失望。",
        -- LEO
        ["bm_hs2000_sc_desc"] = "国际刑警组织特工、狡猾的克罗地亚警察和国际犯罪分子都发现这种袖珍爆破手十分有效。",
        -- 5/7 pistol
        ["bm_lemming_sc_desc"] = "高威力与大容量的结合。如果有人能吃了20枪没事，你可能不应该向他射击。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#66%##的伤害。
        -- socom deez nuts--
        ["bm_w_socom_desc"] = "豺狼的配枪选择。一款设计新潮，使用.45ACP子弹的可靠、强力的手枪。",
        -- Crosskill
        ["bm_w_colt_1911"] = "Crosskill II 干员手枪", -- Springfield Armory 1911 Operator  --checkout
        -- Crosskill Chunky
        ["bm_w_m1911"] = "Crosskill A1手枪",
        -- Crosskill Guard
        ["bm_shrew_sc_desc"] = "比它的经典铝制小侄子更小更紧凑。用弹夹容量和枪管长度换来了进一步的隐蔽能力。",
        ["bm_x_shrew_sc_desc"] = "迦南人的处事方式，极小枪身双持的.45麻烦解决者定叫那入侵者抱头鼠窜。",
        ["bm_shrew_g_bling_sc_desc"] = "在充满苦难与动荡的世界里，使我无比宽慰的是，黑暗里终有一线光明。",
        -- USP 
        ["bm_usp_sc_desc"] = "S&G中表现超乎寻常的一种枪，专长在于其伤害，弹容和射程。",
        ["bm_x_usp_sc_desc"] = "一对S&G手枪正适用于你实在需要发表死亡宣告的时候。",
        -- 1911 
        ["bm_1911_sc_desc"] = "当9mm子弹不够用时，去取得这把装着强力.45ACP子弹的1911A1吧。顶级暴力架子。",
        ["bm_x_1911_sc_desc"] = "即便它没有恶魔之力，它带来的大屠杀一样能使得天下哀嚎遍野。",
        -- Model 54 
        ["bm_type54_sc_desc"] = "苏联设计Tokarev的中国复制款，以独特的下挂霰弹枪为特征来给出解决坏蛋的额外手段。",
        ["bm_x_type54_sc_desc"] = "双拳难敌？四管相迎！",
        -- Broomstick--
        ["bm_c96_sc_desc"] = "\"#{heat_warm_color}#...然后狼吃掉了小红帽##\"\n\n具有革命性的德国手枪，尤其这一款被改装成了全自动开火模式。\n\n这把枪一次装填#{skill_color}#10##颗子弹。",
        ["bm_wp_c96_nozzle"] = "DL-44爆能枪口", -- Suppressor into Muzzle --checkout
        ["bm_wp_c96_nozzle_desc_sc"] = "来自遥远银河的科技将这把枪转化为发射等离子光束以及使用充能弹夹。\n\n充能冷却: #{item_stage_2}#2##秒\n充能速率: #{skill_color}#3##发/秒 (过热时减半)\n过热惩罚: #{item_stage_2}#2##秒",
        -- Sub2000
        ["bm_sub2000_sc_desc"] = "制造质量存疑的折叠式卡宾手枪。小巧的手枪子弹从长枪管射出时打身上加倍的疼，并且折叠能力使其隐蔽性首屈一指。\n只要别让你自己被打的叫\"叠\"了。",
        -- Deagle
        ["bm_deagle_sc_desc"] = "还有什么拿着这个半自动法杖需要说的吗？只需要挥向坏蛋们大喊：\"崩！沙卡拉卡！\"\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",
        ["bm_x_deagle_sc_desc"] = "实实在在地把这双持手腕毁灭者带进战场的人是十足的疯子。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",
        --Kahn .357
        ["bm_korth_r8"] = "#{skill_color}#爆头非队长单位可额外造成100%的伤害。##",
        -- duke1911
        --["bm_w_duke1911_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##，爆头倍率降低#{important_1}#33%##。",
        -- deckard
        ["bm_w_deckard_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",--爆头倍率降低#{important_1}#33%##。",
        -- Matever 2006m
        ["bm_2006m_sc_desc"] = "小批生产的稀少设计型。一种射程内花式打出.38子弹的方式。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",--爆头倍率降低#{important_1}#33%##。",
        ["bm_x_2006m_sc_desc"] = "双持这俩枪体现的纯正坏蛋因子要远远超过为了双持要做的准备工作。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",--爆头倍率降低#{important_1}#33%##。",
        -- FP45
        ["bm_fp45_sc_desc"] = "能够#{skill_color}#穿透护甲，盾牌，泰坦盾牌，薄墙壁以及多个敌人##。\n\n其冲击力能对泰坦盾和熊面甲额外造成#{skill_color}#500%##的伤害。",  --520%
        -- Frenchman Model 87
        ["bm_model3_sc_desc"] = "对于一个终身问题的经典答案：\"我要怎么对付这些跳脸的混球？\"\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",
        ["bm_x_model3_sc_desc"] = "引出你内心深处的牛仔品质并拿这两把左轮在午夜向条子发起决斗挑战。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",
        -- Raging bull
        ["bm_rage_sc_desc"] = "威力十足的短距离手炮。\n对面排排站，嘎嘎吃子弹。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",
        ["bm_x_rage_sc_desc"] = "既不好用也不实用，但你就是忍不住想在抢银行的时候掏这俩枪出来干条子。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",
        -- Castigo  [240
        ["bm_chinchilla_sc_desc"] = "强大，精准，有型。便于突破特区里更持久的敌人。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",--爆头倍率降低#{important_1}#33%##。",
        ["bm_x_chinchilla_sc_desc"] = "一个刺客需要确保它的目标能够毙命，两把这枪能够保证这点。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#100%##的伤害并可#{skill_color}#穿透敌人##。",--爆头倍率降低#{important_1}#33%##。",
        -- RUS-12
        ["bm_rsh12_sc_desc"] = "单持口径口水战中毋庸置疑的终结语。\n\"汝等舌战可休矣！\"\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",--对泰坦盾和熊面甲额外造成#{skill_color}#100%##的伤害。",
        -- Chunky 1911 
        ["bm_m1911_sc_desc"] = "Crosskill.45的经典重制版。尽管挂着这个名字，并没有比自定义款的枪更厚实。",
        -- FMG-9
        ["bm_w_fmg9"] = "Wasp-DS自动手枪",
        -- Sub 2000
        ["bm_w_sub2000"] = "龋齿10mm手枪口径卡宾枪",
        -- SAA/Peacemaker
        ["bm_ap_weapon_peacemaker_sc_desc"] = "史上最伟大的手枪之一。\n辅助开火可以通过快速煽动击锤以#{important_1}#更高的后坐力、更低的有效射程和无法机瞄##为代价#{skill_color}#提高射速##进行速射。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",--对泰坦盾和熊面甲额外造成#{skill_color}#100%##的伤害。",
        -- CUSTOM HANDGUNS
        -- Browning Hi-Power
        ["bm_w_hpb"] = "VF大威力手枪",
        -- Walther P99
        ["bm_w_p99"] = "Gruber 988手枪",
        -- Derringer
        ["bm_w_derringer"] = "Derringer手枪",
        -- Automag .44
        ["bm_w_amt"] = "Automag.44手枪",


        --M2019 Blaster
        ["thatgun_desc"] = "这就是那把枪！\n\n哪把？就...那把！\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",

        --Px4 Storm
        ["bm_wp_wpn_fps_upg_px4_barrel_sd"] = "SD消音长枪管",  -- V14: 已核对并更新
        --Zippy
        ["bm_zippy_sc_desc"] = "The ultimate weapon, in ejection failures and misfires. You'll be lucky to get two shots out of this thing without blowing off your fingers.",

        --Auto-9
        ["bm_wp_rc_auto9_cartoon"] = "动画特技追踪器",
        ["bm_wp_rc_auto9_cartoon_desc"] = "仿佛回到了1998年！\n\n#{skill_color}#为武器开火射出的子弹添加光效##。",
        ["bm_w_rc_auto9"] = "Auto-9自动手枪",
        ["bm_w_rc_auto9_desc"] = "#{heat_warm_color}#无论生死，你随我肘！##\n\n瞄准时#{skill_color}#自动扫描并为你标记屏幕上的敌人##。",
        ["menu_l_global_value_rc_auto9mod"] = "这是一件源于机械战警：暴戾都市的物品！",
        ["menu_l_global_value_rc_auto9_mememod"] = "这是奥姆尼消费品公司的财产！",

        --Malorian 3516
        ["whydoyoucome"] = "这是一把独一无二的手枪，专门为摇滚男孩强尼银手制作。\n\n腰射时子弹还会发生#{skill_color}#跳弹##，瞄准时可#{skill_color}#穿透薄墙壁##。\n枪托近战攻击会释放出一道伤害很低的短程#{skill_color}#火焰冲击波##。\n能#{skill_color}#穿透护甲和敌人##。",

        -- Colt Detective
        ["bm_w_coltds"] = "Crosskill Investigator左轮手枪",
        ["bm_lemon_dmc_desc"] = "假如你有一把隐蔽的高威力左轮。现在不用假如了，调查员左轮如你所想。\n\n从背后攻击敌人造成#{skill_color}#2##倍伤害。",--对泰坦盾和熊面甲额外造成#{skill_color}#120%##的伤害。。",

        -- M6D
        ["kfa_scope"] = "KFA-2 智联瞄具",
        ["kfa_scope_desc"] = "使你能够对接面具和装配的#{skill_color}#智联##瞄具。\n#{risk}#2倍放大倍率。##",
        --M6D
        ["halo_scope"] = "智联瞄具",
        ["halo_scope_2_desc"] = "使你能够对接面具和装配的#{skill_color}#智联##瞄具。\n#{risk}#2倍放大倍率。##",
        -- SIG P320
        -- ["bm_w_papa320"] = "M19", --not sure what it is
        --MW2019 P320
        ["bm_wp_wpn_fps_pis_papa320_magazine_ext2"] = "32发装弹匣", 

        -- Kobus 90--
        ["bm_w_p90"] = "Project-90冲锋枪",
        ["bm_p90_sc_desc"] = "又称斗牛犬冲锋枪，同时是SpecOps-7冲锋枪的竞争对手，由于外形经常被评价为未来感十足的空间枪。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#66%##的伤害。
        ["bm_wp_p90_body_p90_tan"] = "棕褐枪身",
        ["bm_wp_90_body_boxy"] = "OMNIA突击框架",
        ["bm_wp_90_body_boxy_desc"] = "从一个老旧的OMNIA仓库废址里找回的，这个框架无论对性能还是手感都没有影响，不过它体现的块状美使得它适合被拥有。",
        -- Spec Ops
        ["bm_w_mp7"] = "SpecOps-7冲锋枪",
        ["bm_mp7_sc_desc"] = "一款轻型冲锋枪，同时是Project-90冲锋枪的竞争对手。并不像某些人期待的那样具备下挂榴弹。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#66%##的伤害。",
        -- Compact-5/MP5
        ["bm_w_mp5"] = "Compact-5冲锋枪",
        ["bm_w_cn_mp5_primary"] = "Compact-5冲锋枪",
        ["bm_mp5_sc_desc"] = "Gewehr-3的小妹妹。\n射击快速，精准同时操控简单，你还指望冲锋枪能比这更好吗？",
        -- Pachett/Sterling
        ["bm_wp_sterling_b_e11"] = "爆能E-11枪管",
        ["bm_wp_sterling_b_e11_desc_sc"] = "来自遥远银河的科技将这把枪转化为发射等离子光束以及使用充能弹夹。\n\n充能冷却: #{item_stage_2}#1.4##秒\n充能速率: #{skill_color}#6##发/秒 (过热时减半)\n过热惩罚: #{item_stage_2}#2##秒",
        -- Uzi
        ["bm_uzi_sc_desc"] = "慢下来开火的时候，Uzi是一款可靠，操控简单的冲锋枪，使得它依然能拿来碰一碰。",
        -- Heather
        ["bm_sr2_sc_desc"] = "使用一种专门的9×21mm子弹，Heather冲锋枪是俄罗斯对Project-90冲锋枪和SpecOps-7冲锋枪的回应。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#50%##的伤害。",
        -- Chicago Typewriter
        ["bm_thompson_sc_desc"] = "堂堂正正大弹鼓，即便是你也能撂倒敌人时一展雄风。",
        -- MP40
        ["bm_erma_sc_desc"] = "一把在二战期间广泛应用于步兵的相当可靠的冲锋枪，别把弹夹当握把咯。",

        -- CUSTOM SMGs
        ["bm_w_geasy9_desc_grom"] = "Full-auto submachine gun. Great mobility and handling. Moderate damage, range, and rate of fire.\n\n#{skill_color}#Deals 75% of its damage through body armor.##",
        ["bm_wp_wpn_fps_smg_geasy9_ammo_grom_desc"] = "可穿透护甲造成#{skill_color}#75%##的伤害，对非队长/首领敌人的爆头伤害额外增加#{skill_color}#25%##。",

        ["bm_w_r31_desc"] = "Full-auto submachine gun. Very slow rate of fire with high damage. Good handling and mobility",
        ["bm_wp_wpn_fps_smg_r31_b_highcal"] = "Short Barrel",
        ["bm_wp_wpn_fps_smg_r31_b_int"] = "Binary Mod",
        ["bm_wp_wpn_fps_smg_r31_b_int_desc"] = "Converts this weapon to fire in #{risk}#2-round bursts## at an #{skill_color}#increased fire rate.##",

        ["bm_w_m7caseless"] = "Misriah Armory M7 SMG",  --tra
        ["bm_w_m7caseless_supp"] = "Misriah Armory M7S SMG",
        ["bm_w_x_m7caseless"] = "Dual M7 SMGs",
        ["bm_w_x_m7caseless_supp"] = "Dual M7S SMGs",
        -- AR57
        ["bm_w_alpha57_prim"] = "FSS飓风冲锋枪",
        ["bm_w_alpha57_prim_desc"] = "FSS飓风以直接伤害和停止力的牺牲为代价换取了高强的弹容量、稳定性和有效射程，对付一众弱防护型目标出类拔萃，但对付厚重的大型目标则效果不佳。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#66%##的伤害。",
        -- LWRC
        ["bm_w_smg45"] = "FT Striker .45冲锋枪",
        ["bm_w_smg45_desc"] = "\"Jackal\" AMP-45冲锋枪的美式复制品。",
        -- Typhoon
        ["bm_w_crysis3_typhoon"] = "CRYNET Typhoon 冲锋枪",
        ["bm_w_crysis3_typhoon_desc"] = "\"#{heat_warm_color}#至简至纯，思言万千。##\"\n\n运用#{risk}#枪管叠载##技术，这个十管冲锋枪以伤害为代价换取了惊人的速度倾泻子弹。\n\n辅助射击以进入#{skill_color}#齐射模式##一次发射#{skill_color}#10##发子弹。",
        --Fang 45  --tra
        ["bm_w_fang45_desc"] = "#{skill_color}#Fire rate is increased by 33% for the first 5 shots of every reload.##",
        --KSP 45
        ["bm_w_ksp45_desc_sc"] = "3-round burst submachine gun. High damage with moderate range. Burst fire spread is less efficient at long range.",
        --LC10
        ["bm_w_lc10_desc_sc"] = "Full-auto submachine gun. Well rounded with excellent damage range and good accuracy. Moderate damage with an impressive muzzle velocity and a high fire rate.",
        --REDACTED
        ["bm_w_redacted_desc_sc"] = "#{stats_positive}#REDACTED##\n\n#{risk}#This weapon shoots in 2-round auto-bursts when fired from the hip and shoots in semi-auto when fired while aiming down the sights.##",


        -- AA12
        ["bm_aa12_sc_desc"] = "全自动弹鼓供弹霰弹枪。适合给人留下持久印象。",
        -- Saiga
        ["bm_saiga_sc_desc"] = "这把全自动霰弹枪正适合你懒得去瞄准的时候用。",
        -- Spas12
        ["bm_spas12_sc_desc"] = "更重且更复杂的另类半自动霰弹枪，具有一种几乎异类的射击模式。",
        -- Benelli
        ["bm_benelli_sc_desc"] = "顶级战术霰弹枪。适合用来清理人堆。",
        -- Argos III
        ["bm_ultima_sc_desc"] = "没有什么更能比铝和塑料更能表达现代的，这枪甚至有个给你手机充电的USB口。\n\n一次装填#{skill_color}#2##发子弹。",
        -- Loco
        ["bm_serbu_sc_desc"] = "缩小后的售后市场版Reinfeld-880；给那些想要隐蔽性和渴望搞残手腕的人。",
        -- Reinfeld 88
        ["bm_w_m1897"] = "Repeater 1897霰弹枪",
        ["bm_menu_sc_m1897_desc"] = "这件标志性的历史名枪见证了太平洋岛屿上从泥沟到茂密丛林的几乎一切战斗，也因其火力汹涌而久誉恶名。",--\n\n辅助射击允许快速连点以用#{skill_color}#更快的射速##进行速射，代价是#{important_1}#后坐力和子弹散射更大##并且#{important_1}#无法右键瞄准##。",
        -- Mosconi 12g
        ["bm_menu_sc_m590_desc"] = "老式经典升级款。是敢死队，士兵们，公民以及银行劫匪这类人好选择。",
        -- R870
        ["bm_menu_sc_r870_desc"] = "法律与自由的有力手。此刻自由就是以你为名的霰弹枪和弹丸。",
        -- KSG
        ["bm_menu_sc_ksg_desc"] = "未来全都是塑料做的！做工别有用心的无托霰弹枪，一款LWI特产。",
        -- Supernova
        ["bm_supernova_sc_desc"] = "一款被改造成能在泵动和半自动之间切换的霰弹枪。",
        -- Breaker 10g
        ["bm_menu_sc_boot"] = "Breaker 10g霰弹枪",
        ["bm_menu_sc_boot_desc"] = "一款古董霰弹枪用着强到夸张的10号铅弹以及更强大的坏蛋因子。想活命就跟我走。",
        -- Mosconi
        ["bm_menu_sc_huntsman_desc"] = "双重枪管，双倍快乐。即便弹夹尺寸受限，双板机的设计也能让你对同一屋的倒霉蛋施放毁灭铅弹打击。",
        -- Akimbo Judge
        ["bm_x_judge_sc_desc"] = "判官和陪审团，再有这两把便携的清场工具，你就是刽子手。",
        -- Joceline
        ["bm_b682_sc_desc"] = "通常是一种用在运动场合的竞技性上下排列式双管霰弹枪，除非你不是拿来射爆飞盘而是拿来射爆头盔。",
        -- Custom Shotguns
        -- Doomstick
        ["bm_w_quadbarrel"] = "Doomstick霰弹枪",
        ["bm_wp_wpn_fps_upg_quadbarrel_ammo_buckshot_close_desc"] = "适合近距离的弹种。\n单发弹丸数量提升至#{skill_color}#10##颗。",
        ["bm_wp_wpn_fps_upg_quadbarrel_ammo_buckshot_med_desc"] = "适合中距离的弹种。\n单发弹丸数量降低至#{important_1}#6##颗。",
        ["bm_wp_wpn_fps_upg_quadbarrel_ammo_slug_desc"] = "强力的钢弹头，长距离作战十分有效\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。",
        --REBECCA CYBERPUNK
        ["bm_w_rebecca_desc"] = "尽管有些不太可控，但它引发的血腥浩劫无可撼动。\n#{risk}#开火会将你向后推，并暂时打断瞄准。##",  -- V14: 已核对并更新
        -- MP153
        ["bm_w_mp153"] = "Argos I 霰弹枪",
        -- Widowmaker TX
        ["bm_wp_wpn_fps_shot_wmtx_mag_ext"] = "加大弹匣",
        ["bm_wp_wpn_fps_upg_wmtx_gastube_burst"] = "爆炸开火系统",
        ["bm_wp_wpn_fps_upg_wmtx_gastube_burst_desc"] = "为武器添加#{skill_color}#2连发速射##开火模式。",

        -- S552
        ["bm_s552_sc_desc"] = "相较其他紧凑型5.56mm步枪更优雅的变种，是国土安全局的多数选择。使用瑞士特制5.6mm子弹以进一步提升CQB能力。",
        -- M733/AMCAR
        ["bm_amcar_sc_desc"] = "世界上量产最多的.223步枪。良好的全用途步枪。",
        --["bm_wp_upg_i_patriot"] = "The Patriot",  --tra
        ["bm_wp_upg_i_patriot_desc"] = "An assault pistol developed for #{important_1}#[REDACTED]##.\n\nThe feeder mechanism inside the drum magazine forms an #{important_1}#[REDACTED]## shape.",
        ["bm_wp_upg_i_og_rof"] = "射速抑制器",
        ["bm_wp_upg_i_og_rof_desc"] = "如果你想的话，这能让武器的#{important_1}#射速降低##。也许能帮助你更好地控制后坐力和子弹量。",
        -- G36
        ["bm_g36_sc_desc"] = "“最佳塑料制步枪奖”的又一竞争选手。",
        ["bm_wp_upg_i_m8a1"] = "M8速射套件",
        ["bm_wp_upg_i_m8a1_desc"] = "锁定武器的射击模式为#{risk}#四连发速射模式##并获得更高的射速和额外的弹容量，#{important_1}#无法使用改变弹容量的弹匣。##",  -- V14: 已核对并更新
        -- VHS/Lion's Roar
        ["bm_vhs_sc_desc"] = "宣称在适合的人手上表现优异，因而难于操控。\n\n据说在战斗中寄宿着龙吼的力量。",
        ["LR_mag_Daring"] = "空间优化",
        ["LR_mag_Daring_desc"] = "#{risk}#“不...我的弹容量...不！！！！”\nO-V-E-R-K-I-L-L\n看起来熟悉吗？这样的场景，此时此刻正在全华盛顿各地上演，下一个可能就是你。除非你做出人生中最重要的选择，证明你拥有追求膜法的潜力和决心。\n加入背背乐园的行列把！##",
        ["bm_wp_upg_i_swordfish"] = "剑鱼速射套件",
        ["bm_wp_upg_i_swordfish_desc"] = "锁定武器的射击模式为#{risk}#五连发速射模式##并获得更高的射速和额外的弹容量，#{important_1}#无法使用改变弹容量的弹匣。##",  -- V14: 已核对并更新
        -- Olympic/Para
        ["bm_w_olympic"] = "Para-23步枪",
        ["bm_menu_sc_olympic_desc"] = "大到离谱以至于以全自动方式射出步枪弹的手枪。这把枪因其打子弹方式这点存在生存危机。",
        -- TAR-21/Para
        ["bm_menu_sc_komodo_desc"] = "极其紧凑的包装充满杀伤力。适用于CQB或者远距离冲突。",
        -- Famas
        ["bm_menu_sc_famas_desc"] = "这把武器牺牲了弹容量换来了射速和精准度的提升。是个射掉人脑袋上的苹果的趁手工具。",
        -- Custom 40 damage ARs
        -- ["bm_w_xeno"] = "MA14 Surge Rifle",  
        ["bm_xeno_sc_desc_pc"] = "从\"Armat\"变为了具备异常先进的科技的奇怪玩意。配备有下挂榴弹发射器。\n\n按下 $BTN_BIPOD 切换到榴弹发射器。",
        ["bm_xeno_sc_desc"] = "从\"Armat\"变为了具备异常先进的科技的奇怪玩意。配备有下挂榴弹发射器\n\n按住 $BTN_BIPOD 切换到榴弹发射器。",
        -- VSS
        ["bm_w_vss"] = "Viktoriya步枪",
        ["bm_vss_sc_desc"] = "Valkyria枪系的变体，拥有更好的射程和精准度。\n\n#{skill_color}#完全消音##并且#{skill_color}#穿透护甲##造成#{skill_color}#80%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",

        -- OICW--
        ["bm_w_osipr_desc_pc"] = "X-世代武器科技。配备有20mm空爆榴弹发射器。\n按下 $BTN_BIPOD 切换到榴弹发射器。",
        ["bm_w_osipr_desc"] = "X-世代武器科技。配备有20mm空爆榴弹发射器。\n按住 $BTN_BIPOD 切换到榴弹发射器。",
        -- M4/CAR-4
        ["bm_m4_sc_desc"] = "可靠，紧凑，致命。由AMCAR发展而来，拥有更可控的火力。在现代部队中流行的5.56mm步枪。",
        ["bm_wp_upg_fg_m4a1"] = "Em-Four套件",
        ["bm_wp_upg_fg_m4a1_desc"] = "这个专用配置调掉了市面上的折叠瞄具，换成了更传统的设置。覆盖护木外观。",
        ["bm_wp_upg_s_fixed"] = "CAR 固定枪托",
        -- AK5
        ["bm_ak5_sc_desc"] = "因各大银行劫案和有关它的子弹尺寸这点迷惑了那些不了解的人而出名的全用途步枪。",
        ["fnc_burst_desc"] = "添加#{skill_color}#三连发速射模式##。",
        -- Union 5.56
        ["bm_corgi_sc_desc"] = "尽管声名远扬，这把小无托也不适合远航。",
        -- UAR
        ["bm_w_aug"] = "UAR A2步枪",
        ["bm_aug_sc_desc"] = "经典无托式步枪。非常适合用来打坏蛋。",
        ["bm_wp_upg_b_hbar"] = "重型枪管",
        -- AK17
        ["bm_flint_sc_desc"] = "经典AK的现代理解版。因其强力的二连发速射模式一度被怀疑其ak身份。\n",--\n\n爆头倍率以及对熊面甲和泰坦盾的伤害都降低#{important_1}#15%##。",
        -- AK 5.45
        ["bm_w_ak74"] = "AK 5.45步枪",
        ["bm_ak74_sc_desc"] = "和它那些打7.62子弹的集美不同，这把枪在致命性上毫不逊色。\n",--\n\n爆头倍率以及对熊面甲和泰坦盾的伤害都降低#{important_1}#15%##。",
        -- CR 805
        ["bm_menu_sc_hajk_desc"] = "经典眼镜蛇枪管的枪中更年轻，现代化的小侄子。这一款有着更多开火模式，甚至有更多弹种选择...可没说你能得到这些。",
        -- CUSTOM 48 DAMAGE ARs
        -- AN-94/92
        ["bm_w_tilt"] = "KVK-99步枪",
        ["bm_tilt_sc_desc"] = "扣动板机打出的前两发子弹是#{skill_color}#三倍射速##。\n",--\n\n爆头倍率以及对熊面甲和泰坦盾的伤害都降低#{important_1}#15%##。",
        -- HK G36
        ["bm_w_hkg36"] = "SG36K步枪",

        ["bm_qbz191_sc_desc"] = "是新一代5.8x42mm口径的中国突击步枪。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",

        -- AMR-16
        ["bm_m16_sc_desc"] = "作为AMCAR前身的经典步枪。通过更强的火力弥补其隐蔽和距离上的不足。",
        -- Remove Front Sight
        ["m16_remove_frontsight"] = "移除前照门",
        ["m16_remove_frontsight_desc"] = "移除前照门，以防止瞄准时的视野遭到阻碍。",
        -- AK 7.62
        ["bm_w_akm"] = "AK 7.62步枪",
        ["bm_akm_sc_desc"] = "当防弹衣在特区开始逐渐流行时，这把枪将是个随身携带的好东西。\n\n是世界各地叛军和疯狂政府的首选。",
        ["bm_w_akm_gold"] = "黄金AK 7.62步枪",
        ["bm_akm_gold_sc_desc"] = "什么是劫匪，墨西哥毒枭和自大的独裁者的共同点呢？当然是对镀金ak的迷恋。\n#{risk}#真金制作，价格不菲，收藏佳品。##\n",--\n\n爆头倍率以及对熊面甲和泰坦盾的伤害都降低#{important_1}#33%##。 ",
        -- Queen's Wrath
        ["bm_l85a2_sc_desc"] = "即便这枪晚节不保，这把枪依然以其精准度在所有自动步枪中脱颖而出。\n\n依旧是人体工程学噩梦。",
        -- KETCHUPKNOB--
        -- ASPIRING POKEMON TRAINER, ASH KETCHNOV--
        ["bm_w_groza"] = "OB-14st Byk-1 步枪", -- Hopefully less silly than its Ketchup name
        -- "OB-14st" being an awful combo of "Oblast" (a word for region/zone/area, as well as literally having BLAST in the name) and the "14" in "OTs-14"
        -- Although, a Russian word for "region/zone/area" followed up with a Polish word...
        -- Eh, whatever
        ["bm_groza_sc_desc_pc"] = "AK家族的无托小妹，专为那些想搞大动静的人配备。\n\n按下#{skill_color}#$BTN_BIPOD##切换到下挂榴弹发射器。",
        ["bm_groza_sc_desc"] = "AK家族的无托小妹，专为那些想搞大动静的人配备。\n\n按住#{skill_color}#$BTN_BIPOD##切换到下挂榴弹发射器。",
        --LVAR
        ["bm_w_m4_usasoc"] = "LVAR步枪",
        -- CHIKUBI
        ["bm_w_tkb"] = "Rodion 3B步枪",
        ["bm_wp_tkb_m_bakelite"] = "西伯利亚款15x3弹匣",
        -- Krinkov
        ["bm_akmsu_sc_desc"] = "专门撂倒大个的小不点。无论什么方案都固执己见使这把枪不可被低估。",
        -- Akimbo Krinkov
        ["bm_w_x_akmsu"] = "双持Krinkov步枪",
        ["bm_x_akmsu_sc_desc"] = "专门撂倒大个的小不点。无论什么方案都固执己见使这把枪不可被低估。",
        -- CUSTOM 60 DAMAGE ARs
            --OSIPR
            ["bm_w_ar2"] = "装甲核心标准脉冲来复枪",
            ["bm_w_ar2_desc"] = "联合帝国科技的造物。\n在七小时的那场战役以后，它同时为不屈的自由意志与象征着极大压迫的装甲核心发声。\n它将会让这史无前例的战场上产生串联共振反应。",
        -- SCAR-L
        --["bm_w_scarl"] = "Eagle步枪",
        -- Valmet Rk.62
        --["bm_w_rk62"] = "Velmer步枪",
        -- NV4
        ["bm_nova4_sc_desc"] = "一款全自动步枪。中等射速增加了稳定来提供一流的精准。适合中长距离打击。",
        ["bm_wp_wpn_fps_ass_nova4_flatline_desc"] = "获得以下加成：\n#{heat_warm_color}#精确##：\n#{skill_color}#无伤害衰减##但#{important_1}#降低射速##。\n#{item_stage_2}#专注##：\n#{skill_color}#提高##精准度。",
        ["bm_wp_wpn_fps_ass_nova4_chaos_desc"] = "获得以下加成：\n#{heat_warm_color}#迅捷##：\n#{skill_color}#提高腰射射速##但#{important_1}#降低瞄准射速##。\n#{item_stage_2}#稳固##：\n#{skill_color}#提高##腰射精准度。",

        -- VMP Honey Badger
        -- ["bm_w_bdgr_desc"] = "",
        -- MW22 Honey Badger
        ["bm_w_mcbravo"] = "Chimera", -- tra
        ["bm_w_mcbravo_desc"] = "With an #{skill_color}#integrated suppressor## and slow, high-energy subsonic #{risk}#.300 BLK## rounds, the Chimera is adept at close-quarters combat.",
        --BOCW CARV2
        ["bm_w_t9fastburst"] = "CARV.2",
        ["bm_wp_upg_i_g11"] = "K1 Internals",
        ["bm_wp_upg_i_g11_desc"] = "Increases the burst fire rate to #{skill_color}#2100 RPM## and #{skill_color}#unlocks the fire selector.##",
        --MW2023 STG-44 (FUCK YOU, SLEDGEHAMMER)
        ["bm_w_stango44"] = "\"STG-44\"",
        ["bm_wp_wpn_fps_ass_stango44_magazine_40"] = "30 Round Magazine",
        --HD2 AR-23
        ["bm_w_ar23_carbine"] = "AR-23A Liberator Carbine",
        ["bm_wp_ck_penetrator_desc"] = "A compact version of the Liberator designed for increased viability in close quarters. Has an #{skill_color}#increased fire rate## at the cost of #{important_1}#higher spread.##",
        ["bm_w_ar23_penetrator"] = "AR-23P Liberator Penetrator",
        ["bm_wp_ck_penetrator_desc"] = "A variant of the AR-23 designed to #{skill_color}#penetrate armor.##",
        ["bm_w_ar23_concussive"] = "AR-23C Liberator Concussive",
        ["bm_wp_ck_concussive_desc"] = "A variant of the AR-23 featuring #{skill_color}#concussive rounds## and a modified red-dot sight.\n#{skill_color}#Concussive rounds stagger enemies up to 20 meters away.##\n#{risk}#Stagger range cannot be modified and burst-fire is removed.##",
        --Bo6 XM4
        ["bm_wp_wpn_fps_ass_coslo723_mode_burst_desc"] = "#{risk}#Exchange full-auto for a 3-round auto-burst.##\n\nBursts will #{skill_color}#auto-cycle## so long as the trigger is held.",

        -- AR-18
        ["bm_w_ar18"] = "CAR-18",

        -- Bootleg/HK416c
        ["bm_w_tecci"] = "Bootleg轻机枪",
        ["bm_w_tecci_desc_sc"] = "一款活塞操作被指出像步枪的轻机枪，能相对精准地倾泻子弹。",
        -- KSP/M249
        ["bm_w_m249"] = "KSP-90轻机枪",
        ["bm_m249_sc_desc"] = "换弹十分蛋疼，但只要在换弹前把人杀干净就好了。",
        -- ChainSAW
        ["bm_w_kacchainsaw"] = "Campbell 74轻机枪",
        ["bm_kacchainsaw_sc_desc"] = "驭魂于枪，漫游疯狂。\n\n#{skill_color}#这把武器的腰射比一般武器表现更好：\n精准+##", -- tra chack 腰射散布更小
        ["bm_wp_upg_i_kacchainsaw_adverse"] = "有害气体系统组件",
        -- RPK
        ["bm_rpk_sc_desc"] = "这把枪是你想要枪管既达标又更显苏系的好选择。",

        -- Brenner 21/HK21
        ["bm_w_hk21"] = "Brenner-21重机枪",
        ["bm_hk21_sc_desc"] = "Gewehr-3家族的大妹。更高的射速带来了更大的压制力。",
        -- M60
        ["bm_w_m60"] = "M60重机枪",
        ["bm_m60_sc_desc"] = "因为对子弹十分饥渴并且极其笨重，所以有个绰号'小猪'。期待任何顺向子弹的人都会变成一口封闭的棺材。\n\n#{skill_color}#这把武器的腰射比一般武器表现更好：\n精准+##",
        -- Ksp 58
        ["bm_w_par"] = "KSP-58B重机枪",
        ["bm_par_sc_desc"] = "相对KSP-90更重，通常架设在载具上的机枪弟妹。用机动性换来了更大的口径。",

        ["bm_hk51b_sc_desc"] = "将Brenner-21缩小到Compact-5尺寸的改装机枪，射速甚至比原型更高。",  -- V14: 已核对并更新
        ["bm_wp_hk51b_magazine_belt_60"] = "60 Round Belt",
        ["bm_wp_hk51b_magazine_belt_80"] = "80 Round Belt",

        -- Buzzsaw/Mg42
        ["bm_w_mg42"] = "Buzzsaw-42重机枪",
        ["bm_wolf_brigade_sc_desc"] = "#{heat_warm_color}#我们不是人模狗样，\n我们是人中之狼。##\n\n#{skill_color}#这把武器的腰射比一般武器表现更好：\n精准+\n稳定+##",
        ["bm_wp_mg42_b_vg38"] = "爆能科技 DLT-19抑制器", -- Suppressed Barrel into Barrel  --checkout
        ["bm_wp_mg42_b_vg38_desc_sc"] = "来自遥远银河的科技将这把枪转化为发射等离子光束以及使用充能弹夹。\n\n充能冷却: #{item_stage_2}#3##秒\n充能速率: #{skill_color}#9##发/秒 (过热时减半)\n过热惩罚: #{item_stage_2}#4##秒",
        -- ["bm_wp_mg42_b_mg34_desc_sc"] = "将你的理论射速降至每分钟#{skill_color}#800##发",
        -- Versteckt-51/HK51B
        ["bm_w_hk51b"] = "Versteckt-51B重机枪",
        ["bm_hk51b_sc_desc"] = "将Brenner-21缩小到Compact-5尺寸的改装机枪，射速甚至比原型更高。",

        -- M134
        ["bm_m134_sc_desc"] = "\"#{heat_warm_color}#你走的每一步都在踏过敌人的尸体...##\"\n\n开火前有预转前摇；瞄准时保持旋转。",
        -- Microgun
        ["bm_shuno_sc_desc"] = "\"#{heat_warm_color}#这是你的道路。当你到来，你将以孤独为伴。##\"\n\n开火前有预转前摇；瞄准时保持旋转。",
        -- Sasha
        --["bm_sasha_object_damage_daring"] = "对泰坦盾和熊面甲造成的伤害降低#{important_1}#100%##。",

        -- Custom MGs
        --Stoner 63 (LMG)
        --Madsen MG
        ["bm_wp_wpn_fps_lmg_madsen_mg_xmag"] = "40发弹匣",  -- V14: 已核对并更新
        --Stoner 63 (LMG)
        ["bm_wp_wpn_fps_lmg_stoner63a_quickdraw_01"] = "Speed Tape",
        ["bm_wp_wpn_fps_lmg_stoner63a_mixhandle_01"] = "Dropshot Wrap",
        ["bm_wp_wpn_fps_lmg_stoner63a_handle_01"] = "Field Tape",
        ["bm_wp_wpn_fps_lmg_stoner63a_handle_02"] = "SASR Jungle Grip",
        ["bm_wp_wpn_fps_lmg_stoner63a_quickdraw_02"] = "Serpent Wrap",
        ["bm_wp_wpn_fps_lmg_stoner63a_mixhandle_02"] = "Airborne Elastic Wrap",
        ["bm_wp_wpn_fps_lmg_stoner63a_magazine_ext_01"] = "100 Rnd",
        ["bm_wp_wpn_fps_lmg_stoner63a_magazine_ext_02"] = "STANAG 125 Rnd",
        ["bm_wp_wpn_fps_lmg_stoner63a_magazine_fast_01"] = "Fast Mag",
        ["bm_wp_wpn_fps_lmg_stoner63a_magazine_fast_02"] = "Vandal Speed Loader",
        -- TF2 Minigun
        ["bm_wp_wpn_fps_lmg_sasha_body_desc"] = "这是一把巨大的加特林式转轮机枪，由一个巨大的枪管，一个下悬式白色弹药箱，以及两个把手组成。",
        ["bm_wp_wpn_fps_lmg_iron_curtain_body_desc"] = "机枪手不惜代价将这件具有历史意义的献礼亲自制造出来以向祖国致敬。用苏联的钢铁铸成，再镶嵌以从亚历山大二世最喜爱的椅子上来的桃花心木剩料，铁幕转轮机枪的每一次杀戮不仅是为了“团队的骄傲”，也是为了共和。",
        ["bm_wp_wpn_fps_lmg_tomislav_body_desc"] = "转轮预热所需时间减少#{skill_color}#20%##。",
        ["bm_wp_wpn_fps_lmg_natascha_body_desc"] = "能够#{skill_color}#有效击倒14米内的多数敌人##。\n转轮预热所需时间增加#{important_1}#15%##。",
        ["bm_wp_wpn_fps_lmg_gatling_gun_body_desc"] = "转轮预热所需时间增加#{important_1}#30%##。",
        ["bm_wp_wpn_fps_lmg_canton_body_desc"] = "有#{skill_color}#80%##的几率#{heat_warm_color}#点燃敌人##，在#{skill_color}#4##秒内造成#{skill_color}#60##点伤害。\n#{risk}#点燃几率随距离增加而减小且只能点燃衰减末距内的敌人；\n造成的伤害均被计为燃烧伤害。##",

        --MW2019 PKM
        ["bm_wp_wpn_fps_lmg_pkilo_xmag"] = "Brown Ammo Box",
        ["bm_wp_wpn_fps_lmg_pkilo_xmag_large"] = "Black Ammo Box",

        -- Galant--
        ["bm_galant_sc_desc"] = "经典二战作战步枪。可靠，精准，换弹迅速。\n\n空仓换弹速度更快并且可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",
        -- M308
        ["bm_m14_sc_desc"] = "快速且精准，只要确保控制住后坐力，尤其是全自动开火的时候。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",
        -- FAL
        ["bm_w_fal"] = "Falcon 58步枪",
        ["bm_fal_sc_desc"] = "自由世界的正当武装。当你不得不干掉一些重甲混蛋的时候，你会求助于这把枪的。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_fal_ap25_sc_desc"] = "自由世界的正当武装。当你不得不干掉一些重甲混蛋的时候，你会求助于这把枪的。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害。",   
        -- SCAR
        ["bm_scar_sc_desc"] = "未来的战斗步枪。依托着在手感和弹道伤害上有着良好的平衡，在美国海军陆战队和特种力量中应用广泛。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_scar_ap25_sc_desc"] = "未来的战斗步枪。依托着在手感和弹道伤害上有着良好的平衡，在美国海军陆战队和特种力量中应用广泛。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_scarl_sc_desc"] = "未来的战斗步枪......吗？虽然它在民用市场很受欢迎，但军队认为他们不需要另一把5.56步枪。",
        ["bm_scarhamr_sc_desc"] = "未来的全自动战斗步枪......吗？",
        -- G3
        ["bm_w_g3"] = "Gewehr-3步枪",
        ["bm_g3_sc_desc"] = "作为Compact-5和Brenner-21的大姐头，这把枪的精准度可与狙击枪一较高下。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",
        ["bm_g3_ap25_sc_desc"] = "作为Compact-5和Brenner-21的大姐头，这把枪的精准度可与狙击枪一较高下。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人##。",
        ["bm_g3_sg1_sc_desc"] = "作为Compact-5和Brenner-21的大姐头，这把枪的精准度可与狙击枪一较高下。\n\n可#{skill_color}#穿透护甲、敌人、薄墙壁以及衰减始距内的盾牌##。",
        -- Little Friend
        ["bm_w_contraband"] = "Bigger Friend 7.62步枪",
        ["bm_m203_weapon_sc_desc_pc"] = "疤面煞星私人款\"小伙伴\"AMR-16的大姐头。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。\n按下 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
        ["bm_m203_weapon_sc_desc"] = "疤面煞星私人款\"小伙伴\"AMR-16的大姐头。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。\n按住 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
        -- VMP
        ["bm_m203_vmp_sc_desc_pc"] = "疤面煞星私人款“小伙伴”AMR-16步枪的仿制品。\n\n按下 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
        ["bm_m203_vmp_sc_desc"] = "疤面煞星私人款“小伙伴”AMR-16步枪的仿制品。\n\n按住 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
        ["bm_mesa_vmp_sc_desc_pc"] = "OMNIA被盗货品中的一件好玩儿的东西。\n\n按下 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
        ["bm_mesa_vmp_sc_desc"] = "OMNIA被盗货品中的一件好玩儿的东西。\n\n按住 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
        -- ASS VAL
        -- ["bm_w_asval"] = "Valkyria",
        ["bm_asval_sc_desc"] = "选择小型步枪弹也许会让你在枪手中沦为泛泛之众，但如果说你选这把枪...\n\n#{skill_color}#完全消音##并且#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",
        ["bm_asval_spp_sc_desc"] = "Tiny rifle bullets might do for your run of the mill gunfighter, but others might go for this gun.\n\nComes #{skill_color}#integrally suppressed## and 能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        ["bm_wp_upg_i_asval_spp"] = "ValkyriaSPP特制套件",  -- V14: 已核对并更新
        ["bm_wp_upg_i_asval_spp_desc"] = "升级内部组件并使用专用穿甲弹，#{skill_color}#可穿透护甲、多名敌人、最大伤害射程内的盾牌和薄墙。##",
        --Galil
        ["bm_w_galil"] = "Defender 7.62步枪",
        ["bm_galil_sc_desc"] = "一款在芬兰设计的基础上模仿来的步枪，并且本身也是经典款AK的衍生品。模仿是最真诚的恭维。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_galil_ap25_sc_desc"] = "一款在芬兰设计的基础上模仿来的步枪，并且本身也是经典款AK的衍生品。模仿是最真诚的恭维。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害。",
        ["bm_galil_556_sc_desc"] = "一款在芬兰设计的基础上模仿来的步枪，并且本身也是经典款AK的衍生品。模仿是最真诚的恭维。",
        -- KS12
        ["bm_shak12_sc_desc"] = "一款故意凸显其强大无比的12.7x55mm弹筒的无托式设计战斗步枪。极其紧凑的包装蕴含极其凶残的屠杀。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",
        ["bm_shak12_sc_oden_desc"] = "一款故意凸显其强大无比的12.7x55mm弹筒的无托式设计战斗步枪。极其紧凑的包装蕴含极其凶残的屠杀。\n\n可#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        -- ShAK-12
        ["bm_wp_shak12_body_vks"] = "\"VISha\"枪托",
        ["bm_wp_shak12_body_vks_ap_desc"] = "装载大威力弹#{skill_color}#允许达到全面护甲穿透和穿盾能力##。 枪托和枪闩用了更敦实的材料加固使 #{important_1}#射速降低##。",
        -- HCAR
        ["bm_w_hcar"] = "Akron HC重机枪",
        ["bm_hcar_sc_desc"] = "一把经典二战机枪的现代版本。",--\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",

        -- Custom DMRs
        --SKS  --tra
        ["bm_wp_wpn_fps_ass_sks_mags_reload"] = "Equalize the speed of non-empty and empty reloads; #{skill_color}#non-empty reloads are much faster and allow for one in the chamber## while #{important_1}#empty reloads are slower.##",
        --BOCW EM2
        ["bm_w_t9british"] = "EM2步枪",  --tra
        ["bm_wp_wpn_fps_ass_t9british_xmag_01"] = "30 Rnd",
        ["bm_wp_wpn_fps_ass_t9british_xmag_01_desc"] = "",
        ["bm_wp_wpn_fps_ass_t9british_magazine_mix_01"] = "25 Rnd Speed Mag",
        ["bm_wp_wpn_fps_ass_t9british_magazine_mix_01_desc"] = "",
        ["bm_wp_wpn_fps_ass_t9british_xmag_02"] = "STANAG 40 Rnd Mag",
        ["bm_wp_wpn_fps_ass_t9british_magazine_mix_02"] = "Salvo 30 Rnd Fast Mag",
        -- MCX Spear
        ["bm_w_mcx_spear"] = "Signature M7步枪",
        ["bm_mcx_spear_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#33%##的伤害。",
        ["bm_ngsierra_sc_desc"] = "采用独特的后坐力缓冲系统，控制6.8×51毫米TCVM塑料弹壳弹药。\n\n#{skill_color}#可穿透护甲造成75%的伤害，并可穿透敌人。##",  -- V14: 已核对并更新
        ["bm_w_g3hk79"] = "Gewehr-A3 GL79步枪",
        ["bm_g3hk79_sc_desc_pc"] = "Gewehr-3步枪的改版，可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。\n\n装有#{skill_color}#下挂榴弹发射器##，按#{skill_color}#$BTN_BIPOD##切换到下挂榴弹发射器。",
        -- ["bm_g3hk79_sc_desc"] = "Gewehr-3步枪的改版，装有#{skill_color}#下挂榴弹发射器##。\n\n按#{skill_color}#$BTN_BIPOD##切换到下挂榴弹发射器。",
        -- BO3 XR2
        ["bm_w_xr2"] = "XR-2步枪",
        ["bm_xr2_sc_desc"] = "这把XR-2是个被设计来应对极其多变的战斗环境的多功能步枪。有着能#{skill_color}#提升射速##的独特#{skill_color}#三连发速射模式##。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_wp_xr2_handle_01_sc"] = "全自动枪闩",
        ["bm_xr2_handle_01_sc_desc"] = "以#{important_1}#失去射速提高##为代价，将三连发速射模式改为#{skill_color}#连发模式##。",
        ["bm_wp_xr2_handle_02_sc"] = "快速开火枪闩",
        ["bm_xr2_handle_02_sc_desc"] = "以#{important_1}#提高后坐力##为代价将三连发速射模式的射速提升到#{skill_color}#950RPM##。\n\n三连发射击间隔时间和半自动射击射速不受影响。",
        -- SIERRA .458
        ["bm_w_sierra458"] = "Sierra .458步枪",
        ["bm_w_sierra458_sc_desc"] = "钱恩斯作为团队中的武器大师，研发了一种高伤害高射速的Tecci战术步枪替代品，以应对紧急情况。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",
        ["bm_w_sierra458_beo_desc"] = "钱恩斯作为团队中的武器大师，研发了一种高伤害高射速的Tecci战术步枪替代品，以应对紧急情况。\n\n能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        ["bm_wp_wpn_fps_snp_sierra458_m_bush_desc"] = "将.458 SOCOM子弹换成#{stats_positive}#沾染毒药##的.450 Bushmaster子弹，命中时#{skill_color}#眩晕敌人##并在#{skill_color}#4##秒内造成#{stats_positive}#120##点伤害。\n\n但#{important_1}#不再能穿透敌人##",
        ["bm_w_sierra458_ivy_desc"] = "钱恩斯作为团队中的武器大师，研发了一种高伤害高射速的Tecci战术步枪替代品，以应对紧急情况。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#80%##的伤害并可#{skill_color}#穿透薄墙壁##。\n命中后使敌人#{stats_positive}#中毒##。", -- tra fix
        ["bm_w_bulldog_desc"] = "Some kind of happiness is measured out in taking down enemies with the Bulldog.\n\n#{risk}#This weapon shoots in full-auto when fired from the hip and shoots in bursts when fired while aiming down the sights.##",
        --RMC2  --tra
        ["bm_w_rmary2"] = "Goblin Mk2",
        ["bm_wp_chf_50_desc"] = "#{skill_color}#Headshots ignore damage falloff.##",
        ["bm_w_rmary2_desc"] = "Proof of concept prototype designed by a Royal Military College Duntroon cadet.\n\n#{skill_color}#Deals 75% of its damage through body armor and can pierce multiple enemies.##",

        -- MSR
        ["bm_msr_sc_desc"] = "美国军方钦定的狙击枪。良好的精准度，操控性，甚至隐蔽性使得它成为令人满意的多用途狙击步枪。\n\n能够#{skill_colo穿透敌人，护甲，盾牌以及薄墙壁r}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        -- R700
        ["bm_r700_sc_desc"] = "响尾蛇的老前任。良好的精准度，操控性，甚至有着比他后辈更远的射程。缺点呢？稀烂的五发弹夹。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        -- QBU88
        ["bm_qbu88_sc_desc"] = "从东欧集团得到灵感而做出的无托狙击枪，和大多数一样，适合用来强加你的意志给别人。\n\n能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        -- Winchester 1874
        ["bm_winchester1874_sc_desc"] = "打下了美国西部的枪。热兵器中的圣遗物，但并不意味着其致死性不足，只因它强力的.44-40供弹。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。\n辅助射击允许以#{important_1}#更高的后坐力##和#{important_1}#更短的有效射程##为代价进行#{skill_color}#射速更高##的速射。",
        -- TTI(TTY)
        ["bm_w_tti"] = "Tecci .308狙击步枪",
        ["bm_tti_sc_desc"] = "威克的私人武器之一。据说网上有个地方有他练习这把枪莫桑比克射击法的片段。\n\n能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        -- Icky Vicky
        ["bm_w_victor"] = "SA北极星狙击步枪",
        -- ["bm_victor_sc_desc"] = "\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        -- Scunt
        ["bm_wp_scout_m_extended"] = "神射手快换弹夹",
        -- AWP
        ["bm_w_awp"] = "Amaroq 900狙击步枪",
        ["bm_awp_sc_desc"] = "一支以其卓越的射程和精度而闻名于世的狙击步枪。谁能想到最初的模型是由三个躲在棚子里的人创造的呢？\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        ["bm_awp_cs_dragon"] = "AWP | 巨龙传说",  --name?
        ["bm_awp_cs"] = "AWP狙击步枪",  --name?
        ["bm_wp_upg_bazooka"] = "巨龙传说原皮套件",
        ["bm_wp_upg_bazooka_desc"] = "高风险，高回报！这款驰名天下的狙击步枪以其标志性的枪鸣和一击必杀的能力而闻名。\n\n使用后能够#{skill_color}#穿透泰坦盾牌##。\n\n#{risk}#开火会暂时打断瞄准。##\n\n#{skill_color}#对非队长/首领敌人的爆头伤害额外增加50%。##",  -- V14: 已核对并更新
        ["bm_bazooka_sc_desc"] = "高风险，高回报！这款驰名天下的狙击步枪以其标志性的枪鸣和一击必杀的能力而闻名。\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。", -- "#{risk}#射击后会暂时强制退出瞄准。##" -- CN补丁已去除该效果
        -- WA2000
        ["bm_w_wa2000"] = "Lebensauger .300狙击步枪",
        ["bm_wa2000_sc_desc"] = "这个最负盛名的枪世上只做了几百把；一把专适合顶尖杀手的狙击步枪。\n\n能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        -- Rangerhitter
        ["bm_w_sbl"] = "Rangehitter MK2狙击步枪", -- It's not a Beretta gun so "Rangehitter" is the stand-in/fake name for the IRL manufacturer "Marlin"
        ["bm_sbl_sc_desc"] = "二十世纪的杠杆设计使其相对十九世纪能供应更大号的枪弹。期待你这边的.45-70子弹带来额外的乐趣和额外的死仔吧。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。\n辅助射击允许以#{important_1}#更高的后坐力##和#{important_1}#更短的有效射程##为代价进行#{skill_color}#射速更高##的速射。",
        -- Contender G2
        ["bm_w_contender"] = "Aran G2狙击步枪",
        ["bm_contender_sc_desc"] = "",
        -- Model 70
        ["bm_model70_sc_desc"] = "神枪手的神枪。早期由Repeater-1874的同一批设计师手下做出的栓动式设计。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        -- SVD
        ["bm_siltstone_sc_desc"] = "AK家族的高威力半自动狙击步枪。像许多东方武器一样声名显赫。\n\n能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",

        -- Mosin--
        ["bm_mosin_sc_desc"] = "当你食不果腹而仍需一把枪时，这把廉价又经典的栓动式步枪便应召而来。\n\n这把枪一次装填#{skill_color}#5##颗子弹，并且能够#{skill_color}#穿透敌人、护甲、盾牌以及薄墙壁##。",
        ["bm_wp_upg_a_tranq_mosin"] = "镇静弹",
        ["bm_wp_upg_a_tranq_mosin_desc"] = "#{ghost_color}#忘却##，#{item_stage_2}#结束##。\n\n发射#{important_1}#伤害更低##的#{stats_positive}#镇静弹##，命中敌人时能在#{skill_color}#3##秒内每秒造成#{skill_color}#70##点伤害（共#{skill_color}#210##点）并且能够#{stats_positive}#眩晕敌人##。\n\n但装配后#{important_1}#无法再穿透敌人##。",
        ["bm_mosin_tranq_desc"] = "当你食不果腹而仍需一把枪时，这把廉价又经典的栓动式步枪便应召而来。\n\n这把枪使用#{skill_color}#镇静弹##在短时间内造成#{skill_color}#持续伤害##且一次装填#{skill_color}#5##颗子弹，能够#{skill_color}#穿透护甲、盾牌以及薄墙壁##。",
        ["bm_wp_mosin_ns"] = "近战武器为枪托时，#{skill_color}#提高近战攻击的伤害和距离##。\n#{risk}#刺刀的攻击距离会受到枪管长短的影响##。",
        -- Desert Fox
        ["bm_desertfox_sc_desc"] = "威克突击俄罗斯黑帮安全屋时用的紧凑型无托狙击步枪。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        -- R93
        ["bm_r93_sc_desc"] = "大口径德国狙击步枪，为停阻大家伙而准备。是全球警察和反恐准军事力量的首选狙击枪。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        --Flintlock--
        ["bm_bessy_sc_desc"] = "一支拥有良好组织性的民兵对于自由国家的安全保障是必不可少的。因此，人民拥有和携带武器的权利不可侵犯。\n\n对特殊敌人造成的伤害额外增加#{skill_color}#250%##。\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。",
        -- Thanatos--
        ["bm_w_m95"] = "Thanatos .50 cal 反器材狙击步枪",
        ["bm_m95_sc_desc"] = "被用于对小型载具作战的反器材步枪。把它用到生物目标的人几乎都是战犯。\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。\n#{risk}#提示：完全瞄准时爆头以直接击杀泰坦盾；腰射则会破盾##",
        -- Custom Snipers
        ["bm_w_pd3_lynx"] = "HET-5红狐 反器材狙击步枪",
        ["bm_w_pd3_lynx_desc"] = "这是一把来自匈牙利的反器材狙击步枪，采用了往复式枪管以减轻.50 BMG带来的后座力。\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。\n#{risk}#提示：完全瞄准时爆头以直接击杀泰坦盾；腰射则会破盾##",
        ["menu_l_global_value_pd3_lynx_mod"] = "这是一件PAYDAY3的物品！",
        ["bm_w_m107cq"] = "Mors .50 cal反器材狙击步枪",
        ["bm_m107cq_sc_desc"] = "如果Thanatos跟不上进度，那么Mors能如你所愿让他们死无全尸。\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。\n#{risk}#提示：完全瞄准时爆头以直接击杀泰坦盾；腰射则会破盾##",
        ["bm_w_m200"] = "TF-141反器材狙击步枪",
        ["bm_m200_sc_desc"] = "为那些想要愉悦的做到楼梯间360度不开镜单杀的人设计。\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。\n#{risk}#提示：完全瞄准时爆头以直接击杀泰坦盾；腰射则会破盾##",
        -- S7
        ["bm_w_srs99_s7_desc"] = "我在你的未来预见了爆头，斯巴达！\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。",
        ["bm_w_srs99_s7_flexfire_desc"] = "我在你的未来预见了爆头，斯巴达！\n\n能够#{skill_color}#穿透护甲，敌人，盾牌和薄墙壁##。",
        ["flexfire_desc"] = "#{important_1}#瞄准放大倍率缩小到固定的3倍。\n#{important_1}#无法再穿透泰坦盾牌##。",
        ["oracle_scope"] = "神谕-科技连结瞄准镜",
        ["oracle_scope_desc"] = "用于更改默认#{skill_color}#全知全智##瞄镜的准星。\n#{risk}#5-10倍放大倍率##",
        -- Marlin 1894
        ["bm_w_m1894"] = "Mare's Leg 狙击步枪",
        -- SPX Centerfire
        ["bm_w_moss464spx"] = "Mosconi SPX 狙击步枪",
        -- Winchester 1894
        ["bm_w_winchester1894"] = "Repeater 1894 狙击步枪",
        -- SVD
        ["bm_w_svd"] = "SV7狙击步枪",
        ["bm_wp_wpn_fps_snp_svd_pso"] = "SV7瞄准镜",
        -- L115
        ["bm_w_l115"] = "AIM 90M狙击步枪",
        -- Highly Modified CAR-4
        ["bm_hmcar_sc_desc"] = "在被执法人员逐步淘汰掉之前，你成功地偷到了装满这些套件的箱子。\n\n发射能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##的#{stat_maxed}#泰坦狙击弹##；辅助射击能够改为#{skill_color}#双倍弹药消耗和威力##的同时提供#{skill_color}#穿透泰坦盾##能力的#{event_color}#全火力狙击弹##。\n\n提示：武器开火使用#{skill_color}#连发##和#{skill_color}#齐射##模式，但可以吃#{ghost_color}#擦伤##\n",--\n\n#{important_1}#该武器无法触发脑洞大开（擦伤）技能##",
        ["bm_wp_hmcar_hd_kit"] = "32位-8K超高清套件",
        ["bm_wp_hmcar_hd_kit_desc"] = "Application has crashed: C++ exception\nCould not load texture because IDirect3D9::CreateTexture call failed.\nDirect3D could not allocate sufficient memory to complete the call.\n\n\n\n\n\n\n ",

        -- Light Crossbow      
        ["bm_w_frankish_avelyn"] = "Avelyn", --tra 
        ["bm_wp_avelyn"] = "“万箭齐发”套件",
        ["bm_wp_avelyn_desc"] = "一种真正的#{skill_color}#齐射##套件。\n让你可以一次射出#{skill_color}#3##发箭矢。",
        ["bm_wp_avelyn_override_desc"] = "一种极其稀有的#{skill_color}#速射##弓弩。\n通过精巧的射击让你能连续射出#{skill_color}#3##发箭矢。\n\n可以#{skill_color}#穿透护甲##",

        -- GL40     
        ["bm_w_gre_m79_sc_desc"] = "咚了个砰！\n\n按下 #{skill_color}#$BTN_GADGET## 切换到折叠瞄具。\n\n该瞄具视野限制在#{skill_color}#30m##内。\n",
        -- 3GL
        ["bm_ms3gl_sc_desc"] = "发射通过黑科技自制的集束40mm榴弹，可以造成快速后续冲击伤害。\n\n辅助射击允许一次性#{skill_color}#射出三发榴弹##。",
        -- ["bm_ms3gl_sc_desc"] = "Fires custom 40mm rounds superposed in a single chamber. Uses electric primers to fire, allowing for rapid follow-ups in a compact package.\n\nAlt-fire #{skill_color}#fires a burst of 3 grenades.##",
        -- PIGLET/M32
        ["bm_m32_sc_desc"] = "变身成为一个\"#{risk}#战斗机器##\"，告诉你的敌人们，没有魔法少女会来保护他们和他们的队友免受这个6发转轮榴弹的伤害。",
        -- China Puff
        ["bm_w_china_sc_desc"] = "\"哇哦，这儿可真是个可怕的地方！\"\n\n按下 #{skill_color}#$BTN_GADGET## 切换到折叠瞄具。\n\n该瞄具视野限制在#{skill_color}#30m##内。\n",
        -- COMMANDO 101/M202 FLASH
        ["bm_ray_sc_desc"] = "这个四联装#{heat_warm_color}#燃烧火箭##使你成为\"#{risk}#死神##\"。\n\n火箭爆炸后#{heat_warm_color}#留下持续地火##。直接爆炸伤害可以#{skill_color}#秒杀敌人炮塔##，并且对非泰坦单位的熊能多造成#{skill_color}#500%##的伤害。\n\n由于火箭弹非常笨重，#{important_1}#换弹时移速极大幅度下降##。",

        -- M4/CAR-4
        ["bm_menu_sc_m4_desc"] = "可靠，紧凑，且致命。在现代部队广泛使用的5.56mm步枪。",

        -- Generic weapon descriptions (Keep for custom weapon purposes)--
        ["bm_menu_weapon_multishot_1"] = "总伤害共由",
        ["bm_menu_weapon_multishot_2"] = "颗弹丸造成，每颗造成",
        ["bm_menu_weapon_multishot_3"] = "点伤害。",
        ["bm_menu_weapon_ene_hs_mult_sub"] = "对敌人的基础爆头倍率减少至",
        ["bm_menu_weapon_ene_hs_mult_add"] = "对敌人的基础爆头倍率增加至",

        -- 爆头倍率
        ["bm_menu_weapon_hs_mult_1"] = "爆头非队长单位可额外造成",
        ["bm_menu_weapon_hs_mult_2"] = "的额外爆头伤害（不适用于队长/首领）。",
        ["bm_menu_weapon_hs_mult_1_op"] = "爆头非队长单位造成的伤害降低",
        ["bm_menu_weapon_hs_mult_2_op"] = "。",

        -- 物体伤害倍率
        ["bm_menu_weapon_obj_mult_1"] = "对熊面甲和泰坦盾可额外造成",
        ["bm_menu_weapon_obj_mult_2"] = "的伤害。",
        ["bm_menu_weapon_obj_mult_1_op"] = "对熊面甲和泰坦盾的造成的伤害降低",
        ["bm_menu_weapon_obj_mult_2_op"] = "。",

        -- 发射器爆炸衰减
        ["bm_menu_weapon_exp_falloff_start"] = "爆炸伤害随爆炸半径衰减的速率：",
        ["bm_menu_weapon_exp_falloff_linear"] = "##中##。",
        ["bm_menu_weapon_exp_falloff_quad"] = "##小##。",
        ["bm_menu_weapon_exp_falloff_quad_op"] = "##大##。",
        ["bm_menu_weapon_exp_falloff_no_falloff"] = "##无衰减##。",
        --[[
        ["bm_menu_weapon_exp_falloff_linear"] = "#{skill_color}#中##。",
        ["bm_menu_weapon_exp_falloff_quad"] = "#{stats_positive}#小##。",
        ["bm_menu_weapon_exp_falloff_quad_op"] = "#{important_1}#大##。",
        ["bm_menu_weapon_exp_falloff_no_falloff"] = "#{heat_warm_color}#无衰减##。",
        --]]

        -- 爆头倍率跟物体伤害倍率相等时
        ["bm_menu_weapon_same_mult_1"] = "爆头倍率以及对熊面甲和泰坦盾造成的伤害都提高",
        ["bm_menu_weapon_same_mult_2"] = "。",
        ["bm_menu_weapon_same_mult_1_op"] = "爆头倍率以及对熊面甲和泰坦盾造成的伤害都降低",
        ["bm_menu_weapon_same_mult_2_op"] = "。",
        
        ["bm_menu_weapon_ene_hs_mult_end"] = "",
        ["bm_menu_weapon_exp_no_hs_info"] = "使用了#{risk}#高爆弹药##，#{skill_color}#直接命中会多造成50%的判定为子弹的伤害##。",
        ["bm_menu_weapon_movement_penalty_info"] = "移动速度降低 ",
        ["bm_menu_weapon_movement_bonus_info"] = "移动速度提升 ",
        ["bm_menu_weapon_sms_bonus_info"] = "射击时的移动速度惩罚降低 ",  --check
        ["bm_menu_sms_info_cont"] = "射击时惩罚提升。",
        ["bm_menu_sms_info_cont_2"] = "受配件影响，射击时惩罚提升。",
        ["bm_menu_sms_info_2"] = "（射击时）。",
        ["bm_menu_weapon_slot_search_empty"] = "\n##未找到该内容的结果：## ##\"$search\"##",
        ["bm_menu_weapon_anim_warning"] = "#{important_1}#此配件替换的动画与换弹计时不同步！##",  -- V14: 已核对并更新
        ["bm_menu_stat_sms_info_2"] = "（射击时）。\n该惩罚受当前配件影响。",
        ["bm_menu_weapon_movement_penalty_info_2"] = "（手持时）",
        ["bm_menu_weapon_slot_warning_1"] = "\n##//////////             无 法 使 用             //////////\n",
        ["bm_menu_weapon_slot_warning_2"] = "\n//////////             无 法 使 用             //////////##",
        ["bm_menu_weapon_slot_warning_primary"] = "该武器已被移动到主武器栏\n在劫案内以副手使用将会崩溃",
        ["bm_menu_weapon_slot_warning_secondary"] = "该武器已被移动到副武器栏\n在劫案内以主手使用将会崩溃",
        ["bm_menu_weapon_slot_warning_disabled"] = "武器已被秋日队长禁用\n在劫案内使用将导致崩溃",
        ["bm_menu_weapon_slot_warning_wtfdoido"] = "如果物品栏还有这把枪务必不要使用。\n\n目前依然没有平衡方式。",
        ["empty"] = "",
        ["missing_cap"] = "#{risk}#自定义附件##-#{important_1}#未安装##\n\n附件将使用该栏默认外观。",
        ["bm_slamfire_generic_desc"] = "辅助射击允许快速连点以用#{skill_color}#更快的射速##进行速射，代价是#{important_1}#后坐力和子弹散射更大##并且#{important_1}#无法右键瞄准##。",
        ["bm_rapidfire_generic_desc"] = "可以通过#{skill_color}#快速点射提高射速##，代价是#{important_1}#后坐力增加、有效射程缩短##。", -- V14: 已核对并更新
        ["bm_ap_weapon_sc_desc"] = "能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。",
        ["bm_ap_weapon_semi_sc_desc"] = "能够#{skill_color}#穿透敌人，护甲，薄墙壁以及衰减始距内的盾牌##。",
        ["bm_ap_armor_weapon_sc_desc"] = "能够#{skill_color}#穿透护甲##。",
        --["bm_daring_ap_desc_1"] = "可穿透护甲造成",
        ["bm_daring_ap_desc_2"] = "的伤害。",
        ["bm_daring_ap_desc_3"] = "的伤害并",
        ["bm_ap25_armor_weapon_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_ap_armor_20_weapon_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",  --abandoned
        ["bm_ap_armor_25_weapon_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。",
        ["bm_ap_armor_50_weapon_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#50%##的伤害并可#{skill_color}#穿透敌人##。",  --tra fix?
        ["bm_ap_armor_75_weapon_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",
        ["bm_ap_armor_80_weapon_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害并可#{skill_color}#穿透敌人和薄墙壁##。",--abandoned
        ["bm_pdw_gen_sc_desc"] = "可#{skill_color}#穿透护甲##造成#{skill_color}#75%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#66%##的伤害。",
        ["bm_heavy_ap_weapon_sc_desc"] = "能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。",  --check --新版删除了“爆头非队长类敌人多造成#{skill_color}#100%##伤害。\n”
        ["bm_heavy_ap_no_mult_weapon_sc_desc"] = "能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。",

        ["bm_bow_sc_desc"] = "轻按#{skill_color}#$BTN_FIRE##以快速射击，但#{important_1}#伤害减半##且#{important_1}#下垂更快##。\n按住#{skill_color}#$BTN_FIRE##以拉弓，然后松开以射击。\n弓拉的越满，伤害和箭的飞行速度越高。\n\n按下#{skill_color}#$BTN_AIM##停止拉弓。\n\n箭矢可以#{skill_color}#捡起回收##。\n能够#{skill_color}#穿透护甲##。",
        ["bm_bow_exp_sc_desc"] = "轻按#{skill_color}#$BTN_FIRE##以快速射击，但#{important_1}#伤害减半##且#{important_1}#下垂更快##。\n按住#{skill_color}#$BTN_FIRE##以拉弓，然后松开以射击。\n弓拉的越满，箭的飞行速度越高。\n\n按下#{skill_color}#$BTN_AIM##停止拉弓。\n\n箭矢在#{skill_color}#撞击时爆炸##，#{risk}#直接命中会多造成50%的判定为子弹的伤害##。",  --check --原版没改，估计是漏了吧
        ["bm_w_bow_exp_desc"] = "发射在撞击时#{risk}#爆炸##伤害半径#{skill_color}#2##米内所有敌人的箭矢。\n\n#{important_1}#箭矢的飞行速度降低，且无法回收##",
        ["bm_w_bow_light_poison_desc"] = "发射沾有#{stats_positive}#剧毒##的箭矢，在#{skill_color}#6##秒内造成#{stats_positive}#180##点伤害并有概率眩晕敌人。\n\n#{important_1}#箭矢的飞行速度略微降低##",
        ["bm_w_bow_heavy_poison_desc"] = "发射沾有#{stats_positive}#剧毒##的箭矢，在#{skill_color}#8##秒内造成#{stats_positive}#240##点伤害并有概率眩晕敌人。\n\n#{important_1}#箭矢的飞行速度略微降低##",

        ["bm_xbow_sc_desc"] = "弩箭可以#{skill_color}#捡起回收##。\n\n能够#{skill_color}#穿透护甲##。",
        ["bm_xbow_exp_sc_desc"] = "弩箭在#{skill_color}#撞击时爆炸##，#{risk}#直接命中会多造成50%的判定为子弹的伤害##。",
        ["bm_w_xbow_exp_desc"] = "发射在撞击时#{risk}#爆炸##伤害半径#{skill_color}#2##米内所有敌人的弩箭。\n\n#{important_1}#弩箭的飞行速度降低，且无法回收##",
        ["bm_w_xbow_light_poison_desc"] = "发射沾有#{stats_positive}#剧毒##的弩箭，在#{skill_color}#6##秒内造成#{stats_positive}#180##点伤害并有概率眩晕敌人。\n\n#{important_1}#弩箭的飞行速度略微降低##",
        ["bm_w_xbow_heavy_poison_desc"] = "发射沾有#{stats_positive}#剧毒##的弩箭，在#{skill_color}#8##秒内造成#{stats_positive}#240##点伤害并有概率眩晕敌人。\n\n#{important_1}#弩箭的飞行速度略微降低##",

        ["bm_airbow_sc_desc"] = "箭矢可以#{skill_color}#捡起回收##。\n\n能够#{skill_color}#穿透护甲##。",
        ["bm_airbow_exp_sc_desc"] = "箭矢在#{skill_color}#撞击时爆炸##，#{risk}#直接命中会多造成50%的判定为子弹的伤害##。",
        ["bm_w_airbow_poison_desc"] = "发射沾有#{stats_positive}#剧毒##的弩箭，在#{skill_color}#4##秒内造成#{stats_positive}#120##点伤害并有概率眩晕敌人。\n\n#{important_1}#弩箭的飞行速度略微降低##",

        ["bm_40mm_weapon_sc_desc"] = "按下 $BTN_GADGET 切换到折叠瞄具。\n\n该瞄具视野限制在30m内。\n",
        ["bm_rocket_launcher_sc_desc"] = "该武器造成的爆炸伤害能够#{skill_color}#秒杀敌人炮塔##，并且对非泰坦单位的熊能多造成#{skill_color}#500%##的伤害。\n\n由于火箭弹非常笨重，#{important_1}#装弹时移速大幅度下降##。",
        ["bm_quake_shotgun_sc_desc"] = "一次射击两个枪管，弹丸数量也翻倍。",
        ["bm_hx25_buck_sc_desc"] = "发射散布广的12颗弹丸。\n\n只受榴弹相关技能加成。",
        ["bm_auto_generated_sc_desc"] = "该武器属性为随机生成，可能无法被改装到一个完美平衡的状态。",
        ["bm_auto_generated_ap_sc_desc"] = "该武器属性为随机生成，可能无法被改装到一个完美平衡的状态。\n\n可以#{skill_color}#穿透护甲，盾牌以及薄墙壁##。",
        ["bm_auto_generated_sap_sc_desc"] = "该武器属性为随机生成，可能无法被改装到一个完美平衡的状态。\n\n可以#{skill_color}#穿透护甲，盾牌，泰坦盾牌及薄墙壁##。",
        ["bm_auto_generated_lmg_sc_desc"] = "该武器属性为随机生成，可能无法被改装到一个完美平衡的状态。\n\n装备该武器时，你的移速会减慢##25%##。",
        ["bm_auto_generated_mod_sc_desc"] = "该配件的属性将暂时被移除，直至自制配件的属性生成完毕。", -- The stats on this attachment have been removed until automatic custom attachment stat generation is finished.

        -- Overhaul Content Indicators--
        ["loot_sc"] = "Restoration Overhaul",
        ["loot_sc_desc"] = "这是一件RESTORATION大修的物品!",
        ["loot_sc_wcc_desc"] = "这是一件RESTORATION大修的物品! (需要WEAPON COLOR PACK 2)",
        ["loot_sc_ocp_desc"] = "这是一件RESTORATION大修的物品! (需要WEAPON COLOR PACK 3)",
        ["loot_sc_faco_desc"] = "这是一件RESTORATION大修的物品! (需要JIU FENG SMUGGLER PACK 1)",

        -- Daring Stuff
        ["loot_daring"] = "LR_Daring",
        ["loot_daring_desc"] = "这是一件鹰姐添加或修改的物品！",
        ["loot_sbkfc"] = "啃必啥",  --预备用
        ["loot_sbkfc_desc"] = "这是一件啃屎龙的物品，，，",

        ["menu_l_global_value_omnia"] = "OMNIA",
        ["menu_l_global_value_omnia_desc"] = "这是一件OMNIA的物品!",

        ["menu_rifle"] = "步枪",
        ["menu_jowi"] = "威克",
        ["menu_moving_target_sc"] = "Subtle",

        ["bm_wp_upg_i_singlefire_sc"] = "慢循环机",
        ["bm_wp_upg_i_singlefire_sc_desc"] = "将你的射速减慢15%", -- RIP RoF mods
        ["bm_wp_upg_i_autofire_sc"] = "快循环机",
        ["bm_wp_upg_i_autofire_sc_desc"] = "将你的射速增加15%",

        ["bm_hint_titan_60"] = "泰坦重型特警将在60秒后离开！",
        ["bm_hint_titan_10"] = "泰坦重型特警将在10秒后离开！",
        ["bm_hint_titan_end"] = "泰坦重型特警去其它世界寻找猎物了！",

        ["bm_menu_gadget_plural"] = "配件",
        ["menu_pistol_carbine"] = "卡宾手枪",
        ["menu_battle_rifle"] = "战斗步枪",


        -- Melee weapon descriptions (don't forget to call them in blackmarkettweakdata, not weapontweakdata) --

        --之前就存在的
        ["bm_melee_swing_arc_1"] = "有#{skill_color}#较宽##的攻击范围。",
        ["bm_melee_swing_arc_2"] = "有#{skill_color}#很宽##的攻击范围。",
        ["bm_melee_swing_arc_3"] = "有#{skill_color}#宽广##的攻击范围。",
        ["bm_melee_swing_arc_4"] = "有#{skill_color}#非常宽广##的攻击范围。", -- tra
        ["bm_melee_swing_arc_h_1"] = "侧移时有#{skill_color}#较宽##的攻击范围。",
        ["bm_melee_swing_arc_h_2"] = "侧移时有#{skill_color}#很宽##的攻击范围。",
        ["bm_melee_swing_arc_h_3"] = "侧移时有#{skill_color}#宽广##的攻击范围。",
        ["bm_melee_swing_arc_h_4"] = "侧移时有#{skill_color}#非常宽广##的攻击范围。",
        ["bm_melee_swing_arc_charge_h_1"] = "完全蓄力攻击侧移时有#{skill_color}#较宽##的攻击范围。",
        ["bm_melee_swing_arc_charge_h_2"] = "完全蓄力攻击侧移时有#{skill_color}#很宽##的攻击范围。",
        ["bm_melee_swing_arc_charge_h_3"] = "完全蓄力攻击侧移时有#{skill_color}#宽广##的攻击范围。",
        ["bm_melee_swing_arc_charge_h_4"] = "完全蓄力攻击侧移时有#{skill_color}#非常宽广##的攻击范围。",
        ["bm_melee_weapon_info"] = "在武装抢劫中，用枪托殴打受害者通常比直接开枪射击或利器刺击他们更常见。\n\n#{skill_color}#枪托的最高攻击频率显著受到所用武器灵活性的影响##",
        ["bm_melee_katana_info"] = "新作武士刀是一款艺术品，且为全新锻造款。它未曾饱尝鲜血，也未曾留名青史。它只是在等待一个主上来开创这些。\n\n完全蓄力时出刀速度加快#{skill_color}#50%##，允许快速进行后续挥砍。\n\n当扮演治郎时，用此武器蓄力击杀幻影特工可以触发一个独特动画效果。",
        ["bm_melee_raiden_info"] = "你的手中并无\"#{risk}#正义之器##\"。\n\n完全蓄力时出刀速度加快#{skill_color}#50%##，允许快速进行后续挥砍。",
        ["bm_melee_thejobissnotyours_info"] = "这甚至不是你的剑。\n\n完全蓄力时出刀速度加快#{skill_color}#50%##，允许快速进行后续挥砍。",
        ["bm_melee_2077tkata_info"] = "这是一把纳米高热刀，其极致精髓体现了传统日本刀剑的威力，没有任何附加功能，也未做任何修改，唯有灼热的钢铁之力。\n\n完全蓄力后攻击可点燃敌人，在#{skill_color}#3##秒内造成#{heat_warm_color}#120##点火焰伤害。",
        --["bm_melee_buck_info"] = "对抗现代武器仍然十分有效。\n蓄力时减少#{skill_color}#25%##的远程伤害。", -- Buckler Shield
        --["bm_melee_briefcase_info"] = "不管里面装的什么，手提箱自身有着惊人的弹性。\n\n蓄力时减少#{skill_color}#40%##的远程伤害。", -- Briefcase
        ["bm_melee_pitch_info"] = "用力叉，再用力叉！\n\n蓄力向前冲锋对前方目标造成每#{skill_color}#0.4##秒#{skill_color}#45##点伤害，此伤害可通过技能和天赋提升。\n\n冲锋击中敌人时消耗#{important_1}#15%##的耐力；致命一击只消耗#{ghost_color}#10%##。\n\n#{important_1}#任何时候都无法招架敌人攻击##", -- Randal Pitchfork
        ["bm_melee_charge_info"] = "蓄力向前冲锋对前方目标造成每#{skill_color}#0.4##秒#{skill_color}#45##点伤害。此属性受到相关技能影响。\n\n冲锋击中敌人时消耗#{important_1}#15%##的耐力；致命一击只消耗#{ghost_color}#10%##。\n\n#{important_1}#任何时候都无法招架敌人攻击##",
        --["bm_melee_cs_info"] = "#{heat_warm_color}#撕裂吧！杀戮吧！毁灭吧！##\n\n蓄力时对你面前的敌人每#{skill_color}#0.25##秒造成#{skill_color}#30##点伤害，此伤害可通过技能和天赋提升。\n\n#{important_1}#任何时候都无法招架敌人攻击##", -- ROAMING FR-
        ["bm_melee_ostry_info"] = "#{heat_warm_color}#车专 口阿 车专 口阿 车专##\n\n蓄力时对你面前的敌人每#{skill_color}#0.18##秒造成#{skill_color}#18##点伤害，此伤害可通过技能和天赋提升。\n\n#{important_1}#任何时候都无法招架敌人攻击##", -- Kazaguruma
        ["bm_melee_wing_info"] = "配合伪装一起使用效果更佳。\n从背后攻击敌人造成#{skill_color}#4##倍伤害。", -- Wing Butterfly Knife
        ["bm_melee_switchblade_info"] = "暴力与致命是我的信条。\n从背后攻击敌人造成#{skill_color}#2##倍伤害。", -- Switchblade Knife
        ["bm_melee_chef_info"] = "不太确定能不能用来切超市的肉。\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。\n\n#{important_1}#蓄力速度不受技能影响。##", -- Psycho Knife
        --["bm_melee_headless_sword_info"] = "梦魇打造的剑。\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。", -- Headless Dozer Sword
        --["bm_melee_goat_info"] = "\"它太大了，以至于不能称之为剑。巨大、厚实、沉重而又粗野。的确，它就好像一堆生铁。\"\n\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。", -- im not gaj
        ["bm_melee_great_info"] = "试着去刺击，但穿了个洞。\n\n蓄力达到至少#{skill_color}#90%##时进行刺击，使攻击距离提高#{skill_color}#0.5m##。", -- Great Sword
        ["bm_melee_freedom_info"] = "十三条红白相间的条纹，一个蓝色的长方形，五十颗白色五角星，一捻爱国主义，两杯自由，以及一根断掉的旗杆。#{heat_warm_color}#看啊——你有一把致命的武器##。\n\n蓄力达到至少#{skill_color}#90%##时进行刺击，使攻击距离提高#{skill_color}#0.5m##", -- Great Sword
        --["bm_melee_Binary_Blade"] = "二进制之剑",
        --["bm_melee_jebus_info"] = "#{risk}#明暗双生，黑白两道，生死分明！##\n\n这柄剑刃无容于中庸，必能令敌手唯恐避之不及。\n\n蓄力达到至少#{skill_color}#90%##时进行刺击，使攻击距离提高#{skill_color}#0.5m##。",
        ["bm_melee_nin_info"] = "#{skill_color}#发射距离很短但几乎立刻命中的钉子##，击杀仍然计入近战击杀数。", -- Pounder
        ["bm_melee_thebestweapon_info"] = "##{heat_warm_color}##游戏中最好的武器##，没有之一。",
        ["bm_melee_iceaxe_info"] = "攀越天使瀑布湿滑岩壁时，你需要能凿入硬岩的工具；在华盛顿抢银行时，你需要能凿穿警盔的利器。\n\n完全蓄力时，爆头伤害额外增加#{skill_color}#200%##。", -- Icepick
        ["bm_melee_mining_pick_info"] = "爆头伤害增加#{skill_color}#50%##。", -- Gold Fever (Pickaxe)
        ["bm_melee_boxing_gloves_info"] = "丧钟为你而鸣。\n用该武器击杀敌人#{skill_color}#立刻恢复你的耐力##。", -- OVERKILL Boxing Gloves
        ["bm_melee_clean_info"] = "条子们该刮胡子了。\n#{skill_color}#3##秒内造成#{skill_color}#120##点流血伤害。", -- Alabama Razor
        ["bm_melee_barbedwire_info"] = "我不奢求来生怎样，现在我就坐在这，跟一个TMD棒球棍聊天！\n#{skill_color}#3##秒内造成#{skill_color}#120##点流血伤害。\n\n完全蓄力时，爆头伤害额外增加#{skill_color}#100%##。", -- Lucille Baseball Bat
        ["bm_melee_bleed_info"] = "#{skill_color}#3##秒内造成#{skill_color}#120##点流血伤害。",
        ["bm_melee_inner_child_info"] = "唤起你的童心。\n\n#{skill_color}#3##秒内造成#{skill_color}#120##点流血伤害。",
        ["bm_melee_spoon_gold_info"] = "吃光抹净，再来一碗！ \n有#{skill_color}#50%##的几率造成#{heat_warm_color}#120##点燃烧伤害并干扰敌人#{skill_color}#3##秒。", -- Gold Spoon
        ["bm_melee_fire_info"] = "有#{skill_color}#50%##的几率造成#{heat_warm_color}#120##点燃烧伤害并干扰敌人#{skill_color}#3##秒。",
        ["bm_melee_cqc_info"] = "毒素会在#{skill_color}#3##秒内造成#{skill_color}#120##点伤害并在#{skill_color}#4##秒内每半秒都有#{skill_color}#50%##的概率干扰敌人。\n\n含有#{stats_positive}#毒素##，在#{skill_color}#4.5##秒内造成最多#{stats_positive}#135##点毒素伤害，并有概率使敌人失去行动能力。", -- Kunai, Syringe
        ["bm_melee_fight_info"] = "形意如水，朋友。\n招架敌人攻击时可以造成#{skill_color}#120##点伤害。此属性受到相关技能影响。", -- Empty Palm Kata
        ["bm_melee_slot_lever_info"] = "中头彩！\n#{skill_color}#5%##的几率造成#{skill_color}#10##倍伤害并击倒敌人。",
        ["bm_melee_specialist_info"] = "双份匕首，双倍快乐。\n连续攻击时，第一次攻击之后的每次攻击都是#{skill_color}#双倍伤害##。\n", -- Specialist Knives, Talons, Knuckle Daggers, Push Daggers
        ["bm_melee_cleaver_info"] = "上砍雪花盖顶，下砍老树盘根。\n爆头伤害减少#{skill_color}#50%##，对身体和其他部分的伤害增加#{skill_color}#50%##。",
        ["bm_melee_erica_info"] = "明智之选应该是把它扔掉。\n\n完全蓄力后命中敌人时有#{skill_color}#100%##的概率在命中的地方产生一个半径#{skill_color}#5##米伤害#{heat_warm_color}#720##的爆炸。\n\n#{important_1}#爆炸会对你造成伤害。##",
        ["bm_melee_piggy_hammer_info"] = "对特殊敌人造成的伤害额外增加#{skill_color}#100%##。\n\n每次击中敌人都有几率对其造成一次#{skill_color}#随机特殊效果##：\n#{skill_color}#12%##的概率造成#{skill_color}#流血##；#{skill_color}#7%##的概率造成#{ghost_color}#电击##；#{skill_color}#5%##的概率造成#{stats_positive}#中毒##；#{skill_color}#1%##的概率#{risk}#直接击杀##。", --Piggu
        ["bm_melee_toyknife_info_desc"] = "#{risk}#与玩具M16和玩具1911一起装备可以让你获得138x5的能力！##",
        -- tra       
        -- Melee Weapons
        ["bm_melee_twins"] = "十手钗", -- Plural form is still "sai" 
        ["bm_melee_twins_info"] = "有时候，十手钗的受害者会在太晚时才意识到，这种武器是否锋利根本不重要。\n因为在短短几秒内，它就能让你失去手中那些锋利的武器。\n\n招架反击敌人攻击时对其造成#{skill_color}#120##点伤害，此伤害可通过技能和天赋提升。\n\n招架反击敌人攻击时还会击晕周围#{skill_color}#10##米内的敌人并对他们造成#{skill_color}#60##点基础伤害。",


        -- Toy Weapon
        ["bm_w_toym16"] = "玩具M16",
        ["bm_w_toym16_desc"] = "\n#{risk}#与玩具1911和玩具刀一起装备可以让你获得138x5的能力！##",
        ["bm_w_toy1911"] = "玩具1911",
        ["bm_w_toy1911_desc"] = "\n#{risk}#与玩具M16和玩具刀一起装备可以让你获得138x5的能力！##",

        -- CUSTOM MELEE WEAPONS --
        ["bm_melee_toyknife"] = "玩具刀",
        ["bm_melee_qaxe"] = "Quake之斧", --Quake是一个老游戏，steam商店id为2210
        ["bm_melee_murasama"] = "高频村雨刀",  --游戏《合金装备崛起：复仇》中出现的一把太刀类武器
        ["bm_melee_dragon_slayer"] = "屠龙者",  --?
        ["bm_melee_therkatana"] = "热能武士刀",  --赛博朋克2077
        ["bm_melee_nepgearbutterfly"] = "CSGO蝴蝶刀",

        --WHERE IS TITANFALL YOU FUCKS
        ["bm_melee_revenant_heirloom"] = "亡灵弯刀",
        --["bm_melee_revenant_heirloom_info"] = "轻微蓄力下武器会使用末端进行快速刺击。\n\n至少进行#{skill_color}#25%##的蓄力后，武器会进行横扫斩击。",  --老的
        ["bm_melee_revenant_heirloom_info"] = "#{important_1}#\"You don't want to see this up close, skin bag.\"##",

        ["bm_melee_megumins_staff"] = "惠惠的法杖",
        ["bm_melee_megumins_staff_info"] = "完全蓄力后会释放一个#{heat_warm_color}#超强的爆炸##！！\n爆炸可以施于#{skill_color}#50##米内任意物体表面或目标身体上，#{risk}#无法施于空中##。\n\n#{important_1}#蓄力速度不受技能影响。\n蓄力时无法冲刺；随着蓄力时长增加，你的视觉会崩坏、耐力会减少、移动会变缓。\n成功发出爆炸后你会无视任何技能天赋效果直接倒地。##",
        ["menu_l_global_value_megumins_staff"] = "为美好的世界献上爆炸吧！",

        --fishe
        ["bm_melee_holy_mackerel_info"] = "#{item_stage_2}#Level 42 Fish##\n\nGetting hit by a fish has got to be humiliating.",

        ["bm_menu_weapon_bayonet_header"] = "刺刀加成：",
        ["bm_menu_weapon_bayonet_secondary_header"] = "STATS FROM SECONDARY:",
        ["bm_menu_weapon_bayonet_damage"] = "\n  额外伤害：##+",
        ["bm_menu_weapon_bayonet_damage_base"] = "\n  —基础加成：##",
        ["bm_menu_weapon_bayonet_damage_skill"] = "\n  —技能加成：##+",
        ["bm_menu_weapon_bayonet_range"] = "\n  额外距离：##+",



        -- Deepseek
                ["bm_melee_pattern_knife"] = "以快速刺击攻击；蓄力至少#{skill_color}#50%##后改为大范围挥砍。",

                ["bm_melee_pattern_knife2"] = "以大范围挥砍攻击。侧移会影响攻击方向。", -- 同样适用于 "melee_clean"、"melee_grip" 和 "melee_agave"

                ["bm_melee_pattern_ballistic"] = "以快速刺击攻击；蓄力至少#{skill_color}#50%##后改为大范围挥砍和下劈。侧移会影响攻击方向。",

                ["bm_melee_pattern_poker"] = "以向下挥击攻击；蓄力至少#{skill_color}#50%##后改为攻击距离更远的刺击。",

                ["bm_melee_pattern_boxcutter"] = "以大范围挥砍攻击。", -- 同样适用于 "melee_catch" 和 "melee_road"

                ["bm_melee_pattern_shield"] = "以向前挥击攻击；蓄力至少#{skill_color}#50%##后改为大范围挥击。",

                ["bm_melee_pattern_briefcase"] = "以向前挥击攻击；蓄力至少#{skill_color}#50%##后改为向下挥击。", -- 修正拼写 briefcase

                ["bm_melee_pattern_blunt"] = "以向下挥击攻击；蓄力至少#{skill_color}#50%##后改为大范围挥击。", -- 同样适用于 "melee_brick"、"melee_happy" 和 "melee_cleaver"
                ["bm_melee_pattern_blunt_90"] = "以向下挥击攻击；蓄力至少#{skill_color}#90%##后改为大范围挥击。",

                ["bm_melee_pattern_beardy"] = "以向下挥击攻击；蓄力至少#{skill_color}#50%##后改为大范围挥砍。侧移会影响蓄力攻击的方向。",

                ["bm_melee_pattern_axe"] = "以向下挥击攻击。", -- 同样适用于 "melee_psycho" 和 "melee_pickaxe"

                ["bm_melee_pattern_cutter"] = "以向下挥击攻击；蓄力至少#{skill_color}#50%##后改为攻击距离更远的刺击。",

                ["bm_melee_pattern_great"] = "以向下挥砍攻击，侧移时改为大范围挥砍；蓄力至少#{skill_color}#90%##后改为攻击距离更远的刺击。侧移会影响攻击方向。",
                ["bm_melee_pattern_great_no_stab"] = "以向下挥砍攻击，侧移时改为大范围挥砍。侧移会影响攻击方向。", -- 同样适用于 "melee_cs"

                ["bm_melee_pattern_katana"] = "以斜劈攻击，侧移时改为大范围挥砍。侧移会影响攻击方向。",

                ["bm_melee_pattern_fist"] = "以快速刺拳攻击；蓄力至少#{skill_color}#50%##后改为勾拳。侧移会影响攻击方向。",

                ["bm_melee_pattern_boxing"] = "以快速刺拳攻击；蓄力至少#{skill_color}#50%##后改为左勾拳或右上勾拳。侧移会影响攻击方向。",

                ["bm_melee_pattern_tiger"] = "以右刺拳攻击；蓄力至少#{skill_color}#50%##后改为左上勾拳或右勾拳。侧移会影响蓄力攻击的方向。",

                ["bm_melee_pattern_jab"] = "以快速刺击攻击。", -- 适用于仅含中心攻击判定的武器，如 "melee_pitchfork"、"melee_wing" 和 "melee_fight"

        --URSA/USMC KA-BAR
        ["bm_melee_kabar_info"] = "URSA战刀是自1942年沿用至今的耐用型格斗/多功能刀，坚不可摧。\n\n博伊刀身，锯齿刃口，实用至上。\n\n经典之作。",

        --Krieger
        ["bm_melee_kampfmesser_info"] = "德国联邦国防军制式战刀。该系列刀具严格遵循ISO标准制造，切削性能显著提升。\n\n近身格斗的优质选择。",

        --Berger
        ["bm_melee_gerber_info"] = "博格战术折刀配备回形刀尖，是广受欢迎的战术刀具。轻量化高科技材质造就了这把迅捷致命的利器。",

        --Lambo
        ["bm_melee_rambo_info"] = "重型博伊刀身的生存刀。其长度、锯齿刀背与中心刀尖设计，在荒野求生与近身搏斗中同样出色。",

        --Tomahawk
        ["bm_melee_tomahawk_info"] = "当分秒必争之际，你无暇纠结是否带对了劫案工具。\n无论门后或金库中暗藏何物，你需要一件如持械劫匪般专注果决的利器。",

        --Becker Machete
        ["bm_melee_becker_info"] = "专精劈砍、锤击、撬锁的多功能砍刀。\n无论是撬起顽固铰链、破拆门窗、砸碎展示柜，还是切断警用束线带，它都同样高效。",

        --Baton
        ["bm_melee_baton_info"] = "当前执法部门配备的最精密战术冲击武器。\n经顶尖联邦特勤队实测，其坚固性堪称无懈可击。",
        ["bm_melee_happy_info"] = "乔伊的私人警棍——当代码失效时的最终解决方案。",

        --Shovel
        ["bm_melee_shovel_info"] = "K.L.A.S.铲适用于各类休闲用途。\n亦可作为凶器——以刃口劈骨断肉，或以平面将可怜虫锤入早墓。",

        --MONEY MONEY MONEY
        ["bm_melee_moneybundle_info"] = "大-把-大-把-的-钱！\n这念起来是什么？\n海量钞票！\n\n大概吧。\n\n亮出来！",

        --Fists
        ["bm_melee_fists_info"] = "你非拳击手，但仍能挥出漂亮重拳。\n只需力量、速度与时机把控，顷刻间便能击出致命一击。",

        --& Knuckles
        ["bm_melee_brass_knuckles_info"] = "指虎类武器已风行全球数百年。\n通过将冲击力集中于更硬更小的区域，它能显著提升组织破坏效率。力道够猛时，甚至能击碎骨骼。",

        --Lucille
        ["bm_melee_barbedwire_info"] = "我不奢求来生怎样，现在我就坐在这，跟一个TMD棒球棍聊天！\n#{skill_color}#3##秒内造成#{skill_color}#120##点流血伤害。\n\n完全蓄力时，爆头伤害额外增加#{skill_color}#100%##。",

        --Bayonet
        ["bm_melee_bayonet_info"] = "坚固刺刀，本应装在步枪前端捅穿敌人躯干。\n\n但这想法太合理了。你肯定会把它当普通刀子用，对吧？",

        --Bullseye
        ["bm_melee_bullseye_info"] = "说实话我不知该作何评价——除非是疯子，否则没人会带这玩意儿打架吧？\n它是用来劈柴和露营的，可不是抢银行的。\n\n对吧？",

        --X46
        ["bm_melee_x46_info"] = "X46采用局部锯齿博伊刀型设计，单块6英寸镀层A2钢锻造，配假刃刀尖。\n集成护手与破窗锥柄。\n多功能战地设计使其在战场与紧急情况下同样实用。",

        --Gunther
        ["bm_melee_dingdong_info"] = "大锤。\n攻城槌。\n撬棍。\n三者皆是劫匪快速破门的必备工具。\n叮咚锤将这三种功能紧密整合，如团队般无间协作。\n\n完全蓄力攻击的出手速度提升#{skill_color}#25%##，可以更快地接上下一次攻击。",

        --Batshit insane
        ["bm_melee_bat_info"] = "一根纯粹的棒球棍。\n\n本为运动设计，你却要拿它干更阴险的勾当。\n\n完全蓄力攻击的出手速度提升#{skill_color}#25%##，可以更快地接上下一次攻击。",

        --Machete
        ["bm_melee_machete_info"] = "你嗜好伤人，所以才用这把肮脏旧砍刀。\n裂开的伤口、粗暴斩断的肢体、敌人凄厉的惨叫，都是你的动力源泉。\n\n堪称残忍劫匪的终极武器。",

        --Fireaxe
        ["bm_melee_fireaxe_info"] = "你是否以伤人为乐？\n\n若果真如此，还有什么比用救生工具施暴更美妙！让受害者从你燃火的瞳孔中见证，你如何用一记快劈将他们从你自己手中'拯救'出来。",

        --Briefcase
        ["bm_melee_briefcase_info"] = "无论内藏何物，公文包本身惊人地坚固。\n\n蓄力时减少#{skill_color}#40%##的远程伤害。",
        ["bm_melee_toast"] = "阿米尔的吐司",
        ["bm_melee_toast_info"] = "饿了吗？\n\n蓄力时减少#{skill_color}#40%##的远程伤害。",

        --KA-BAR Tanto
        ["bm_melee_kabar_tanto_info"] = "受亚洲影响的短刀刀型，厚重刀尖专精穿刺。此刀为最严苛的任务而生。",

        --UberHaxorNova
        ["bm_melee_toothbrush_info"] = "塑料牙刷磨尖制成的临时刺刀，随时准备扎入下一个受害者的躯体。",

        --Psycho Knife
        ["bm_melee_chef_info"] = "不太确定能不能用来切超市的肉。\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。\n\n#{important_1}#蓄力速度不受技能影响。##",

        --Trench Knife
        ["bm_melee_fairbair_info"] = "英国突击队钟爱的战壕刀，擅长造成撕裂伤。这款经典刀具至今仍在生产使用。",

        --Swag
        ["bm_melee_swagger_info"] = "发号施令、提升形象或单纯执行体罚！权杖是任何自重领袖的必备配饰。'血胆老将'曾随身携带，甚至在内藏了暗刃。",

        --FREEDOM ISN'T FREE
        ["bm_melee_freedom_info"] = "十三道红白相间的条纹，左上角蓝色矩形，五十颗白色小五角星，一撮爱国情怀，两杯自由精神，再加一根折断的旗杆。\n\n瞧——你得到了一件致命武器。",

        --Hammer
        ["bm_melee_hammer_info"] = "\"木匠之悦\"是夹克最爱的锤子。这把锤子是向讨厌之人施加重击的完美工具。\n\n锤子通常用于钉钉子、装配零件、锻造金属和拆解物品——这些功能夹克都不太在乎。",

        --OVERKILL Boxing Gloves
        ["bm_melee_boxing_gloves_info"] = "我没听到铃响。\n\n使用OVERKILL拳套击杀敌人可#{skill_color}#立即恢复耐力##。",

        --A stick of lies
        ["bm_melee_shillelagh_info"] = "橡木棍的真实起源难以考证。谁能确定人类第一次捡起粗棍爆头的时刻？而橡木棍的演化也并未超越本质。有人珍视黑刺李木，也有人往棍头灌熔铅。\n\n归根结底，它终究是根能敲碎头骨的沉重凶棍。",

        --Bottle
        ["bm_melee_whiskey_info"] = "一瓶威士忌需通过诸多法规审核才能称为苏格兰威士忌。但瓶身硬度并非必要条件——这对邦妮无关紧要，空荡荡的里弗敦格伦酒瓶就是她最爱的近战武器。\n\n毋庸置疑，它让敌人因错误的原因头痛欲裂。",

        --Dragan's Cleaver
        ["bm_melee_meat_cleaver_info"] = "剁肉刀主要用于切割肉类与骨头，但其威力在于锤击式重劈，能撕裂最坚韧的肌体。此类刀具自古便被用于屠宰牲畜与人类。\n\n你将进行前者操作。\n\n爆头伤害降低#{important_1}#50%##，但提升对躯干与肢体的整体伤害。",

        --Poker
        ["bm_melee_poker_info"] = "带尖头的长铁棒本是拨弄余烬的器具，却也是制造混乱与极致痛苦的完美工具。\n\n若不信，向酒保点一杯'爱德华二世'便知。",

        --Tenderizer
        ["bm_melee_tenderizer_info"] = "虽设计初衷是软化坚韧肉排，但事实证明它同样擅长软化顽固条子。\n\n搭配荷兰酱风味更佳。",

        --Fork
        ["bm_melee_fork_info"] = "一车保龄球和一车死去的推土机有什么区别？你没法用叉子卸下一车保龄球。\n\n建议佐以胡椒调味。",

        --Speng Bib
        ["bm_melee_spatula_info"] = "双功能近战武器——既可拍扁条子铺满街道，亦可供他人铲走残骸。\n\n这次请多备张纸巾。",

        --PIPPA NO
        ["bm_melee_mining_pick_info"] = "爆头伤害增加#{skill_color}#50%##。",

        --Ebay Seller
        ["bm_melee_scalper_info"] = "对胜者而言，它是战争、权力与征服的象征。\n\n对败者而言，它代表一次极其糟糕的发型。",

        --NAOW THIS IS A KNOIFE
        ["bm_melee_bowie_info"] = "九英寸回形战斗钢刃。起源可溯至古典海盗时代，但真正令其声名大噪的是卡罗尔郡血斗（与十二名浴血壮汉）。",

        --MY BRAND
        ["bm_melee_branding_iron_info"] = "此物本用于在厚牛皮上烙标识记，但烧红的烙铁对付警官的细皮嫩肉更为有效。",

        --Mic
        ["bm_melee_microphone_info"] = "\"请对着麦克风清晰发言。\"",

        --Mic Stand
        ["bm_melee_micstand_info"] = "不妨连支架一起物尽其用。",

        --Nighty Night
        ["bm_melee_oldbaton_info"] = "#{stats_positive}#\"安全词是'警察暴力'！\"##",

        --Metal Detector
        ["bm_melee_detector_info"] = "你大概该让这玩意儿保持关机状态。",

        --Croupier Rake
        ["bm_melee_croupier_rake_info"] = "专为揽入钞票设计的工具？简直为劫匪量身打造！让那些讨厌的条子见识为何庄家永胜。",

        --Switchblade Knife
        ["bm_melee_switchblade_info"] = "为暴力而生，致命如左轮——这就是弹簧刀！\n\n背后攻击造成#{skill_color}#200%##伤害。",

        --Slot Lever
        ["bm_melee_slot_lever_info"] = "给我中头奖！\n\n有#{skill_color}#5%##几率造成#{skill_color}#10倍##伤害并击倒目标。",

        --ZAP ZAP MOTHERFUCKER
        ["bm_melee_taser_info"] = "向嚣张的电击枪实施甜蜜复仇。\n\n#{skill_color}#命中时触电##，使多数敌人眩晕；特殊和精英敌人需要完全蓄力才能被眩晕。\n#{important_1}#泰坦盾兵、泰坦电击兵、泰坦熊和队长免疫其眩晕效果。##",

        --Kunai
        ["bm_melee_cqc_info"] = "毒素会在#{skill_color}#3##秒内造成#{skill_color}#120##点伤害并在#{skill_color}#4##秒内每半秒都有#{skill_color}#50%##的概率干扰敌人。\n\n含有#{stats_positive}#毒素##，在#{skill_color}#4.5##秒内造成最多#{stats_positive}#135##点毒素伤害，并有概率使敌人失去行动能力。",

        --Tekko-Kagi
        ["bm_melee_tiger_info"] = "这些利爪原用于攀爬高墙树木，但当使用者暴露时便迅速转化为武器。\n\n持有该武器时，近战攻击从第二次命中起造成#{skill_color}#2倍##伤害。",

        --Empty Palm Kata
        ["bm_melee_fight_info"] = "形意如水，朋友。\n\n招架反击敌人攻击时对其造成#{skill_color}#240##点伤害，此伤害可通过技能和天赋提升。\n\n招架反击敌人攻击时还会击晕周围#{skill_color}#15##米内的敌人并对他们造成#{skill_color}#100##点基础伤害。",

        --Katana
        ["bm_melee_katana_info"] = "新作刀是杰作，亦是新铸之刃。它未尝鲜血，未有传承，静待持刃者共谱传奇。\n\n完全蓄力攻击的出手速度提升#{skill_color}#50%##，可以更快地接上下一次斩击。",
        ["bm_melee_raiden_info"] = "在你手中，这绝非#{important_1}#\"正义之器\"##。\n\n完全蓄力攻击的出手速度提升#{skill_color}#50%##，可以更快地接上下一次斩击。",
        ["bm_melee_thejobissnotyours_info"] = "这甚至不是你的剑。\n\n完全蓄力攻击的出手速度提升#{skill_color}#50%##，可以更快地接上下一次斩击。",
        ["bm_melee_2077tkata_info"] = "纳米加热刀锋。\n武士刀最纯粹的精髓，无附加，无改装，唯有炽热钢刃。\n\n完全蓄力攻击会#{heat_warm_color}#点燃敌人##，在#{skill_color}#3##秒内造成#{heat_warm_color}#120##点火焰伤害。",

        --Ayy L-Maul
        ["bm_melee_alien_maul_info"] = "纪念Alienware Alpha发布的战锤。\n\n完全蓄力攻击的出手速度提升#{skill_color}#25%##，可以更快地接上下一次攻击。",

        --Beardy
        ["bm_melee_beardy_info"] = "维京人从异教北境的黑暗森林崛起，自冰岛至伊斯坦布尔留下血腥毁灭之路。\n他们的武器正是双手持握的宽刃战斧。",

        --Morningstar
        ["bm_melee_morning_info"] = "若尖刺的深创未能致命，钝头的毁灭性冲击必将补刀。\n此武器曾在中世纪战场留下遍地残躯。\n\n造成#{skill_color}#120##点流血伤害，持续#{skill_color}#3##秒。",

        --Greatsword
        ["bm_melee_great_info"] = "#{item_stage_2}#\"试试突刺攻击，前方有洞\"##\n\n威廉·华莱士扬名的巨剑。\n六英尺寒锋藏于税吏人皮缝制的剑鞘。\n\n这才叫反抗权威！",
        ["bm_melee_Binary_Blade"] = "二进制之剑",
        ["bm_melee_jebus_info"] = "#{item_stage_2}#明暗双生##，#{stats_positive}#黑白两道##，#{important_1}#生死分明##！\n\n这柄剑刃无容于中庸，必能令敌手唯恐避之不及！",
        -- Halloween Dozer Sword
        ["bm_melee_halloween_sword"] = "无头熊之剑",
        ["bm_melee_headless_sword_info"] = "梦魇锻铸之剑。\n\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。\n\n#{important_1}#蓄力速度不受技能影响。##",
        ["bm_melee_titham"] = "无头熊之锤",
        ["bm_melee_titan_hammer_info"] = "梦魇锻铸之锤。\n\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。\n\n#{important_1}#蓄力速度不受技能影响。##",
        ["bm_melee_goat_info"] = "\"它实在是太大了，以至于不能称之为剑。巨大、厚实、沉重而又粗野。的确，它就好像一堆生铁。\"\n\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。\n\n#{important_1}#蓄力速度不受技能影响。##",
        ["bm_melee_zweihander"] = "焰型巨剑",
        ["bm_melee_zweihander_info"] = "#{heat_warm_color}#\"有本事挡住这个\"##\n\n一柄巨大的双手剑，与其说是剑，不如称之为长柄武器。\n\n招架反击敌人攻击时对其造成#{skill_color}#360##近战伤害，此伤害可通过技能和天赋提升。\n\n招架反击敌人攻击时还会击晕周围#{skill_color}#25##米内的敌人并对他们造成#{skill_color}#200##点基础伤害。",
        ["bm_melee_broad"] = "长剑",
        ["bm_melee_broad_info"] = "骑士的标志性武器。",

        --Buckler Shield
        ["bm_melee_buck_info"] = "在行家手中，小圆盾既是防具亦是凶器。\n缚于前臂猛击敌人，其力道足以震飞对方马裤。\n\n蓄力时减少#{skill_color}#25%##的远程伤害。",

        --Bolt cutters
        ["bm_melee_cutters_info"] = "你偏好的连环杀手需要的不仅是斧头、小刀或剃刀手套。\n他们需要断线钳悄无声息地进入你认为锁闭的区域。\n\n进入你自以为安全的所在...",

        --Natsumi
        ["bm_melee_boxcutter_info"] = "看似实用工具，但这把刀既能切开真空密封的坚固包装箱，也必能破开条子裹着的任何护甲。",

        --Selfie
        ["bm_melee_selfie_info"] = "如霍斯顿所言：\"看那个举自拍杆的蠢货。真是傻缺。不过应该挺结实。知道吗，我该抢过来抽他脸。去去就回...\"",

        --Lara
        ["bm_melee_iceaxe_info"] = "攀越天使瀑布湿滑岩壁时，你需要能凿入硬岩的工具；在华盛顿抢银行时，你需要能凿穿警盔的利器。\n\n完全蓄力时，爆头伤害额外增加#{skill_color}#200%##。",
        ["bm_melee_iceaxe_gen_info"] = "爆头伤害提升#{skill_color}#50%##。",

        --Dive
        ["bm_melee_pugio_info"] = "至简至强。无论割喉断命，还是解救缠网海豚，它使命必达。当您踏浪而来时，胯侧此刃尽显锋芒。",

        --Gator
        ["bm_melee_gator_info"] = "据说人类断食可活三周，断水能撑三日，但在险境中若无利刃傍身，三小时都难以为继。",


        --Pitch fork
        ["bm_melee_pitch_info"] = "双叉戟、三叉戟有何区别？本质都是草叉。既然波塞冬与路西法都用得，我们亦然。\n\n向前冲刺将发动冲锋，每#{skill_color}#0.4##秒对前方目标造成#{skill_color}#45##点伤害（可随技能提升）。\n\n冲锋中击中敌人消耗#{important_1}#15%##最大耐力；击杀返还#{skill_color}#10%##。\n\n#{important_1}#无法招架敌人攻击（包括非冲锋状态）##",
        ["bm_melee_number_3_info"] = "\"若你愿为理想杀戮，必已准备好为之赴死！\"\n\n向前冲刺将发动冲锋，每#{skill_color}#0.4##秒对前方目标造成#{skill_color}#45##点伤害（可随技能提升）。\n\n冲锋中击中敌人消耗#{important_1}#15%##最大耐力；击杀返还#{skill_color}#10%##。\n\n#{important_1}#无法招架敌人攻击（包括非冲锋状态）##",
        ["bm_melee_charge_info"] = "向前冲刺将发动冲锋，每#{skill_color}#0.4##秒对前方目标造成#{skill_color}#45##点伤害（可随技能提升）。\n\n冲锋中击中敌人消耗#{important_1}#15%##最大耐力；击杀返还#{skill_color}#10%##。\n\n#{important_1}#无法招架敌人攻击（包括非冲锋状态）##",

        --BONK
        ["bm_melee_scoutknife_info"] = "莫让锈迹斑驳的外表蒙蔽双眼。刀终归是刀——有人说老刀如陈酿（大概没人真这么说过）。试试便知，万物皆会流血。",

        --Shears
        ["bm_melee_shawn_info"] = "可知剪羊毛亦是运动？或许我们该创新运动：剪条子？不行？为何？罢了... 随你使用便是...",

        --Crook
        ["bm_melee_stick"] = "牧羊杖",
        ["bm_melee_stick_info"] = "劫案漫长疲惫？欲显智者风范？或想砸烂警脸？牧羊杖皆可胜任。\n\n完全蓄力攻击的出手速度提升#{skill_color}#25%##，可以更快地接上下一次攻击。",

        --Pounder Nailgun
        ["bm_melee_nin_info"] = "狼最爱的'重击者'钉枪。\n\n当人们问及名称，狼总会纠正为'玩笑者'（Punder），随即咆哮：\"正中靶心！\"\n\n发射射程短且瞬发的钉子，仍计为近战击杀。",
        ["bm_melee_thebestweapon_info"] = "#{stats_positive}#游戏最强武器。##",

        --Ballistic Knives
        ["bm_melee_ballistic_info"] = "吉米绝非'少即是多'的信徒，故携此双生专家战刃。\n\n持有该武器时，近战攻击从第二次命中起造成#{skill_color}#2倍##伤害。",

        --ALSO ZAP ZAP MOTHERFUCKER
        ["bm_melee_zeus_info"] = "这套自制电击装备看着不太稳定。不过别担心，是网上某个小孩做的，所以绝对安全！\n\n#{skill_color}#命中时触电##，使多数敌人眩晕；特殊和精英敌人需要完全蓄力才能被眩晕。\n#{important_1}#泰坦盾兵、泰坦电击兵、泰坦熊和队长免疫其眩晕效果。##",

        --Wing Butterfly Knife
        ["bm_melee_wing_info"] = "与伪装套件绝配！\n\n背后攻击造成#{skill_color}#400%##伤害。",

        --PICKLE
        ["bm_melee_road_info"] = "拉斯汀独爱链鞭——这位老派痛苦器具的拥趸。\n\n此链鞭购于五金店（非偷窃），他认为如此重要的工具值得花钱。当它呼啸着抽过又一张面庞时，自携别致格调。",

        --ROAMING FROTHING MADNESS
        ["bm_melee_cs_info"] = "#{heat_warm_color}#撕裂吧！杀戮吧！毁灭吧！##\n\n蓄力时对你面前的敌人每#{skill_color}#0.25##秒造成#{skill_color}#30##点伤害，此伤害可通过技能和天赋提升。\n\n#{important_1}#任何时候都无法招架敌人攻击##",

        --WHERE'S THE LEAK MA'AM?
        ["bm_melee_shock_info"] = "\"请您行个方便...\"",

        --YOU KNOW WHEN THAT HOTLINE RING
        ["bm_melee_brick_info"] = "注意——这非普通电话，而是#{stat_maxed}#热线## #{skill_color}#8000X##，80年代通讯巅峰之作。\n\n喂，哪位？\n致电只为说...\n\n我恨你。",

        --OMG IT SPINS
        ["bm_melee_ostry_info"] = "\n#{heat_warm_color}#车专 口阿 车专 口阿 车专##\n\n蓄力时对你面前的敌人每#{skill_color}#0.18##秒造成#{skill_color}#18##点伤害，此伤害可通过技能和天赋提升。\n\n#{important_1}#任何时候都无法招架敌人攻击##",

        --Pencil
        ["bm_melee_sword"] = "铅笔",
        ["bm_melee_sword_info"] = "\"约翰是专注、执着、意志如钢之人... 这些品质你鲜少具备。\n\n我曾见他在酒吧用铅笔杀三人...\n\n用他妈的一支铅笔。\"",

        --Russian Machete
        ["bm_melee_oxide_info"] = "突破性设计造就可靠近战武器。需在茂密丛林发挥砍刀功能，亦需在营地胜任刀具工作，还要处理驻军劳务。\n\n适用于坠机飞行员、野战士兵等需优质野战刀者。",

        --Another Machete
        ["bm_melee_agave_info"] = "对毒枭而言，夺命不仅是杀戮——更是威慑。需在目击者心中烙下印记。桑格雷斯的砍刀由此登场。携此凶器者，多半疯狂到真会使用。\n\n桑格雷斯命名其刀为'行刑者'——名器相配。",

        --Alabama Razor
        ["bm_melee_clean_info"] = "给条子们来次极致净剃体验。\n\n造成#{skill_color}#120##点流血伤害，持续#{skill_color}#3##秒。",

        --Kento's Tanto
        ["bm_melee_ohwell_info"] = "与武士刀并列，短刀是所有武士的核心装备。\n\n此刀属健斗所有，然其来源成谜。",

        --Spoon
        ["bm_melee_spoon_info"] = "不过一勺的量，对吧？\n\n完全充能攻击速度提升#{skill_color}#25%##，允许更快衔接后续打击。",
        --Gold Spoon
        ["bm_melee_spoon_gold_info"] = "吃干抹净！吃干抹净！\n\n#{skill_color}#50%##几率造成#{heat_warm_color}#120##点火焰伤害并#{skill_color}#打断##敌人，持续#{skill_color}#3##秒。",
        ["bm_melee_fire_info"] = "#{skill_color}#50%##几率造成#{heat_warm_color}#120##点火焰伤害并#{skill_color}#打断##敌人，持续#{skill_color}#3##秒。",

        --ADOBE FALSH(LITE)
        ["bm_melee_aziz_info"] = "\"我并非真要建避难所，但买了成吨罐头和饮水，还有这崭新闪光灯。因当世界陷入黑暗，你需光源支撑——否则活不过一小时。我保证！\"",

        --Chac
        ["bm_melee_chac_info"] = "执此沙锤踏节而舞，来场字面意义的颅骨摇摆。",

        --Sap
        ["bm_melee_sap_info"] = "皮拍乃绅士之兵。\n\n轻拍敌首便能放倒目标。公爵挥击时兼具优雅与暴戾，时常用力过猛造成额外伤害。\n\n故而慎用——或不必。",

        --Hockey Stick
        ["bm_melee_hockey_info"] = "精工木制球棍。既能将冰球击入网窝，亦能狠狠砸碎满口白齿。\n\n完全充能攻击速度提升#{skill_color}#50%##，允许更快衔接后续打击。",

        --Ruler
        ["bm_melee_meter_info"] = "本双头巨尺乃吾辈最大之作。莫被尺寸迷惑——此非凡量器毫无笨拙之态。\n\n完全充能攻击速度提升#{skill_color}#50%##，允许更快衔接后续打击。",

        --Hooked
        ["bm_melee_catch_info"] = "钩乃可靠工具，绝非火箭科学。原木握柄配刚钩看似朴素，却注定掀起腥风血雨。\n\n用途仅受限于你扭曲的想象：钩穿敌喉或拖拽残躯？\n\n锋芒所向，携凶入场。",

        --Syringe
        ["bm_melee_watson_info"] = "\"只疼一下就好，好吗？\"\n\n含有#{stats_positive}#毒素##，在#{skill_color}#4.5##秒内造成最多#{stats_positive}#135##点毒素伤害，并有概率使敌人失去行动能力。",

        --That oinky sploinky
        ["bm_melee_piggy_hammer_info"] = "呼噜。\n\n对特殊与精英敌人伤害提升#{skill_color}#100%##，成功命中时触发以下#{risk}#随机效果##之一：\n-#{skill_color}#12%##几率造成#{important_1}#流血##\n-#{skill_color}#7%##几率#{ghost_color}#电击麻痹##\n-#{skill_color}#5%##几率造成#{stats_positive}#中毒##\n-#{skill_color}#1%##几率#{risk}#即死##", --Piggu

        --Knuckle Daggers, Push Daggers
        ["bm_melee_specialist_info"] = "双倍刃锋，双倍欢愉。\n\n持械时，每次连击第二刀起伤害提升#{skill_color}#2倍##。",



        --[[新的 --tra
                ["bm_melee_pattern_knife"] = "Attack with quick jabs or charge up by at least #{skill_color}#50%## for wider swings.",

                ["bm_melee_pattern_knife2"] = "Attack with wide swings. Strafing influences attack direction.", --Also works with "melee_clean", "melee_grip" and "melee_agave"

                ["bm_melee_pattern_ballistic"] = "Attack with quick jabs or charge up by at least #{skill_color}#50%## for wide swings and downward strikes. Strafing influences attack direction.",
                ["bm_melee_pattern_poker"] = "Attack with downward strikes or charge up by at least #{skill_color}#50%## to perform range extending jabs.",

                ["bm_melee_pattern_boxcutter"] = "Attack with wide swings.", --Also works with "melee_catch" and "melee_road"

                ["bm_melee_pattern_shield"] = "Attack with forward strikes or charge up by at least #{skill_color}#50%## for wide swings.",

                ["bm_melee_pattern_briefcsae"] = "Attack with forward strikes or charge up by at least #{skill_color}#50%## for downward swings.",

                ["bm_melee_pattern_blunt"] = "Attack with downward strikes or charge up by at least #{skill_color}#50%## for wide swings.", --Also works with "melee_brick", "melee_happy" and "melee_cleaver"
                    ["bm_melee_pattern_blunt_90"] = "Attack with downward strikes or charge up by at least #{skill_color}#90%## for wide swings.",

                ["bm_melee_pattern_beardy"] = "Attack with downward strikes or charge up by at least #{skill_color}#50%## for wide swings. Strafing influences charged attack direction.",

                ["bm_melee_pattern_axe"] = "Attack with downward strikes.", --Also works with "melee_psycho" and "melee_pickaxe"

                ["bm_melee_pattern_cutter"] = "Attack with downward strikes or charge up by at least #{skill_color}#50%## to perform range extending jabs.",

                ["bm_melee_pattern_great"] = "Attack with downward strikes, strafe for wide swings or charge up by at least #{skill_color}#90%## to perform range extending jabs. Strafing influences attack direction.",
                    ["bm_melee_pattern_great_no_stab"] = "Attack with downward strikes or strafe for wide swings. Strafing influences attack direction.", -- Also works for "melee_cs"

                ["bm_melee_pattern_katana"] = "Attack with diagonal strikes or strafe for wide swings. Strafing influences attack direction.",

                ["bm_melee_pattern_fist"] = "Attack with quick jabs or charge up by at least #{skill_color}#50%## to perform a hook. Strafing influences attack direction.",

                ["bm_melee_pattern_boxing"] = "Attack with quick jabs or charge up by at least #{skill_color}#50%## to perform a left hook or a right uppercut. Strafing influences attack direction.",

                ["bm_melee_pattern_tiger"] = "Attack with right jabs or charge up by at least #{skill_color}#50%## to perform a left uppercut or a right hook. Strafing influences charged attack direction.",

                ["bm_melee_pattern_jab"] = "Attack with quick jabs.", --For anything that basically only has centered hitboxes like "melee_pitchfork", "melee_wing" and "melee_fight"

        --URSA/USMC KA-BAR
        ["bm_melee_kabar_info"] = "The URSA Knife is a hard wearing, indestructible fighting/utility knife dating back to 1942.\n\nBowie blade, serrated edge, no nonsense.\n\nA Classic.",
        --Krieger
        ["bm_melee_kampfmesser_info"] = "The official combat knife of the German Bundeswehr Armed Forces. This series of knives are manufactured to exacting ISO standards with substantially improved cutting edge capacity.\n\nGood choice for CQC.",
        --Berger
        ["bm_melee_gerber_info"] = "The Berger Combat Knife is a popular tactical knife with a folding clip point blade. Compact, light and high-tech materials makes for a fast and dangerous tool.",
        --Lambo
        ["bm_melee_rambo_info"] = "A survival knife with a heavy bowie blade. The length, sawtooth spine and centered tip works just as well in the wilderness as it does in close combat.",

        --Tomahawk
        ["bm_melee_tomahawk_info"] = "When you're in a situation where time is of the essence, you can't waste time wondering if you have the right tool for the heist.\nNo matter what's on the other side of that door or vault, you want a tool with the same single-minded determination as the robber wielding it.",
        --Becker Machete
        ["bm_melee_becker_info"] = "A specialized machete that smashes, bashes, prys, hammers and cuts.\nIt is equally powerful at lifting stubborn hinge pins, prying open doors or windows, and hammering out display cases as it is efficient at cutting police cable ties.",
        --Baton
        ["bm_melee_baton_info"] = "The most tactically sophisticated impact weapon currently available to law enforcement.\nTested by the most elite federal teams, it has proven itself virtually indestructible.",
            ["bm_melee_happy_info"] = "Joy's personal baton, for when code isn't enough.",
        --Shovel
        ["bm_melee_shovel_info"] = "The K.L.A.S. can be used for a variety of recreational purposes.\nIt can also be used as a weapon - use the edges and you'll be cutting through flesh and bone or use the flat to bludgeon some poor S.O.B. into an early grave.",

        --MONEY MONEY MONEY
        ["bm_melee_moneybundle_info"] = "L-O-D-S OF E-M-O-N-E\nWhat's that spell?\nLOADSAMONEY!\n\nProb'ly.\n\nWOP IT OUT!",
        --Fists
        ["bm_melee_fists_info"] = "You're no boxer, but you can still throw a pretty good punch.\nAll it takes is some strength, speed and timing and you'll land a striking blow in no time.",
        --& Knuckles
        ["bm_melee_brass_knuckles_info"] = "Knuckle style weapons have been used all over the world for hundreds of years.\nBrass knuckles concentrate the punch's force by directing it towards a harder and smaller area, increasing the chanecs of tissue disruption. Hit hard enough and you'll even fracture some bones.",

        --Lucille
        ["bm_melee_barbedwire_info"] = "There's no afterlife waiting for my sorry ass... and I'm just here... talking to a fucking baseball bat!\n\nDeals #{skill_color}#120## bleed damage over #{skill_color}#3## seconds.",

        --Bayonet
        ["bm_melee_bayonet_info"] = "A rugged bayonet, meant for mounting on the end of your rifle and thrusting it into the bodies of your foes.\n\nDoing that makes sense though. You'll just use it like a regular knife, won't you?",
        --Bullseye
        ["bm_melee_bullseye_info"] = "I don't even know what to say to be honest - this is not something you would bring to a fight unless you were some kind of psycho, right?\nI mean, this is intended for chopping logs and going camping, not robbing banks.\n\nRight?",
        --X46
        ["bm_melee_x46_info"] = "The X46 is a single 6\" piece of coated A2 steel in a partially serrated bowie blade configuration with a false top edge.\nIntergrated guard and glass breaker pommel tip.\nThe multi-purpose field design of this knife makes it as useful on the battlefield as it is in an emergency.",
        --Gunther
        ["bm_melee_dingdong_info"] = "A sledgehammer.\nA battering ram.\nA pry bar.\nAll three are essential breaching tools for heisters who need to get through doors quickly.\nThe Ding Dong combines these three tools into one package as tight as the crew.\n\nFully charged attacks come out #{skill_color}#25%## faster, allowing for a faster follow-up strike.",

        --Batshit insane
        ["bm_melee_bat_info"] = "A baseball bat, no more, no less.\n\nMeant for use in sport, you'll be using it for something much more sinister.\n\nFully charged attacks come out #{skill_color}#25%## faster, allowing for a faster follow-up strike.",
        --Machete
        ["bm_melee_machete_info"] = "You like hurting people, that's why you use this dirty, old machete.\nGaping wounds, crudely hacked-off limbs and the blood curdling screams of your enemies keep you going.\n\nTruly the weapon of a cruel, cruel heister.",
        --Fireaxe
        ["bm_melee_fireaxe_info"] = "Do you like hurting other people?\n\nIf you do, what better way to do it than with something intended to save lives! Show your victims the fire in your eyes as you save them from yourself in one quick chop.",
        --Briefcase
        ["bm_melee_briefcase_info"] = "Whatever may be inside, the briefcase itself is shockingly resilient.\n\nReduces incoming ranged damage by #{skill_color}#10%## while charging.",
            --Toasty
            ["bm_melee_toast"] = "Almir's Toast",
            ["bm_melee_toast_info"] = "Are ya hungry?\n\nReduces incoming ranged damage by #{skill_color}#10%## while charging.",

        --KA-BAR Tanto
        ["bm_melee_kabar_tanto_info"] = "The Tanto blade shape, of Asian influence, has a thick pointed blade that's good for penetration. This knife is designed for the toughest of tasks.",

        --UberHaxorNova
        ["bm_melee_toothbrush_info"] = "A small plastic toothbrush, sharpened into a make-shift shiv, ready to be driven into your next victim.",

        --Psycho Knife
        --["bm_melee_chef_info"] = "Whether you're an angry heister or a psycho bank robber, this hot-forged, laser sharpened chef knife in fine, stainless molybdenum steel will serve you for years.\n\nBy the way, did you know that the traditional chef's knife was originally intended to slice and disjoint large cuts of flesh?\n\nFully charged hits spread panic in a #{skill_color}#12## meter radius around you.",
        ["bm_melee_chef_info"] = "Not sure if this was used for chopping meat from the supermarket.\n\nFully charged hits spread panic in a #{skill_color}#12## meter radius around you.",

        --Trench Knife
        ["bm_melee_fairbair_info"] = "A favorite among British Commandos, the Trench Knife is great at inflicting slashing cuts. A very popular knife, it remains in use and production today.",
        --Swag
        ["bm_melee_swagger_info"] = "Issue commands, improve your public image or simply use it to administer corporeal punishment! The Swagger Stick is a must have accessory for any self-respecting leader. Old Blood and Guts carried one and his even had a hidden blade.",
        --FREEDOM ISN'T FREE
        ["bm_melee_freedom_info"] = "Thirteen stripes of red alternating with white, a blue rectangle in the canton, fifty small, white, five-pointed stars, a pinch of patriotism, two cups of freedom and a broken flag pole.\n\nVoilà - you have yourself a deadly weapon.",
        ["bm_melee_hammer_info"] = "The \"Carpenter’s Delight\" is Jacket’s favorite hammer. The hammer is the perfect tool to deliver blunt blows to people you don’t like.\n\nThe most common uses for hammers are to drive nails, fit parts, forge metal, and break apart objects, none of which Jacket cares for particularly much.",

        --OVERKILL Boxing Gloves
        ["bm_melee_boxing_gloves_info"] = "I didn't hear no bell.\n\nKills performed with the OVERKILL Boxing Gloves #{skill_color}#instantly refill your stamina.##",

        --A stick of lies
        ["bm_melee_shillelagh_info"] = "It's hard to determine the true origins of the shillelagh. How can you pinpoint the first time someone picked up a stout stick and brained someone else with it? And the shillelagh really hasn't evolved too much beyond that. Some prize blackthorn wood, while some might fill the head with molten lead.\n\nAt the end of the day, it really is just a bloody heavy stick that cracks skulls.",

        --Bottle
        ["bm_melee_whiskey_info"] = "There are several rules and regulations that a bottle of whiskey has to go through in order to be called a scotch whiskey. Having a hard bottle isn’t necessarily one of them, but that matters little to Bonnie, who sees an empty Rivertown Glen bottle as her favorite melee weapon.\n\nNeedless to say, it gives her enemies headaches for all the wrong reasons.",

        --Dragan's Cleaver
        ["bm_melee_meat_cleaver_info"] = "The cleaver is a kind of knife primarily used for cutting through meat and bone, but rather than using precise cuts the cleaver delivers powerful hammer-like blows that rend even the most durable flesh. Cleavers have a long history of butchering human beings as well as livestock.\n\nYou'll be doing the former.\n\nDeals #{important_1}#50%## less headshot damage in exchange for increased overall effectiveness against the body and limbs.",

        --Poker
        ["bm_melee_poker_info"] = "A long piece of iron with a pointy end is a fine implement for tending to smoldering embers, but it is also the perfect implement for causing havoc and extreme discomfort.\n\nIf you don’t believe us, ask your server for an ‘Edward II’.",
        --Tenderizer
        ["bm_melee_tenderizer_info"] = "While it was mainly designed for softening and flattening tough strips of steak, it has also proven useful for softening and flattening tough strips of cop.\n\nGoes great with a light hollandaise.",
        --Fork
        ["bm_melee_fork_info"] = "What’s the difference between a truckload of bowling balls and a truckload of dead dozers? You can’t unload a truckload of bowling balls with the Motherforker.\n\nEnjoy with pepper seasoning.",
        --Speng Bib
        ["bm_melee_spatula_info"] = "A melee weapon with a dual purpose – use it to smear a cop all across the road, and then let others use it to scoop up their remains.\n\nTake an extra napkin for this one.",

        --PIPPA NO
        ["bm_melee_mining_pick_info"] = "There's gold in 'dem 'der hills! And by hills we mean teeth. But, hills or teeth, nothing digs the gold out faster than a swinging spike of pig iron.\n\nDeals #{skill_color}#50%## more headshot damage.",
        --Ebay Seller
        ["bm_melee_scalper_info"] = "For the victor, it is the symbol of war, of power and of dominance.\n\nFor the loser, it is the symbol of a really, really bad haircut.",
        --NAOW THIS IS A KNOIFE
        ["bm_melee_bowie_info"] = "Nine inches of clip-point fighting steel. It's origins lie in the age of the classic pirate, but it was the famous Brawl of Carroll County (and a dozen bloodied men) that brought it wide-spread fame",
        --MY BRAND
        ["bm_melee_branding_iron_info"] = "It may have been designed to mark the thick hides of cattle for identification, but fire-heated iron is even more effective against the soft flesh of a deputy or marshall.",

        --Mic
        ["bm_melee_microphone_info"] = "\"Please speak clearly into the microphone.\"",
        --Mic Stand
        ["bm_melee_micstand_info"] = "Might as well use the stand the microphone came with.",
        --Nighty Night
        ["bm_melee_oldbaton_info"] = "#{stats_positive}#\"THE SAFEWORD IS 'POLICE BRUTALITY'!\"##",
        --Metal Detector
        ["bm_melee_detector_info"] = "You should probably leave this thing turned off.",

        --Croupier Rake
        ["bm_melee_croupier_rake_info"] = "An item for the sole use of pulling currency in? Perfect for you heisters! Show those pesky cops exactly why the house always wins.",
        --Switchblade Knife
        ["bm_melee_switchblade_info"] = "Designed for violence, deadly as a revolver - that's the switchblade!\n\nDeals #{skill_color}#200%## damage when attacking enemies from behind.",
        --Slot Lever
        ["bm_melee_slot_lever_info"] = "GIMME A JACKPOT!\n\nHas a #{skill_color}#5%## chance to deal #{skill_color}#10x## times the damage and knockdown.",
        --ZAP ZAP MOTHERFUCKER
        ["bm_melee_taser_info"] = "Exact sweet, electifiying revenge againsts those smug Tasers.\n\nElectrocutes and interrupts targets on touch when fully charged.",

        --Kunai
        ["bm_melee_cqc_info"] = "Even the mightiest of opponents will fall when touched a single time by this poison dipped Kunai Knife.\n\nContains an exotic poison that deals #{stats_positive}#120## poison damage and carries a #{skill_color}#50%## chance to interrupt every #{skill_color}#0.5## seconds over #{skill_color}#4## seconds.",

        --Tekko-Kagi
        ["bm_melee_tiger_info"] = "Originally used to scale walls and trees, these sharp claws swiftly turned into weapons when whoever wielded them was discovered.\n\nMelee attacks deal #{skill_color}#2x## damage every hit after the first while drawn.",
        --Empty Palm Kata
        ["bm_melee_fight_info"] = "Be water, my friend.\n\nParrying an enemy attack deals #{skill_color}#120## melee damage to them. This can be increased with skills.",
        --Katana
        ["bm_melee_katana_info"] = "The Shinsakuto-Katana is a masterpiece, but also freshly forged. It has not tasted blood and has no real heritage or history. It is simply waiting for a wielder with which to create that.\n\nFully charged attacks come out #{skill_color}#50%## faster, allowing for a faster follow-up slash.",
            ["bm_melee_raiden_info"] = "This is no #{important_1}#\"tool of justice\"## in your hands.\n\nFully charged attacks come out #{skill_color}#50%## faster, allowing for a faster follow-up slash.",
            ["bm_melee_thejobissnotyours_info"] = "This isn't even your sword.\n\nFully charged attacks come out #{skill_color}#50%## faster, allowing for a faster follow-up slash.",
            ["bm_melee_2077tkata_info"] = "Nano filament heated blade.\nThe purest essence of a katana, no add-ons, no modifications, only ripping hot steel.\n\nFully charged attacks #{heat_warm_color}#set enemies on fire,## dealing #{heat_warm_color}#120## fire damage over #{skill_color}#3## seconds.",

        --Ayy L-Maul
        ["bm_melee_alien_maul_info"] = "A hammer made to commemorate the launch of the Alienware Alpha.\n\nFully charged attacks come out #{skill_color}#25%## faster, allowing for a faster follow-up strike.",

        --Beardy
        ["bm_melee_beardy_info"] = "The Vikings emerged from the dark forests of the pagan North, and left a bloody trail of destruction from Iceland to Istanbul.\nTheir weapon was the two-handed bearded axe.",
        --Morningstar
        ["bm_melee_morning_info"] = "If the deep punctures from the spikes don't kill you, the catastrophic trauma from the blunt head certainly will.\nThis weapon left a swathe of mangled bodies on the medieval battlefield.\n\nDeals #{skill_color}#120## bleed damage over #{skill_color}#3## seconds.",
        --Greatsword
        ["bm_melee_great_info"] = "#{item_stage_2}#\"Try thrusting attack, but hole.\"##\n\nThe sword made famous by William Wallace.\nSix feet of razor-sharp steel, it was carried in a scabbard made from the skin of a tax-man.\n\nHow's that for sticking it to the authorities?",
            --Jebus
            ["bm_melee_jebus_info"] = "Light and #{item_stage_2}#dark##\n#{item_stage_2}#Black## and white.\n#{stats_positive}#Life## and #{important_1}#death##\n\nThe Binary Sword holds no middle ground as it turns your opponents #{important_1}#OFF##",
            --Headless Dozer Sword
            ["bm_melee_headless_sword_info"] = "A sword forged from nightmares.\n\nFully charged hits spread panic in a #{skill_color}#12## meter radius around you.",
                --Headless Dozer Hammer
                ["bm_melee_titham"] = "Headless Bulldozer's Hammer",
                ["bm_melee_titan_hammer_info"] = "A hammer forged from nightmares.\n\nFully charged hits spread panic in a #{skill_color}#12## meter radius around you.",
                --im not gaj
                ["bm_melee_goat_info"] = "\"It was too big to be called a sword. Massive, thick, heavy, and far too rough. Indeed, it was like a heap of raw iron.\"\n\nFully charged hits spread panic in a #{skill_color}#12## meter radius around you.",
            --Wt ring u got bithc?
            ["bm_melee_zweihander"] = "Flammenschwert",
            ["bm_melee_zweihander_info"] = "#{heat_warm_color}#\"Parry this.\"##\n\nA massive two-handed blade that's more akin to a polearm than a sword.\n\nParrying an enemy attack deals #{skill_color}#180## melee damage to them. This can be increased with skills.",
            ["bm_melee_broad"] = "Longsword",
            ["bm_melee_broad_info"] = "The signature weapon of knights.",
        --Buckler Shield
        ["bm_melee_buck_info"] = "In the right hands, the Buckler Shield was as much a weapon as a means of defense.\nWorn on the forearm, it could be slammed into an enemy with enough force to knock them out of their breeches.\n\nReduces incoming ranged damage by #{skill_color}#10%## while charging.",

        --Bolt cutters
        ["bm_melee_cutters_info"] = "Your favorite serial killers need more than just an axe, a knife or a glove with razor fingers.\nThey need bolt cutters to quietly get into those places you thought were locked.\n\nWhere you thought you were safe...",

        --Natsumi
        ["bm_melee_boxcutter_info"] = "It may seem like a utilitarian tool but if this blade can cut through the tough-bastard vacuum-sealed plastic of packaging crates, it can deal with anything the cops might wrap themselves in.",

        --Selfie
        ["bm_melee_selfie_info"] = "As Hoxton said, \"look at that fucking berk with the selfie-stick. What a bellend. I bet it's strong, though. Y'know, I should take it off him and twat him with it. Back in a mo...\"",
        --Lara
        ["bm_melee_iceaxe_info"] = "When you're scaling the slick cliffs beneath Angel Falls, you need something that can gouge into the hard rock. When you're robbing banks in D.C., you need something that can gouge into the helmets of cops.\n\nDeals #{skill_color}#50%## more headshot damage.",
            ["bm_melee_iceaxe_gen_info"] = "Deals #{skill_color}#50%## more headshot damage.",
        --Dive
        ["bm_melee_pugio_info"] = "Simple and strong. Whether you're cutting throats, or cutting dolphins free of tangling fishing nets, it gets the job done. And it looks badass on your hip when you come swaggering out of the surf.",
        --Gator
        ["bm_melee_gator_info"] = "They say you can last three weeks without food, and three days without water, but in a hostile environment you won't last three hours without a good blade at your side.",

        --Pitch fork
        ["bm_melee_pitch_info"] = "Bidents, tridents, who cares? They're basically pitch forks. If Poseidon and Lucifer can use them, so can we.\n\nSprinting forwards starts a sprint charge that deals #{skill_color}#45## damage every #{skill_color}#0.4## seconds to targets in front of you. This can be increased with skills.\n\nHitting an enemy while sprint charging drains #{important_1}#15%## of your max stamina; a killing blow gives back #{skill_color}#10%.##\n\n#{important_1}#You cannot parry enemy attacks, even when not sprint charging.##",
            ["bm_melee_number_3_info"] = "\"If you would kill for your ideals, then surely you are ready to die for them!\"\n\nSprinting forwards starts a sprint charge that deals #{skill_color}#45## damage every #{skill_color}#0.4## seconds to targets in front of you. This can be increased with skills.\n\nHitting an enemy while sprint charging drains #{important_1}#15%## of your max stamina; a killing blow gives back #{skill_color}#10%.##\n\n#{important_1}#You cannot parry enemy attacks, even when not sprint charging.##",
            ["bm_melee_charge_info"] = "Sprinting forwards starts a sprint charge that deals #{skill_color}#45## damage every #{skill_color}#0.4## seconds to targets in front of you. This can be increased with skills.\n\nHitting an enemy while sprint charging drains #{important_1}#15%## of your max stamina; a killing blow gives back #{skill_color}#10%.##\n\n#{important_1}#You cannot parry enemy attacks, even when not sprint charging.##",
        --BONK
        ["bm_melee_scoutknife_info"] = "Don't let the rusty and worn appearance turn you off. A knife is always a knife - and some say an old knife ages just like a good wine (no one has probably ever said that). Try it out and you'll see things will bleed.",
        --Shears
        ["bm_melee_shawn_info"] = "Did you know that Sheep shearing is considered a sport? Maybe we should invent a new sport: cop shearing? No? Why not? Whatever... use them however you see fit, I guess...",
        --Crook
        ["bm_melee_stick"] = "Shepherd's Crook",
        ["bm_melee_stick_info"] = "Tired after a long heist? Want to look old and wise? Maybe smash a cop's face in? The Shepherd's cane can do it all.\n\nFully charged attacks come out #{skill_color}#25%## faster, allowing for a faster follow-up strike.",

        --Pounder Nailgun
        ["bm_melee_nin_info"] = "The Pounder, Wolf's favorite nailgun. \n\nWhen people ask about the name, Wolf is quick to correct it to \"The Punder\" and as they say that he screams: \"Nailed it!\"\n\nFires nails which have a short effective range and instant travel. Still counts as a melee kill.",
            ["bm_melee_thebestweapon_info"] = "#{stats_positive}#The best weapon in the game.##",

        --Ballistic Knives
        ["bm_melee_ballistic_info"] = "Jimmy isn't the kind of guy that thinks less is more, which is why he has a twin set of Specialist knives.\n\nMelee attacks deal #{skill_color}#2x## damage every hit after the first while drawn.",

        --ALSO ZAP ZAP MOTHERFUCKER
        ["bm_melee_zeus_info"] = "A pair of homebrew electric knuckle dusters that electrocutes and interrupts targets on touch when fully charged.",

        --Wing Butterfly Knife
        ["bm_melee_wing_info"] = "Goes great with a disguise kit!\n\nDeals #{skill_color}#400%## damage when attacking enemies from behind.",

        --PICKLE
        ["bm_melee_road_info"] = "The Chain Whip is Rust's melee weapon of choice, being a fan of old school pain-inducing instruments.\nThe actual Chain Whip itself was bought, not stolen, by Rust at a hardware store. He felt that a tool this important was worth paying for. It provides a certain classy touch to the whooshing sound it makes as it's whipping across yet another face.",

        --ROAMING FROTHING MADNESS
        ["bm_melee_cs_info"] = "Rip and tear, until it is done.\n\nDeals #{skill_color}#30## damage every #{skill_color}#0.25## seconds to targets in front of you while charging. This can be increased with skills.\n\n#{important_1}#Cannot parry enemy attacks.##",

        --WHERE'S THE LEAK MA'AM?
        ["bm_melee_shock_info"] = "\"Would you kindly...\"",

        --YOU KNOW WHEN THAT HOTLINE RING
        ["bm_melee_brick_info"] = "Make no mistake - this isn't just any phone, this is the #{stat_maxed}#HOTLINE## #{skill_color}#8000X##, the height of communication in the 80's.\n\nHello, who's there?\nI just called to say...\n\nI hate you.",

        --OMG IT SPINS
        ["bm_melee_ostry_info"] = "Spiiiiiiiiiin.\n\nDeals #{skill_color}#18## damage every #{skill_color}#0.18## seconds to targets in front of you while charging. This can be increased with skills.\n\n#{important_1}#Cannot parry enemy attacks.##",

        --Pencil
        ["bm_melee_sword"] = "Pencil",
        ["bm_melee_sword_info"] = "\"John is a man of focus, commitment, sheer will... something you know very little about.\n\nI once saw him kill three men in a bar... with a pencil...\n\nWith a fucking pencil.\"",

        --Russian Machete
        ["bm_melee_oxide_info"] = "Groundbreaking design creates a trusty melee weapon.  It needed to be able to do machete work for the heavy vegetation areas as well as knife work for the camp. It also needed handle garrison labor.\nThe tool could be used for down pilots, field soldiers, and anyone else who needed a good field knife.",

        --Another Machete
        ["bm_melee_agave_info"] = "To take a life as a sicario is not only about killing - it's about intimidation. Something that leaves a print inside those who witness the mayhem. That's where Sangres' machete comes into play. Someone carrying something as deadly as a machete is probably insane enough to use it too.\n\nSangres named his machete \"El Verdugo\" - a fitting name for a fitting tool.",

        --Alabama Razor
        ["bm_melee_clean_info"] = "Give the cops that extra clean shave they need.\n\nDeals #{skill_color}#120## bleed damage over #{skill_color}#3## seconds.",

        --Kento's Tanto
        ["bm_melee_ohwell_info"] = "Along with the katana, the tanto was a staple of all samurai.\n\nThis belonged to Kento, though where he aquired from it is unknown.",

        --Spoon
        ["bm_melee_spoon_info"] = "Only a spoonful, right?\n\nFully charged attacks come out #{skill_color}#25%## faster, allowing for a faster follow-up strike.",
        --Gold Spoon
        ["bm_melee_spoon_gold_info"] = "Eat 'em up, Eat 'em up, Eat 'em up, Eat 'em up! \n\nHas a #{skill_color}#50%## chance to deal #{heat_warm_color}#120## fire damage and interrupt enemies over #{skill_color}#3## seconds.",
            ["bm_melee_fire_info"] = "Has a #{skill_color}#50%## chance to deal #{heat_warm_color}#120## fire damage and interrupt enemies over #{skill_color}#3## seconds.",

        --ADOBE FALSH(LITE)
        ["bm_melee_aziz_info"] = "\"I’m not really building a shelter, but I buyed like a ton of cans and some water now and also this brand new flash light. Cause when the world goes dark, you gotta have some kind light or you’ll be dead with in the hour. I promise you that!\"",

        --Chac
        ["bm_melee_chac_info"] = "Get into the rhythm with this maraca and shake up some skulls, literally.",

        --Sap
        ["bm_melee_sap_info"] = "The Leather Sap is a gentleman's weapon.\n\nA simple pat on the head and your foe goes down. Duke wields the Leather Sap with a certain grace and brutality that that sometimes goes overboard and inflicts more damage than needed.\n\nSo wield with caution - or not.",

        --Hockey Stick
        ["bm_melee_hockey_info"] = "A beautifully fashioned length of wood. Perfectly suited for smashing a puck into the net, and smashing the fuck out of teeth.\n\nFully charged attacks come out #{skill_color}#50%## faster, allowing for a faster follow-up strike.",

        --Ruler
        ["bm_melee_meter_info"] = "Our two handed great ruler is the biggest ruler we make. But don't let its size fool you, as there's nothing awkward or clumsy about this awesome ruler.\n\nFully charged attacks come out #{skill_color}#50%## faster, allowing for a faster follow-up strike.",

        --Hooked
        ["bm_melee_catch_info"] = "The Hook is a reliable tool and frankly its not rocket science. That raw wooden handle with a strong metal hook seems plain and simple enough, right? The Hook will guarantee to cause much mess.\n\nIt’s use is only limited by your own twisted imagination in how to get your enemies hooked. Impaling your opponents in the mouth or snagging their bodies? \n\nStay sharp, bring something nasty to the fight.",

        --Syringe
        ["bm_melee_watson_info"] = "\"It'll only hurt for a second, okay?\"\n\nContains an unknown concoction that deals #{stats_positive}#120## poison damage and carries a #{skill_color}#50%## chance to interrupt every #{skill_color}#0.5## seconds over #{skill_color}#4## seconds.",

        --That oinky sploinky
        ["bm_melee_piggy_hammer_info"] = "Oink.\n\nDeals #{skill_color}#100%## more damage to special and elite enemies and has a chance to deal one of the following #{risk}#random effects## upon a successful strike:\n-#{skill_color}#12%## chance to inflict #{important_1}#bleed##\n-#{skill_color}#7%## chance to #{ghost_color}#tase##\n-#{skill_color}#5%## chance to inflict #{stats_positive}#poison##\n-#{skill_color}#1%## chance to #{risk}#insta-kill##", --Piggu

        --Knuckle Daggers, Push Daggers
        ["bm_melee_specialist_info"] = "Twice the blades, twice the fun.\n\nMelee attacks deal #{skill_color}#2x## damage every hit after the first while drawn.",

        --]]


        -- We assets now--
        ["menu_asset_dinner_safe"] = "保险箱",
        ["menu_asset_bomb_inside_info"] = "内应信息",
        ["menu_asset_mad_cyborg_test_subject"] = "实验对象",

        -- Player Outfits--
        ["bm_suit_two_piece_sc"] = "两件套西装",
        ["bm_suit_two_piece_desc_sc"] = "经典而又优雅的一次抢劫。它丝毫不会影响你持械大喊\"趴在地上别动！\"时的犀利。\n\n若选择两件套西装，无论当前地图的默认时装是什么，你都会在进行劫案时身着两件套西装。",

        ["bm_suit_loud_suit"] = "战斗套装",
        ["bm_suit_loud_suit_desc"] = "这是一套会让你热的汗流浃背的战斗用套装。它非常轻便，能让你快速行动，且有着极高的实用性。是居家旅行、砸店抢劫、设施渗透的最佳选择。",

        ["bm_suit_jackal_track"] = "特别的礼物",
        ["bm_suit_jackal_track_desc"] = "一件特制的运动服，上面有胡狼的标志，还有一个VERITAS的变体标志。\n\n劫匪们收到了许多没有任何标记的盒子，盒子里都装着这件别致的运动服，但是胡狼非常肯定地表示他从未寄过甚至从未见过这些东西。\n我们无从得知这些东西从何而来。\n\n\n\n...但包裹里有张纸条：\n\n''##对那些富有奉献精神的人表示感谢。\nXOXO\n--S.N.##''\n\n",

        ["bm_suit_sunny"] = "阳光劫匪",
        ["bm_suit_sunny_desc"] = "有时候你只是想撸起袖子大干一场",

        ["bm_suit_pool"] = "博迪的破烂修理工制服",
        ["bm_suit_pool_desc"] = "一身破烂着装的修理工们眼里露出令人胆寒的目光......",

        ["bm_suit_prison"] = "囚服",
        ["bm_suit_prison_desc"] = "你已被逮捕入狱！",

        ["bm_suit_var_jumpsuit_flecktarn"] = "斑点迷彩服",
        ["bm_suit_var_jumpsuit_flecktarn_desc"] = "两个欧洲国家都在使用的经典迷彩服，它能轻松融入森林环境的能力增强了其在乡村地带的作战能力，但在城市地区这肯定是行不通的。",

        ["bm_suit_var_jumpsuit_flatgreen"] = "软黏绿",
        ["bm_suit_var_jumpsuit_flatgreen_desc"] = "据说这套衣服曾属于一个三人精神病罪犯组中的一员，是在一辆破损垃圾车旁找到的。据推测，这辆垃圾车被三人用于进行一场对GenSec运钞车的劫案，本次劫案中有多名SWAT死亡，还有许多人员受伤。而这些罪犯的身份依然是个谜。大多数证据都随着垃圾车的损坏被摧毁了，现场只留下了这件连身衣。",

        -- Color variations - Combat Harness（V14已核对并补译）
        ["bm_suit_var_loud_suit_default"] = "职业黑",
        ["bm_suit_var_loud_suit_default_desc"] = "两件式西装已经成了PAYDAY帮的标志：利落、时髦，还能融入人群，堪称经典。“等他妈的会儿！哪他妈的人群？！”一伙人再次开车去抢浑水仓库时，钱恩斯忍不住喊道。他只恨自己没早点想明白。",

        ["bm_suit_var_loud_suit_white"] = "冰霜白",
        ["bm_suit_var_loud_suit_white_desc"] = "吉米为“沸点”任务提供的装备，很快就被证明无法应付那里的严酷环境。不过吉米也不需要它，他还是更喜欢穿两件式西装。",

        ["bm_suit_var_loud_suit_red"] = "迷之红",
        ["bm_suit_var_loud_suit_red_desc"] = "战场上的红色很有意思：不是赶来救队友命的医疗兵，就是附近最危险的混蛋。你想当哪一种，自己决定。",

        ["bm_suit_var_loud_suit_green"] = "毒液绿",
        ["bm_suit_var_loud_suit_green_desc"] = "受够被掷弹兵欺负了？杰玛·麦克谢给你提供了一整套带毒的武器，现在该让这些条子知道谁才是真正的害虫克星。",

        ["bm_suit_var_loud_suit_blue"] = "警察蓝",
        ["bm_suit_var_loud_suit_blue_desc"] = "话说，条子们为什么不穿改良型联合战术背心？",

        ["bm_suit_var_loud_suit_purple"] = "时尚紫",
        ["bm_suit_var_loud_suit_purple_desc"] = "把它藏在改良型联合战术背心下面，给你这一身战术胡闹添点低调的时尚。",

        ["bm_suit_var_loud_suit_brown"] = "户外棕",
        ["bm_suit_var_loud_suit_brown_desc"] = "休斯顿真希望大家一直留在舒适的城市丛林里，那才是他最擅长的地方。可惜，乡下有太多钱等着赚了。",

        ["bm_suit_var_loud_suit_gorkagreen"] = "森林战术",
        ["bm_suit_var_loud_suit_gorkagreen_desc"] = "无论藏在森林里，还是藏在你搬运的钞票堆里，都很合适。",

        ["bm_suit_var_loud_suit_gorkaearth"] = "浑水战术",
        ["bm_suit_var_loud_suit_gorkaearth_desc"] = "浑水到底生产了多少种制服？照这么下去，他们都能开自己的时装品牌了。",

        ["bm_suit_var_loud_suit_gorkagrey"] = "都市战术",
        ["bm_suit_var_loud_suit_gorkagrey_desc"] = "现在走进银行时，没必要再特意穿西装了。反正新闻里到处都是你的脸。",

        ["bm_suit_var_loud_suit_gorkapurple"] = "紫色战术",
        ["bm_suit_var_loud_suit_gorkapurple_desc"] = "谁知道你什么时候就得在紫色丛林里抢上一票。",

        ["bm_suit_var_loud_suit_gorkasea"] = "海军战术",
        ["bm_suit_var_loud_suit_gorkasea_desc"] = "2011年贝恩提议抢游艇时，沃尔夫就搞来了这套装备。可惜，它们在仓库里吃了将近六年的灰。",
        -- Color variations - Sunny Side
        ["bm_suit_var_suit_sunny_default"] = "Casual Business",
        ["bm_suit_var_suit_sunny_default_desc"] = "Be the cheesy 90's action movie hero you've always aspired to be.",

        ["bm_suit_var_suit_sunny_skull"] = "Deadly Business",
        ["bm_suit_var_suit_sunny_skull_desc"] = "This little paintjob is what earned the Skulldozer his fearsome name. Show that it means nothing to you by reducing it to a simple decoration for your attire.",

        ["bm_suit_var_suit_sunny_red"] = "Bloody Business",
        ["bm_suit_var_suit_sunny_red_desc"] = "A Cloaker tied to a chair, the Alabama Razor, 'Troubles Always Inbound' playing... This shirt won't stay clean for long.",

        ["bm_suit_var_suit_sunny_blue"] = "Digital Business",
        ["bm_suit_var_suit_sunny_blue_desc"] = "Hackers are modern day wizards, able to do unimaginable things thanks to their sharp skills...  But hacks don't stop bullets. Ballistic vests do. So don't get too cocky and remember to protect yourself.",

        ["bm_suit_var_suit_sunny_green"] = "Greedy Business",
        ["bm_suit_var_suit_sunny_green_desc"] = "No matter the risk, you sweep the place clean out of all the loot. It's not even about money at that point, it's about staying true to yourself.",

        ["bm_suit_var_suit_sunny_yellow"] = "Sunshine Business",
        ["bm_suit_var_suit_sunny_yellow_desc"] = "Perfect for a romantic drive under the sun.\nWhile being chased by a dozen of police cars, of course.",

        ["bm_suit_var_suit_sunny_pink"] = "Smooth Business",
        ["bm_suit_var_suit_sunny_pink_desc"] = "Mr. Pink got lucky that Cabot's gang doesn't have color-coded attire.",

        ["bm_suit_var_suit_sunny_hawaii_black"] = "Miami Vacation",
        ["bm_suit_var_suit_sunny_hawaii_black_desc"] = "Wolf bought this stylish shirt way back when he heard that the Dentist is setting the gang up for the 'Hotline Miami' job. Who could have known that it would have nothing to do with Miami?",

        ["bm_suit_var_suit_sunny_hawaii_blue"] = "Cyber Vacation",
        ["bm_suit_var_suit_sunny_hawaii_blue_desc"] = "Joy is the kind of a person who would go far away for a vacation and just spend all of it playing videogames. 'Kids these days', Dallas thought, as he couldn't get her to enjoy playing pool, gazing at the sea, drinking unhealthy amounts of scotch and other old-fashioned vacation activities.",

        ["bm_suit_var_suit_sunny_hawaii_cyan"] = "Swimming Vacation",
        ["bm_suit_var_suit_sunny_hawaii_cyan_desc"] = "Sydney is an avid swimmer and has always been wondering why the Safehouse doesn't have a pool installed. Well, besides Aldstone having enough duties as is, swimming is not the most cherished hobby of the PAYDAY gang after the Green Bridge.",

        ["bm_suit_var_suit_sunny_hawaii_green"] = "Doghouse Vacation",
        ["bm_suit_var_suit_sunny_hawaii_green_desc"] = "Vlad enjoyed his time in Mexico greatly. New lands provided new opportunities, and he managed to expand fairly quickly, until one of his drug operations was hit all of sudden. The Federales were tipped by no one other than Buluc, who would become Vlad's main rival for a while. Good thing the PAYDAY gang is always on call.",

        ["bm_suit_var_suit_sunny_hawaii_orange"] = "Offshore Vacation",
        ["bm_suit_var_suit_sunny_hawaii_orange_desc"] = "That's it, you've made it. The White House job completed, all bad guys defeated, and your offshore spent on the greatest party ever. Where can we even go from here? \nEh, another bank heist won't hurt.",

        ["bm_suit_var_suit_sunny_hawaii_pink"] = "Dancing Vacation",
        ["bm_suit_var_suit_sunny_hawaii_pink_desc"] = "Chains doesn't often go on a vacation, but when he does, he lets himself all out. During his vacation around 2016, a video of his sleek dance moves went viral. He had to contact Bain in order to get it erased from the Internet forever.",

        ["bm_suit_var_suit_sunny_hawaii_red"] = "Far Vacation",
        ["bm_suit_var_suit_sunny_hawaii_red_desc"] = "Jimmy loves to tell a story of his nice tropical vacation interrupted by an army of genetically enhanced super soldiers. Sounds like one of his coke-induced fairy tales, but after the AKAN heist... Who even knows?",

        ["bm_suit_var_suit_sunny_payne"] = "Painless Vacation",
        ["bm_suit_var_suit_sunny_payne_desc"] = "During his vacation to Sao Paulo, Wolf decided to buy this shirt, but was given it for free instead, apparently as a sign of gratitude for what he had done for the city.\nWolf was confused because he had never been to Brazil.",

        ["bm_suit_var_suit_sunny_vice"] = "Viceless Vacation",
        ["bm_suit_var_suit_sunny_vice_desc"] = "You can't make Sangres wear anything but a flashy shirt no matter the occasion. As the most dangerous criminals gather round, all sharply dressed, Sangres comes in an old, worn out shirt he got on a garage sale in the city of Vice.",

        ["bm_suit_var_suit_sunny_security_red"] = "Red Bodyguard",
        ["bm_suit_var_suit_sunny_security_red_desc"] = "An elite member of Sosa's security. Ernesto Sosa thought he had it all. A big mansion, a reliable business and a robust security ensuring his safety. The world is his... Yet, the history is bound to repeat itself.",

        ["bm_suit_var_suit_sunny_security_purple"] = "Purple Bodyguard",
        ["bm_suit_var_suit_sunny_security_purple_desc"] = "An elite member of Sosa's security. 24/7 surveillance by drones and well coordinated guard shifts. Sosa's mansion is impenetrable. If only someone bothered to check the latest batch of yayo...",

        ["bm_suit_var_suit_sunny_soprano"] = "Mafia Business",
        ["bm_suit_var_suit_sunny_soprano_desc"] = "Although the mafia is not even close to the PAYDAY gang, but it is worth paying tribute to them - their style is excellent even in everyday life.",
        -- Color variations - Prison Suit
        ["bm_suit_var_suit_prison_default"] = "The Fugitive",
        ["bm_suit_var_suit_prison_default_desc"] = "The robes that have changed Hoxton forever. He was sure he burned this relic of the grim past along with the old safehouse, but somehow it found its way to the new one.",

        ["bm_suit_var_suit_prison_repairman"] = "The 31st",
        ["bm_suit_var_suit_prison_repairman_desc"] = "Ever wondered whose been setting up your spy cameras?\n\nWell, you can keep wondering, but at least you'll know what they're wearing.",

        ["bm_suit_var_suit_prison_comedy"] = "The Felon",
        ["bm_suit_var_suit_prison_comedy_desc"] = "The robes of Chins of the Paycheck Crew (in)fame. He almost made off with $225 from the Pear Store cash register, but was caught and sent to the custody. Thankfully, Chin's crewmates took one of the PearBooks hostage and managed to trade it for him.",

        ["bm_suit_var_suit_prison_vaultboy"] = "The Dweller",
        ["bm_suit_var_suit_prison_vaultboy_desc"] = "Surprisingly, Bain has never been into 'end of the world' conspiracies, but after the Meltdown heist he started building a small underground bomb shelter. Because you know. War.",

        ["bm_suit_var_suit_prison_janitor"] = "The Janitor",
        ["bm_suit_var_suit_prison_janitor_desc"] = "There are rumors going around the criminal underworld that OMNIA is conducting some top secret experiments. Stuff that would surpass even the likes of the legendary Henry's Rock. Even OMNIA's janitors have to sign a contract and be kept under control.",

        ["bm_suit_var_suit_prison_subject"] = "The Subject",
        ["bm_suit_var_suit_prison_subject_desc"] = "Jimmy got these off the test subjects before escaping from the AKAN's lab. Just in case those fatigues were the secret behind their outstanding abilities. Let's find out.",

        -- Weapon Colors
        ["bm_wskn_resmod_blackgold"] = "Black Gold",
        ["bm_wskn_resmod_cleangold"] = "Clean Gold",
        ["bm_wskn_resmod_imissfauna"] = "Ceres Gold",
        ["bm_wskn_resmod_imissfauna_desc"] = "Mother Nature would never betray you... right?",
        ["bm_wskn_resmod_uuuuu"] = "Gothic Ceres Gold",
        ["bm_wskn_resmod_uuuuu_desc"] = "Nature is kind of dark and beautiful at the same time, right?",
        ["bm_wskn_resmod_ownthiscity"] = "Fleur Gold",
        ["bm_wskn_resmod_ownthiscity_desc"] = "It's our time now! Let's get this shit started!",
        ["bm_wskn_resmod_kindoffeel"] = "Abstract Dark Gold",
        ["bm_wskn_resmod_kindoffeel2"] = "Abstract Light Gold",
        ["bm_wskn_resmod_insubstantial"] = "Phased Gold",
        ["bm_wskn_resmod_palmtop"] = "Tiger Gold",
        ["bm_wskn_resmod_palmtop_desc"] = "The thing you wish for the most, is something you'll never get.",
        ["bm_wskn_resmod_blacktiger"] = "Black Tiger Gold",
        ["bm_wskn_resmod_joe"] = "Exotic Gold",
        ["bm_wskn_resmod_blackexotic"] = "Black Exotic Gold",
        ["bm_wskn_resmod_lildonnie"] = "Pearl Gold",
        ["bm_wskn_resmod_quacko"] = "Blue Gold",
        ["bm_wskn_resmod_snake"] = "Liquid Gold",
        ["bm_wskn_resmod_camo"] = "Camo Gold",
        ["bm_wskn_resmod_camo2"] = "Haze Gold",
        ["bm_wskn_resmod_digital"] = "Digital Gold",
        ["bm_wskn_resmod_splinter"] = "Narva Gold",
        ["bm_wskn_resmod_urban"] = "Urban Gold",
        ["bm_wskn_resmod_dioxide"] = "Carbon Gold",
        ["bm_wskn_resmod_rat"] = "Splinter Gold",
        ["bm_wskn_resmod_ratdark"] = "Splinter Dark Gold",
        ["bm_wskn_resmod_rocker"] = "Static Gold",
        ["bm_wskn_resmod_shocker"] = "Static Dark Gold",
        ["bm_wskn_resmod_whitefire"] = "Flame Gold",
        ["bm_wskn_resmod_blackfire"] = "Flame Dark Gold",
        ["bm_wskn_resmod_topography"] = "Topography Gold",
        ["bm_wskn_resmod_2019"] = "Warfare Gold",
        ["bm_wskn_resmod_llenn"] = "Pink Devil",
        ["bm_wskn_resmod_llenn_desc"] = "This isn't exactly what I had in mind, but pink is pink.",
        ["bm_wskn_resmod_sugarhoneyicetea"] = "Zebra Gold",
        ["bm_wskn_resmod_blackzebra"] = "Black Zebra Gold",
        ["bm_wskn_resmod_charlotte"] = "Web Gold",
        ["bm_wskn_resmod_joker"] = "Laugh on Gold",
        ["bm_wskn_resmod_jokerw"] = "Laugh on White",

        ["menu_weapon_color_index_11"] = "Metal + Sights",
        ["menu_weapon_color_index_12"] = "Metal + Magazine",
        ["menu_weapon_color_index_13"] = "Metal + Sights + Magazine",

        -- Menu Buttons--
        ["bm_menu_btn_sell"] = "售出武器 ($price)",
        ["bm_menu_btn_buy_selected_weapon"] = "购买武器 ($price)",

		["menu_persecond_suffix_short"] = "/s",
		["menu_milliseconds_suffix_short"] = "ms", --milliseconds
		["menu_meters_suffix_short"] = "m", --meters			

        -- New menu stats--
        ["bm_menu_damage_shake"] = "抖动百分比",
        ["bm_menu_deflection"] = "血量减伤分数",
        ["bm_menu_regen_time"] = "回复所需时间",
        ["bm_menu_swap_speed"] = "切枪时间",
        --["bm_menu_magazine"] = "Capacity",
        ["bm_menu_standing_range"] = "衰减始距",
        ["bm_menu_moving_range"] = "衰减末距",

		--Throwables
		["bm_menu_damage_blast"] = "伤害 (爆炸)",
		["bm_menu_range_blast"] = "范围 (爆炸)",
		["bm_menu_time_blast"] = "持续时间 (爆炸)",
		["bm_menu_damage_impact"] = "伤害 (冲击)",
		["bm_menu_range_impact"] = "范围 (冲击)",
		["bm_menu_damage_pool"] = "伤害 (伤害池)",
		["bm_menu_range_pool"] = "范围 (伤害池)",
		["bm_menu_time_pool"] = "持续时间 (伤害池)",
		["bm_menu_damage_dot"] = "伤害 (DOT)",
		["bm_menu_range_dot"] = "范围 (DOT)",
		["bm_menu_time_dot"] = "持续时间 (DOT)",
		["bm_menu_cooldown_reduction"] = "捡弹冷却减少",		
        ["bm_menu_break_in"] = "破甲无敌帧",
        
        -- Special Armor Effect
        ["bm_menu_liberty_saves_me"] = "[##要害防护##]\n此护甲在人体要害部位增添了加厚甲板，受击时有##$armor_break_in%##的几率免疫破甲和##$hp_break_in%##的几率免疫致命伤害。",
        ["bm_menu_medic_armor_first_aid"] = "[##急救强化##]\n此护甲内部集成了高效的药物输送系统，急救包的回血量增加##$first_aid_upgrade##点。",
        ["bm_menu_medic_armor_doctor_bag"] = "[##持久医疗##]\n此护甲内置了一个医疗支持系统，医疗箱的持续时间延长##$doctor_bag_time##秒，首次回血量增加##$doctor_bag_mult%##。",
        ["bm_menu_throwable_add"] = "[##隐蔽口袋##]\n此护甲因小巧轻便而允许你在衣服内侧藏有更多口袋，非天赋投掷物携带量增加##45%##，增加量最少##1##个，最多##4##个。", --（不与万事通作用）
        ["bm_menu_stability_increase"] = "[##稳固射击##]\n此护甲采用了先进的支撑材料和可靠的设计，站定时武器稳定性提高##$real_standing%##，蹲伏时提高##$sta%##。",

        ["bm_menu_attack_speed"] = "攻击间隔",
        ["bm_menu_impact_delay"] = "攻击前摇",
        ["bm_menu_cleave"] = "扫击人数",  --tra --check  --测试发现应该指能同时砍死几个人，怎么命名有待商议

        ["bm_menu_stats_detection"] = "敏蔽负荷",  --累赘、负担
        ["bm_menu_stats_min_detection"] = "敏蔽负荷",
        ["bm_menu_stats_max_detection"] = "敏蔽负荷",
        ["bm_menu_stats_dash_limit"] = "侧闪次数限制 :",  --跟跑酷mod的侧闪控制有关

        ["bm_menu_pickup"] = "捡弹量",
        ["bm_menu_ads_speed"] = "瞄准时间",
        ["bm_menu_reload"] = "换弹时间",
        ["bm_menu_damage"] = "伤害", -- I gotta find out WHO KILLED MY DA- how to spoof the damage readout for melee ["bm_menu_damage"] = "Damage Max",
        ["bm_menu_damage_min"] = "最小伤害",

        -- Attachment type names--
        ["bm_menu_barrel_ext"] = "枪口",
        ["bm_menu_barrel_ext_plural"] = "枪口",
        ["bm_menu_foregrip"] = "护木",
        ["bm_menu_foregrip_plural"] = "护木",
        ["bm_menu_vertical_grip"] = "前握把",
        ["bm_menu_vertical_grip_plural"] = "前握把",
        ["bm_menu_bayonet"] = "刺刀",
        ["bm_menu_bayonet_plural"] = "刺刀",
        -- Spoof types--
        ["bm_menu_frame"] = "框架",
        ["bm_menu_whole_receiver"] = "机匣",
        ["bm_menu_shell_rack"] = "外壳机架",
        ["bm_menu_nozzle"] = "枪口",
        ["bm_menu_fuel"] = "燃料罐",
        ["bm_menu_cylinder"] = "弹筒",
        ["bm_menu_model"] = "样式",
        ["bm_menu_forebarrelgrip"] = "枪管&护木",
        ["bm_menu_riser"] = "镜桥",
        ["bm_menu_pump"] = "泵",
        ["bm_menu_sight_mount"] = "瞄具支架",  --check

        ["bm_menu_upotte_barrel"] = "枪管",
        ["bm_menu_upotte_foregrip"] = "护木",
        ["bm_menu_upotte_stock"] = "枪托",
        ["bm_menu_jiisuri_stock"] = "枪托",
        ["bm_menu_upotte_grip"] = "握把",

        ["bm_menu_ro_barrel"] = "枪管",
        ["bm_menu_ro_stock"] = "枪托",
        ["bm_menu_ro_modifier"] = "改件",
        ["bm_menu_ro_charm"] = "挂件",
        ["bm_menu_ro_grip"] = "握把",

        -- Weapon categories--
        ["menu_pistol"] = "手枪",
        ["menu_akimbo_pistol"] = "双持手枪",
        --
        ["menu_light_pis"] = "轻型手枪",
        ["menu_heavy_pis"] = "重型手枪",

        ["menu_shotgun"] = "霰弹枪",
        ["menu_akimbo_shotgun"] = "双持霰弹枪",
        --
        ["menu_light_shot"] = "自动霰弹枪",
        ["menu_heavy_shot"] = "轻型霰弹枪",
        ["menu_break_shot"] = "重型霰弹枪",

        ["menu_smg"] = "冲锋枪",
        ["menu_lmg"] = "机枪", -- s
        ["menu_minigun"] = "加特林", -- s
        ["menu_akimbo_smg"] = "双持冲锋枪",
        --
        ["menu_light_smg"] = "轻型冲锋枪",
        ["menu_heavy_smg"] = "重型冲锋枪",

        ["menu_assault_rifle"] = "突击步枪",
        ["menu_snp"] = "狙击步枪",
        ["menu_akimbo_assault_rifle"] = "双持突击步枪",
        --
        ["menu_light_ar"] = "轻型突击步枪",
        ["menu_heavy_ar"] = "重型突击步枪",
        ["menu_dmr_ar"] = "神枪手突击步枪",

        --
        ["menu_light_mg"] = "轻机枪",
        ["menu_heavy_mg"] = "重机枪",
        ["menu_miniguns"] = "加特林机枪",

        --
        ["menu_light_snp"] = "轻型狙击步枪",
        ["menu_heavy_snp"] = "重型狙击步枪",
        ["menu_antim_snp"] = "反器材狙击步枪",

        ["menu_wpn_special"] = "特殊武器",

        ["menu_flamethrower"] = "火焰喷射器",

        ["menu_grenade_launcher"] = "火箭筒/榴弹",

        ["menu_saw"] = "电锯",

        ["menu_bow"] = "弓",
        ["menu_crossbow"] = "弩",

        ["menu_unsupported"] = "未受支持",

        ["st_menu_value"] = "卖出可得：",

        ["st_menu_skill_use"] = "技能归属：",
        ["st_wpn_akimbo"] = "双持+",
        ["st_wpn_assault_rifle"] = "突击步枪",
        ["st_wpn_snp"] = "狙击步枪",
        ["st_wpn_pistol"] = "手枪",
        ["st_wpn_shotgun"] = "霰弹枪",
        ["st_wpn_smg"] = "冲锋枪",
        ["st_wpn_lmg"] = "机枪",
        ["st_wpn_minigun"] = "冲锋枪", -- check
        ["st_wpn_crossbow"] = "弩",
        ["st_wpn_bow"] = "弓",
        ["st_wpn_saw"] = "电锯",
        ["st_wpn_grenade_launcher"] = "火箭筒/榴弹",
        ["st_wpn_wpn_special"] = "特殊武器",
        ["st_wpn_flamethrower"] = "喷火器",

        ["st_menu_firemode"] = "开火模式：", -- tra consider
        ["st_menu_firemode_semi"] = "单发",
        ["st_menu_firemode_auto"] = "连发",
        ["st_menu_firemode_burst"] = "速射",
        ["st_menu_firemode_burst_slamfire"] = "撞击速射", -- V14: 已核对并更新
        ["st_menu_firemode_burst_fanning"] = "扳锤速射", -- V14: 已核对并更新
        ["st_menu_firemode_burst_rapidfire"] = "快速点射", -- V14: 已核对并更新
        ["st_menu_firemode_burst_autoburst"] = "自动连发", -- V14: 已核对并更新
        ["st_menu_firemode_volley"] = "齐射",

        ["menu_reticle_dmc_eotech"] = "TECopt 圆准星",
        ["menu_reticle_dmc_eotech_moa"] = "TECopt MOA瞄点",
        ["menu_reticle_dmc_eotech_seggs"] = "TECopt分段准星",
        ["menu_reticle_dmc_ebr_cqb"] = "旋涡EBR-CQB准星",
        ["menu_reticle_dmc_trijicon_chevron"] = "三角V型准星",
        ["menu_reticle_dmc_ncstar"] = "侦查十字准星",
        ["menu_reticle_dmc_lua"] = "Lua制造!",
        ["menu_reticle_dmc_dot_4x4"] = "小型瞄点",
        ["menu_reticle_dmc_dot_2x2"] = "超小型瞄点",
        ["menu_reticle_dmc_cross_holotherm"] = "SZ Holotherm",

        -- Blackmarket gui per-armor skill descriptions.
        ["bm_menu_armor_grinding_1"] = "无政府主义者每次回复的护甲值: #{skill_color}#$passive_armor_regen##",
        ["bm_menu_armor_grinding_2"] = "无政府主义者每次回复的护甲值: #{skill_color}#$passive_armor_regen## \n无政府主义者每次击中敌人回复的护甲值: #{skill_color}#$active_armor_regen##",
        --["bm_menu_dodge_grace"] = "成功闪避将使你获得#{skill_color}#$grace_bonus%##的无敌时间，最多#{skill_color}#300ms##。\n\n难度越高，受击无敌时间越短。", -- Bonus damage grace on dodge

        ["bm_menu_append_milliseconds"] = "ms",
        ["bm_menu_dodge_grace"] = "闪避额外无敌帧：#{skill_color}#$grace_bonus##\n",
        ["bm_menu_dodge_grace_cap"] = "闪避无敌帧被限制为 #{important_1}#$grace_bonus_cap## ，由于当前劫案的 ",
        ["bm_menu_dodge_grace_jp_cap"] = "#{important_1}#专家模式##选项",
        ["bm_menu_dodge_grace_both"] = " 和 ",
        ["bm_menu_dodge_grace_diff_cap"] = "#{risk}#$risk_level##风险等级 ",

        ["bm_menu_dash_grace"] = "侧闪时的无敌帧：#{skill_color}#$dash_grace##",  --tra
        ["bm_menu_dash_grace_dodge"] = "\n - 此时如果闪避条足够的话：#{skill_color}#$dash_grace_dodge##",

        ["bm_menu_armor_max_health_store_1"] = "前总统击杀存血量：#{skill_color}#$health_stored##",
        ["bm_menu_armor_max_health_store_2"] = "前总统击杀存血量：#{skill_color}#$health_stored##\n击杀护甲恢复速度加成：#{skill_color}#$regen_bonus%##"
    
        ,
        -- V14: dev-64bit localization additions.
        ["bm_wp_upg_o_1_1_nydar"] = "光学投影瞄具。\n#{risk}#1.1倍放大倍率。##",
        ["bm_wp_upg_o_1_6"] = "红点瞄具。\n#{risk}#1.6倍放大倍率。##",
        ["bm_wp_upg_o_1_6_tele"] = "望远瞄具。\n#{risk}#1.6倍放大倍率。##",
        ["bm_wp_upg_o_4_laser"] = "内置激光瞄准器的中距离瞄具。\n#{risk}#4倍放大倍率。##\n\n按#{skill_color}#$BTN_GADGET##开启或关闭激光。",
        ["bm_wp_upg_a_grenade_launcher_incendiary_spam_desc_sc"] = "受到撞击时释放半径为#{skill_color}#3.75##米的#{heat_warm_color}#火焰##，持续#{skill_color}#5##秒。\n火焰上的敌人每秒受到#{skill_color}#90##点伤害，并有概率被点燃，使多数敌人陷入恐慌，在#{skill_color}#3##秒内受到额外#{heat_warm_color}#180##点燃烧伤害。",
        ["bm_wp_upg_a_grenade_launcher_electric_spam_desc_sc"] = "受到撞击时释放#{ghost_color}#高压电流##，对#{skill_color}#5##米半径内的敌人造成#{skill_color}#300##点伤害，并使多数敌人#{ghost_color}#触电##。",
        ["bm_wp_upg_a_grenade_launcher_poison_spam_desc_sc"] = "受到撞击时释放一团#{stats_positive}#有毒气体##，蔓延半径#{skill_color}#6##米，气体持续#{skill_color}#5##秒。\n单次中毒在#{skill_color}#6.5##秒内造成最多#{skill_color}#195##点伤害，并使多数被波及的敌人#{stats_positive}#硬直一次##。\n\n#{risk}#同一片毒气对每名敌人只施加一次中毒。##",
        ["bm_ap_clip_sc_desc"] = "此武器每次以5发桥夹装填，#{skill_color}#可以穿透护甲、多名敌人、盾牌和薄墙。##",
        ["bm_ap_weapon_semi_slug_sc_desc"] = "#{skill_color}#可以穿透护甲、敌人、最大伤害射程内的盾牌和薄墙。##",
        ["bm_integral_suppressor_desc"] = "自带#{skill_color}#一体式消音器。##",
        ["bm_melee_pattern_briefcsae"] = "普通攻击为向前挥击，蓄力至少#{skill_color}#50%##后改为向下砸击。",
        ["bm_melee_cqc20_info"] = "#{risk}#吃我一击！##\n\n完全蓄力后击中活着的敌人，有#{skill_color}#100%##的概率触发定向爆炸，对落点#{skill_color}#2##米半径内的敌人造成#{risk}#720##点伤害。\n\n#{important_1}#蓄力速度不受技能影响。##",
        ["bm_melee_funder_strike_info"] = "#{skill_color}#“把那个罐子捡起来。”##\n\n临时拼装的电击棍，接触即可眩晕目标。\n\n#{skill_color}#命中时触电##，使多数敌人陷入眩晕；特殊和精英敌人需要完全蓄力才能被眩晕。\n#{important_1}#泰坦盾兵、泰坦电击兵、泰坦熊和队长免疫其眩晕效果。##",
        ["bm_melee_bonk_info"] = "可不是拿来做饭的……",
        ["bm_melee_bonk2_info"] = "#{risk}#大吉大利，今晚吃鸡！##\n\n有#{skill_color}#10%##的概率造成#{skill_color}#10倍##伤害与击倒效果。",
        ["bm_melee_klara"] = "焰形双手剑",
        ["bm_melee_klara_info"] = "#{important_1}#“招架这个试试！”##\n\n比起剑，这把巨大的双手剑更像一把长柄武器。\n\n招架敌人的攻击会对其造成#{skill_color}#360##点近战伤害，可以通过技能进一步提高。",
        ["bm_melee_sakura_dork_info"] = "当天送达的呆子，保证准时！\n\n完全蓄力后挥击即可召唤卡车桑。\n\n#{important_1}#蓄力速度不受技能影响。\n蓄力或攻击时无法奔跑。##",
        ["bm_wskn_resmod_shigu"] = "Signature绿",
        ["menu_weapon_color_index_14"] = "有机材质－下机匣",
        ["bm_menu_reserve"] = "备用弹匣",
        ["bm_menu_reserve_rounds"] = "备用子弹",
        ["bm_menu_armor_pickup_1"] = "你的捡弹量为通常水平的#{skill_color}#$armor_pickup##。",
    })
end)

Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Weapons_CSF", function(loc)
    LocalizationManager:add_localized_strings({
        ["bm_menu_bonus"] = "属性加成",
        ["steam_inventory_stat_boost"] = "属性加成",

        -- Safe House--
        ["dialog_safehouse_text"] = "你还没参观过安全屋\n\n不妨去看看，你可能会发现一些新东西！\n\n你现在想去看看吗？",

        ["bm_menu_custom_plural"] = "WEAPON ATTACHMENTS IN THE CUSTOM CATEGORY", -- unused?--

        ----Custom Weapon Mod Descriptions----

        -- Is there a reason these have to be down here? If not, I'll move them up with the others (custom weapons in their own section dw)--

        -- Triad Chi-Revolver [Custom]--
        ["bm_wp_wpn_fps_upg_triad_bullets_44normal_desc"] = "为什么你要用过时的普通弹药来装备真气左轮枪？\n弹药拾取量变为133%。",
        ["bm_wp_wpn_fps_upg_triad_bullets_44ap_desc"] = "用真气来炸穿护甲，盾牌与墙壁的感觉，真爽。\n以减少伤害为代价来获取穿甲，穿盾及穿墙的能力。",
        ["bm_wp_wpn_fps_upg_triad_bullets_44hollow_desc"] = "从未知来源获取的真气空尖弹。你唯一要知道的是这种弹药让你的后座力大增，然而基本上神挡杀神佛挡杀佛。\n该弹药类型极难通过捡弹补充。\n提高伤害，降低所有其他属性。\n弹药拾取量变为33%。",

        -- DECK-ARD [Custom]--
        ["bm_wp_wpn_fps_upg_deckard_ammo_damage_high_desc"] = "射击他们直到死透为止。\n最大化伤害的同时降低所有其他属性。\n可以击穿护甲，盾牌与墙壁。\n该弹药类型极难通过捡弹补充。\n弹药拾取量变为33%。",
        ["bm_wp_wpn_fps_upg_deckard_ammo_damage_med_desc"] = "射死他们。\n弹药拾取量变为133%。",

        -- Unknown Weapon--
        ["bm_wp_wpn_fps_ass_tilt_a_fuerte"] = "7.62毫米口径改装套件",
        ["bm_wp_wpn_fps_ass_tilt_a_fuerte_desc"] = "武器口径改装为7.62毫米，增加伤害和精准度的同时减少稳定性和射速。",

        -- MK18 Specialist [Custom]--
        ["bm_wp_wpn_fps_ass_mk18s_a_weak_desc"] = "使用先进的弹药，以牺牲弹量和稳定性来获得更高的伤害和精准度。",
        ["bm_wp_wpn_fps_ass_mk18s_vg_magwell"] = "马戈维尔握把",

        -- LVAR
        ["bm_wp_wpn_fps_ass_m4_usasoc_magazine_20"] = "20发金属弹匣",
        ["bm_wp_wpn_fps_ass_m4_usasoc_magazine_dd"] = "丹迪32发弹匣",
        ["bm_wp_wpn_fps_ass_m4_usasoc_magazine_xmag"] = "40发金属弹匣",
        ["bm_wp_wpn_fps_ass_m4_usasoc_magazine_mike4"] = "马格堡第三代战术弹匣(沙漠色)",
        ["bm_wp_wpn_fps_ass_m4_usasoc_magazine_pmag"] = "马格堡第三代战术弹匣(平地暗)",

        -- AR23 from HELLDIVERS 2
        ["bm_w_ar23"] = "AR-23 解放者",
        ["bm_w_ar23_desc"] = "超级地球武装部队的标准突击步枪，是对抗小型外星目标的均衡武器，但用于警匪交战它也表现出众，不容小觑。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#40%##的伤害。",--且爆头非队长单位可额外造成#{skill_color}#25%##的伤害。",
        ["bm_wp_wpn_fps_ass_ar23_optic"] = "穿甲解放者瞄具",

        -- Unknown Weapon--
        ["bm_wp_wpn_fps_pis_noodle_m_8"] = "扩容弹匣",
        ["bm_wp_wpn_fps_pis_noodle_m_10"] = "扩容容弹匣",

        -- Jackal SMG(these are unused though)--
        ["bm_wp_wpn_fps_upg_schakal_m_atai_desc"] = "把JACKAL冲锋枪改装成MASTIFF冲锋枪, 稳定性不如COYOTE冲锋枪，伤害不如JACKAL冲锋枪，但是它的子弹可以穿透盾牌和墙壁。",

        -- Unknown weapon--
        ["bm_wp_wpn_fps_upg_am_hollow_large_desc"] = "空尖弹在理论和实际上都可以对你的敌人造成巨大的伤口（伤害）。尽管空尖弹更难通过捡弹来获得，但是它们比普通弹药更精准，爆头伤害更高。",
        -- Unknown Weapon--
        ["bm_menu_weirdmagthing"] = "马戈维尔握把",

        -- Gecko 7.62--
        ["bm_wp_wpn_fps_ass_galil_m_drum"] = "75发弹鼓",

        -- Cavity 9mm--
        ["bm_wp_wpn_fps_smg_calico_body_full_desc"] = "改装成中等威力手枪。\n弹药拾取量变为80%",

        -- DP-28 [Custom]--
        ["bm_wp_wpn_fps_lmg_dp28_tripod_top_desc"] = "一个挂载弹药箱的三脚架。\n装备后移速减慢20%。",

        -- Arbiter--
        ["bm_wp_wpn_fps_gre_arbiter_o_smart_desc"] = "提供空爆功能的实验型瞄具。\n与燃烧弹药不兼容。", -- this weapon mod isn't vanilla though iirc--

        -- Itachi [Custom]--
        ["bm_wp_wpn_fps_upg_bajur_m_pants"] = "否",
        ["bm_wp_wpn_fps_upg_bajur_fg_dmr_desc"] = "将Itachi的上机匣改为.50 Beowulf变种，使得武器伤害极大提升，打在警察身上的弹孔也十倍大。\n降低精准度和威力以外的所有属性。",

        -- Union 5.56--
        ["bm_wp_corgi_b_short"] = "MSG枪管",

        -- Bipod--
        ["bm_sc_bipod_desc_pc"] = "在可用平面按#{skill_color}#$BTN_BIPOD##放置两脚架，再按一次收起。\n\n放置后，垂直后坐力减少#{skill_color}#50%##，水平后坐力减少#{skill_color}#75%##，有效射程增加#{skill_color}#30%##。\n\n#{item_stage_2}#额外选项位于恢复MOD的武器设置菜单。##",
        ["bm_sc_bipod_desc"] = "在可用平面按住#{skill_color}#$BTN_BIPOD##放置两脚架，再次按住收起。\n\n放置后，垂直后坐力减少#{skill_color}#50%##，水平后坐力减少#{skill_color}#75%##，有效射程增加#{skill_color}#30%##。\n\n#{item_stage_2}#额外选项位于恢复MOD的武器设置菜单。##",
        ["hud_hint_bipod_moving"] = "移动时无法放置",
        ["hud_hint_bipod_slide"] = "滑行时无法放置",
        ["hud_hint_bipod_air"] = "在空中无法放置",
        ["hud_hint_bipod_lean"] = "探头时无法放置",
        ["hud_hint_bipod_midstance"] = "改变姿势时无法放置",

        ["hud_interact_autumn_disable"] = "已被 秋日队长 禁用！",

        ["hud_assault_restored_down"] = "本波突击存活，恢复 1 倒地次数",
        ["hud_assault_remaining_single"] = "距恢复倒地次数还剩 1 波突击",
        ["hud_assault_remaining_plural"] = " 波突击后恢复倒地次数",

        -- String override for the stungun--
        --["bm_melee_taser_info"] = "完全蓄力后可以释放高压电击晕敌人。",  --abandoned

        -- Renamed default weapons and mods + descriptions-- --move all these to their respective weapons--

        ["bm_wp_pis_usp_b_match"] = "弗里曼套筒",
        ["bm_wp_1911_m_big"] = "骨灰盒弹匣",
        ["bm_wp_usp_m_big"] = "骨灰盒弹匣",
        ["bm_wp_upg_ass_ak_b_zastava"] = "长枪管",
        ["bm_wp_upg_ass_m4_b_beowulf"] = "Wolf枪管",
        ["bm_wp_p90_b_ninja"] = "忍者枪管",
        ["bm_wp_par_b_short"] = "压缩枪管", -- Comped Barrel

        ["menu_es_rep_upgrade"] = "", -- ???--

        ["bm_w_lemming"] = "5/7 AP手枪",

        ["bm_w_x_judge"] = "Judge & Jury", -- really wish weaponlib's right_only worked w/ the Judges so that we could have the 'right' one be the reinforced frame. a real shame.
        ["bm_w_x_shrew"] = "Barry & Paul",
        ["bm_w_x_1911"] = "Mustang & Sally", -- 这是COD7的双持柯尔特1911的名字，雕在套筒上的
        ["bm_w_tec9"] = "T3K城市作战冲锋枪",
        ["bm_w_x_tec9"] = "双持T3K城市作战冲锋枪",

        ["bm_wp_mp5_fg_mp5sd"] = "SPOOC护木",
        ["bm_wp_hs2000_sl_long"] = "精英套筒",
        ["bm_wp_vhs_b_sniper"] = "亢奋枪管",
        ["bm_w_r0991"] = "AR-15猎兔步枪", -- KILLING FLOOR2的突击兵开局武器
        ["bm_wp_vhs_b_silenced"] = "恶棍德拉甘枪管",
        ["bm_wp_wpn_fps_lmg_shuno_body_red"] = "红色枪身",
        ["bm_wp_g3_b_sniper"] = "狙击枪管",
        ["bm_wp_g3_b_short"] = "短枪管",
        ["bm_wp_g3_m_psg"] = "狙击弹匣",
        ["bm_wp_upg_i_g3sg1"] = "狙击弹匣",
        ["bm_wp_upg_i_g3sg1_desc"] = "搭配重枪管和高威力弹药，#{skill_color}#完全穿透护甲并可穿透盾牌##。内部部件采用更重的材料加固，#{important_1}#射速降低##，射击模式锁定为#{risk}#半自动##。",  -- V14: 已核对并更新
        ["bm_wp_g36_o_vintage_desc"] = "G36标配瞄具",
        -- ["bm_wp_shak12_body_vks"] = "加固枪身",

        ["bm_w_m590"] = "雷恩贝克890霰弹枪",
        ["bm_w_m590_desc"] = "在犯罪世界里最流行的霰弹枪的精神继承者又回来了！在保持了原版雷恩贝克霰弹枪的高伤害的同时，做了一些细节上的修改而使它的射速更快但是稳定性更差。",

        -- VMP HK416c Fixed Stock
        ["bm_wp_tecci_s_minicontra_alt"] = "SG固定枪托",

        --BO6 ASG-89
        ["bm_wp_upg_i_autousas"] = "久经战场的内部组件",  -- V14: 已核对并更新
        --Reinbeck M1
        ["bm_w_beck_desc"] = "在犯罪世界里最流行的霰弹枪又回来了，仍然在霰弹枪世界里拥有一席之地！最早在2011年的犯罪狂潮当中出现，这把霰弹枪被证明在近距离情况下非常可靠。",
        --肯德基的Thors Hammer AW-02套件
        ["re_kit_Daring"] = "生化危机套件",
        ["re_kit_Daring_desc"] = "\n#{heat_warm_color}#我一直在此恭候您，温特斯先生。##\n",

        -- Modifiers-- --Let me know if I'm safe to move these up, like the other stuff--
        ["bm_menu_bonus_concealment_p1"] = "少量灵活性加成，少量稳定性减少",
        ["bm_menu_bonus_concealment_p1_mod"] = "少量灵活性加成",
        ["bm_menu_bonus_concealment_p2"] = "大量灵活性加成，大量稳定性减少",
        ["bm_menu_bonus_concealment_p2_mod"] = "大量灵活性加成",
        ["bm_menu_bonus_concealment_p3"] = "极大量灵活性加成，极大量稳定性减少",
        ["bm_menu_bonus_concealment_p3_mod"] = "极大量灵活性加成",
        ["bm_menu_bonus_spread_p1"] = "少量精准度加成，少量稳定性减少",
        ["bm_menu_bonus_spread_p1_mod"] = "少量精准度加成",
        ["bm_menu_bonus_spread_n1"] = "极大量稳定性加成，极大量精准度减少",
        ["bm_menu_bonus_recoil_p3_mod"] = "极大量稳定性加成",
        ["bm_menu_bonus_recoil_p1"] = "少量稳定性加成，少量精准度减少",
        ["bm_menu_bonus_recoil_p1_mod"] = "少量稳定性加成",
        ["bm_menu_bonus_recoil_p2"] = "大量稳定性加成，大量精准度减少",
        ["bm_wp_upg_bonus_team_exp_money_p3_desc"] = "你和你的队友获得5%的额外经验。",
        ["bm_menu_spread"] = "精准度\n",
        ["bm_menu_recoil"] = "稳定性\n",
        ["bm_menu_concealment"] = "灵活性\n",  --灵活性
        ["bm_menu_bonus_spread_p2_mod"] = "大量精准度加成",
        ["bm_menu_bonus_spread_p3_mod"] = "极大量精准度加成",
        ["bm_menu_bonus_recoil_p2_mod"] = "大量稳定性加成",
        ["bm_wp_upg_bonus_team_money_exp_p1"] = "金钱奖励加成",
        ["bm_wp_upg_bonus_team_money_exp_p1_desc"] = "你和你的队友获得5%的额外金钱奖励。",

        ["bm_wp_upg_i_singlefire_desc"] = "#{important_1}#锁定##你的武器为\"#{skill_color}#单发射击##\"",
        ["bm_wp_upg_i_autofire_desc"] = "#{important_1}#锁定##你的武器为\"#{skill_color}#连发射击##\"",

        -- Fixed names --  -- 枪名变更 --
        ["bm_w_olympic"] = "Para步枪",
        ["bm_w_akmsu"] = "Krinkov步枪",
        ["bm_w_hajk"] = "CR 805B步枪",
        --[[["bm_w_l85a2"] = "女王之怒",
        ["bm_w_x_b92fs"] = "双持Bernetti 92x手枪",
        ["bm_w_x_g17"] = "双持Chimano 88s手枪",
        ["bm_w_x_g22c"] = "双持Chimano Customs手枪",
        ["bm_w_x_ppk"] = "双持Gruber Kurzes手枪",
        ["bm_w_x_packrat"] = "双持合约人M30Ls手枪",
        ["bm_w_x_pl14"] = "双持White Streaks手枪",
        ["bm_w_x_legacy"] = "双持M13s手枪",
        ["bm_w_x_maxim9"] = "双持Magnus 9s手枪",
        ["bm_w_maxim9"] = "Magnus 9s手枪",
        ["bm_w_x_g18c"] = "双持Chimano 18Cs手枪",
        ["bm_w_beer"] = "Bernetti 93R手枪",
        ["bm_w_czech"] = "CR 92手枪",--]]

        ["menu_akimbo_assault_rifle"] = "双持突击步枪",

        -- Perk Deck Throwables
        ["bm_grenade_copr_ability"] = "水蛭安瓿瓶",
        ["bm_grenade_damage_control"] = "修士酒壶",
        ["bm_grenade_smoke_screen_grenade_desc"] = "爆炸半径：#{skill_color}#6##米\n持续时间：#{skill_color}#12##秒\n引爆：静止#{skill_color}#1##秒后\n\n扔一颗烟雾弹，消失在烟幕中，让你的敌人更难瞄准你。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n\n烟幕内，你和队友的护甲恢复速度加快#{skill_color}#100%##，闪避点数至少为#{skill_color}#20##，闪避条每秒增加闪避点数的#{skill_color}#20%##。\n烟幕内敌人的精准度减少#{skill_color}#75%##。",

        --WEAPON & ATTACHMENT DESCRIPTIONS
        --[[ MANUFACTURERS ]]
                --In-Universe Manufacturer deets
                    --Crosskill/Corvus (Payday/OTWD) = Colt
                    --DSC [Defense System Crosskill] (PD2) = Saco Defense
                    --B-Team (PD2) = Ruger
                        --From that Mini-14 stock for the M14
                    --Simmons Armory (PD2) = Springfield Armory 
                        --same acronym lol
                    --Bernetti = Beretta
                    --Chimano/Stryk = Glock 
                    --SG = HK (Heckler Und Koch)
                    --Signature/FIK (PD2/OTWD + PD3) = Sig Sauer
                        --Signature = European Branches, FIK = American Branch?
                    --VF (OTWD + PD3) = FNH
                    --Lakner (PD2) = Walther
                    --Kang Arms (PD2) = Norinco
                    --Northwest (PD3) = China South Industries Group
                    --Touro = Taurus (lmao)
                    --LWI [Lion Weapon Inc.] (PD2) = Kel-Tec 
                        --LWI was Taken from the incredibly hard to read text on the right side of the SUB2000
                    --ITI (OTWD) = IMI/IWI
                    --CR/TKA (PD2/OTWD) = CZ
                    --TTO [Tecci Tactical Operations] (PD2) = Taran Tactical
                    --Ferino (OTWD) = Franchi
                    --Moretti (PD2) = Benelli(?)
                    --Stefan (PD2) = Steyr
                    --Wasp = Magpul
                        --idunno
                    --Repeater/Eaton (PD2/OTWD) = Winchester
                    --Rangehitter (PD2) = Marlin
                        --"Rangehitter" was bummed off it's original "Bernetti Rangehitter" name as "Bernetti"/Beretta doesn't make the SBL

                    ["manufacturer_colt"] = "Crosskill",
                    ["manufacturer_saco"] = "DSC",
                    ["manufacturer_springfield"] = "Simmons",
                    ["manufacturer_sigusa"] = "FIK",
                    ["manufacturer_keltec"] = "LWI",
                    ["manufacturer_winchester"] = "Eaton",
                    ["manufacturer_marlin"] = "Rangehitter",
                    ["manufacturer_swesson"] = "J&M",
                    ["manufacturer_ruger"] = "B-Team",

                    ["manufacturer_fnh"] = "VF",
                    ["manufacturer_sig"] = "Signature",
                    ["manufacturer_hk"] = "S&G",
                    ["manufacturer_walther"] = "Lakner",
                    ["manufacturer_steyr"] = "Stefan",
                    ["manufacturer_glock"] = "Chimano",

                    ["manufacturer_benelli"] = "Moretti",
                    ["manufacturer_franchi"] = "Ferino",
                    ["manufacturer_beretta"] = "Bernetti",

                    ["manufacturer_kalashnikov"] = "KU",
                        ["manufacturer_izhmash"] = "IZMHA",
                        ["manufacturer_baikal"] = "Argos",
                    ["manufacturer_tula"] = "IZMHA",
                    ["manufacturer_cz"] = "TKA",

                    ["manufacturer_imi"] = "ITI",

                    ["manufacturer_taurus"] = "Touro",

                    ["manufacturer_chinaindustries"] = "Northwest",
                    ["manufacturer_norinco"] = "Kang Arms",


        -- Throwables--
        ["bm_grenade_xmas_snowball_desc"] = "直击伤害：#{skill_color}#90##\n爆炸伤害：#{risk}#180##\n爆炸半径：#{skill_color}#1##米\n引爆：#{skill_color}#撞击时##\n恢复速度：每#{skill_color}#$regen##恢复1枚\n每个弹药盒减少冷却：#{skill_color}#$regen_t##\n\n沉进水里，再丢进冰箱，你就拥有了一件致命的投掷武器。就那么简单。",
        ["bm_concussion_desc"] = "爆炸半径：#{skill_color}#10##米\n晕眩敌人最长#{skill_color}#4##秒\n#{skill_color}#7##秒内敌人精准度减少#{skill_color}#50%##\n#{skill_color}#晕眩##范围内的所有敌人，#{important_1}#泰坦盾兵、泰坦熊和队长##除外。\n\n这个可爱的小玩意可以震瞎附近所有人的狗眼，给你额外的时间击杀他们。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_frag_desc"] = "伤害：#{risk}#$damage##\n爆炸半径：#{skill_color}#5.5##米\n引爆：#{skill_color}#3##秒后\n\n就是一颗高爆手榴弹，还有什么好说的？\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_dynamite_desc"] = "伤害：#{risk}#$damage##\n爆炸半径：#{skill_color}#5##米\n引爆：#{skill_color}#3##秒后\n\n不会到处滚动或弹跳，但是爆炸半径略低一点。\n设计是用来炸石头的，当然也可以用来炸人。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_frag_com_desc"] = "伤害：#{risk}#$damage##\n爆炸半径：#{skill_color}#5##米\n引爆：#{skill_color}#3##秒后\n\n就是一颗换了皮的高爆手榴弹，OVERKILL那性子没什么好说的。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_dada_com_desc"] = "伤害：#{risk}#$damage##\n爆炸半径：#{skill_color}#6##米\n引爆：#{skill_color}#3##秒后\n\n娃娃的外表炸弹的心，来自祖国母亲的爱。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_molotov_desc"] = "伤害（火焰）：#{skill_color}#10##秒内造成#{heat_warm_color}#1200##点伤害\n伤害（点燃）：#{skill_color}#3##秒内造成#{heat_warm_color}#180##点伤害\n爆炸伤害：#{risk}#30##\n爆炸半径：#{skill_color}#3##米\n火焰半径：#{skill_color}#3.75##米\n持续时间（火焰）：#{skill_color}#10##秒\n引爆：#{skill_color}#撞击物体##时\n有#{skill_color}#50%##的概率点燃敌人并使其陷入硬直。\n\n玻璃瓶、可燃液体与一块碎布的完美结合，简单而有效。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_fir_com_desc"] = "伤害（火焰）：#{skill_color}#12##秒内造成#{heat_warm_color}#1440##点伤害\n伤害（点燃）：#{skill_color}#3##秒内造成#{heat_warm_color}#180##点伤害\n爆炸伤害：#{risk}#120##\n爆炸半径：#{skill_color}#4.5##米\n火焰半径：#{skill_color}#3.75##米\n持续时间（火焰）：#{skill_color}#12##秒\n引爆：#{skill_color}#2.5##秒后\n有#{skill_color}#50%##的概率点燃敌人并使其陷入硬直。\n\n白磷手榴弹，适合反弹到敌人那边点燃他们。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_wpn_prj_ace_desc"] = "伤害：#{skill_color}#$damage##\n\n拥有锋利边缘的加重纸牌，金牌杀手口袋里的必备物品。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n#{skill_color}#可以回收；直接命中与击杀可触发斗士子技能树及近战天赋效果。##",
        ["bm_wpn_prj_four_desc"] = "伤害（击中）：#{skill_color}#$damage##\n伤害（毒素）： #{skill_color}#4##秒内造成#{stats_positive}#120##点伤害\n每#{skill_color}#0.5##秒有#{skill_color}#50%##的几率干扰敌人\n\n流星镖拥有悠久的充满血腥的历史，纯钢打造的淬毒武器是你面对的敌人最可怕的噩梦。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n#{skill_color}#可以回收；直接命中与击杀可触发斗士子技能树及近战天赋效果。##",
        ["bm_wpn_prj_target_desc"] = "伤害：#{skill_color}#$damage##\n\n精准而有效的无声杀人武器。兜里揣两把，干啥都不怕。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n#{skill_color}#可以回收；直接命中与击杀可触发斗士子技能树及近战天赋效果。##",
        ["bm_wpn_prj_jav_desc"] = "伤害：#{skill_color}#$damage##\n\n从远古时期开始，标枪就被证明是非常有效的武器，尽管它只是由一根木棍和一个尖头组成的。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n#{skill_color}#可以回收；直接命中与击杀可触发斗士子技能树及近战天赋效果。##",
        ["bm_wpn_prj_hur_desc"] = "伤害：#{skill_color}#$damage##\n\n他们说锋利的斧头永远是对的，所以一把飞斧当然不会错。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n#{skill_color}#可以回收；直接命中与击杀可触发斗士子技能树及近战天赋效果。##",
        ["bm_grenade_electric_desc"] = "伤害：#{ghost_color}#400##\n爆炸半径：#{skill_color}#8##米\n引爆：#{skill_color}#3##秒后\n\n比起普通的高爆手雷，电击手雷加了一点点调味料。雷电法王的珍藏。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_poison_gas_grenade"] = "蝰蛇-6 手雷",
        ["bm_grenade_poison_gas_grenade_desc"] = "单次中毒伤害：#{skill_color}#10.5##秒内造成#{stats_positive}#315##点伤害\n爆炸半径：#{skill_color}#6##米\n持续时间（毒雾）：#{skill_color}#12##秒\n引爆：静止#{skill_color}#1##秒后\n\n-有#{skill_color}#100%##的几率使范围内敌人中毒陷入硬直，但敌人不会反复中同一片毒雾的硬直\n-#{important_1}#盾兵、熊、医疗兵、掷弹兵和队长对毒雾带来的硬直效果免疫##\n\n这个实验性的生物武器只会释放针对特定基因型的大范围有毒气体，因此对你和你的队员无效。中毒的受害者会出现剧烈的咳嗽、恶心、呕吐等症状，甚至可以致命！除了那些最坚强的佼佼者......\n\n是老道劫匪的理想武器之一喵。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_poison_gas_grenade_desc_short"] = "单次中毒伤害：#{skill_color}#10.5##秒内造成#{stats_positive}#315##点伤害\n爆炸半径：#{skill_color}#6##米\n持续时间（毒雾）：#{skill_color}#12##秒\n引爆：静止#{skill_color}#1##秒后\n\n-有#{skill_color}#100%##的几率使范围内敌人中毒陷入硬直，但敌人不会反复中同一片毒雾的硬直\n-#{important_1}#盾兵、熊、医疗兵、掷弹兵和队长对毒雾带来的硬直效果免疫##\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",
        ["bm_grenade_sticky_grenade"] = "粘性手雷",
        ["bm_grenade_sticky_grenade_desc"] = "伤害：#{risk}#$damage##\n爆炸半径：#{skill_color}#5##米\n引爆：#{skill_color}#2.5##秒后\n\n可粘附在敌人身上或物体表面的投掷爆炸物。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。",

        ["bm_wp_wpn_fps_upg_scar_m203_buckshot"] = "40MM鹿弹",
        ["bm_wp_wpn_fps_upg_scar_m203_buckshot_desc"] = "每颗榴弹内装6颗超大号弹丸。\n总弹量：15\n伤害：360\n精准度：40\n有效射程：9米\n最大射程：18米",
        ["bm_wp_wpn_fps_upg_scar_m203_flechette"] = "40MM箭弹",
        ["bm_wp_wpn_fps_upg_scar_m203_flechette_desc"] = "每颗榴弹内装12枚箭弹。\n总弹量：20\n伤害：240\n精准度：50\n有效距离：11米\n最大射程：22米",

        ["bm_wp_wpn_fps_upg_g3m203_gre_buckshot"] = "40MM鹿弹",
        ["bm_wp_wpn_fps_upg_g3m203_gre_buckshot_desc"] = "每颗榴弹内装6颗超大号弹丸。\n总弹量：15\n伤害：360\n精准度：40\n有效射程：9米\n最大射程：18米",
        ["bm_wp_wpn_fps_upg_g3m203_gre_flechette"] = "40MM箭弹",
        ["bm_wp_wpn_fps_upg_g3m203_gre_flechette_desc"] = "每颗榴弹内装12枚箭弹。\n总弹量：20\n伤害：240\n精准度：50\n有效距离：11米\n最大射程：22米"
    
        ,
        -- V14: dev-64bit localization additions.
        ["bm_w_duke1911_desc"] = "#{important_1}#向国王致敬吧，宝贝！##",
        ["hud_hint_fatty"] = "负重过高，无法瞄准！",
        ["bm_grenade_xmas_snowball"] = "雪球",
        ["bm_grenade_molotov_desc_short"] = "爆炸伤害：#{heat_warm_color}#30##\n燃烧伤害：#{heat_warm_color}#3秒内180##\n爆炸半径：#{skill_color}#3米##\n引信：#{skill_color}#碰撞引爆##\n火焰区域伤害：#{heat_warm_color}#10秒内1200##\n火焰区域半径：#{skill_color}#3.75米##\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n－火焰区域有#{skill_color}#50%##的概率#{heat_warm_color}#引燃##敌人，使多数敌人陷入恐慌。",
        ["bm_grenade_fir_com_desc_short"] = "爆炸伤害：#{heat_warm_color}#120##\n爆炸半径：#{skill_color}#4.5米##\n引信：#{skill_color}#2.5秒##\n火焰区域伤害：#{heat_warm_color}#12秒内1440##\n火焰区域半径：#{skill_color}#3.75米##\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n－火焰区域有#{skill_color}#50%##的概率#{heat_warm_color}#引燃##敌人，使多数敌人陷入恐慌。",
        ["bm_wpn_prj_four_desc_short"] = "命中伤害：#{skill_color}#$damage##\n毒素伤害：#{stats_positive}#4秒内120##\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚。\n－#{skill_color}#可以回收##\n－#{risk}#直接###{skill_color}#命中和击杀会触发斗士子技能树中的近战技能及天赋效果##\n－每#{skill_color}#0.5秒##有#{skill_color}#50%##的概率眩晕多数敌人\n－#{important_1}#盾兵、熊、榴弹兵和队长免疫其眩晕效果。##",
        ["bm_wp_upg_i_krieg"] = "Krieg突击套件",
        ["bm_wp_upg_i_krieg_desc"] = "#{important_1}#移除连发模式##，并#{risk}#改变全自动射速。##",
        ["bm_maralohk_desc"] = "#{important_1}#VOULL NE XATA VOK, MARA LOHK?##",
        ["bm_wp_upg_i_m16a2_famas_desc"] = "将全自动模式改为改良的#{skill_color}#三连发模式##，并提高伤害。",
        ["bm_wp_upg_i_dredge"] = "Dredge连发套件",
        ["bm_wp_upg_i_dredge_desc"] = "将全自动模式改为高速#{skill_color}#六连发自动连射模式。##",
        ["bm_w_hailstorm_2006m"] = "Hailstorm-9",
        ["bm_w_hailstorm_rsh12"] = "Hailstorm-12",
        ["bm_wp_upg_unsuppressor"] = "使武器#{skill_color}#不再消音##，并#{risk}#提高敌人规避你瞄准的概率。##",
        ["bm_w_m200_iw"] = "黑百合",
        ["bm_speen_sc_desc"] = "深受卧底喜爱的手枪口径卡宾枪，不使用时可以折叠收纳，更易于隐藏。",
        ["bm_rsh12_sc_iw_desc"] = "三连发弹道手枪，采用三层弹膛结构实现快速三连射。\n\n#{skill_color}#可以穿透护甲、多名敌人和薄墙。##",
        ["bm_wp_peacemaker_rifle_stock_desc"] = "允许扳击锤速射时瞄准。",
        ["bm_sr1_sc_desc"] = "#{skill_color}#可穿透护甲造成75%的伤害。##",
        ["bm_gsh18_sc_desc"] = "#{skill_color}#可穿透护甲造成50%的伤害。##",
        ["bm_m1895_sc_desc"] = "19世纪末的七发左轮，也是少数能使用消音器的左轮之一。#{risk}#奇怪的是##，这把却配了六发弹巢。\n\n#{skill_color}#可以穿透护甲、多名敌人、最大伤害射程内的盾牌和薄墙。##\n\n可以#{skill_color}#扳击锤速射以提高射速##，代价是#{important_1}#后坐力增加、有效射程缩短且无法开镜瞄准。##",
        ["bm_af2011_sc_desc"] = "为纪念永恒经典问世一百周年而制造的手枪。现在拥有#{risk}#双倍枪管##！",
        ["bm_wp_upg_af2011_a_uno_desc"] = "改造内部结构，使两根枪管轮流射击，不再同时开火。",
        ["bm_triad_sc_desc"] = "#{skill_color}#可以穿透护甲、多名敌人、最大伤害射程内的盾牌和薄墙。##\n\n切换射击模式可让#{skill_color}#三根枪管同时开火##，代价是#{important_1}#后坐力与散布增加。##",
        ["bm_curve_sc_desc"] = "袖珍.380手枪，采用贴合人体曲线的外形以便隐藏，自带#{skill_color}#手电筒和激光模块##。\n\n#{stats_positive}#麻醉弹在4秒内每秒造成30点伤害。##",
        ["bm_wp_upg_i_aw443"] = "Atlas单兵防卫套件",
        ["bm_wp_upg_i_aw443_desc"] = "#{risk}#增加快慢机##，使武器能切换到#{skill_color}#每分钟800发的两连发模式##。",
        ["bm_tec9_sc_desc"] = "廉价、经典、射速高的冲锋枪，其可靠性已经得到美国东南部各路帮派和贩毒集团的充分检验。",
        ["ghosts_ripper_vfg"] = "#{item_stage_2}#这个梗来自《使命召唤：幽灵》：Ripper明明自带前握把，却还能再装一个，而且外观毫无变化。##",
        ["bm_wp_mg42_m_75"] = "75发弹鼓",
        ["bm_wp_mg42_m_75_desc"] = "采用把双腿塞进喷气引擎的同款技术，装入超出物理极限的子弹。",
        ["bm_wp_mg42_m_100"] = "100发弹鼓",
        ["bm_wp_mg42_m_100_desc"] = "采用把双腿塞进喷气引擎的同款技术，装入更多超出物理极限的子弹。",
        ["bm_mg3_sc_desc"] = "#{skill_color}#腰射时散布和后坐力更低。##",
        ["bm_wp_wpn_fps_upg_m1919a6_mag_ext"] = "125发弹箱",
        ["bm_wp_wpn_fps_upg_sigke7_mag50"] = "50发弹匣",
        ["bm_wp_upg_i_burstusas"] = "SystemsCorp内部组件",
        ["bm_wp_upg_i_burstusas_desc"] = "将射击模式锁定为#{skill_color}#每分钟800发##的#{risk}#三连发模式##。",
        ["bm_dp12_sc_desc"] = "以Raven紧凑且高容量的设计为基础，再增加一根枪管。此型号经过改装，#{skill_color}#两根枪管会同时开火。##",
        ["bm_wp_upg_i_patriot"] = "爱国者",
        ["bm_wp_wpn_fps_ass_bromeo2_xmag"] = "30发7.62×51毫米弹匣",
        ["bm_w_ar32_desc"] = "发射人道#{skill_color}#眩晕弹##的大容量突击步枪。关于致死事件的报道已被彻底辟谣。\n\n#{skill_color}#可穿透护甲##施加眩晕效果。\n#{skill_color}#眩晕弹可以使30米内的敌人失衡。##\n#{risk}#失衡效果的生效距离无法改变。##",
        ["bm_wp_ck_carbine_desc"] = "为近距离作战优化的紧凑型解放者。以#{important_1}#更大的散布##换取#{skill_color}#更高的射速##。",
        ["bm_mod3_sc_desc"] = "缩短尺寸、改善人机工效的Valkyria特殊改型，广泛用于芬兰湾俄罗斯沿岸地区的PMC武装冲突。\n\n自带#{skill_color}#一体式消音器##，并#{skill_color}#可穿透护甲造成25%的伤害##。",
        ["bm_wp_wpn_fps_ass_malima_xmag"] = "45发弹匣",
        ["bm_wp_wpn_fps_ass_noobtube_so_mw2"] = "MW2（2009）枪机",
        ["bm_wp_wpn_fps_ass_noobtube_so_mw3"] = "MW3（2011）枪机",
        ["bm_w_madsen_lar_desc"] = "二战后的丹麦战斗步枪，采用7.62×51毫米弹药，试图打开北约军队市场。\n\n#{skill_color}#可穿透护甲造成50%的伤害，并可穿透敌人。##",
        ["bm_w_r6_desc"] = "采用标志性杠杆结构、逐发装填的强力步枪，精准而威猛，适合中远距离作战。\n\n#{skill_color}#可以穿透护甲、多名敌人、盾牌和薄墙。##",
        ["bm_dl_sc_desc"] = "自带#{skill_color}#一体式消音器##，并#{skill_color}#可以穿透护甲、多名敌人、盾牌和薄墙。##",
        ["bm_wp_upg_a_dl_a_cyanide"] = "氰化物弹",
        ["bm_wp_upg_a_dl_a_cyanide_desc"] = "涂有氰化物的子弹，灵感来自一款传闻中的二战德国消音栓动步枪。\n\n子弹在#{skill_color}#命中5秒后造成350点伤害##。\n\n#{important_1}#不再造成额外爆头伤害，也无法穿透敌人。##",
        ["bm_dl_cyanide_desc"] = "#{stats_positive}#发射涂有氰化物的子弹，数秒后造成高额伤害##，并#{skill_color}#可以穿透护甲、盾牌和薄墙。##",
        ["bm_wp_upg_i_avt40_desc"] = "改装内部组件以实现#{risk}#全自动射击##。\n你还以为M308就已经够难控制了。",
        ["bm_w_gauss_gun_desc"] = "诞生于禁区的狙击步枪，采用电磁加速弹丸技术，仅在禁区内使用。\n\n#{skill_color}#可以穿透多名敌人、护甲、盾牌、泰坦盾牌和薄墙。##",
        ["bm_dart_sc_desc"] = "安静而灵活的武器，可以向毫无防备的目标发射高伤害飞镖。\n\n默认配备强力#{stats_positive}#毒镖##，也可换装#{ghost_color}#镇静镖##或#{stat_maxed}#复苏刺激镖##，应对各种挑战。",
        ["bm_w_toym16_sc_desc"] = "“室内禁止全自动。”\n\n#{risk}#与玩具刀和玩具1911一起装备可以让你获得138x5的能力！##",
        ["bm_w_toy1911_sc_desc"] = "“室内禁止全自动。”\n\n#{risk}#与玩具刀和玩具M16一起装备可以让你获得138x5的能力！##",
        ["bm_minecraft_bow_sc_desc"] = "发射箭矢的简易远程武器。\n\n按住#{skill_color}#$BTN_FIRE##拉弓，松开以射击。\n拉弓越接近完全蓄力，箭矢伤害和速度越高。\n\n按#{skill_color}#$BTN_AIM##取消拉弓。\n\n箭矢可以拾取回收。",
        ["bm_minecraft_bow_alpha_sc_desc"] = "无需蓄力，可以以手动按键的最快速度射击。\n\n箭矢可以拾取回收。",
        ["bm_w_tecci_ibuki"] = "呀！砰砰！",
        ["bm_w_ben_hoshino"] = "荷鲁斯之眼",
        ["bm_w_mg42_hinature"] = "终幕：毁灭者",
        ["bm_w_mg42_hinature_desc"] = "#{stat_maxed}#以无情的破坏力扫除违反校规者与堕落之徒。##",
        ["bm_w_m4_azusa"] = "EtOmniaVanitas",
        ["bm_w_m4_azusa_desc"] = "#{risk}#虚空的虚空，凡事都是虚空。##",
        ["bm_w_m4_saori"] = "阿里乌斯突击步枪",
        ["bm_w_c96_satsuki"] = "NKDelta",
        ["bm_w_mpx_yuuka"] = "逻辑",
        ["bm_w_x_mpx_yuuka"] = "逻辑与理性",
    })

    
        --[[ 
        WepNames Options
            1 = do nothing, use resmod default/in-universe names (i.e. Crosskill Operator, Bootleg)
            2 = same as 1, but no nicknames (i.e. Bootleg > SG 416c)
            3 = real names (i.e. SA 1911 Operator, HK 416c)
            4 = Vanilla names/use your own names
        ]]
        if weapon_names then
        if weapon_names <= 2 then --Resmod names
            LocalizationManager:add_localized_strings({

                --[[ PISTOLS ]]
                    --Gecko Pistol
                    ["bm_w_maxim9"] = "Magnus 9手枪",
                    ["bm_w_x_maxim9"] = "双持Magnus 9s手枪",
                    --Igor (APS)
                    ["bm_w_stech"] = "Igor Automatik手枪",
                    ["bm_w_x_stech"] = "双持Igor Automatiks手枪",
                    --Chimano Compact
                    ["bm_wp_pis_g26"] = "Chimano 26 Compact手枪",
                    ["bm_w_jowi"] = "双持Chimano 26 Compacts手枪",
                    --Glock 18c
                    ["bm_w_glock_18c"] = "Chimano 18C手枪",
                    ["bm_w_x_g18c"] = "双持Chimano 18Cs手枪",
                    --CZ 75
                    ["bm_w_czech"] = "CR 92手枪",
                    ["bm_w_x_czech"] = "双持CR 92s手枪",
                    --PPK (Gruber)
                    ["bm_w_ppk"] = "Gruber Kurz手枪",
                    ["bm_w_x_ppk"] = "双持Gruber Kurzes手枪",
                    --M13
                    ["bm_w_legacy"] = "M13手枪",
                    ["bm_w_x_legacy"] = "双持M13s手枪",
                    --Glock 17
                    ["bm_w_glock_17"] = "Chimano 88手枪",
                    ["bm_w_x_g17"] = "双持Chimano 88s手枪",
                    --Bernetti 9
                    ["bm_w_b92fs"] = "Bernetti 92手枪",
                    ["bm_w_x_b92fs"] = "双持Bernetti 92s手枪",
                    --White Streak
                    ["bm_w_pl14"] = "White Streak手枪",
                    ["bm_w_x_pl14"] = "双持White Streaks手枪",
                    --Holt 9mm
                    ["bm_w_holt"] = "Holt 9手枪",
                    ["bm_w_x_holt"] = "双持Holt 9s手枪",
                    --FMG-9
                    ["bm_w_fmg9"] = "Wasp DS-9手枪",
                    --93R
                    ["bm_w_beer"] = "Bernetti 93R手枪",
                    --Contractor Pistols
                    ["bm_w_packrat"] = "Contractor M30L手枪",
                    ["bm_w_x_packrat"] = "双持Contractor M30Ls手枪",
                    --Breech (Luger)
                    ["bm_w_breech"] = "Parabellum-08手枪",
                    --Chimano Custom
                    ["bm_w_g22c"] = "Chimano Custom手枪",
                    ["bm_w_x_g22c"] = "双持Chimano Customs手枪",
                    --Signature .40
                    ["bm_w_p226"] = "Signature .40手枪",
                    --LEO
                    ["bm_w_hs2000"] = "LEO-40手枪",
                    ["bm_wp_hs2000_sl_long"] = "Elite Slide",
                    --5/7 pistol
                    ["bm_w_lemming"] = "Acuto 5/7手枪",
                    ["bm_w_x_lemming"] = "Ultra & Violet",
                    --Baby Deagle--
                    ["bm_w_sparrow"] = "Sparrow 941手枪",
                    ["bm_w_x_sparrow"] = "Spike & Vicious",
                    --Crosskill
                    ["bm_w_colt_1911"] = "Crosskill Operator II手枪",
                    ["bm_w_x_1911"] = "Mustang & Sally",
                    ["bm_wp_1911_m_big"] = "Casket Magazine手枪",
                    --Crosskill Chunky
                    ["bm_w_m1911"] = "Crosskill A1手枪",
                    ["bm_w_x_m1911"] = "Price & MacTavish",
                    --Crosskill Guard
                    ["bm_w_shrew"] = "Crosskill Guard手枪",
                    ["bm_w_shrew_joshua"] = "A Light Shining in Darkness",
                    ["bm_w_x_shrew"] = "Barry & Paul",
                    --USP
                    ["bm_w_usp"] = "Interceptor-45手枪",
                    ["bm_w_x_usp"] = "双持Interceptor-45s手枪",
                    ["bm_wp_usp_m_big"] = "Casket Magazine",
                    ["bm_wp_pis_usp_b_match"] = "Freeman Slide",
                    --Model 54
                    ["bm_w_type54"] = "CC-33手枪",
                    ["bm_w_x_type54"] = "双持CC-33s手枪",
                    --Broomstick--
                    ["bm_w_c96"] = "Broomstick手枪",
                    ["bm_w_c96_dl44"] = "DL-44",
                    ["bm_wp_c96_nozzle"] = "BlasTech DL-44 Muzzle",
                    --Sub2000
                    ["bm_w_sub2000"] = "Cavity .40手枪",
                    --Deagle
                    ["bm_w_deagle"] = "沙漠之鹰",
                    ["bm_w_x_deagle"] = "双持沙漠之鹰",
                    --Kahn .357
                    ["bm_w_korth"] = "Kahn .357手枪",
                    ["bm_w_x_korth"] = "双持Kahn .357s手枪",
                    --Matever 2006m
                    ["bm_w_mateba"] = "Matever 9mm手枪", --:^)
                    ["bm_wp_2006m_b_short"] = "Tachikoma Barrel",
                    ["bm_wp_2006m_b_medium"] = "Togusa Barrel",
                    ["bm_wp_2006m_b_long"] = "Kusanagi Barrel",
                    ["bm_w_x_2006m"] = "双持Matevers手枪",
                    --Frenchman Model 87
                    ["bm_w_model3"] = "J&M Model 87手枪",
                    ["bm_w_x_model3"] = "双持Model 87s手枪",
                    --Raging bull
                    ["bm_w_raging_bull"] = "Bronco .44手枪",
                    ["bm_w_x_rage"] = "双持Bronco .44s手枪",
                    --Castigo
                    ["bm_w_chinchilla"] = "Castigo .44手枪",
                    ["bm_w_x_chinchilla"] = "双持Castigo .44s手枪",
                    --RUS-12
                    ["bm_w_rsh12"] = "RUS-12手枪",
                    --SAA/Peacemaker
                    ["bm_w_peacemaker"] = "Peacemaker .45LC手枪",
                    --CUSTOM PISTOLS
                        --ZiP 22
                        ["bm_w_zip22"] = "Zippy 3000手枪",
                        --Px4
                        ["bm_w_px4"] = "Bernetti Px4手枪",
                        --Browning Hi-Power
                        ["bm_w_hpb"] = "Hi-Power手枪",
                        --Browning Hi-Power (Mira)
                        --["bm_w_hpb"] = "Hi-Power",
                        --Walther P99
                        ["bm_w_p99"] = "Lakner G99手枪",
                        --Derringer
                        ["bm_w_derringer"] = "Derringer手枪",
                        --Automag .44
                        ["bm_w_amt"] = "Automag .44手枪",
                        --Colt Detective
                        ["bm_w_coltds"] = "Crosskill Investigator手枪",
                        --SIG P320
                        ["bm_w_papa320"] = "M19手枪",
                --[[ SMGs ]]
                    --Kobus 90--
                    ["bm_w_p90"] = "Project-90冲锋枪",
                    ["bm_w_x_p90"] = "双持Project-90s冲锋枪",
                    ["bm_wp_p90_b_ninja"] = "Ninja Barrel",
                    ["bm_wp_90_body_boxy"] = "OMNIA Assault Stock",
                    --Spec Ops
                    ["bm_w_mp7"] = "SpecOps-7冲锋枪",
                    --Tec-9
                    ["bm_w_tec9"] = "T3K Urban冲锋枪",
                    ["bm_w_x_tec9"] = "双持T3K Urbans冲锋枪",
                    --Heather
                    ["bm_w_sr2"] = "Heather-2M冲锋枪",
                    ["bm_w_x_sr2"] = "双持Heather-2Ms冲锋枪",
                    --CMP
                    ["bm_w_mp9"] = "CMP-9冲锋枪",
                    --Miyaka
                    ["bm_w_pm9"] = "Miyaka 9 Special冲锋枪",
                    --Micro Uzi
                    ["bm_w_baka"] = "Micro Uzi冲锋枪",
                    ["bm_w_x_baka"] = "双持Micro Uzis冲锋枪",
                    --Cobra/Skorpion
                    ["bm_w_scorpion"] = "Cobra冲锋枪",
                    ["bm_w_x_scorpion"] = "双持Cobras冲锋枪",
                    ["bm_wp_scorpion_m_extended"] = "Dual Magazines",
                    --Tatonka
                    ["bm_w_coal"] = "AK-19 Tatonka冲锋枪",
                    --AK Gen
                    ["bm_w_vityaz"] = "AK-19-01 Tasunka冲锋枪",
                    --Signature SMG
                    ["bm_w_shepheard"] = "Signature PC9冲锋枪",
                    --Compact-5/MP5
                    ["bm_w_mp5"] = "Compact-5冲锋枪",
                    ["bm_w_mp5sd"] = "Compact-5SD冲锋枪",
                    ["bm_w_mp5k"] = "Compact-5K冲锋枪",
                    ["bm_w_mp5k_pdw"] = "Compact-5K PDW冲锋枪",
                    ["bm_w_x_mp5"] = "双持Compact-5s冲锋枪",
                    ["bm_wp_mp5_fg_mp5sd"] = "SPOOC Foregrip",
                    --Swedish K
                    ["bm_w_m45"] = "Swedish K冲锋枪",
                    --Pachett/Sterling
                    ["bm_w_sterling"] = "Patchette L2A3冲锋枪",
                    ["bm_w_sterling_sd"] = "Patchette L34A1冲锋枪",
                    ["bm_w_sterling_pistol"] = "Patchette Mk. VII冲锋枪",
                    ["bm_w_sterling_e11"] = "E-11冲锋枪",
                    ["bm_wp_sterling_b_e11"] = "BlasTech E-11 Barrel",
                    --Uzi
                    ["bm_w_uzi"] = "Uzi冲锋枪",
                    --Chicago Typewriter
                    ["bm_w_m1928"] = "Chicago Typewriter冲锋枪",
                    --Mark 10
                    ["bm_w_mac10"] = "Mark 10冲锋枪",
                    ["bm_w_x_mac10"] = "双持Mark 10s冲锋枪",
                    --MP40
                    ["bm_w_erma"] = "MP 40冲锋枪",
                    --Jackal
                    ["bm_w_schakal"] = "Jackal冲锋枪",
                    --Kross Vertex
                    ["bm_w_polymer"] = "Kross Vertex冲锋枪",
                    --CUSTOM SMGs
                        --Grendel R31
                        ["bm_w_r31"] = "Tanto .22冲锋枪",
                        --AR57
                        ["bm_w_alpha57_prim"] = "FSS Hurricane冲锋枪",
                        --LWRC
                        ["bm_w_smg45"] = "FT Striker .45冲锋枪",
                        --LWRC
                        ["bm_w_fang45"] = "Fang 45冲锋枪",
                        --Typhoon
                        ["bm_w_crysis3_typhoon"] = "CRYNET Typhoon冲锋枪",
                        --KSP 45
                        ["bm_w_ksp45"] = "KSP 45冲锋枪",
                        --LC10
                        ["bm_w_lc10"] = "LC10冲锋枪",
                --[[ MGs ]]
                    --Bootleg/HK416c
                    ["bm_w_tecci"] = "Bootlegger轻机枪",
                    --KSP/M249
                    ["bm_w_m249"] = "KSP-90轻机枪",
                    --ChainSAW
                    ["bm_w_kacchainsaw"] = "Campbell 74轻机枪",
                    --RPK
                    ["bm_w_rpk"] = "RPK轻机枪",
                    --Brenner 21/HK21
                    ["bm_w_hk21"] = "Brenner-21重机枪",
                    --M60
                    ["bm_w_m60"] = "M60重机枪",
                    --Ksp 58
                    ["bm_w_par"] = "KSP-58B重机枪",
                    ["bm_wp_par_b_short"] = "Comped Barrel",
                    --Buzzsaw/Mg42
                    ["bm_w_mg42"] = "Buzzsaw-42重机枪",
                    ["bm_w_mg42_dlt19"] = "DLT-19重机枪",
                    --Versteckt-51/HK51B
                    ["bm_w_hk51b"] = "Versteckt-51B轻机枪",
                    --Microgun
                    ["bm_wp_wpn_fps_lmg_shuno_body_red"] = "Red Body",
                    --CUSTOM MGs
                        ["bm_w_sig_xm250"] = "FIK MG277轻机枪",

                --[[ SHOTGUNS ]]
                    --Grimm
                    ["bm_w_basset"] = "格林姆 12G霰弹枪",
                    ["bm_w_x_basset"] = "格林姆兄弟 12G霰弹枪",
                    --Saiga
                    ["bm_w_saiga"] = "IZHMA 12G霰弹枪",
                    --AA12
                    ["bm_w_aa12"] = "Steakout 12G霰弹枪",
                    --Spas12
                    ["bm_w_spas12"] = "Predator 12G霰弹枪",
                    --Benelli
                    ["bm_w_benelli"] = "M1014 12G霰弹枪",
                    --Argos III
                    ["bm_w_ultima"] = "Argos III 12G霰弹枪",
                    --Street Sweeper
                    ["bm_w_striker"] = "Street Sweeper 12G霰弹枪",
                    --Goliath
                    ["bm_w_rota"] = "Goliath 12G霰弹枪",
                    --VD-12
                    ["bm_w_sko12"] = "VD-12G霰弹枪",
                    ["bm_w_x_sko12"] = "双持VD-12s霰弹枪",
                    --GSPS
                    ["bm_w_m37"] = "GSPS 12G霰弹枪",
                    --Supernova
                    ["bm_w_supernova"] = "Deimos 12G霰弹枪",
                    --Loco
                    ["bm_w_serbu"] = "Locomotive 12G霰弹枪",
                    --Reinfeld 88
                    ["bm_w_m1897"] = "Repeater 1897 12G霰弹枪",
                    --Mosconi 12g
                    ["bm_w_m590"] = "Mosconi Tactical 12G霰弹枪",
                    --R870
                    ["bm_w_r870"] = "Reinfeld 880 12G霰弹枪",
                    --KSG
                    ["bm_w_ksg"] = "Raven 12G霰弹枪",
                    --Breaker 10g
                    ["bm_w_boot"] = "Breaker 10G霰弹枪",
                    --Claire Angélique Florette du Bertrand
                    ["bm_w_coach"] = "Claire S/S 12G霰弹枪",
                    --Mosconi
                    ["bm_w_huntsman"] = "Mosconi S/S 12G霰弹枪",
                    --Judge
                    ["bm_w_judge"] = "The Judge .410霰弹枪",
                    ["bm_w_x_judge"] = "Judge & Jury", --really wish weaponlib's right_only worked w/ the Judges so that we could have the 'right' one be the reinforced frame. a real shame.
                    --Joceline
                    ["bm_w_b682"] = "Joceline O/U 12G霰弹枪",
                    --Custom Shotguns
                        --MW2023 Riveter
                        ["bm_w_riveter"] = "Riveter霰弹枪",
                        --MW2022 Vepr
                        ["bm_w_vecho"] = "KV Broadside霰弹枪",
                        --MW2023 Origin 12
                        ["bm_w_haymaker"] = "Haymaker霰弹枪",
                        --Doomstick
                        ["bm_w_quadbarrel"] = "Doomstick霰弹枪",
                        --Widowmaker TX
                        ["bm_wp_wpn_fps_shot_wmtx_mag_ext"] = "Extended Magazine",
                        ["bm_wp_wpn_fps_upg_wmtx_gastube_burst"] = "Burst Fire System",
                --[[ ARs ]]
                    --S552
                    ["bm_w_s552"] = "Commando 552步枪",
                    --M733/AMCAR
                    ["bm_w_amcar"] = "AM-CAR步枪",
                    --G36
                    ["bm_w_g36"] = "JP-36KV步枪",
                    ["bm_w_g36_k"] = "JP-36K步枪",
                    ["bm_w_g36_c"] = "JP-36C步枪",
                    ["bm_w_g36_v"] = "JP-36V步枪",
                    ["bm_w_g36_long"] = "JP-36步枪",
                    --VHS/Lion's Roar
                    ["bm_w_vhs"] = "Lion's Roar步枪",
                    ["bm_wp_vhs_b_sniper"] = "Hyper Barrel",
                    ["bm_wp_vhs_b_silenced"] = "Bad Dragan Barrel",
                    --Olympic/Para
                    ["bm_w_olympic"] = "Para-23步枪",
                    ["bm_w_x_olympic"] = "双持Para-23s步枪",
                    --TAR-21
                    ["bm_w_komodo"] = "Tempest-95步枪", --it's modeled after the X95, not the 21
                    --Famas
                    ["bm_w_famas"] = "Clarion 5.56步枪",
                    --M4/CAR-4
                    ["bm_w_m4"] = "CAR-4步枪",
                    ["bm_w_m4_mk12"] = "CAR-12 SPR步枪",
                    ["bm_w_m4_lr300"] = "TR-300步枪",
                    ["bm_wp_upg_ass_m4_b_beowulf"] = "Wolf Barrel",
                    ["bm_wp_upg_s_fixed"] = "CAR Fixed Stock",
                    --AK5
                    ["bm_w_ak5"] = "Ak 5步枪",
                    ["bm_w_ak5b"] = "Ak 5B步枪",
                    ["bm_w_ak5c"] = "Ak 5C步枪",
                    ["bm_w_ak5_fnc"] = "VF Carabine步枪",
                    --Union 5.56
                    ["bm_w_corgi"] = "Union 5.56步枪",
                    ["bm_wp_corgi_b_short"] = "MSG Barrel",
                    --UAR
                    ["bm_w_aug"] = "UAR A2步枪",
                    ["bm_w_aug_a3"] = "UAR A3步枪",
                    ["bm_w_aug_f90"] = "Raptor 90步枪",
                    ["bm_wp_upg_b_hbar"] = "Heavy Barrel",
                    --AK17
                    ["bm_w_ak12"] = "AK-17步枪",
                    --AK 5.45
                    ["bm_w_ak74"] = "AK 5.45步枪",
                    --CR 805
                    ["bm_w_hajk"] = "CR 805B步枪",
                    --AMR-16
                    ["bm_w_m16"] = "AMR-16步枪",
                    ["bm_w_m16a1"] = "AMR-16A1步枪",
                    --Queen's Wrath
                    ["bm_w_l85a2"] = "女王之怒 步枪",
                    --AK 7.62
                    ["bm_w_akm"] = "AK 7.62步枪",
                    ["bm_w_akm_gold"] = "Golden AK 7.62步枪",
                    ["bm_wp_upg_ass_ak_b_zastava"] = "Long Barrel",
                    --KETCHUPKNOB--
                    --ASPIRING POKEMON TRAINER, ASH KETCHNOV--
                    ["bm_w_groza"] = "OB-14st Byk-1步枪", --Hopefully less silly than its Ketchup name
                    --"OB-14st" being an awful combo of "Oblast" (a word for region/zone/area, as well as literally having BLAST in the name) and the "14" in "OTs-14"
                    --Although, a Russian word for "region/zone/area" followed up with a Polish word...
                    --Eh, whatever
                    --CHIKUBI
                    ["bm_w_tkb"] = "Rodion 3B步枪",
                    ["bm_wp_tkb_m_bakelite"] = "Siberian 15x3 Magazine",
                    --Krinkov
                    ["bm_w_akmsu"] = "Krinkov步枪",
                    --Akimbo Krinkov
                    ["bm_w_x_akmsu"] = "双持Krinkovs步枪",
                    --CUSTOM ARs
                        --BO6 CETME L
                        ["bm_w_modl"] = "Model L步枪",
                        --MW2023 ARX-200
                        ["bm_w_soa"] = "SOA Subverter步枪",
                        --QBZ-191
                        ["bm_w_pd3_qbz191"] = "Northwest B-9步枪",
                        --AN-94/92
                        ["bm_w_tilt"] = "KVK-99步枪",
                        --HK G36
                        ["bm_w_g36k"] = "JP36K步枪",
                        --SCAR-L
                        ["bm_w_scarl"] = "Eagle Light步枪",
                        --Valmet Rk.62
                        ["bm_w_rk62"] = "Velmer步枪",
                        --MW22 Honey Badger
                        ["bm_w_mcbravo"] = "Chimera步枪",
                        --AR-18
                        ["bm_w_ar18"] = "CAR-18步枪",
                        --FIK-22
                        ["bm_w_fik22"] = "FIK-22 TLR步枪", --why does this use the in-universe Sig name?
                        --ACR 2012
                        ["bm_w_acr_2012"] = "MCW-R步枪",
                        --MW2022 M4
                        ["bm_w_mike4_2022"] = "M4步枪",
                --[[ DMRs ]]
                    --Little Friend
                    ["bm_w_contraband"] = "Bigger Friend 7.62步枪",
                    ["bm_w_contraband_m16"] = "Little Friend 5.56步枪",
                    ["bm_w_contraband_mpx"] = "OMNIA PC9 9mm步枪",
                    --FAL
                    ["bm_w_fal"] = "Falcon 58步枪",
                    ["bm_w_fal_l1a1"] = "Falcon SLR步枪",
                    ["bm_w_fal_sa58"] = "Falcon 58 OSW步枪",
                    ["bm_w_fal_idf"] = "Falcon RMT步枪",
                    --ASS VAL
                    ["bm_w_asval"] = "Valkyria步枪",
                    --Galil
                    ["bm_w_galil"] = "Gecko 7.62步枪",
                    ["bm_w_galil_galatz"] = "Gekkota 7.62步枪",
                    ["bm_w_galil_mar"] = "Micro Gecko 7.62步枪",
                    ["bm_w_galil_556"] = "Gecko 5.56步枪",
                    ["bm_w_galil_mar_556"] = "Micro Gecko 5.56步枪",
                    --SCAR
                    ["bm_w_scar"] = "Eagle Heavy步枪",
                    ["bm_w_scar_l"] = "Eagle Light步枪",
                    ["bm_w_scar_hamr"] = "Eagle Hammer步枪",
                    --Galant--
                    ["bm_w_ching"] = "M1 Galant步枪",
                    --M308
                    ["bm_w_m14"] = "M308步枪",
                    --G3
                    ["bm_w_g3"] = "Gewehr-3步枪",
                    ["bm_w_g3_sg1"] = "Gewehr-S1步枪",
                    ["bm_w_g3_msg"] = "Gewehr-90步枪",
                    ["bm_w_g3_psg"] = "Präzision Gewehr-1步枪",
                    ["bm_w_g3_hk33"] = "SG-33步枪",
                    ["bm_w_g3_hk33_fo3"] = "R91步枪",
                    ["bm_wp_g3_b_sniper"] = "Macro Barrel",
                    ["bm_wp_g3_b_short"] = "Micro Barrel",
                    --KS12
                    ["bm_w_shak12"] = "KS-12 Urban步枪",
                    ["bm_w_shak12_vks"] = "KSV-12 Urban步枪",
                    --HCAR
                    ["bm_w_hcar"] = "Akron HC重机枪",
                    ["bm_w_hcar_bar"] = "Akron HC重机枪",  --tra check 这是啥？应该写步枪还是重机枪？？

                    --Custom DMRs
                        --MCX Spear
                        ["bm_w_mcx_spear"] = "FIK M7步枪",
                        ["bm_w_ngsierra"] = "Amicus 277步枪",
                        --VSS
                        ["bm_w_vss"] = "Viktoriya步枪",
                        --G3 HK79
                        ["bm_w_g3hk79"] = "Gewehr-A3 w/ GL79步枪",
                        --BO3 XR2
                        ["bm_w_xr2"] = "XR-2步枪",
                        --SIERRA .458
                        ["bm_w_sierra458"] = "Sierra .458步枪",
                        --MW2022 .458 AR15
                        ["bm_w_msecho"] = "FTAC Recon步枪",
                --[[ SNIPERS ]]
                    --MSR
                    ["bm_w_msr"] = "Rattlesnake狙击步枪",
                    ["bm_wp_snp_msr_ns_suppressor"] = "Viper Suppressor",
                    --R700
                    ["bm_w_r700"] = "Reinfeld Model 700狙击步枪",
                    --QBU88
                    ["bm_w_qbu88"] = "Káng Arms X1狙击步枪",
                    --Winchester 1874
                    ["bm_w_winchester1874"] = "Repeater 1874狙击步枪", --"Repeater" is the stand-in/fake name for the IRL manufacturer "Winchester"; I know "Eaton" exists from OTWD
                    --TTI(TTY)
                    ["bm_w_tti"] = "Tecci Tactical .308狙击步枪",
                    --Icky Vicky
                    ["bm_w_victor"] = "SA North Star狙击步枪",
                    --Scunt
                    ["bm_w_scout"] = "Pronghorn狙击步枪",
                    --AWP
                    ["bm_w_awp"] = "AIM 900F狙击步枪", --Dunno why Overkill didn't use the naming method used for OTWD; the model itself even uses OTWD's method by directly referencing "AIM" on the receiver
                    --WA2000
                    ["bm_w_wa2000"] = "Lebensauger狙击步枪",
                    --Rangerhitter
                    ["bm_w_sbl"] = "Rangehitter Mk. 2狙击步枪", --It's not a Beretta gun so "Rangehitter" is the stand-in/fake name for the IRL manufacturer "Marlin"
                    --Contender G2
                    ["bm_w_contender"] = "Aran G2狙击步枪",
                    --Model 70
                    ["bm_w_model70"] = "Platypus 70狙击步枪",
                    --SVD
                    ["bm_w_siltstone"] = "Grom狙击步枪",
                    --Mosin--
                    ["bm_w_mosin"] = "Nagant狙击步枪",
                    --Desert Fox
                    ["bm_w_desertfox"] = "Desertfox狙击步枪",
                    --R93
                    ["bm_w_r93"] = "R93狙击步枪",
                    --Thanatos--
                    ["bm_w_m95"] = "Thanatos 95狙击步枪",
                    --Custom Snipers
                        --Guerilla
                        ["bm_w_sgs"] = "Guerilla 542狙击步枪",
                        --PD3 Lynx
                        ["bm_w_pd3_lynx"] = "HET-5 Red Fox狙击步枪",
                        --AMR2
                        ["bm_w_amr2"] = "Northwest AM-2狙击步枪",
                        --M107
                        ["bm_w_m107cq"] = "Thanatos 107狙击步枪",
                        --M200
                        ["bm_w_m200"] = "TF 141狙击步枪",
                        --Marlin 1894
                        ["bm_w_m1894"] = "Mare's Leg狙击步枪",
                        --SPX Centerfire
                        ["bm_w_moss464spx"] = "Mosconi SPX狙击步枪",
                        --Winchester 1894
                        ["bm_w_winchester1894"] = "Repeater 1894狙击步枪",
                        --SVD
                        ["bm_w_svd"] = "SV7狙击步枪",
                        ["bm_wp_wpn_fps_snp_svd_pso"] = "SV7 Scope",
                        --L115
                        ["bm_w_l115"] = "AIM 90M狙击步枪",
                        --"PTRS"
                        ["bm_w_mptango41"] = "Gorenko Anti-Tank Rifle狙击步枪",
                        --Lockwood Mk2
                        ["bm_w_sbeta"] = "Lockwood Mk2狙击步枪",
                --[[ LAUNCHERS & BOWS ]]
                    --GL40
                    ["bm_w_gre_m79"] = "GL-40榴弹发射器",
                    --3GL
                    ["bm_w_ms3gl"] = "Basilisk 3榴弹发射器",
                    --PIGLET/M32
                    ["bm_w_m32"] = "Piglet榴弹发射器",
                    --China Puff
                    ["bm_w_china"] = "China Puff榴弹发射器",
                    --Compact 40mm
                    ["bm_w_slap"] = "Compact 40mm榴弹发射器",
                    --Arbiter
                    ["bm_w_arbiter"] = "Arbiter榴弹发射器",
                    --RPG
                    ["bm_w_rpg7"] = "HRL-7火箭筒",
                    --COMMANDO 101/M202 FLASH
                    ["bm_w_ray"] = "Commando 101 FLASH火箭筒",
                --[[ UNIVERSAL ATTACHMENTS ]]
                    --MUZZLE DEVICES
                    ["bm_wp_upg_ns_ass_smg_stubby"] = "Stubby Flash Hider",
                    --SIGHTS
                    ["bm_wpn_fps_upg_o_hamr"] = "Trigonom SCRW Scope",
            
        -- V14: dev-64bit localization additions.
        ["bm_w_pmm"] = "鸮",
        ["bm_w_x_pmm"] = "双持鸮",
        ["bm_w_speen"] = "芭蕾舞者9毫米",
        ["bm_w_x_shepheard"] = "双持SignaturePC9",
        ["bm_w_s556"] = "Signature556",
    })
        end

        if weapon_names == 2 then --Resmod names (No nicknames)
            LocalizationManager:add_localized_strings({

                ["bm_w_pl14"] = "WS-14",
                ["bm_w_x_pl14"] = "Akimbo WS-14s",
                ["bm_wp_pis_g26"] = "Chimano 26",
                ["bm_w_jowi"] = "Akimbo Chimano 26s",

                ["bm_w_g22c"] = "Chimano 22C",
                ["bm_w_x_g22c"] = "Akimbo Chimano 22Cs",
                ["bm_w_x_sparrow"] = "Akimbo Sparrows",

                ["bm_w_x_1911"] = "Akimbo Operator IIs",
                ["bm_w_x_m1911"] = "Akimbo Crosskill A1s",
                ["bm_w_x_shrew"] = "Akimbo Crosskill Guards",

                ["bm_w_schakal"] = "AMP 45",

                ["bm_w_x_judge"] = "Akimbo Judges",

                ["bm_w_l85a2"] = "L-95",
                ["bm_w_contraband"] = "SG 417D GL",
                ["bm_w_contraband_m16"] = "AMR-16 GL",
                ["bm_w_contraband_mpx"] = "OMNIA PC9 GL",

                ["bm_w_vhs"] = "HVH-2",
                ["bm_w_scar"] = "VF-7S",
                ["bm_w_scar_l"] = "VF-6M",
                ["bm_w_scar_hamr"] = "VF-HAMR",
                ["bm_w_scarl"] = "VF-6M",

                ["bm_w_tecci"] = "SG 416C",

            })
        elseif weapon_names == 3 then --DMCWO Reelnames
            LocalizationManager:add_localized_strings({

                --[[PISTOLS]]
                    --5/7
                    ["bm_w_lemming"] = "FN Five-seveN",
                    --Gecko Pistol
                    ["bm_w_maxim9"] = "SilencerCo Maxim 9",
                    ["bm_w_x_maxim9"] = "Akimbo Maxim 9s",

                    --Stryk 18
                    ["bm_w_glock_18c"] = "Glock 18C",
                    ["bm_w_x_g18c"] = "Akimbo Glock 18Cs",
                    ["bm_wp_g18c_co_comp_2"] = "SJC Compensator 9mm",
                    --CZ
                    ["bm_w_czech"] = "CZ AccuShadow 2",
                    ["bm_w_x_czech"] = "Akimbo AccuShadow 2s",

                    --APS
                    ["bm_w_stech"] = "Stechkin APS",
                    ["bm_w_x_stech"] = "Akimbo Stechkins",
                    --Gruber
                    ["bm_w_ppk"] = "Walther PPK/S",
                    ["bm_wp_pis_ppk_g_laser"] = "Crimson Trace Laser Grip",
                    ["bm_wp_pis_ppk_b_long"] = "PPKS Slide",
                    --Chimano 88
                    ["bm_w_glock_17"] = "Glock 17",
                    ["bm_w_x_g17"] = "Akimbo Glock 17s",
                    --Glock 26
                    ["bm_wp_pis_g26"] = "Glock 26",
                    ["bm_w_jowi"] = "Akimbo Glock 26s",
                    ["bm_wp_g26_body_salient"] = "Stipled Frame",
                    ["bm_wp_g26_b_custom"] = "Brushed Slide",
                    ["bm_wp_g26_m_custom"] = "G26 Stipled Magazine",
                    --Luger
                    ["bm_w_breech"] = "Luger P08",
                    --Bernetti 9
                    ["bm_w_b92fs"] = "Beretta 92FS",
                    ["bm_w_x_b92fs"] = "Akimbo 92FSs",
                    ["bm_wp_beretta_co_co1"] = "SGS Compensator", --Original name was a reference to the movie "The Professional"
                    ["bm_wp_beretta_co_co2"] = "Competition Compensator", --Seems to actually be based off of the Shorty USA Beretta 92 Spring Gun, unsurprising considering some of the guns models    were based off of airsoft counterparts
                    ["bm_wp_beretta_sl_brigadier"] = "Brigadier Elite Slide",
                    ["bm_wp_beretta_g_ergo"] = "Wood Ergo Grips",
                    ["bm_wp_beretta_m_extended"] = "30rnd 92FS Magazine",
                    ["bm_wp_beretta_g_engraved"] = "Engraved 92FS Grips",
                    --PL14
                    ["bm_w_pl14"] = "Kalashnikov Concern PL-14 \"Lebedev\"",
                    ["bm_wp_pl14_m_extended"] = "17rnd PL-14 Magazine",
                    ["bm_wp_pl14_b_comp"] = "PL-14 Compensator",
                    --Wick
                    ["bm_w_packrat"] = "H&K P30L",
                    ["bm_w_x_packrat"] = "Akimbo P30Ls",
                    --Hudson
                    ["bm_w_holt"] = "Hudson H9",
                    ["bm_w_x_holt"] = "Akimbo H9s",
                    --93R
                    ["bm_w_beer"] = "Beretta 93R",
                    --M13
                    ["bm_w_legacy"] = "H&K P7M13",

                    --LEO-40
                    ["bm_w_hs2000"] = "Springfield Armory XD(M)-40",
                    ["bm_wp_hs2000_m_extended"] = "22rnd XD(M)-40 Magazine",
                    ["bm_wp_hs2000_sl_custom"] = "Compensated Slide",
                    ["bm_wp_hs2000_sl_long"] = "Custom Slide",
                    --Signature 40
                    ["bm_w_p226"] = "SIG P226R",
                    ["bm_w_x_p226"] = "Akimbo P226Rs",
                    ["bm_wp_p226_co_comp_2"] = "SJC Compensator .40",
                    ["bm_wp_p226_m_extended"] = "22rnd P226 Magazine",
                    ["bm_wp_p226_b_equinox"] = "Equinox Duo-Tone Slide",
                    ["bm_wp_p226_b_long"] = "Brushed Long Slide",
                    ["bm_wp_p226_co_comp_2"] = "SJC Compensator .40",
                    --Chimano Custom
                    ["bm_w_g22c"] = "Glock 22C",
                    ["bm_w_x_g22c"] = "Akimbo Glock 22Cs",
                    ["bm_wp_g22c_b_long"] = "Glock 35 Compensated Slide",
                    --Bang...
                    ["bm_w_sparrow"] = "IWI Jericho 941 RPL",
                    ["bm_w_x_sparrow"] = "Akimbo 941s",
                    ["bm_wp_sparrow_body_941"] = "IWI Jericho 941F Kit",
                    ["bm_wp_sparrow_g_cowboy"] = "Weighted Grip",
                    ["bm_wp_sparrow_g_cowboy_desc"] = "YOU'RE GONNA CARRY THAT WEIGHT.",

                    --SUB2000
                    ["bm_w_sub2000"] = "Kel-Tec SUB-2000",
                    ["bm_sub2000_sc_desc"] = "One of the guns that has ever been made. Tiny pistol bullets hit a lot harder when coming out of a longer barrel and its folding capability makes for decent concealment.",
                    ["bm_wp_sub2000_fg_gen2"] = "Gen2 Handguard",
                    ["bm_wp_sub2000_fg_railed"] = "Red Lion R6 Handguard",
                    ["bm_wp_sub2000_fg_suppressed"] = "Quad Rail Handguard w/Suppressor",
                    --C96
                    ["bm_w_c96"] = "Mauser C96",
                    ["bm_w_c96_dl44"] = "BlasTech DL-44",
                    ["bm_wp_c96_b_long"] = "Carbine Barrel",
                    ["bm_wp_c96_nozzle"] = "DL-44 Muzzle",
                    ["bm_wp_c96_sight"] = "Schmidt & Bender 1-8x24 PM Short Dot",
                    ["bm_wp_c96_m_extended"] = "20rnd C96 Magazine",
                    --Crosskill
                    ["bm_w_colt_1911"] = "Springfield Armory 1911 Operator",
                    ["bm_w_x_1911"] = "Akimbo 1911 Operators",
                    ["bm_wp_1911_co_2"] = "TCII Compensator", --Not 100% but seems to be based off of it
                    ["bm_wp_1911_co_1"] = "Clark Heavy Pinmaster", --Not 100% but seems to be based off of it
                    ["bm_wp_1911_g_ergo"] = "Pachmayr 1911 Grip",
                    ["bm_wp_1911_g_bling"] = "Wood Grips",
                    ["bm_wp_1911_g_engraved"] = "Engraved 1911 Grips",
                    ["bm_wp_1911_b_long"] = "Compensated Long Slide",
                    ["bm_wp_1911_b_vented"] = "Compensated Two-Tone Slide",
                    ["bm_wp_1911_m_extended"] = "12rnd SA 1911 Magazine",
                    --Crosskill Chunky
                    ["bm_w_m1911"] = "Colt 1911A1", --Not entirely but its the closest thing
                    ["bm_w_x_m1911"] = "Akimbo 1911A1s",
                    --Crosskill Guard
                    ["bm_w_shrew"] = "Colt Defender",
                    ["bm_w_shrew_joshua"] = "A Light Shining in Darkness",
                    ["bm_w_x_shrew"] = "Akimbo Defenders",
                    --Interceptor
                    ["bm_w_usp"] = "H&K USP Tactical",
                    ["bm_w_x_usp"] = "Akimbo USP Tacticals",
                    ["bm_wp_usp_co_comp_2"] = "SJC Compensator .45",
                    ["bm_wp_pis_usp_b_expert"] = "USP Expert Slide",
                    ["bm_wp_pis_usp_b_match"] = "USP Match Slide",
                    ["bm_wp_pis_usp_m_extended"] = "20rnd USP Magazine",
                    --Anubis
                    ["bm_w_socom"] = "H&K Mk.23",
                    ["bm_wp_wpn_fps_upg_fl_pis_socomlam"] = "Prototype Phase I LAM",
                    ["bm_w_x_socom"] = "Akimbo Mk.23s",
                    --TT-33
                    ["bm_w_type54"] = "Tokarev TT-33",
                    ["bm_w_x_type54"] = "Akimbo TT-33s",

                    --Kahn .357
                    ["bm_w_korth"] = "Korth NXA",
                    ["bm_w_x_korth"] = "Akimbo Korth NXAs",
                    --Mateba
                    ["bm_w_mateba"] = "Mateba 2006M",
                    ["bm_wp_2006m_b_short"] = "Tachikoma Barrel",
                    ["bm_wp_2006m_b_medium"] = "Togusa Barrel",
                    ["bm_wp_2006m_b_long"] = "Kusanagi Barrel",
                    ["bm_w_x_2006m"] = "Akimbo 2006Ms",
                    --Frenchman Model 87
                    ["bm_w_model3"] = "S&W Model 3",
                    ["bm_w_x_model3"] = "Akimbo Model 3s",
                    --Castigo
                    ["bm_w_chinchilla"] = "S&W Model 29",
                    ["bm_w_x_chinchilla"] = "Akimbo Model 29s",
                    --Bronco
                    ["bm_w_raging_bull"] = "Taurus Raging Bull",
                    ["bm_w_x_rage"] = "Akimbo Raging Bulls",
                    ["bm_wp_pis_rage_extra"] = "Raging Bull Scope Mount",
                    ["bm_wp_rage_b_comp1"] = "S&W V-Compensator",
                    ["bm_wp_rage_b_short"] = "Snub Nose Barrel",
                    ["bm_wp_rage_b_comp2"] = "S&W Muzzle Compensator",
                    ["bm_wp_rage_b_long"] = "Long Barrel",
                    --Deagle
                    ["bm_w_deagle"] = "MRI Desert Eagle Mark XIX", --"IS THAT A M16?"
                    ["bm_w_x_deagle"] = "Akimbo Desert Eagles",
                    ["bm_wp_deagle_co_short"] = "Desert Eagle Muzzle Brake", --Original name was a reference to the 1990s film "La Femme Nikita" only for the gun's appearance in it, otherwise this is based on the real "DE50MB" Deagle muzzle brake
                    ["bm_wp_deagle_co_long"] = "Custom Barrel Weight", --Attachment is a reference to the Boondock Saints
                    ["bm_wp_deagle_g_ergo"] = "Pachmayr Grip", --Doesn't exist but it's the same model from the 1911 but enlarged so w/e
                    ["bm_wp_deagle_g_bling"] = "Pearl Grips",
                    ["bm_wp_deagle_m_extended"] = "12rnd Desert Eagle Magazine",
                    ["bm_wp_deagle_b_long"] = "10\" Long Barrel",
                    --SAA
                    ["bm_w_peacemaker"] = "Colt Single Action Army", --Technically a Ruger New Vaquero but that's not as fun
                    ["bm_wp_peacemaker_barrel_long"] = "12\" Barrel",
                    ["bm_wp_peacemaker_barrel_short"] = "4.62\" Barrel",
                    ["bm_wp_peacemaker_handle_bling"] = "Engraved SAA Grips",
                    ["bm_wp_peacemaker_rifle_stock"] = "Skeletal Stock",
                    --RUS-12
                    ["bm_w_rsh12"] = "KPB RSh-12",
                    --Shatter's Fury
                    ["bm_w_shatters_fury"] = "S&W Model 500",

                    --MODS
                    ["bm_w_papa320"] = "SIG P320",
                    ["bm_w_coltds"] = "Colt Detective",
                    ["bm_w_amt"] = ".44 Auto Mag",
                    ["bm_w_p99"] = "Walther P99",
                    ["bm_w_hpb"] = "Browning Hi-Power",

                --[[SMGs]]
                    --P90
                    ["bm_w_p90"] = "FN P90 TR",
                    ["bm_w_x_p90"] = "Akimbo P90s",
                    ["bm_p90_sc_desc"] = "A bullpup SMG and competitor to the MP7. Frequently commented on as looking like a futuristic space gun.\n\n#{skill_color}#Deals 75% of its damage through body armor.##",
                    ["bm_wp_p90_b_long"] = "PS90 Barrel",
                    ["bm_wp_p90_b_civilian"] = "Moerse Lekker Barrel Shroud",
                    --MP7
                    ["bm_w_mp7"] = "H&K MP7A2", --PD2's version kinda existed before the real MP7A2 was a thing so there's still some MP7A1 bits on it but w/e
                    ["bm_mp7_sc_desc"] = "A lightweight SMG and competitor to the P90 SMG. Doesn't have an undermounted grenade launcher as some sources may lead you to believe.\n\n#{skill_color}#Deals 75% of its damage through body armor.##",
                    ["bm_wp_mp7_b_suppressed"] = "B&T Rotex-II Suppressor",
                    ["bm_wp_mp7_s_long"] = "Extended Stock",
                    ["bm_wp_mp7_m_extended"] = "MP7 40rnd Magazine",
                    --CMP
                    ["bm_w_mp9"] = "B&T TP9SF",
                    ["bm_w_x_mp9"] = "Akimbo TP9SFs",
                    ["bm_wp_mp9_m_extended"] = "30rnd TP9 Magazine",
                    ["bm_wp_mp9_s_skel"] = "Steyr TMP Fixed Stock",
                    ["bm_wp_mp9_b_suppressed"] = "B&T MP9 QD Suppressor",
                    --Micro Uzi
                    ["bm_w_baka"] = "IWI Micro Uzi",
                    ["bm_w_x_baka"] = "Akimbo Micro Uzis",
                    --T3K
                    ["bm_w_tec9"] = "Intratec TEC-9",
                    ["bm_wp_tec9_b_standard"] = "AB-10 Barrel",
                    ["bm_wp_tec9_ns_ext"] = "Pseudo Barrel Extension",
                    ["bm_wp_tec9_s_unfolded"] = "Interdynamic MP-9 Wire Stock",
                    ["bm_wp_tec9_m_extended"] = "50rnd TEC-9 Magazine",
                    --Jacket's Piece
                    ["bm_w_cobray"] = "Cobray M11/9",
                    ["bm_wp_cobray_ns_barrelext"] = "MAC Barrel Extension",
                    --SR-2M
                    ["bm_w_sr2"] = "TsNIITochMash SR-2M \"Veresk\"",
                    ["bm_w_x_sr2"] = "Akimbo SR-2Ms",
                    ["bm_sr2_sc_desc"] = "Utilizing a specialized 9×21mm round, the SR-2M is the Russian answer to the P90 and MP7 SMGs.\n\n#{skill_color}#Deals 75% of its damage through body armor.##",
                    --Miyaka 9
                    ["bm_w_pm9"] = "Minebea PM-9",
                    --FMG9
                    ["bm_w_fmg9"] = "Magpul FDC-9",
                    ["bm_wp_fmg9_grip_tape"] = "Grip Tape",
                    ["bm_wp_fmg9_stock_pad"] = "Rubbber Butt-Pad",

                    --Cobra
                    ["bm_w_scorpion"] = "CZ vz. 61 Skorpion",
                    ["bm_w_x_scorpion"] = "Akimbo Skorpions",
                    ["bm_wp_scorpion_m_extended"] = "Skorpion Dual Magazines",
                    ["bm_wp_scorpion_b_suppressed"] = "Skorpion Suppressor",
                    --MP5
                    ["bm_w_mp5"] = "H&K MP5A2",
                    ["bm_w_mp5sd"] = "H&K MP5SD",
                    ["bm_w_mp5k"] = "H&K MP5K",
                    ["bm_w_mp5k_pdw"] = "H&K MP5K PDW",
                    ["bm_w_x_mp5"] = "Akimbo MP5A2s",
                    ["bm_mp5_sc_desc"] = "The little sister to the G3.\nFast-firing, accurate and easy to handle, what more could you want out of an SMG?",
                    ["bm_wp_mp5_fg_m5k"] = "MP5k Tri-Rail Kit",
                    ["bm_wp_mp5_fg_mp5a5"] = "MP5 Railed Handguard",
                    ["bm_wp_mp5_fg_mp5sd"] = "MP5SD Kit",
                    ["bm_wp_mp5_s_adjust"] = "H&K Retractable Stock",
                    ["bm_wp_mp5_s_ring"] = "No Stock",
                    ["bm_wp_mp5_s_folding"] = "Choate Folding Stock",
                    ["bm_wp_mp5_m_drum"] = "70rnd MP5 Drum",
                    ["bm_wp_mp5_m_straight"] = "30rnd MP5 40/10 Magazine",
                    --MPX
                    ["bm_w_shepheard"] = "SIG MPX",
                    --Vityaz
                    ["bm_w_vityaz"] = "Kalashnikov Concern PP-19 Vityaz-SN",
                    --Bizon
                    ["bm_w_coal"] = "Kalashnikov Concern PP-19 Bizon-2",

                    --Uzi
                    ["bm_w_uzi"] = "IWI Uzi",
                    ["bm_w_x_uzi"] = "Akimbo Uzi",
                    ["bm_wp_uzi_s_solid"] = "Wooden Stock",
                    ["bm_wp_uzi_fg_rail"] = "FAB Defense Uzi Tri-Rail System",
                    ["bm_wp_uzi_b_suppressed"] = "Two-Stage Suppressor",
                    --Pachette
                    ["bm_w_sterling"] = "Sterling L2A3",
                    ["bm_w_sterling_sd"] = "Sterling L34A1",
                    ["bm_w_sterling_pistol"] = "Sterling Mk. VII",
                    ["bm_w_sterling_e11"] = "BlasTech E-11",
                    ["bm_wp_sterling_b_suppressed"] = "L34A1 Barrel",
                    ["bm_wp_sterling_b_e11"] = "BlasTech E-11 Barrel",
                    ["bm_wp_sterling_m_short"] = "15rnd Magazine",
                    ["bm_wp_sterling_m_long"] = "34rnd Magazine",
                    --
                    ["bm_w_mac10"] = "Ingram M10",
                    ["bm_w_x_mac10"] = "Akimbo M10s",
                    ["bm_wp_mac10_m_extended"] = "30rnd Magazine",
                    ["bm_wp_mac10_body_ris"] = "MAC Rail System", --I'm getting nothing but airsoft results so generic name
                    ["bm_wp_mac10_s_skel"] = "Low Mount Skeleton Stock",
                    --Thompson
                    ["bm_w_m1928"] = "Auto-Ordnance M1928",
                    ["bm_wp_m1928_b_short"] = "Short Barrel",
                    ["bm_wp_m1928_fg_discrete"] = "Polymer Foregrip",
                    ["bm_wp_m1928_g_discrete"] = "Polymer Pistol Grip",
                    ["bm_wp_m1928_s_discrete"] = "Polymer Stock",
                    --MP 40
                    ["bm_w_erma"] = "Erma MP 40",
                    --UMP
                    ["bm_w_schakal"] = "H&K UMP-45",
                    ["bm_wp_schakal_b_civil"] = "USC Barrel",
                    ["bm_wp_schakal_ns_silencer"] = "GemTech QD UMP Suppressor",
                    ["bm_wp_schakal_m_short"] = "15rnd Magazine",
                    ["bm_wp_schakal_m_long"] = "45rnd Magazine",
                    --M45
                    ["bm_w_m45"] = "Carl Gustaf Kpist M/45",
                    ["bm_wp_smg_m45_m_extended"] = "50rnd M/45 Magazine",
                    --Vector
                    ["bm_w_polymer"] = "KRISS Vector SMG",
                    ["bm_wp_polymer_barrel_precision"] = "CRB Barrel w/Shroud",
                    ["bm_wp_polymer_ns_silencer"] = "Defiance HPS 4GSK Suppressor",

                --[[MGs]]
                    --416C
                    ["bm_w_tecci"] = "H&K HK416-C",
                    ["bm_wp_tecci_b_long"] = "Long Barrel",
                    ["bm_wp_tecci_ns_special"] = "JPE Recoil Eliminator Muzzle Brake",
                    --Shuno what it is
                    ["bm_w_shuno"] = "Empty Shell XM556 Microgun",

                    --SAW
                    ["bm_w_m249"] = "FN M249 Para",
                    ["bm_wp_m249_fg_mk46"] = "Mk 46 Handguard",
                    ["bm_wp_m249_s_solid"] = "M249 Fixed Stock",

                    --ChainSAW
                    ["bm_w_kacchainsaw"] = "KAC ChainSAW",
                    ["bm_wp_kacchainsaw_barrel_short"] = "Short Barrel",
                    ["bm_wp_kacchainsaw_barrel_long"] = "Long Barrel",
                    ["bm_wp_kacchainsaw_mag_b"] = "100rnd Soft Ammo Pouch",
                    ["bm_wp_kacchainsaw_flamethrower"] = "Underbarrel Flamethrower",
                    ["bm_wp_kacchainsaw_sling"] = "ChainSAW Sling",

                    --RPK
                    ["bm_w_rpk"] = "Kalashnikov Concern RPK",
                    ["bm_wp_rpk_fg_standard"] = "Polymer AK Handguard",
                    ["bm_wp_rpk_s_standard"] = "Polymer RPK Stock",
                    ["bm_wp_rpk_m_ban_sc"] = "45rnd Molot AK Magazine",

                    --HK21
                    ["bm_w_hk21"] = "H&K HK21E",
                    ["bm_hk21_sc_desc"] = "The big-little sister to the G3. Comes with an increased fire rate for even greater suppressive abilties.",
                    ["bm_wp_hk21_fg_short"] = "Short HK21 Handguard",
                    ["bm_wp_hk21_g_ergo"] = "HK21 Ergo Grip",
                    --MG42
                    ["bm_w_mg42"] = "Mauser Maschinengewehr 42",
                    ["bm_w_mg42_dlt19"] = "BlasTech DLT-19",
                    ["bm_wp_mg42_b_mg34"] = "Maschinengewehr 34 Barrel",
                    ["bm_wp_mg42_b_vg38"] = "BlasTech DLT-19 Barrel",
                    --Versteckt-51/HK51B
                    ["bm_w_hk51b"] = "Vollmer HK51-B",
                    ["bm_hk51b_sc_desc"] = "Aftermarket conversion of the HK21, shrinking this MG down to MP5 sizes and increasing its rate of fire even further.",
                    ["bm_wp_hk51b_fg_railed"] = "Tri-Rail Handguard",
                    ["bm_wp_hk51b_b_fluted"] = "Fluted Long Barrel",

                    --M240
                    ["bm_w_par"] = "FN M240B",
                    ["bm_par_sc_desc"] = "A heavier sibling machinegun to the M249 typically mounted on vehicles. Trades mobility for an even bigger bullet.",

                    ["bm_wp_par_s_plastic"] = "M240B Stock",
                    --M60
                    ["bm_w_m60"] = "Saco M60",
                    ["bm_wp_m60_fg_tactical"] = "MK43 RIS Handguard",
                    ["bm_wp_m60_fg_tropical"] = "Leaf Wrappings",
                    ["bm_wp_m60_fg_keymod"] = "Keymod Handguard",

                    --M134
                    ["bm_w_m134"] = "General Electric M134",
                    ["bm_wp_m134_barrel_extreme"] = "Anti-Air Barrel",
                    ["bm_wp_m134_barrel_short"] = "Compact Barrel",
                    --Custom MGs
                        ["bm_w_mx63"] = "KAC LAMG",

                --[[SHOTGUNS]]
                    --Saiga
                    ["bm_w_basset"] = "Spike X1S Saiga",
                    ["bm_w_x_basset"] = "Akimbo Spike X1S Saiga",
                    ["bm_w_basset_m_extended"] = "10rnd AGP Arms Magazine",
                    ["bm_w_saiga"] = "Kalashnikov Concern Saiga-12K",
                    ["bm_wp_saiga_fg_lowerrail"] = "Ultimak AK Modular Rail Forend System",
                    ["bm_wp_saiga_m_20rnd"] = "20rnd MD Arms Drum",
                    ["bm_wp_saiga_fg_holy"] = "Fuglystick Rail System",
                    --AA12
                    ["bm_w_aa12"] = "MPS Auto Assault-12 CQB",
                    ["bm_wp_aa12_barrel_long"] = "Standard Barrel",
                    ["bm_wp_aa12_mag_drum"] = "20rnd Drum",
                    --Six12
                    ["bm_w_rota"] = "Crye Precision SIX12",
                    --M1014
                    ["bm_w_benelli"] = "Benelli M4 Super 90",
                    ["bm_wp_ben_b_long"] = "Long Barrel",
                    ["bm_wp_ben_b_short"] = "NFA Barrel",
                    ["bm_wp_ben_s_collapsed"] = "Collapsed Stock",
                    ["bm_wp_ben_fg_standard"] = "Tactical Stock",
                    --SPAS-12
                    ["bm_w_spas12"] = "Franchi SPAS-12",
                    ["bm_wp_spas12_b_long"] = "8rnd Tube",
                    --Striker
                    ["bm_w_striker"] = "Sentinel Arms Striker",
                    --VD-12
                    ["bm_w_sko12"] = "Standard Manufacturing SKO-12",
                    --Argos III
                    ["bm_w_ultima"] = "Baikal MP-155 Ultima",

                    --870
                    ["bm_w_r870"] = "Remington Model 870",
                    ["bm_wp_r870_m_extended"] = "2rnd Tube Extension",
                    ["bm_wp_r870_fg_wood"] = "Wooden Pump",
                    ["bm_wp_r870_s_folding"] = "No Stock",
                    ["bm_wp_r870_s_folding_ext"] = "Remington Wingmaster Folding Stock",
                    ["bm_wp_r870_s_folding"] = "Remington Wingmaster Folded Stock",
                    ["bm_wp_r870_s_nostock_big"] = "No Stock w/Full Length Rail",
                    ["bm_wp_r870_s_solid_big"] = "Fixed Stock w/Full Length Rail",
                    --Loco
                    ["bm_w_serbu"] = "Short Remington Model 870",
                    ["bm_wp_shorty_m_extended_short"] = "1rnd Tube Extension",
                    ["bm_wp_r870_s_solid"] = "Fixed Stock",
                    ["bm_wp_serbu_s_solid_short"] = "Fixed Stock w/Rail",
                    ["bm_wp_serbu_s_nostock_short"] = "No Stock w/Rail",
                    --KSG
                    ["bm_w_ksg"] = "Kel-Tec KSG",
                    ["bm_wp_ksg_b_long"] = "Long Barrel w/2x 8-Shot Tubes",
                    ["bm_wp_ksg_b_short"] = "Patrol Barrel w/2x 6-Shot Tubes",
                    --Judge
                    ["bm_w_judge"] = "Taurus 4510PLYFS",
                    ["bm_w_x_judge"] = "Akimbo Judges",
                    --M37
                    ["bm_w_m37"] = "Ithaca Model 37",
                    --NO SHOTGUNS IN THE TRENCHES
                    ["bm_w_m1897"] = "Winchester Model 1897",
                    --M590
                    ["bm_w_m590"] = "Mossberg 590",
                    ["bm_wp_m590_body_rail"] = "Black Aces Tactical Quad Rail",
                    --Supernova
                    ["bm_w_supernova"] = "Benelli Supernova",
                    ["bm_wp_supernova_g_adapter"] = "Benelli AR-15 Stock Adapter",
                    ["bm_wp_supernova_g_raven"] = "ATI Raven Grip",
                    ["bm_wp_supernova_g_stakeout"] = "Dickinson XX3 Grip",
                    ["bm_wp_supernova_s_collapsed"] = "Collapsed Stock",
                    ["bm_wp_supernova_s_Raven"] = "ATI Raven Stock",

                    --Mosconi
                    ["bm_w_huntsman"] = "Mosconi Coach Gun",
                    ["bm_wp_huntsman_b_short"] = "Sawn-Off Barrel",
                    ["bm_wp_huntsman_s_short"] = "Sawn-Off Stock",
                    --725
                    ["bm_w_b682"] = "Beretta 682", --funni hybrid 682, naming it after its internal name anyways
                    ["bm_wp_b682_b_short"] = "Sawn-Off Barrel",
                    ["bm_wp_b682_s_short"] = "Sawn-Off Stock",
                    ["bm_wp_b682_s_ammopouch"] = "Ammo Pouch",
                    --1887
                    ["bm_w_boot"] = "Winchester Model 1887",
                    ["bm_wp_boot_body_exotic"] = "Case Hardened 1887 Reciever",
                    --Claire 12G
                    ["bm_w_coach"] = "Remington Model 1889",
                    --CUSTOM SHOTGUNS
                        --MW2022 Vepr
                        ["bm_w_vecho"] = "Vepr-12",
                        --MW2023 Origin 12
                        ["bm_w_haymaker"] = "Origin-12",

                --[[ARs]]
                    --FAMAS
                    ["bm_w_famas"] = "Nexter FAMAS F1",
                    ["bm_wp_famas_b_sniper"] = "G2 Sniper Barrel",
                    ["bm_wp_famas_b_short"] = "G2 Commando Barrel",
                    ["bm_wp_famas_g_retro"] = "G1 Pistol Grip",
                    --VHS
                    ["bm_w_vhs"] = "HS Produkt VHS-2",
                    ["bm_wp_vhs_b_short"] = "Short Barrel",
                    ["bm_wp_vhs_b_sniper"] = "Sniper Barrel",
                    ["bm_wp_vhs_b_silenced"] = "Suppressed Barrel",
                    --JP36
                    ["bm_w_g36"] = "H&K G36KV",
                    ["bm_w_g36_k"] = "H&K G36K",
                    ["bm_w_g36_c"] = "H&K G36C",
                    ["bm_w_g36_v"] = "H&K G36V",
                    ["bm_w_g36_long"] = "H&K G36",
                    ["bm_wp_g36_fg_c"] = "G36C Handguard",
                    ["bm_wp_g36_fg_ksk"] = "Knights Armament Co. RAS Handguard",
                    ["bm_wp_g36_s_kv"] = "G36KV Stock",
                    ["bm_wp_g36_s_sl8"] = "SL8 Stock",
                    --S552
                    ["bm_w_s552"] = "SIG SG 552-2",
                    ["bm_wp_ass_s552_fg_standard_green"] = "OD Green Handguard",
                    ["bm_wp_ass_s552_g_standard_green"] = "OD Green Pistol Grip",
                    ["bm_wp_ass_s552_s_standard_green"] = "OD Green Stock",
                    ["bm_wp_ass_s552_fg_railed"] = "SIG Railed Handguard",
                    ["bm_wp_ass_s552_body_standard_black"] = "Black Receiver",
                    --AMCAR
                    ["bm_w_amcar"] = "Colt M733 Commando",
                    --BABBY AR
                    ["bm_w_olympic"] = "Olympic Arms K23B",
                    ["bm_w_x_olympic"] = "Akimbo K23Bs",

                    --AUG
                    ["bm_w_aug"] = "Steyr AUG A2",
                    ["bm_w_aug_a3"] = "Steyr AUG A3",
                    ["bm_w_aug_f90"] = "Thales F90",
                    ["bm_wp_aug_fg_a3"] = "A3 Rail",
                    ["bm_wp_aug_body_f90"] = "Thales F90 Kit",
                    --Boatgun
                    ["bm_w_corgi"] = "FN F2000 Tactical TR",
                    --AK12
                    ["bm_w_ak12"] = "Kalashnikov Concern AK-12",
                    --Ak5
                    ["bm_w_ak5"] = "Bofors Ak 5",
                    ["bm_w_ak5b"] = "Bofors Ak 5B",
                    ["bm_w_ak5c"] = "Bofors Ak 5C",
                    ["bm_w_ak5_fnc"] = "FN FNC",
                    ["bm_wp_ak5_fg_ak5c"] = "Ak 5C Handguard",
                    ["bm_wp_ak5_fg_fnc"] = "FN FNC Handguard",
                    ["bm_wp_ak5_s_ak5b"] = "Ak 5B Stock",
                    ["bm_wp_ak5_s_ak5c"] = "Ak 5C Stock",
                    --CAR-4
                    ["bm_w_m4"] = "Colt M4A1",
                    ["bm_w_m4_mk12"] = "Mk 12 SPR",
                    ["bm_w_m4_lr300"] = "ZM LR-300",
                    --AK74
                    ["bm_w_ak74"] = "Kalashnikov Concern AKS-74",
                    --805
                    ["bm_w_hajk"] = "CZ 805 BREN",
                    ["bm_wp_hajk_b_short"] = "A2 Barrel",
                    --TAR-21
                    ["bm_w_komodo"] = "IWI X95",
                    --OICW
                    ["bm_w_osipr"] = "XM29 OICW",

                    --M16
                    ["bm_w_m16"] = "Colt M16A4",
                    ["bm_w_m16a1"] = "Colt M16A1",
                    ["bm_wp_m16_fg_railed"] = "Daniel Defense Lite Rail",
                    ["bm_wp_m16_fg_vietnam"] = "M16A1 Handguard",
                    --["bm_wp_m16_s_solid"] = "M16 Stock",
                    --L85
                    ["bm_w_l85a2"] = "BAE L85A2",
                    ["bm_wp_l85a2_b_long"] = "Long Barrel",
                    ["bm_wp_l85a2_b_short"] = "Short Barrel",
                    ["bm_wp_l85a2_g_worn"] = "Taped Pistol Grip",
                    ["bm_wp_l85a2_fg_short"] = "Daniel Defense L85 Quad Rail",
                    --Krink
                    ["bm_w_akmsu"] = "AKMSU",
                    ["bm_w_x_akmsu"] = "Akimbo AKMSUs",
                    ["bm_wp_akmsu_fg_rail"] = "Samson K-Rail",
                    --AKM
                    ["bm_w_akm"] = "Kalashnikov Concern AKMS",
                    ["bm_w_akm_gold"] = "Gold Plated AKMS",
                    --Nipples
                    ["bm_w_tkb"] = "Tula Arms TKB-059",
                    --Groza
                    ["bm_w_groza"] = "TsKIB SOO Groza-1",
                    --Custom Rifles
                        ["bm_w_fik22"] = "Ruger 10/22",
                        --ACR 2012
                        ["bm_w_acr_2012"] = "Remington ACR",
                        --MW2023 ARX-200
                        ["bm_w_soa"] = "Beretta ARX-200",
                        --BO6 CETME Model L
                        ["bm_w_modl"] = "CETME Model L",


                --[[DMRs]]
                    --417
                    ["bm_w_contraband"] = "H&K HK417 w/ M203",
                    ["bm_w_contraband_m16"] = "Colt M16A1 w/ M203",
                    ["bm_w_contraband_mpx"] = "SIG MPX w/ M203",
                    ["bm_m203_weapon_sc_desc_pc"] = "The big sister to Scarface's personal \"Little Friend\" M16.\n\n#{skill_color}#Deals 25% of its damage through body armor and can pierce enemies.##\nPressing #{skill_color}#$BTN_BIPOD## switches to the undermounted grenade launcher.",
                    ["bm_m203_weapon_sc_desc"] = "The big sister to Scarface's personal \"Little Friend\" M16.\n\n#{skill_color}#Deals 25% of its damage through body armor and can pierce enemies.##\nHolding #{skill_color}#$BTN_BIPOD## switches to the undermounted grenade launcher.",
                        --VMP
                        ["bm_m203_vmp_sc_desc_pc"] = "A replica of Scarface's personal \"Little Friend\" M16.\n\nPressing #{skill_color}#$BTN_BIPOD## switches to the undermounted grenade launcher.",
                        ["bm_m203_vmp_sc_desc"] = "A replica of Scarface's personal \"Little Friend\" M16.\n\nHolding #{skill_color}#$BTN_BIPOD## switches to the undermounted grenade launcher.",

                    --SCAR
                    ["bm_w_scar"] = "FN Mk.17",
                    ["bm_w_scar_l"] = "FN Mk.16",
                    ["bm_w_scar_hamr"] = "FN HAMR",
                    ["bm_wp_scar_fg_railext"] = "PWS SCAR Rail Extension",
                    ["bm_wp_scar_s_sniper"] = "Mk.20 Stock",
                    --FAL
                    ["bm_w_fal"] = "FN FAL",
                    ["bm_w_fal_l1a1"] = "FAL L1A1",
                    ["bm_w_fal_sa58"] = "DSA SA58 OSW",
                    ["bm_w_fal_idf"] = "IWI Romat",
                    ["bm_wp_fal_body_standard"] = "DSA SA58 Handguard",
                    ["bm_wp_fal_fg_wood"] = "Wooden FAL Handguard",
                    ["bm_wp_fal_fg_04"] = "DSA Freefloat Handguard",
                    ["bm_wp_fal_fg_03"] = "IWI Romat Handguard",
                    ["bm_wp_fal_g_01"] = "Tapco FAL Pistol Grip",
                    ["bm_wp_fal_m_01"] = "20rnd FAL Magazine",
                    ["bm_wp_fal_s_01"] = "Sidefolding FAL Stock",
                    ["bm_wp_fal_s_03"] = "Magpul FAL PRS Stock",
                    ["bm_wp_upg_vintage_fal_sc"] = "20rnd Magazine",
                    --Galil
                    ["bm_w_galil"] = "IWI Galil ARM",
                    ["bm_w_galil_galatz"] = "IWI Galatz",
                    ["bm_w_galil_mar"] = "IWI Micro Galil",
                    ["bm_w_galil_556"] = "IWI Galil ARM",
                    ["bm_w_galil_mar_556"] = "IWI Micro Galil",
                    ["bm_wp_galil_fg_sniper"] = "IWI Galatz Handguard",
                    ["bm_wp_galil_fg_sar"] = "IWI Galil SAR Handguard",
                    ["bm_wp_galil_fg_mar"] = "IWI Galil MAR Handguard",
                    ["bm_wp_galil_fg_fab"] = "FAB Defense VFR GA Handguard",
                    ["bm_wp_galil_g_sniper"] = "IWI Galatz Pistol Grip",
                    ["bm_wp_galil_s_sniper"] = "IWI Galatz Wooden Stock",
                    ["bm_wp_galil_s_skeletal"] = "IWI Galil MAR Stock",
                    ["bm_wp_galil_s_light"] = "IWI Galatz Skeleton Stock",
                    ["bm_wp_galil_s_fab"] = "FAB Defense MG-CP Cheek Pad",
                    --AS VAL
                    ["bm_w_asval"] = "Tula Arms AS \"Val\"",
                    ["bm_wp_asval_b_proto"] = "Prototype Barrel",
                    ["bm_wp_asval_s_solid"] = "VSS Stock",

                    --Raifu
                    ["bm_w_g3"] = "H&K G3A3",
                    ["bm_w_g3_hk33"] = "H&K HK33",
                    ["bm_w_g3_sg1"] = "H&K G3SG1",
                    ["bm_w_g3_msg"] = "H&K MSG90",
                    ["bm_w_g3_psg"] = "H&K PSG-1",
                    ["bm_w_g3_fo3"] = "R91",
                    ["bm_g3_sc_desc"] = "Acting as the big sister to the MP5 and HK21, this rifle's accuracy rivals that of snipers.\n\n#{skill_color}#Deals 50% of its damage through body armor and can pierce enemies.##",
                    ["bm_g3_ap25_sc_desc"] = "Acting as the big sister to the MP5 and HK21, this rifle's accuracy rivals that of snipers.\n\n#{skill_color}#Deals 75% of its damage through body armor and can pierce enemies.##",
                    ["bm_g3_sg1_sc_desc"] = "Acting as the big sister to the MP5 and HK21, this rifle's accuracy rivals that of snipers.\n\n#{skill_color}#Can pierce body armor, multiple enemies, shields within max damage range and thin walls.##",
                    ["bm_wp_g3_b_short"] = "Short Barrel",
                    ["bm_wp_g3_b_sniper"] = "PSG-1 Barrel",
                    ["bm_wp_g3_fg_psg"] = "PSG-1 Handguard",
                    ["bm_wp_g3_fg_railed"] = "FAB Defense G3-RS Handguard",
                    ["bm_wp_g3_fg_retro"] = "Wooden Slimline Handguard",
                    ["bm_wp_g3_fg_retro_plastic"] = "Slimline Handguard",
                    ["bm_wp_g3_g_retro"] = "G3 Ergo Grip",
                    ["bm_wp_g3_g_sniper"] = "PSG-1 Wooden Pistol Grip",
                    ["bm_wp_g3_s_sniper"] = "PSG-1 Stock",
                    --M308
                    ["bm_w_m14"] = "Springfield Armory M14 DMR",
                    ["bm_wp_m14_body_ebr"] = "Sage EBR Chassis",
                    ["bm_wp_m14_body_jae"] = "JAE 100 G3 Stock",
                    ["bm_wp_upg_o_m14_scopemount"] = "Sun Optics USA M14/M1A Scope Mount",
                    --Shak12
                    ["bm_w_shak12"] = "Kalashnikov Concern ShAK-12",
                    --HCAR
                    ["bm_w_hcar"] = "Ohio Ordnance HCAR",
                    ["bm_w_hcar_bar"] = "Browning BAR",
                    --GARAND
                    ["bm_w_ching"] = "Springfield Armory M1 Garand",
                    ["bm_wp_ching_fg_railed"] = "Amega Mini-Scout-Mount",
                    --Custom DMRs
                        --G3 HK79
                        ["bm_g3hk79_sc_desc_pc"] = "A variant of the G3 that comes equipped with an #{skill_color}#underbarrel grenade launcher## and #{skill_color}#deals 50% of its damage through body armor and can pierce enemies and thin walls.##\n\nPress #{skill_color}#$BTN_BIPOD## to switch to the grenade launcher.",

                --[[SNIPERS]]
                    --Titty
                    ["bm_w_tti"] = "Taran Tactical TR-1 AR-10",
                    --QBU88
                    ["bm_w_qbu88"] = "Norinco QBU-88",
                    --Icky Vicky
                    ["bm_w_victor"] = "SAINT Victor AR-15",

                    --R700
                    ["bm_w_r700"] = "Remington Model 700P",
                    --Repeater
                    ["bm_w_winchester1874"] = "Winchester Model 1873",
                    ["bm_wp_winchester_b_long"] = "Long Barrel",
                    ["bm_wp_winchester_b_suppressed"] = "Suppressor",
                    --MSR
                    ["bm_w_msr"] = "Remington MSR",
                    ["bm_wp_snp_msr_ns_suppressor"] = "AAC TiTAN-QD Suppressor",
                    ["bm_wp_msr_body_msr"] = "MSR Aluminum Stock & Receiver",
                    --Scunt
                    ["bm_w_scout"] = "Steyr Scout",
                    --AWP
                    ["bm_w_awp"] = "Accuracy International AW-F",
                    ["bm_wp_awp_stock_lightweight"] = "AT308 Stock",

                    --Drako
                    ["bm_w_siltstone"] = "Kalashnikov Concern SVD",
                    --WA2000
                    ["bm_w_wa2000"] = "Walther WA2000",
                    ["bm_wp_wa2000_g_walnut"] = "Walnut Furniture",
                    ["bm_wp_wa2000_g_stealth"] = "Black Furniture",
                    ["bm_wp_wa2000_g_light"] = "Lightweight Furniture",

                    --SBL
                    ["bm_w_sbl"] = "Marlin Model 1895SBL",
                    --G2
                    ["bm_w_contender"] = "Thompson Center G2 Contender",
                    ["bm_wp_contender_grip_m4"] = "Choate M4 Adapter Grip",
                    --Moist Nugget
                    ["bm_w_mosin"] = "Mosin Nagant M91/30",
                    ["bm_wp_mosin_b_sniper"] = "Nagant Suppressor",
                    ["bm_wp_mosin_body_conceal"] = "Black Polymer Stock",
                    --Model 70
                    ["bm_w_model70"] = "Winchester Model 70",
                    --R93
                    ["bm_w_r93"] = "Blaser R93 Tactical 2",
                    ["bm_wp_r93_b_suppressed"] = "SilencerCo Harvester 338 Suppressor",
                    ["bm_wp_r93_body_wood"] = "Long Range Sporter 2 Stock",
                    --SRS
                    ["bm_w_desertfox"] = "DTA Stealth Recon Scout",
                    --Flintlock
                    ["bm_w_bessy"] = "Land Pattern Musket",

                    --M95
                    ["bm_w_m95"] = "Barrett M95",
                    ["bm_wp_m95_b_barrel_long"] = "Long Barrel w/AW50F Muzzle Brake",
                    --Custom Snipers
                        --Guerilla
                        ["bm_w_sgs"] = "SIG 542",
                        --AMR2
                        ["bm_w_amr2"] = "CSI AMR-2",
                        --M200
                        ["bm_w_m200"] = "Cheytac M200",
                        --Marlin 1894
                        ["bm_w_m1894"] = "Marlin 1894",
                        --SPX Centerfire
                        ["bm_w_moss464spx"] = "Mossberg SPX Centerfire",
                        --Winchester 1894
                        ["bm_w_winchester1894"] = "Winchester 1894",
                        --SVD
                        ["bm_w_svd"] = "Kalashnikov Concern SVD",
                        --L115
                        ["bm_w_l115"] = "Accuracy International L115",
                        --"PTRS"
                        ["bm_w_mptango41"] = "\"PTRS-41\"",
                        --PD3 Lynx
                        ["bm_w_pd3_lynx"] = "SERO Gepard M6",
                        --M107
                        ["bm_w_m107cq"] = "Barrett M107CQ",
                        ["bm_m107cq_sc_desc"] = "If the M95 wasn't up to speed, then the M107 will deliver what you want as a fine, red mist.\n\n#{skill_color}#Can pierce multiple enemies, their body armor, shields, titan-shields and thin walls.##",

                --[[SPECIALS]]
                    --GL40
                    ["bm_w_gre_m79"] = "Springfield Armory M79",
                    --3GL
                    ["bm_w_ms3gl"] = "Metal Storm 3GL",
                    --PIGLET/M32
                    ["bm_w_m32"] = "Milkor MGL",
                    --China Puff
                    ["bm_w_china"] = "NAWS China Lake",
                    --Compact 40mm
                    ["bm_w_slap"] = "H&K M320",
                    --Arbiter
                    ["bm_w_arbiter"] = "ATK XM25",
                    --Wat is flash haow do u do it? haow 2 flash cartoonz? ADOEB FLASH... adoeb falsh... CS... 6.... a dobe.... a dobe
                    ["bm_w_ray"] = "Northrop M202 FLASH",
                    --RPG
                    ["bm_w_rpg7"] = "Bazalt RPG-7",

                    ["bm_w_arblast"] = "Arbalest",
                    ["bm_w_frankish"] = "Frankish Bow",
                    ["bm_w_hunter"] = "Avalanche CB1-50 Pistol Grip Crossbow",
                    ["bm_w_elastic"] = "Hoyt Carbon Spyder ZT 30 Bow",
                    ["bm_wp_elastic_body_tactic"] = "Hoyt Ignite Riser",

                --Attachments

                    --Gadgets
                        ["bm_wp_upg_fl_pis_tlr1"] = "Streamlight TLR-1 Flashlight",
                        ["bm_wp_upg_fl_pis_laser"] = "Aim Sports LH002 Laser Sight",
                        ["bm_wp_upg_fl_x400v"] = "SureFire X400V-IRC Laser Light",
                        ["bm_wp_upg_fl_crimson"] = "Crimson Trace CMR-201 Laser Sight",
                        ["bm_wp_upg_fl_pis_m3x"] = "Insight Technology M3X Flashlight",
                        ["bm_wp_upg_fl_pis_perst"] = "ZenitCo Perst-4M Laser Sight",

                        ["bm_wp_upg_fl_ass_smg_sho_surefire"] = "SureFire Scout Flashlight",
                        ["bm_wp_upg_fl_ass_laser"] = "Offset Mount Laser Sight",
                        ["bm_wp_upg_fl_ass_smg_sho_peqbox"] = "Insight Technology AN/PEQ-5 Laser Sight",
                        ["bm_wp_upg_fl_ass_utg"] = "UTG P38 Laser Light",
                        ["bm_wp_upg_fl_ass_peq15"] = "Insight Technology AN/PEQ-15 Laser Light",
                        ["bm_wp_upg_fl_dbal_laser"] = "Steiner DBAL-PL Laser Sight",

                    --Muzzle Devices
                        ["bm_wp_upg_ns_meatgrinder"] = "Standoff Muzzle Device",
                        ["bm_wp_upg_ns_typhoon"] = "Omega Defense Muzzle Brake", --Internal name implies it's the Beretta TYPHOON but it resembles Omega Defense's more.
                        ["bm_wp_upg_pis_ns_flash"] = "CCF Titanium Flash Suppressor",

                        ["bm_wp_upg_ns_pis_small"] = "Thompson Machine Poseidon Suppressor",
                        ["bm_wp_upg_ns_pis_medium"] = "GemTech SFN Suppressor", --Close enough... it's sectioned similarly enough for me to just name it this
                        ["bm_wp_upg_ns_pis_large"] = "SilencerCo Osprey Suppressor",
                        ["bm_wp_upg_ns_medium_gem"] = "GemTech Blackside Suppressor",
                        ["bm_wp_upg_ns_large_kac"] = "KAC MK.23 Suppressor",
                        ["bm_wp_upg_ns_pis_jungle"] = "FX-HND Suppressor",
                        ["bm_wp_upg_ns_pis_putnik"] = "RS Putnik Suppressor",
                        ["bm_wp_upg_ns_ass_filter"] = "Oil Filter",

                        ["bm_wp_upg_ns_ass_smg_small"] = "GemTech HALO Suppressor", --not 100% but I can't find any other suppressor that is similar to this one's two-piece construction and the ability to wrap around an A2 style muzzle brake
                        ["bm_wp_upg_ns_ass_smg_medium"] = "Small Arms Industries M80 Suppressor",
                        ["bm_wp_upg_ns_ass_smg_large"] = "GOV MOD 1 Suppressor", --Couldn't find an IRL equivalent, name is just what it says on the tin, literally
                        ["bm_wp_upg_ak_ns_tgp"] = "TGP-A Suppressor",
                        ["bm_wp_victor_ns_omega"] = "SilencerCo Omega 36M Suppressor",
                        ["bm_wp_kacchainsaw_suppressor"] = "KAC QDSS NT4 Suppressor",

                        ["bm_wp_ultima_ns_comp"] = "Hi-Tech Howitzer70 Muzzle Brake",
                        ["bm_wp_upg_ns_shot_shark"] = "Tromix Shark Breaching Brake",
                        ["bm_wp_upg_shot_ns_king"] = "King Armory KA-1212 Breaching Brake",
                        ["bm_wp_upg_ns_shot_thick"] = "Shotgun Suppressor",
                        ["bm_wp_upg_ns_sho_salvo_large"] = "SilencerCo Salvo 12 Suppressor",

                        ["bm_wp_upg_ns_ass_smg_stubby"] = "VFC BM4 Flash Hider", --airsoft part AFAIK, lol (VFC Baby M4)
                        ["bm_wp_upg_ns_ass_smg_tank"] = "G&P BM Compensator", --airsoft part AFAIK, lol (G&P Baby Monster) also the little "sight" post on it is actually for an AR15 gas tube, lmao
                        ["bm_wp_upg_ns_ass_smg_firepig"] = "Noveske KX3 Compensator",
                        ["bm_wp_upg_ass_ns_jprifles"] = "JPE Bennie Cooley Muzzle Brake",
                        ["bm_wp_upg_ass_ns_linear"] = "KIES Blast Master Linear Compensator",
                        ["bm_wp_upg_ass_ns_surefire"] = "SureFire MBK Muzzle Brake",
                        ["bm_wp_ns_battle"] = "Battlecomp 2.0 Compensator",
                        ["bm_wp_ak_upg_ns_zenitco"] = "ZenitCo DTK-1 Compensator",
                        ["bm_wp_upg_ns_ass_smg_v6"] = "Kel-Tec V6 Compensator",
                        ["bm_wp_kacchainsaw_muzzle"] = "KAC QDC MAMS Muzzle Brake",
                        ["bm_wp_hk51b_ns_jcomp"] = "JCOMP Gen2 Compensator",
                        ["bm_wp_awp_ns_muzzle"] = "Accuracy International Muzzle Brake",


                    --Glock Parts
                        ["bm_wp_g18c_m_mag_33rnd"] = "Extended Glock Magazine",
                        ["bm_wp_g18c_g_ergo"] = "Hogue Handall Grip Sleeve",
                        ["bm_wp_pis_g_laser"] = "Crimson Trace Laser Grip",
                        ["bm_wp_pis_g_beavertail"] = "Beavertail Grip Extension",

                    --AK parts
                        ["bm_wp_upg_ak_fg_krebs"] = "Krebs UFM Keymod System Handguard",
                        ["bm_wp_upg_ak_fg_trax"] = "Strike Industries TRAX Handguard",
                        ["bm_wp_upg_ak_g_rk3"] = "ZenitCo PK-3 Pistol Grip",
                        ["bm_wp_upg_ak_fg_zenit"] = "ZenitCo Handguard",
                        ["bm_wp_upg_o_ak_scopemount"] = "K-VAR KV-04S Optic Mount",
                        ["bm_wp_upg_ak_m_uspalm"] = "30rnd US PALM AK30 Magazine",
                        ["bm_wp_upg_ns_ass_pbs1"] = "PBS-1 Suppressor",
                        ["bm_wp_upg_ass_ak_b_zastava"] = "Zastava M76 Barrel",
                        ["bm_wp_upg_ak_b_draco"] = "Draco Pistol Barrel",
                        ["bm_wp_upg_ak_b_ak105"] = "AK-105 Barrel",
                        ["bm_wp_upg_ak_ns_jmac"] = "JMac Customs MTC-1",
                        ["bm_wp_upg_ak_m_quad"] = "60rnd KC Magazine",
                        ["bm_wp_ak_m_drum"] = "75rnd AK Drum",
                        ["bm_wp_ak_fg_combo2"] = "Ultimak AK Optic Mount",
                        ["bm_wp_ak_fg_combo3"] = "Ultimak AK Modular Rail Forend System",
                        ["bm_wp_upg_ak_fg_tapco"] = "Tapco Intrafuse Handguard",
                        ["bm_wp_upg_fg_midwest"] = "Midwest Industries Quad Rail",
                        ["bm_wp_upg_ak_g_hgrip"] = "Hogue OverMolded AK Pistol Grip",
                        ["bm_wp_upg_ak_g_pgrip"] = "US PALM Enhanced Pistol Grip",
                        ["bm_wp_ak_s_folding"] = "Underfolding AK Stock",
                        ["bm_wp_ak_s_skfoldable"] = "Sidefolding AK Stock",
                        ["bm_wp_ak_s_psl"] = "PSL Thumbhole Stock",
                        ["bm_wp_ak_upper_zenitco"] = "ZenitCo B-33 Dust Cover",
                        ["bm_wp_ak_upg_fg_zenitco"] = "ZenitCo Sport-1 Kit",
                        ["bm_wp_ak_upg_dh_zenitco"] = "ZenitCo RP-5 Charging Handle",
                        ["wpn_fps_upg_ak_g_gradus"] = "FAB Defense Gradus Ergo Grip",
                        ["wpn_fps_upg_ak_g_edg"] = "Evolution Defense Textured Grip",
                        ["wpn_fps_upg_ak_g_rk9"] = "ZenitCo RK-9 Grip",
                        ["bm_wp_ak_upg_s_zenitco"] = "ZenitCo PT-1 Telescopic Stock",

                    --Sights
                        ["bm_wp_upg_o_marksmansight_rear_desc"] = "Meprolight Tru-Dot Adjustable Sight Set",
                        ["bm_wp_upg_o_rmr"] = "Trijicon RMR Red Dot Sight",

                        ["bm_wp_upg_o_docter"] = "IRONDOT w/Docter Sight II Plus Red Dot Sight",
                        ["bm_wp_upg_o_reflex"] = "Red Dot Sight",
                        ["bm_wp_upg_o_cmore"] = "C-More Railway Red Dot Sight",
                        ["bm_wp_upg_o_rx01"] = "Trijicon RX01 Red Dot Sight",
                        ["bm_wp_upg_o_rx30"] = "Trijicon RX30 Red Dot Sight",

                        ["bm_wp_upg_o_cs"] = "Aimpoint CS Red Dot Sight",
                        ["bm_wp_upg_o_aimpoint"] = "Aimpoint PRO Red Dot Sight",
                        ["bm_wp_upg_o_t1micro"] = "Aimpoint Micro T-1 Red Dot Sight",
                        ["bm_wp_upg_o_tf90"] = "Tech Force TF90 Red Dot Sight",

                        ["bm_wp_upg_o_fc1"] = "DI Optical FC1 Prismatic Red Dot Sight",
                        ["bm_wp_upg_o_eotech"] = "EOTech 553 Holographic Sight",
                        ["bm_wp_upg_o_eotech_xps"] = "EOTech EXPS3 Holographic Sight",
                        ["bm_wp_upg_o_uh"] = "AMG UH-1 Holographic Sight",

                        ["bm_wp_upg_o_specter"] = "ELCAN Specter DR 1-4x Scope",
                        ["bm_wp_upg_o_acog"] = "Trijicon ACOG Scope",
                        ["bm_wp_upg_o_poe"] = "BelOMO PO4x24P Scope",
                        ["bm_wp_upg_o_bmg"] = "Trijicon 6x48 Scope",

                        ["bm_wp_upg_o_spot"] = "NcStar ADO 3x42 Scope w/Rangefinder",

                        ["bm_wp_upg_o_atibal"] = "Atibal MROC 3x32 Scope w/Micro Red Dot",
                        ["bm_wpn_fps_upg_o_hamr"] = "Leupold Mk. 4 HAMR 4x24 Scope",

                        ["bm_wp_upg_o_northtac"] = "Northtac Assault Optic 1-4x28 w/Micro Red Dot",
                        ["bm_wp_uupg_o_schmidt"] = "Schmidt & Bender 5-45x56 PM II High Power",

                        --"Schmidt & Bender 1-8x24 PM Short Dot"
                        ["bm_wp_upg_o_shortdot"] = "Schmidt & Bender 1-8x24 PM Short Dot",
                        ["bm_wp_upg_o_shortdot_dmc"] = "Schmidt & Bender 1-8x24 PM Short Dot",
                        ["bm_wp_upg_o_leupold"] = "Leupold Mark 4 LR/T M1 w/BORS",
                        ["bm_wp_upg_o_box"] = "Pulsar Digisight LRF N960 NV Scope",

                        ["bm_wpn_fps_upg_o_45iron"] = "XS Sights Angled Sights",
                        ["bm_wpn_fps_upg_o_45rds"] = "Leupold Deltapoint Pro Angled RDS",
                        ["bm_wpn_fps_upg_o_45rds_v2"] = "Aimpoint Micro T-1 Red Dot Sight",

                        ["bm_wpn_fps_upg_o_xpsg33_magnifier"] = "Aimpoint 3XMag Magnifier",
                        ["bm_wpn_fps_upg_o_sig"] = "SIG Juliet3 Magnifier",

                        ["bm_wp_upg_o_mbus_rear"] = "Magpul MBUS Back-up Sights",

                    --Vertical Grips
                        ["bm_wp_upg_vg_tac"] = "Knights Armament Co. VFG",
                        ["bm_wp_upg_vg_stubby"] = "Tango Down QD Stubby VFG",
                        ["bm_wp_upg_vg_afg"] = "Magpul AFG 2",

                    --STANAG compatible mags
                        ["bm_wp_upg_vintage_sc"] = "20rnd STANAG Magazine",
                        ["bm_wp_m4_m_pmag"] = "30rnd Magpul PMAG GEN1 Magazine",
                        ["bm_wp_l85a2_m_emag"] = "30rnd Magpul EMAG Magazine",
                        ["bm_wp_upg_m4_m_quad"] = "60rnd SureFire Magazine",
                        ["bm_wp_m4_m_drum"] = "100rnd Beta-C Dual Drum",
                        ["bm_wp_upg_m4_m_l5"] = "30rnd Lancer Systems L5 AW Magazine",
                        ["bm_wp_m4_uupg_m_strike"] = "33rnd Strike Industries Magazine",
                        ["bm_wp_m4_m_quick"] = "Magpul Magazine Assist",

                    --AR15 parts
                        ["bm_wp_m4_uupg_b_sd"] = "Suppressed Barrel",
                        ["bm_wp_upg_ass_m4_b_beowulf"] = "Heavy Barrel",

                        ["bm_wp_m4_upper_reciever_edge"] = "VLTOR Upper Receiver",
                        ["bm_wp_upg_ass_m4_upper_reciever_ballos"] = "2A-Arm BALIOS Upper Receiver",
                        ["bm_wp_upg_ass_m4_upper_reciever_core"] = "CORE15 Upper Receiver",
                        ["bm_wp_upg_ass_m4_lower_reciever_core"] = "CORE15 Lower Receiver",
                        ["bm_wp_m4_upper_radian"] = "Radian Model 1 Upper Receiver",
                        ["bm_wp_m4_lower_radian"] = "Radian A-DAC 15 Lower Receiver",

                        ["bm_wp_m4_uupg_fg_radian"] = "Radian Model 1 Handguard",
                        ["bm_wp_upg_fg_jp"] = "JPE Modular Handguard",
                        ["bm_wp_m4_uupg_fg_lr300"] = "LR300 Handguard",
                        ["bm_wp_upg_fg_smr"] = "Geissele Super Modular Rail",
                        ["bm_wp_upg_smg_olympic_fg_lr300"] = "Short LR300 Handguard",
                        ["bm_wp_upg_ass_m16_fg_stag"] = "Stag Arms Model 8T Handguard",
                        ["bm_wp_upg_ass_m4_fg_moe"] = "Magpul MOE SL Handguard",
                        ["bm_wp_upg_ass_m4_fg_lvoa"] = "War Sport LVOA Handguard",

                        ["bm_wp_m4_s_standard"] = "Bushmaster LE Stock",
                        ["bm_wp_m4_s_pts"] = "Magpul PTS Stock",
                        ["bm_wp_m4_uupg_s_fold"] = "LR300 Folding Stock",
                        ["bm_wp_upg_m4_s_crane"] = "NSWC Crane Stock",
                        ["bm_wp_upg_m4_s_mk46"] = "NSWC Crane Stock w/Cheek Pad",
                        ["bm_wp_upg_m4_s_ubr"] = "Magpul UBR Stock",
                        ["bm_wp_tti_s_vltor"] = "VLTOR E-MOD Stock",
                        ["bm_wp_victor_s_mod0"] = "BCM MOD 0 Stock",
                        ["bm_wp_sko12_stock"] = "Standard Mfg AR Stock",
                        ["bm_wp_m4_uupg_s_zulu"] = "ODIN Works Zulu 2.0 Stock",
                        ["bm_wp_olympic_s_short"] = "Rock River Arms Pistol Buffer Tube",

                        ["bm_wp_m4_g_ergo"] = "Command Arms UPG16 Pistol Grip",
                        ["bm_wp_m4_g_sniper"] = "PSG Style Pistol Grip",
                        ["bm_wp_upg_m4_g_hgrip"] = "Houge Rubber Ergo Grip",
                        ["bm_wp_upg_m4_g_mgrip"] = "Magpul MOE-K Pistol Grip",
                        ["bm_wp_tti_g_grippy"] = "Houge OverMolded Grip",
                        ["bm_wp_victor_g_mod3"] = "BCM MOD 3 Grip",
                        ["bm_wp_sko12_grip"] = "Standard Mfg AR Grip",
                        ["bm_wp_upg_g_m4_surgeon"] = "Tactical Dynamics Skeletonized Pistol Grip",
                        ["bm_wp_m4_g_billet"] = "JL Billet AR Grip",

                    ["bm_wp_upg_lmg_lionbipod"] = "Bipod",

                --[[MELEE]]
                    ["bm_melee_kabar"] = "USMC KA-BAR",
                    ["bm_melee_kampfmesser"] = "KM 2000",
                    ["bm_melee_gerber"] = "Gerber DMF Folder",
                    ["bm_melee_tomahawk"] = "Gerber Downrange Tomahawk",
                    ["bm_melee_becker"] = "KA-BAR Becker Tac Tool",
                    ["bm_melee_baton"] = "ASP Friction Loc Baton",
                    ["bm_melee_shovel"] = "K.L.A.S.",
                    ["bm_melee_baseballbat"] = "\"Lucille\"",
                    ["bm_melee_bayonet"] = "AKM Type II Bayonet",
                    ["bm_melee_bullseye"] = "Smith & Wesson Bullseye Hatchet",
                    ["bm_melee_x46"] = "Robson Knives X46 Utility Survival Knife",
                    ["bm_melee_dingdong"] = "Gerber Ding Dong Breaching Tool",
                    ["bm_melee_cleaver"] = "Cleaver",
                    ["bm_melee_kabar_tanto"] = "KA-BAR Tanto",
                    ["bm_melee_chef"] = "Chef Knife",
                    ["bm_melee_fairbair"] = "Fairbairn-Sykes Fighting Knife",
                    ["bm_melee_model24"] = "Model 24 Stielhandgranate",
                    ["bm_melee_hammer"] = "Jacket's Hammer",
                    ["bm_melee_meat_cleaver"] = "Dragan's Cleaver",
                    ["bm_melee_poker"] = "Firewood Poker",
                    ["bm_melee_tenderizer"] = "Meat Tenderizer",
                    ["bm_melee_fork"] = "BBQ Fork",
                    ["bm_melee_mining_pick"] = "Pickaxe",
                    ["bm_melee_bowie"] = "Bowie Knife",
                    ["bm_melee_branding_iron"] = "Branding Iron",
                    ["bm_melee_oldbaton"] = "Nightstick",
                    ["bm_melee_detector"] = "Garrett Handheld Metal Detector",
                    ["bm_melee_taser"] = "ZAP Stun Baton",
                    ["bm_melee_cqc"] = "Kunai",
                    ["bm_melee_twins"] = "Sais",
                    ["bm_melee_tiger"] = "Tekko-Kagi",
                    ["bm_melee_pugio"] = "Extrema Ratio Pugio SE",
                    ["bm_melee_gator"] = "Gerber Gator Machete Pro",
                    ["bm_melee_scoutknife"] = "Morakniv Classic Scout 39",
                    ["bm_melee_shawn"] = "Antique Sheep Shears",
                    ["bm_melee_stick"] = "Shepherd's Crook",
                    ["bm_melee_nin"] = "Paslode IM90i Nailgun",
                    ["bm_melee_ballistic"] = "Ballistic Knives",
                    ["bm_melee_wing"] = "Benchmade Model 42 Balisong",
                    ["bm_melee_cs"] = "Homelite Super 2 Chainsaw",
                    ["bm_melee_brick"] = "Motorola DynaTAC 8000X",
                    ["bm_melee_sword"] = "Pencil",
                    ["bm_melee_oxide"] = "UVSR Taiga-1",
                    ["bm_melee_selfie"] = "PolarPro PowerPole GoPro Extension",
                    ["bm_melee_twins"] = "Shureido Sai",

                --[[THROWABLES]]
                    ["bm_grenade_frag"] = "M67 Fragmentation Grenade",
                    ["bm_grenade_frag_com"] = "M67 Fragmentation Grenade - OVERKILL Model",
                    ["bm_wpn_prj_hur"] = "Kit Rae Aircobra Throwing Axe",
                    ["bm_wpn_prj_target"] = "Blazing Arrow Ninja Throwing Knife",
            
        -- V14: dev-64bit localization additions.
        ["bm_w_pmm"] = "Makarov PM",
        ["bm_w_x_pmm"] = "Akimbo Makarovs",
        ["bm_w_speen"] = "Trailblazer Pivot",
        ["bm_w_x_shepheard"] = "Akimbo SIG MPXs",
        ["bm_w_dart"] = "Pneu-Dart X-2",
        ["bm_melee_iceaxe"] = "Black Diamond Viper Ice Axe",
    })
        end
    end 

            local yurenjie = nil
            if Month == "4" and Day == "1" then
                yurenjie = true
            end


            local twirl = math.rand(1)
            local shalashaska = 0.06
            if yurenjie then
                shalashaska = 1
            end
            if bobcat or (not easterless and (twirl <= shalashaska)) then
                LocalizationManager:add_localized_strings({
                    ["bm_w_peacemaker"] = "左轮山猫",
                    ["bm_w_peacemaker_desc"] = "左轮山猫",
                    ["bm_ap_weapon_peacemaker_sc_desc"] = "左轮山猫",
                    ["bm_wp_peacemaker_barrel_long"] = "左轮山猫",
                    ["bm_wp_peacemaker_barrel_short"] = "左轮山猫",
                    ["bm_wp_peacemaker_handle_bling"] = "左轮山猫",
                    ["bm_wp_peacemaker_rifle_stock"] = "左轮山猫",
                    ["bm_menu_ro_barrel"] = "左轮山猫",
                    ["bm_menu_ro_stock"] = "左轮山猫",
                    ["bm_menu_ro_modifier"] = "左轮山猫",
                    ["bm_menu_ro_charm"] = "左轮山猫",
                    ["bm_menu_ro_grip"] = "左轮山猫",

                    ["bm_m134_sc_desc"] = "不可言喻......",  --minigun
                    ["bm_wp_upg_suppressor_boss"] = "“螃蟹大战！！！”\n\n使武器#{skill_color}#消音##，并#{risk}#降低敌人规避你瞄准的概率##。"
                })
            end

            local game_meme = math.rand(1)
            local game_meme_fun = 0.05
            if yurenjie then
                game_meme_fun = 1
            end
            if eggplant or (not easterless and (game_meme <= game_meme_fun)) then
                LocalizationManager:add_localized_strings({
                    -- HD2
                    ["bm_menu_liberty_saves_me"] = "[##民主护佑##]\n身穿此护甲时，有##10%##的几率免疫破甲伤害和##50%##的几率免疫致命伤害。",
                    -- PD3
                    ["menu_l_global_value_pd3_lynx_mod"] = "这是一件狗屎游戏的物品！",
                    -- 传奇
                    ["bm_melee_goat_info"] = "\"#{heat_warm_color}#屠龙宝刀，点击就送！##\"\n\n完全蓄力时命中敌人会在附近#{skill_color}#12##米内#{skill_color}#散播恐慌##。",
                    -- SanGuoSha
                    ["bm_wp_avelyn_desc"] = "“#{ghost_color}#万箭齐发##”\n“#{risk}#闪！##”\n\n一种真正的#{skill_color}#齐射##套件。\n让你可以一次射出#{skill_color}#3##发箭矢。",
                    -- CF
                    ["bm_w_kacchainsaw"] = "收割者",
                    ["bm_w_m16"] = "9000GP永久",
                    -- Genshin Impact
                    ["heist_deep"] = "原友觉醒",
                    -- apex
                    ["bm_w_fmg9"] = "平行手枪",
                    ["bm_w_mg42"] = "L-STAR充能机枪",
                    -- overwatch
                    ["bm_wp_upg_bazooka_desc"] = "#{heat_warm_color}#一枪——一个##\n这款驰名天下的狙击步枪以其标志性的枪鸣和一击必杀的能力而闻名。\n\n使用后能够#{skill_color}#穿透泰坦盾牌##。", -- "#{risk}#射击后会暂时强制退出瞄准。##" -- CN补丁已去除该效果
                    ["bm_bazooka_sc_desc"] = "#{heat_warm_color}#一枪——一个##\n这款驰名天下的狙击步枪以其标志性的枪鸣和一击必杀的能力而闻名。\n\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。", -- "#{risk}#射击后会暂时强制退出瞄准。##" -- CN补丁已去除该效果
                    ["bm_w_peacemaker"] = "维和者",
                    ["bm_ap_weapon_peacemaker_sc_desc"] = "“#{heat_warm_color}#正义可不会伸张自己##”\n\n\n辅助开火可以通过快速煽动击锤以#{important_1}#更高的后坐力、更低的有效射程和无法机瞄##为代价#{skill_color}#提高射速##进行速射。\n\n能够#{skill_color}#穿透敌人，护甲，盾牌以及薄墙壁##。"
                
        ,
        -- V14: dev-64bit localization additions.
        ["bm_wp_ak5_fg_fnc_desc"] = "“回应主人的愿望，是工具的喜悦。”\n\n就读于#{stats_positive}#青锖学园##的初中生，散发着浓厚的“主角”气场。",
        ["bm_rk62_sc_desc"] = "“#{stat_maxed}#多么美妙的惨叫！##听起来你快要#{stats_negative}#死了##！”\n\n就读于#{stats_positive}#青锖学园##的转校生，有着精灵耳的施虐狂，力求成为所在学校的“头领”，对芬子怀有执念。",
        ["bm_wp_wpn_fps_ass_g3_body_hk33"] = "HK33“中三”套件",
        ["bm_wp_wpn_fps_ass_g3_body_hk33_desc"] = "“你敢再这么叫我试试！”\n\n就读于#{stats_positive}#青锖学园##的初中生。尽管HK33态度高傲，同学们仍亲昵地叫她“中三”，令她十分懊恼。",
        ["bm_schakal_sc_desc"] = "就读于#{stats_positive}#青锖学园##的小学生，是G3家族的表亲，目前借住在她们家里。经常和MP5K打架。",
        ["bm_mac10_sc_desc"] = "“英格拉姆！”\n\n就读于#{stats_positive}#青锖学园##的小学生，嘴巴就像机关枪，身材也颇为头重脚轻。",
        ["bm_m1928_sc_desc"] = "“这是常识！”\n\n在#{stats_positive}#青锖学园##任教的小学教师，说日语带口音，曾是FBI成员。",
        ["bm_coal_sc_desc"] = "“包在我身上！”\n\n就读于#{stats_negative}#红钢学园##的一级生，对高年级学姐非常仰慕，面对SVD时尤其注意措辞。",
    })
            end

            local game_meme_2 = math.rand(1)
            local game_meme_fun_2 = 0.01
            if yurenjie then
                game_meme_fun_2 = 1
            end
            if eggplant or (not easterless and (game_meme_2 <= game_meme_fun_2)) then
                LocalizationManager:add_localized_strings({
                    -- Genshin Impact
                    ["heist_deep"] = "OP觉醒",

                    -- battalfield
                    ["bm_w_m60"] = "M60重机枪（壕沟战）",
                    ["bm_w_mg42"] = "Buzzsaw-42重机枪（壕沟战）",

                    -- CSGO
                    ["bm_w_deagle"] = "700块钱的大狙",

                    ["bm_menu_drag_handle"] = "垃圾饼",
                    ["bm_wp_ak_upg_dh_zenitco"] = "美味垃圾饼",
                    ["menu_what_doesnt_kill_beta_sc"] = "没能杀死你的东西，只会让你更强大"
                })
            end

            local chinese_meme = math.rand(1)
            local chinese_meme_fun = 0.05
            if yurenjie then
                chinese_meme_fun = 1
            end
            if registeredloser or (not easterless and (chinese_meme <= chinese_meme_fun)) then
                LocalizationManager:add_localized_strings({
                    ["bm_melee_swing_arc_1"] = "有#{skill_color}#较宽##的攻击范围。",
                    ["bm_melee_swing_arc_2"] = "有#{skill_color}#很宽##的攻击范围。",
                    ["bm_melee_swing_arc_3"] = "有#{skill_color}#超级宽##的攻击范围。",
                    ["bm_melee_swing_arc_4"] = "有#{skill_color}#巨他妈宽##的攻击范围。",
                    ["ene_spring"] = "惊蛰战士",
                    ["bm_w_contraband"] = "大姐头7.62步枪",
                    ["bm_m203_weapon_sc_desc_pc"] = "鹰姐私人款\"大朋友\"AMR-16的姐妹。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。\n按下 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
                    ["bm_m203_weapon_sc_desc"] = "鹰姐私人款\"大朋友\"AMR-16的姐妹。\n\n可#{skill_color}#穿透护甲##造成#{skill_color}#25%##的伤害。\n按住 #{skill_color}#$BTN_BIPOD## 切换到下挂榴弹发射器。",
                    ["bm_saiga_sc_desc"] = "这把全自动霰弹枪正适合枪马的你。"
                })
            end

            local big = math.rand(1)
            local pistol = 0.02
            if yurenjie then
                pistol = 1
            end
            if shitpost or (not easterless and (big <= pistol)) then
                LocalizationManager:add_localized_strings({
                    ["bm_melee_great_info"] = "试着去刺击，但穿了个洞。\n\n攒累#{skill_color}#九成##之力，斩出一剑，剑尖即可深入#{skill_color}#半米##远方，视野也得以拓宽。",
                    --["bm_melee_jebus_info"] = "#{risk}#明暗双生，黑白两道，生死分明！##\n\n这柄剑刃无容于中庸，必能令敌手唯恐避之不及。",--\n\n攒累九成之力，斩出一剑，剑尖即可深入半米远方，视野也得以拓宽。",  --移除
                    ["bm_sparrow_sc_desc"] = "\n我一定会回来的！",
                    ["bm_m16_sc_desc"] = "我给你一个弹夹，这样你就可以输出了。",
                    ["bm_w_x_type54"] = "十字杀双胞胎",
                    ["bm_bessy_sc_desc"] = "自由美利坚，枪击每一天。\n\n对特殊敌人造成的伤害额外增加#{skill_color}#100%##。\n能够#{skill_color}#穿透护甲，敌人，盾牌，泰坦盾牌和薄墙壁##。",
                    ["bm_akmsu_sc_desc"] = "一支不可被低估的小型步枪，用于击倒#{stat_maxed}#大个子##。这把步枪几乎可以在任何时候都发挥效用。"
                })
            end
            if shitpost or (not easterless and (big <= 0.5)) then
                LocalizationManager:add_localized_strings({
                    ["bm_melee_model24"] = "哑弹棒"
                })
            end


        --yurenjie data check another way
        local getaf = os.date("*t")
        if getaf.month == 4 and getaf.day == 1 then
            LocalizationManager:add_localized_strings({
                ["dialog_err_failed_joining_lobby"] = "你太菜了无法加入游戏。"
            })
        end
		
		--生化危机套组的另一个描述文本
		local redfield = math.rand(1)
		local ethan = 0.55
		if redfield >= ethan then
			LocalizationManager:add_localized_strings({
				["re_kit_Daring_desc"] = "\n#{heat_warm_color}#你是当之无愧的英雄，雷德菲尔德。##\n",
			})
		end
			
end)

local r = tweak_data.levels.ai_groups.russia -- LevelsTweakData.LevelType.Russia
local difficulty = Global.game_settings and Global.game_settings.difficulty or "normal"
local difficulty_index = tweak_data:difficulty_to_index(difficulty)
local m = tweak_data.levels.ai_groups.murkywater -- LevelsTweakData.LevelType.Murkywater
local z = tweak_data.levels.ai_groups.zombie -- LevelsTweakData.LevelType.Zombie
local f = tweak_data.levels.ai_groups.federales
local ai_type = tweak_data.levels:get_ai_group_type()

if ai_type == r then
    Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Ticker_CSF", function(loc)
        LocalizationManager:add_localized_strings({
            ["hud_assault_assault"] = "ИДЁТ ШТУРМ НАЁМНИКОВ",
            ["hud_assault_cover"] = "ОСТАВАЙТЕСЬ В УКРЫТИИ",
            ["hud_assault_alpha"] = "ШTУPM HAЁMHИKOB"
        })
    end)
elseif ai_type == z then
    Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Ticker_CSF", function(loc)
        LocalizationManager:add_localized_strings({
            ["hud_assault_assault"] = "Pciloe Asuaslt in Prergoss",
            ["hud_assault_cover"] = "STYA IN COVRE...FLESH",
            ["hud_assault_alpha"] = "PCILOE ASUASLT"
        })
    end)
elseif ai_type == f then
    Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Ticker_CSF", function(loc)
        LocalizationManager:add_localized_strings({
            ["hud_assault_assault"] = "Asalto Federal En Marcha",
            ["hud_assault_cover"] = "MANTENTE A CUBIERTO",
            ["hud_assault_alpha"] = "ASALTO FEDERAL"
        })
    end)
elseif ai_type == m then
    Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Ticker_CSF", function(loc)
        LocalizationManager:add_localized_strings({
            ["hud_assault_assault"] = "Murkywater Operation in Progress",
            ["hud_assault_alpha"] = "MURKYWATER OPERATION"
        })
    end)
end

local ModPath_Chin = ModPath

if _G.HopLib then
    local ai_type = tweak_data.levels:get_ai_group_type()
    local murkywetew = tweak_data.levels.ai_groups.murkywater -- LevelsTweakData.LevelType.Murkywater
    local lapd = tweak_data.levels.ai_groups.lapd
    local mex = tweak_data.levels.ai_groups.federales
    local akan = tweak_data.levels.ai_groups.russia
    local nypd = tweak_data.levels.ai_groups.nypd
    local fbi = tweak_data.levels.ai_groups.fbi
    local breins = tweak_data.levels.ai_groups.zombie

    Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_CSF", function(loc)
        loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/hoplibkillfeedcompat.json")
    end)

    if ai_type == murkywetew then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_murkywetew_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/murkywetew.json")
        end)
    elseif ai_type == lapd then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_LAPD_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/lapd.json")
        end)
    elseif ai_type == mex then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_mex_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/mex.json")
        end)
    elseif ai_type == akan then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_akan_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/akan.json")
        end)
    elseif ai_type == nypd then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_nypd_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/nypd.json")
        end)
    elseif ai_type == fbi then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_fbi_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/fbi.json")
        end)
    elseif ai_type == breins then
        Hooks:Add("LocalizationManagerPostInit", "LtyR_HoplibKillFeedCompat_breins_CSF", function(loc)
            loc:load_localization_file(ModPath_Chin .. "resloc/loc/json_dev_new/breins.json")
        end)
    end
end


if restoration and restoration.Options:GetValue("OTHER/OldEconomy") then
    Hooks:Add("LocalizationManagerPostInit", "SC_Localization_PayPerDay_CSF", function(loc)
        LocalizationManager:add_localized_strings({
            ["victory_stage_cash_summary_name_job"] = "你从当日劫案中获得了额外的金钱： $stage_cash 因为完成合约，你又获得了额外的金钱： $job_cash "
        })
    end)
end


Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Skills_CSF", function(loc)
    LocalizationManager:add_localized_strings({
        ["menu_toggle_one_down"] = "专家模式",
        ["menu_one_down"] = "专家模式",
        ["menu_es_pro_job_bonus"] = "专家模式奖励",

        ["menu_asset_lock_additional_assets_pro"] = "专家模式下不可用！",
        ["menu_asset_buy_all_req_skill"] = "##不可用！##",  --check
        ["menu_pro_warning"] = "这是一个专家级任务，无法重新任务！如果你失败了，整场合约将直接被终止！\n此外，有去无回会触发于劫案的尾声部分，此时会出现具有极高威胁性的临界反应部队。\n全武器友军伤害已启用。完成劫案获得的经验和金钱提高25%。",

        ["cn_menu_contract_daypay_header"] = "任务天数：",
        ["cn_menu_contract_jobpay_header"] = "合约报酬：",
        
        ["debug_interact_grenade_crate_take_grenades"] = "按住 $BTN_INTERACT 来拾取一次投掷物(都补满)",
        ["debug_interact_bodybags_bag_take_bodybag"] = "按住 $BTN_INTERACT 来拾取一次尸体袋和绑带(都补满)",

        ["menu_equipment_armor_kit"] = "手雷箱",
        ["bm_equipment_armor_kit"] = "手雷箱",
        ["debug_equipment_armor_kit"] = "手雷箱",

        -- Throwable Case
        ["bm_equipment_armor_kit_desc"] = "要使用手雷箱，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。手雷箱一旦被放下就不能被移动，但是你和你的队友可以按住#{skill_color}#$BTN_INTERACT##来补充#{risk}#投掷物##。手雷箱只能被使用#{skill_color}#三次##。\n\n你可以通过看手雷箱里还剩多少个盒子来判断剩余使用次数。\n\n每使用一次就能#{skill_color}#补满##你的投掷物。\n\n手雷箱是一种隐蔽性补给品，通常被军队或雇佣兵用来捞薯条。\n\n#{important_1}#提示：你无法用此技能补充天赋/充能投掷物道具##",
        ["bm_equipment_armor_kit_desc_short"] = "要使用手雷箱，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。手雷箱一旦被放下就不能被移动，但是你和你的队友可以按住#{skill_color}#$BTN_INTERACT##来补充#{risk}#投掷物##。手雷箱只能被使用#{skill_color}#三次##。\n\n你可以通过看手雷箱里还剩多少个盒子来判断剩余使用次数。\n\n每使用一次就能#{skill_color}#补满##你的投掷物。\n\n#{important_1}#提示：你无法用此技能补充天赋/充能投掷物道具##",
        -- Ordnance Bag
        ["bm_equipment_grenade_crate_desc"] = "要使用军需包，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。军需包一旦被放下就不能被移动，但是你和你的队友可以按住#{skill_color}#$BTN_INTERACT##来补充#{risk}#弹药##和#{risk}#投掷物##。军需包只能被使用#{skill_color}#$deployable_uses##次。\n\n你可以通过观察军需包来判断剩余使用次数。\n\n每使用一次就能补充#{skill_color}#$deployable_secondary_info##的弹药和#{skill_color}#1##颗投掷物。\n\n军需包是战斗人员随身携带的便携包，用于将投掷型武器运送到战场中。\n\n#{important_1}#提示：你无法用此技能补充天赋/充能投掷物道具##",
        ["bm_equipment_grenade_crate_desc_short"] = "要使用军需包，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。军需包一旦被放下就不能被移动，但是你和你的队友可以按住#{skill_color}#$BTN_INTERACT##来补充#{risk}#弹药##和#{risk}#投掷物##。军需包只能被使用#{skill_color}#$deployable_uses##次。\n\n你可以通过观察军需包来判断剩余使用次数。\n\n每使用一次就能补充#{skill_color}#$deployable_secondary_info##的弹药和#{skill_color}#1##颗投掷物。\n\n#{important_1}#提示：你无法用此技能补充天赋/充能投掷物道具##",
        -- Trip Mine
        ["bm_equipment_trip_mine_desc"] = "要使用诡雷，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。诡雷一旦被安置就不能被移动，安置后靠近并对其按下#{skill_color}#$BTN_INTERACT##以在感应模式和爆炸模式之间切换。\n感应模式：潜入中，保安经过会被标记并发出声音；强袭中，敌人经过会发出声音，特殊敌人经过还会被标记。\n爆炸模式：敌人经过时引爆。\n潜入中放下时会默认使用感应模式，强袭中放下时会默认使用爆炸模式。\n\n要使用聚能炸药，你需要先靠近可爆破的目标，并对准目标上的炸药标志按住#{skill_color}#$BTN_INTERACT##以部署一枚聚能炸药上去。聚能炸药一旦被安置就不能收回，当爆破目标所需的全部炸药被安置完毕后，聚能炸药就会在几秒后炸开目标。\n\n诡雷是一种基础陷阱，能将触碰镭射的敌人炸残或炸死。\n聚能炸药可用于炸开部分保险箱和门。\n两者都是战斗中的好帮手。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚诡雷。",
        ["bm_equipment_trip_mine_desc_short"] = "要使用诡雷，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。诡雷一旦被安置就不能被移动，安置后靠近并对其按下#{skill_color}#$BTN_INTERACT##以在感应模式和爆炸模式之间切换。\n要使用聚能炸药，你需要先靠近可爆破的目标，并对准目标上的炸药标志按住#{skill_color}#$BTN_INTERACT##以部署。聚能炸药一旦被安置就不能收回，当所有炸药被安置完毕后，聚能炸药就会在几秒后炸开目标。\n\n平均拾取#{skill_color}#$pickup_1至$pickup_2##个弹药盒补充1枚诡雷。",
        -- Ammo Bag
        ["bm_equipment_ammo_bag_desc"] = "要使用弹药包，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就不能被移动，你和你的队友都可以按住#{skill_color}#$BTN_INTERACT##与其互动补充#{risk}#弹药##。\n\n它包含#{skill_color}#$deployable_uses##的弹药，每100%可将大多数空仓武器的备弹补满，你可以通过观察弹药包中剩余的弹匣数量来判断弹药包余量。\n\n弹药包是一种便携式包裹，原本为士兵设计，使其在战斗中能携带更多弹药。",
        ["bm_equipment_ammo_bag_desc_short"] = "要使用弹药包，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，你和你的队友都可以按住#{skill_color}#$BTN_INTERACT##与其互动补充#{risk}#弹药##。\n\n它包含#{skill_color}#$deployable_uses##的弹药，每100%可将大多数空仓武器的备弹补满，你可以通过观察弹药包中剩余的弹匣数量来判断弹药包余量。",
        -- ECM Jammer
        ["bm_equipment_ecm_jammer"] = "ECM电子干扰器",
        ["bm_equipment_ecm_jammer_desc"] = "要使用ECM干扰器，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就不能被移动，并且它会立刻生效#{skill_color}#$deployable_uses##秒，期间它会阻止手机报警、干扰摄像头及一些其它电子设备。\n\n你可以靠近并对其按下#{skill_color}#$BTN_INTERACT##以启用ECM干扰器的反馈功能，反馈开始时有#{skill_color}#100%##的几率使半径#{skill_color}#25##米范围内的绝大部分敌人失去行动能力，随后每#{skill_color}#1.2##秒都有#{skill_color}#60%##的几率眩晕范围内的敌人。反馈持续#{skill_color}#$deployable_uses##秒且在你未被拘留时，可以在#{skill_color}#4##分钟的充能后重新使用。\n靠近并对ATM机、安全门等目标上的干扰器标志按住#{skill_color}#$BTN_INTERACT##可以打开目标或造成目标失效等的影响。\n\nECM干扰器可以用于干扰电子设备，让你更轻松地实现目标。但若你使用不当，它反而有可能拖延你的任务进程。",
        ["bm_equipment_ecm_jammer_desc_short"] = "要使用ECM干扰器，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就不能被移动，并且它会立刻生效#{skill_color}#$deployable_uses##秒。\n你可以靠近并对其按下#{skill_color}#$BTN_INTERACT##以启用ECM干扰器的反馈功能，反馈开始时有#{skill_color}#100%##的几率使半径#{skill_color}#25##米范围内的绝大部分敌人失去行动能力，随后每#{skill_color}#1.2##秒都有#{skill_color}#60%##的几率眩晕范围内的敌人。反馈持续#{skill_color}#$deployable_uses##秒且在你未被拘留时，可以在#{skill_color}#4##分钟的充能后重新使用。",  --check 25米变24米是否为实
        -- FAQ U
        ["bm_equipment_first_aid_kit_desc"] = "要使用急救包，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，你或你的队友都可以按住#{skill_color}#$BTN_INTERACT##使用并瞬间回复#{stats_positive}#150##点#{risk}#血量##。急救包只能使用#{skill_color}#一次##。\n\n急救包在紧急情况下用于快速急救。",
        ["bm_equipment_first_aid_kit_desc_short"] = "要使用急救包，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，你或你的队友都可以按住#{skill_color}#$BTN_INTERACT##使用并瞬间回复#{stats_positive}#150##点#{risk}#血量##。急救包只能使用#{skill_color}#一次##。",
        -- AAAAAAAAAAAAAAAAAAAAAAAAAAAAA
        ["bm_equipment_doctor_bag_desc"] = "要使用医疗箱，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，你或你的队友都可以按住#{skill_color}#$BTN_INTERACT##使用并立即回复血量上限#{stats_positive}#20%##的#{risk}#血量##，同时使血量减伤分数增加#{skill_color}#10##，持续#{skill_color}#3##分钟；在此期间每#{skill_color}#5##秒回复血量上限#{stats_positive}#4%##的#{risk}#血量##。医疗箱可以使用#{skill_color}#$deployable_uses##次，你可以通过观察医疗箱判断剩余使用次数。\n\n医疗箱是一种便携医疗用品，通常给医务人员用于运输医疗物品。",
        ["bm_equipment_doctor_bag_desc_short"] = "要使用医疗箱，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，你或你的队友都可以按住#{skill_color}#$BTN_INTERACT##使用并立即回复血量上限#{stats_positive}#20%##的#{risk}#血量##，同时使血量减伤分数增加#{skill_color}#10##，持续#{skill_color}#3##分钟；在此期间每#{skill_color}#5##秒回复血量上限#{stats_positive}#4%##的#{risk}#血量##。医疗箱可以使用#{skill_color}#$deployable_uses##次，你可以通过观察医疗箱判断剩余使用次数。",
        -- Sentry
        ["bm_equipment_sentry_gun_desc"] = "要使用哨戒机枪，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。部署哨戒机枪将用掉你备弹上限#{skill_color}#$deployable_uses##的弹药。\n哨戒机枪在承受过多伤害后会损坏，此时你可以通过靠近对其按住#{skill_color}#$BTN_INTERACT##使其进入#{risk}#自动维修模式##并在#{skill_color}#1##分钟的修理后重新运作。若未损坏，则靠近按住#{skill_color}#$BTN_INTERACT##会捡起哨戒机枪，这会返还它的剩余弹药并使其恢复到完好的状态。\n若掌握了“塔防机枪”技能，则在未靠近并目视机枪时按下#{skill_color}#$BTN_INTERACT##可以切换哨戒机枪使用的弹种。\n哨戒机枪可以用于#{skill_color}#恐吓平民##，使平民保持趴在地上的状态。\n\n哨戒机枪会自动瞄准和射击它的感应器检测到的目标，别问这是什么传感器。它通常用于分散敌人的注意力，避免敌人集火你和你的队友。\n\n基础弹容量：#{skill_color}#150##发\n基础单发伤害：#{skill_color}#30##\n基础射速：#{skill_color}#320##发/分钟",
        ["bm_equipment_sentry_gun_desc_short"] = "要使用哨戒机枪，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。部署哨戒机枪将用掉你备弹上限#{skill_color}#$deployable_uses##的弹药。\n哨戒机枪在承受过多伤害后会损坏，此时你可以通过靠近对其按住#{skill_color}#$BTN_INTERACT##使其进入#{risk}#自动维修模式##并在#{skill_color}#1##分钟的修理后重新运作。捡起哨戒机枪会返还它的剩余弹药并使其恢复到完好的状态。\n哨戒机枪可以用于#{skill_color}#恐吓平民##。\n\n基础弹容量：#{skill_color}#150##发\n基础单发伤害：#{skill_color}#30##\n基础射速：#{skill_color}#320##发/分钟",
        -- Supp. Sentry
        ["bm_equipment_sentry_gun_silent_desc"] = "要使用消音哨戒机枪，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。部署哨戒机枪将用掉你备弹上限#{skill_color}#$deployable_uses##的弹药。\n哨戒机枪在承受过多伤害后会损坏，此时你可以通过靠近对其按住#{skill_color}#$BTN_INTERACT##使其进入#{risk}#自动维修模式##并在#{skill_color}#1##分钟的修理后重新运作。若未损坏，则靠近按住#{skill_color}#$BTN_INTERACT##会捡起哨戒机枪，这会返还它的剩余弹药并使其恢复到完好的状态。\n若掌握了“塔防机枪”技能，则在未靠近并目视机枪时按下#{skill_color}#$BTN_INTERACT##可以切换哨戒机枪使用的弹种。\n哨戒机枪可以用于#{skill_color}#恐吓平民##，使平民保持趴在地上的状态。\n\n这个消音的哨戒机枪与普通的不同，它更多地被用于消灭敌人，而不是分散注意力。\n\n基础弹容量：#{skill_color}#150##发\n基础单发伤害：#{skill_color}#30##\n基础射速：#{skill_color}#320##发/分钟",
        ["bm_equipment_sentry_gun_silent_desc_short"] = "要使用消音哨戒机枪，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。部署哨戒机枪将用掉你备弹上限#{skill_color}#$deployable_uses##的弹药。\n哨戒机枪在承受过多伤害后会损坏，此时你可以通过靠近对其按住#{skill_color}#$BTN_INTERACT##使其进入#{risk}#自动维修模式##并在#{skill_color}#1##分钟的修理后重新运作。捡起哨戒机枪会返还它的剩余弹药并使其恢复到完好的状态。\n哨戒机枪可以用于#{skill_color}#恐吓平民##。\n\n基础弹容量：#{skill_color}#150##发\n基础单发伤害：#{skill_color}#30##\n基础射速：#{skill_color}#320##发/分钟",
        -- Body Bags
        ["bm_equipment_bodybags_bag_desc"] = "要使用尸体袋箱，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，但是你和你的队友可以按住#{skill_color}#$BTN_INTERACT##来补充#{risk}#尸体袋##和#{risk}#绑带##。\n\n尸体袋箱只能被使用#{skill_color}#三次##，你可以通过看尸体袋箱里还剩多少个袋子来判断剩余使用次数。\n\n这个箱子携带有额外的尸体袋和绑带，用于在潜入中搬运尸体和控制平民。",
        ["bm_equipment_bodybags_bag_desc_short"] = "要使用尸体袋箱，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。一旦部署完毕就无法移动，但是你和你的队友可以按住#{skill_color}#$BTN_INTERACT##来补充#{risk}#尸体袋##和#{risk}#绑带##。\n\n尸体袋箱只能被使用#{skill_color}#三次##，你可以通过看尸体袋箱里还剩多少个袋子来判断剩余使用次数。",

        ["hud_int_hold_take_pardons"] = "按下 $BTN_INTERACT 拿走特赦令",
        ["debug_interact_gage_assignment_take"] = "按下 $BTN_INTERACT 捡起盖奇包裹",

        ["hint_ability_no_grenade_pickup"] = "你无法从中拾取天赋道具",
        ["hint_full_grenades"] = "你的投掷物已满。",
        ["debug_interact_ordnance_bag_take_grenades"] = "按住 $BTN_INTERACT 补充一颗投掷物和一些弹药",

        ["far_repair_sentry_macro"] = "哨戒机枪严重受损，需要维修。",
        ["fixing_sentry_macro"] = "维修进度: $AMMO_LEFT",
        -- Are concatenated to the related button prompts. Using Macros results in controller prompts at the wrong times.
        ["repair_sentry_macro"] = " 以启动哨戒机枪的自动维修模式",
        ["pickup_sentry_macro"] = " 以取回哨戒机枪。\n剩余弹药量: $AMMO_LEFT ", -- Gets % health remaining appended to the end.
        ["firemode_sentry_macro"] = " 以切换射击模式。\n剩余弹药量: $AMMO_LEFT ",
        ["hud_interact_pickup_sentry_gun"] = "$AMMO_LEFT", -- $AMMO_LEFT macro is a dummy macro to be replaced with desired string, since changing interaction objects is slightly cursed.
        ["hud_interact_sentry_gun_switch_fire_mode"] = "$AMMO_LEFT",
        ["hud_repair_sentry"] = "$AMMO_LEFT",
        ["hud_action_repair_sentry"] = "正在维修哨戒机枪......",

        -- More fitting descriptions of difficulties--
        ["menu_risk_elite"] = "做一个行动派，来体验一下死亡之愿难度吧。",
        ["menu_risk_sm_wish"] = "死刑宣告难度，向全世界证明没有人可以阻止你。",

        -- Loading Hints--
        -- Restoration Gameplay Hints--
        ["loading_gameplay_res_title"] = "恢复MOD劫匪小贴士(强攻)",
        ["loading_gameplay_res_1"] = "幻影特工在要飞踢劫匪时会发出\"Wulululululu\"的声音，用这个来找到他们的位置。",
        ["loading_gameplay_res_2"] = "幻影特工在普通和充能状态不再发出\"嗞嗞\"的声音了。",
        ["loading_gameplay_res_3"] = "当你的主武器有较长的切枪时间时，手枪就会是你完美的副武器。",
        ["loading_gameplay_res_4"] = "泰瑟警察在电击你时你的子弹不会回满了。试着让自己的弹药保持充足，或在被电击前切换为副武器。",
        ["loading_gameplay_res_5"] = "幻影特工喜欢抓那些落单的劫匪，与你的队友待在一起，否则就等着进局子喝茶吧。",
        ["loading_gameplay_res_6"] = "幻影特工在飞踢你后会对你的血量造成直接的伤害。此伤害可以被\"血量减伤分数\"或逃犯格斗系二阶的\"反\'控\'精英\"技能减少。",
        ["loading_gameplay_res_7"] = "绿熊有极高的单发伤害并会尝试突然从侧翼突入，打空子弹，然后逃走。你作为一个69岁的老劫匪要小心不要大意了，没有闪，然后就被偷袭了。",
        ["loading_gameplay_res_8"] = "黑熊使用的是以伤害为代价换取的高射速和高弹容的伊孜玛霰弹枪，他们的血比别的熊少，但跑的飞快。对他用震撼弹吧！",
        ["loading_gameplay_res_9"] = "使用轻机枪的骷髅熊会在近距离给予压倒性的击退火力，不射空弹匣他们不会停火。此外他们身着可以抵御更多伤害的顶级护甲，但这也使得他们走的跟泰坦熊一样慢。",
        ["loading_gameplay_res_10"] = "手雷熊取代了加特林熊，其在能投掷高爆手雷的同时，使用着Benelli霰弹枪。高伤高射速，绿熊和黑熊的完美结合。",
        ["loading_gameplay_res_11"] = "选择正确的目标很重要，任意一只熊都比一个轻甲水军更值得注意。（但我不是在叫你无脑优先怼熊）",
        ["loading_gameplay_res_12"] = "在\"死刑宣判\"难度下，熊会在面甲破碎后进入狂怒模式，狂怒模式下他们的伤害会提高10%。",
        ["loading_gameplay_res_13"] = "幻影特工在在飞踢时会发出标志性的声音。",
        ["loading_gameplay_res_14"] = "幻影特工的飞踢只会把你拷住，不算倒地次数。",
        ["loading_gameplay_res_15"] = "在\"死刑宣判\"难度下，警察的闪光弹无法被打掉。我不要你觉得，我要我觉得。",
        ["loading_gameplay_res_16"] = "你可以通过近战蓄力来招架住绝大部分敌人的近战攻击。使用\"反\'控\'精英\"技能可以让其招架住幻影特工的飞踢和盾兵的撞击。",
        ["loading_gameplay_res_17"] = "敌人的近战攻击比原版更快更猛，保持距离！别傻傻逼逼想着从警察堆里冲过去，这么做你只会被警察的一套连击打出十割。",
        ["loading_gameplay_res_18"] = "有什么比用棒球棍猛打敌人更好的事情呢？用棒球棒爆他们的头！",
        ["loading_gameplay_res_19"] = "狙击手在射击前需要一点时间集中注意力。如果你被狙击手盯上了，你会发觉你听到的声音正在逐渐淡出。你可以通过镭射或是狙击镜的反光找到狙击手的位置。",
        ["loading_gameplay_res_20"] = "近战武器现在可以爆头了，使用近战武器打击敌人的头部以造成更高伤害。",
        ["loading_gameplay_res_21"] = "不同种类的警察携带不同的武器。你可以通过观察他们的制服来判断他们使用的武器是什么。",
        ["loading_gameplay_res_22"] = "使用霰弹枪的警察极具威胁性。在近距离，如果你的护甲不够厚实的话，他们甚至可以两枪把你击倒。然而，霰弹枪的射程十分有限，毕竟谁也没法用一把霰弹枪八百米开外一枪爆鬼子的头。",
        ["loading_gameplay_res_23"] = "高难度下，敌人会依靠在一个持盾警察的后面向前推进。",
        ["loading_gameplay_res_24"] = "高难度下，敌人会更加聪明，行动更难以预测且更具战术性。",
        ["loading_gameplay_res_25"] = "在\"死刑宣判\"中，你会体验到各种搞人的设定带来的地狱般的难度。别指望特警们能有所保留，你一拳纵有十年功力，他们也能接的下来。",
        ["loading_gameplay_res_26"] = "在\"专家模式\"下，你无法重开，无法购买一般的有利条件(比如医疗箱、弹药袋和尸体袋)，启用了友军伤害(即使是对你的AI队友)，并且在任务的最后阶段可能会触发\"有去无回\"，此时会刷出具有高威胁性的Bravo临界反应部队。",
        ["loading_gameplay_res_27"] = "恢复MOD添加了不同的敌人单位和各种模型，比如新的黑水雇佣兵和其它国家的敌人种类等。一些单位虽差异不大，但也给游玩带来了独特的感觉。尤其是那些华盛顿特区以外的敌人和劫案。",
        ["loading_gameplay_res_28"] = "你转化的变节警察现在也会被幻影特工飞踢了，高难度下幻影特工在飞踢任何人前都会先扔一颗烟雾弹。",
        -- New Units Hints
        ["loading_new_units_res_title"] = "恢复MOD劫匪小贴士(敌对单位)", -- ASU : Assault Support Unit ： 支援兵
        ["loading_new_units_res_1"] = "OMNIA支援兵会给附近队友的武器安装黄色镭射附件并提高他们的武器伤害。",
        ["loading_new_units_res_2"] = "维生部队非常害怕近战攻击。",
        ["loading_new_units_res_3"] = "轻型敌人能被维生部队超量治疗，表现为双眼发出紫光。击毁维生部队的背包即可禁用该效果，请瞄准弱点。",
        ["loading_new_units_res_4"] = "泰坦幻影特工使用了先进的装备以致于他们几乎是隐身的，但他们会发出\"嗞嗞\"的声音。戴上你的耳机，聆听他们发出的声音，找出他们的位置，一枪爆他们的狗头！",
        ["loading_new_units_res_5"] = "泰坦熊会尽可能避免与你正面作战，他们会试图保持安全距离并对你进行火力压制。",
        ["loading_new_units_res_6"] = "泰坦狙击手以降低伤害和不能穿甲为代价换取了更高的射速和移动射击的能力。",
        ["loading_new_units_res_7"] = "泰坦狙击手在瞄准时没有红色的镭射，但它们射击后会留下子弹轨迹。看准轨迹找到它们的位置。",
        ["loading_new_units_res_8"] = "泰坦盾兵的盾牌可以被部分反器材狙击步枪、\"锯刃轰鸣\"基础技能下的OVE9000电锯、或使用AP弹的哨戒机枪穿透。不过你也可以用大量的火力击落盾牌，但小心泰坦盾兵在这时进行突然的战术改变。",
        ["loading_new_units_res_9"] = "春日队长和泰坦熊会受到额外的爆头伤害。",
        ["loading_new_units_res_10"] = "泰坦泰瑟会使用电击枪限制你的移动。当你被电击枪射中时，你的屏幕周边会出现一圈蓝色的光作为指示。",
        ["loading_new_units_res_11"] = "非爆头和非近战击杀反恐老兵会使其拉开一颗催泪弹。",
        ["loading_new_units_res_12"] = "反恐老兵会空翻躲避子弹，他们还会迅速地移动以使自己更难被击中。",
        ["loading_new_units_res_13"] = "泰坦特警身着防爆装备，对近战伤害有些许的抗性，但这点抗性在高额近战伤害下并没有什么卵用。",
        ["loading_new_units_res_14"] = "泰坦特警不会投降，也不能被转化为变节警察为你作战。",
        ["loading_new_units_res_15"] = "泰坦特警装备了轻机枪和全自动霰弹枪，他们可以击退你或眩晕你。",
        ["loading_new_units_res_16"] = "触发\"有去无回\"时，Bravo临界反应部队会参与镇压劫匪。他们拥有更高级的护甲和更强力的武器，还会投掷破片手雷，他们可不想跟你多逼逼。",
        ["loading_new_units_res_17"] = "Bravo临界反应部队的血量和伤害都比一般单位要强上许多，他们进攻时会频繁地投掷破片手雷，你最好不要只在一个小坑位上蹲太久。",
        ["loading_new_units_res_18"] = "阿肯拥有他自己的D项目系列泰坦部队。他们看起来不同但实际属性是相同的。他们的整体视觉效果和穿着特征也是基本一致的，因此你可以轻易地认出不同的兵种。",
        ["loading_new_units_res_19"] = "掷弹兵的武器有能发射催泪瓦斯的下挂件，站在瓦斯中的玩家会持续受到伤害。在\"死刑宣判\"难度下，他装备了更致命的、伤血更快且会迅速清空你耐力的毒气弹。",
        ["loading_new_units_res_20"] = "泰坦盾兵的盾牌上设有闪光夹板，夹板充能时你可以通过射击夹板来阻止他闪你，并眩晕他一小会儿。",
        -- Captain Hints
        ["loading_captains_res_title"] = "恢复MOD劫匪小贴士(四季队长)",
        ["loading_captains_res_1"] = "要击败夏日队长，得先从他的医疗单位入手。夏日队长的队员死亡前，队长本身是难以击败的。而他的左右护法在医疗兵还活着时几乎是无懈可击的。",
        ["loading_captains_res_2"] = "不要靠近夏日队长，否则他会使用他的喷火器迅速把你燃烧殆尽，夏日工程师还装备了一把电击枪以拖慢你的移动。", -- 夏日队长还装备了一把电击枪以拖慢你的移动。
        ["loading_captains_res_3"] = "春日队长可以承受成吨的伤害，但他并不是无敌的。注意他扔出的手雷，试着放他风筝，他的行动比乌龟还慢。",
        ["loading_captains_res_4"] = "春日队长时不时会扔出一颗子母高爆手雷。不要长时间靠他太近。",
        ["loading_captains_res_5"] = "春日队长也许因其击退性火力具有高威胁性，但他的输出范围实在是太有限了，而且他走的是真的很——慢——。",
        ["loading_captains_res_6"] = "秋日队长在他攻击你时会大声地嘲讽你，利用这一点来确定他的位置。",
        ["loading_captains_res_7"] = "不像其他队长，警方不会扛着个大喇叭告诉你秋日队长来了，这是为了给你一个\"惊喜\"。",
        ["loading_captains_res_8"] = "秋日队长在未被发现的情况下存活一段时间后就会禁用掉你部署的随身装备。被禁用的随身装备会变为紫色，只有在队长被击败时才能重新使用。",
        ["loading_captains_res_9"] = "你也许未能在第一次与秋日队长的交战中就击败他......不，想都别想。",
        ["loading_captains_res_10"] = "冬日队长对爆炸和火焰几乎免疫，并且有很强的抗子弹能力，但很容易受到近战伤害。",
        ["loading_captains_res_11"] = "冬日队长的盾牌无法穿透，但足够大的火力依然可以击落他的盾牌。与泰坦盾兵一样，注意他的战术改变。",
        ["loading_captains_res_12"] = "冬日队长的行动模式和能力已被重做。他现在会在整个地图上移动游走，并治疗甚至是超量治疗他周围大片区域的警察。同时他还会找机会带领他的队友们冲锋陷阵。",
        ["loading_captains_res_13"] = "冬日队长的盾牌与泰坦盾兵一样，加装了闪光夹板，但这夹板经过特殊的防护增强和加固，已经无法被打坏了。你要小心在第一次被闪后再也睁不开眼。",	
        -- Stealth Hints
        ["loading_stealth_res_title"] = "恢复MOD劫匪小贴士(潜入)",
        ["loading_stealth_res_1"] = "保安们不再会因为看到损坏的摄像头而立即警觉。有一个专门的保安会来检查摄像头，因此你可以用摄像头作为诱饵。",
        ["loading_stealth_res_2"] = "使用近战杀死一名未警觉的保安，或者吼住一名保安都不会触发对讲机。在保安刚警觉时用近战杀死它依然不会触发对讲机。",
        ["loading_stealth_res_3"] = "安保指挥部发现警卫失踪后，可能会派出增援。就算你使用不用回答对讲机的方式，也还是会触发潜入中的保安增援事件。",
        ["loading_stealth_res_4"] = "潜入中，保安会在巡逻时闲聊或吹口哨，这有助于你确定保安的位置。",
        ["loading_stealth_res_5"] = "不同难度下，对讲机操作员可以被说服的次数上限也不同，6头为2次，5头为3次，其余为4次。超过上限的对讲机回答将大幅度增加怀疑度。",
        ["loading_stealth_res_6"] = "现在你不需要技能也能用枪声控制平民趴下了，潜入和强攻均有效。",
        ["loading_stealth_res_7"] = "哨戒机枪能控制住它周围的平民，使平民保持趴下的状态。",
        ["loading_stealth_res_8"] = "携带战利品包时，NPC能从更远的位置看见你，并且你在站立、奔跑和跳跃时的暴露条增长速度大幅度加快。尽可能保持蹲伏的姿态来移动，不要急，慢慢来......",
        ["loading_stealth_res_9"] = "你最多能同时携带4个ECM，但每个ECM只有原版一半的持续时间，尽可能保证你的每个ECM都用对了地方。",
        ["loading_stealth_res_10"] = "消音武器在潜入中不会发出任何声音，不带消音的武器在潜入中会固定发出半径为25米的声音。",
        ["loading_stealth_res_11"] = "无论是潜入还是强攻，你都只能吼住4名保安或警察作为人质。",
        ["loading_stealth_res_12"] = "原版中大多数会直接导致潜入失败的因素（如警觉的摄像头和超过次数上限的对讲机）现在不会直接触发警报，而是大幅度增加你的怀疑度。",
        ["loading_stealth_res_13"] = "潜入中未警觉的保安不是必定被秒杀了，在击杀保安时注意瞄准他的头或使用高伤害武器。",
        ["loading_stealth_res_14"] = "潜入中屏幕上方的怀疑度填满后，你将剩下60秒的时间完成劫案，60秒后警报就会响起。",
        ["loading_stealth_res_15"] = "潜入中屏幕上方的怀疑度越高，你越容易被保安发现。",
        ["loading_stealth_res_16"] = "恢复MOD中，你可以携带更多的尸体袋。如果你玩的是单潜，你可以携带的尸体袋要更多。",
        ["loading_stealth_res_17"] = "在Crime.net离线模式游戏中，你将获得额外的绑带用于弥补缺少的玩家，即使你已经有了增加绑带的技能。",
        ["loading_stealth_res_18"] = "被枪械击杀的保安会触发对讲机，在有限次数内回答对讲机不会增加怀疑度，无视对讲机很显然会。杀死没有对讲机的保安不会增加怀疑度。",
        ["loading_stealth_res_19"] = "更高的难度下，对讲机操作员可不会过分地相信你说的话。对讲机操作员最后一次听信你时会用特别的语音提示你。",
        ["loading_stealth_res_20"] = "超出对讲机次数上限的回答会大幅度增加怀疑度，但不回答或中断回答增加的怀疑度要更多。",
        ["loading_stealth_res_21"] = "更高的难度下，给你接对讲机的时间更短，且回答对讲机所需的时间更长。",
        -- Equipment/Skill Hints
        ["loading_equip_skills_res_title"] = "恢复MOD劫匪小贴士(装备/技能)",
        ["loading_equip_skills_res_1"] = "霰弹枪的精准度越低，弹丸扩散越大，但射程也越低，只有亲自体验和测试才知道如何均衡二者。注意考虑用什么针对狙击手，不建议主副武器都使用霰弹枪的散弹丸。",
        ["loading_equip_skills_res_2"] = "掏出手枪的速度非常快，且多数手枪的精准度和稳定性都很可观。如果你不是为了整一些特别的活，那么手枪可能会是一个非常理想的副武器。",
        ["loading_equip_skills_res_3"] = "恢复MOD中的武器各有利弊，用法各有千秋。使用高伤害的武器可以更快地清理敌军，但你可能在不知不觉中就把子弹打完了。",
        ["loading_equip_skills_res_4"] = "高伤害的武器通常灵活性较低，除非它们有其它的缺点——如打不准和射太慢。",
        ["loading_equip_skills_res_5"] = "沃尔夫升级了我们的哨戒机枪，它们即使被损坏也可以修复了。维修需要一些时间，但一旦你启动自动维修模式，它们就会自己慢慢修复。",
        ["loading_equip_skills_res_6"] = "如果你解锁了哨戒机枪的AP弹，你可以在放置物菜单内切换哨戒机枪的默认弹药使用种类。",
        ["loading_equip_skills_res_7"] = "天赋牌组能为你提供显著的伤害加成，有些牌组还有珍贵而罕见的治疗能力。如果你想冲击高难度，一定不能忽略它们。",
        ["loading_equip_skills_res_8"] = "领队、军械、肌肉男、骗子和赌徒的玩法基础且稳定，适合初次体验恢复MOD的玩家。",
        ["loading_equip_skills_res_9"] = "杀手已被重做为一个一个拥有持久生存能力和续航能力的天赋，但你需要完成一些复杂且高难的操作才能获得高额的\"临时虚血\"。",
        ["loading_equip_skills_res_10"] = "\"领队\"——一个以团队为中心的辅助天赋，可以为你和你的队友提供少量但非常有用的增益。如果你能控制住多个人质，你们可以获得更高的增益。领队与突击系的技能树相匹配，可以结合使用以提高增益的效益。",
        ["loading_equip_skills_res_11"] = "\"赌徒\"——一个以团队为中心的辅助天赋，你捡弹时可以使你和你的队友获得少量的血量和弹药，与捡弹技能相匹配。由于恢复MOD下非玩家击杀的敌人不一定会掉落弹药，赌徒的益处有了进一步的提升。",
        ["loading_equip_skills_res_12"] = "\"瘾君子\"——一个以团队为中心的辅助天赋，你持续杀敌时可以为你和你的队友提供减伤效果，与提高伤害和伤害减免的技能相匹配。",
        ["loading_equip_skills_res_13"] = "黑客的便携式ECM有着强大的控场能力，并能为队友提供一定的治疗能力，但冷却时间较长。黑客在潜入和强攻均有良效。",
        ["loading_equip_skills_res_14"] = "\"窃贼\"——一个强攻中需要把头低下的天赋，潜入下它能提供可观的蹲伏移速加成。",
        ["loading_equip_skills_res_15"] = "\"首脑\"——一个兼顾多方面的天赋，它的注射器既可以用于保证自己的生存能力，在重火力中生存；又可以吸引火力，为队友迎来喘息的机会。",
        ["loading_equip_skills_res_16"] = "\"双人组\"——一个以团队之间相互配合为核心的天赋，只要你和你标记的队友都能保证持续的输出杀敌，你们就能共同获得大量的治疗。",
        ["loading_equip_skills_res_17"] = "穿过盾牌的子弹伤害减半。",
        ["loading_equip_skills_res_18"] = "Peacemaker.45左轮手枪和Phoenix.500左轮手枪可以像狙击步枪一样穿透护甲、敌人等。",
        ["loading_equip_skills_res_19"] = "如果你有闪避点数，那么你能在游戏中的屏幕右边看到一个蓝色的条。当它闪烁时，你就能闪避一次敌人的攻击，并消耗黑线下面的部分。你可以在Steam指南中找到关于闪避机制的更多解释。",
        ["loading_equip_skills_res_20"] = "枪械武器灵活性越高, 拔枪和收枪的速度越快。",
        ["loading_equip_skills_res_21"] = "电锯和风车刀蓄力时可以对面前的敌人造成伤害。",
        ["loading_equip_skills_res_22"] = "蝴蝶刀和折叠刀背刺能对敌人造成巨大的伤害。",
        ["loading_equip_skills_res_23"] = "冰镐和十字镐造成更高的爆头伤害，但攻击速度变得更慢。",
        ["loading_equip_skills_res_24"] = "中毒效果只能造成中等的伤害，但是增加了呕吐效果来打断敌人的动作。",
        ["loading_equip_skills_res_25"] = "闪光弹可以在一定范围内造成全面干扰，对大多数熊也是一样。",
        ["loading_equip_skills_res_26"] = "使用武器的瞄准可以显著提高你的精准度并减少武器后坐力，即使你使用的是轻机枪。",
        ["loading_equip_skills_res_27"] = "射钉枪拥有相较于其他近战武器更远的攻击距离。",
        ["loading_equip_skills_res_28"] = "升级天赋牌组可以解锁手雷箱供你使用，手雷箱有三次使用机会。",
        ["loading_equip_skills_res_29"] = "手雷箱/尸体袋箱现在只要消耗一次使用次数就能补满你的投掷物/尸体袋。",
        ["loading_equip_skills_res_30"] = "领袖鼓舞的激励战吼冷却时间非常长而且需要双方之间没有视野阻挡，你唯有在真正危急的时刻使用它才能发挥出它应有的效果。",
        ["loading_equip_skills_res_31"] = "恢复MOD增加了两个新的天赋牌组(通用牌组和空白牌组)，通用牌组只提供每个天赋都有的普通加成，空白牌组什么加成都没有。使用这俩牌组可以获得经验和金钱奖励加成。",
        ["loading_equip_skills_res_32"] = "瞄准技能的改动使得你必须瞄准完全才能享受相关技能加成。在改装枪的时候多留心\"瞄准时间\"这一属性。",
        ["loading_equip_skills_res_33"] = "长枪管，坚固枪托以及扩容弹夹虽然有各自的优点，但他们对切枪、换弹、瞄准和冲刺开火这些硬直时间负面影响巨大；用太多这类配件会让你的枪十分笨重。",
        ["loading_equip_skills_res_34"] = "枪托近战的攻击速度受武器本身灵活性影响。",
        ["loading_equip_skills_res_35"] = "\"瞄准时间\"属性也适用于\"冲刺-开火时间\"。\"冲刺-开火时间\"指的是在从你停止冲刺到能够射击的这段硬直时间。",
        ["loading_equip_skills_res_36"] = "在战斗中，消音器会降低敌人在被你瞄准时进行闪避动作的可能性。但你要知道，他们既然不花时间躲避你的射击，那就肯定会用这个时间射击你。",
        ["loading_equip_skills_res_37"] = "When aiming, optics have a recoil reduction that scales with their current magnification level to aid in shooting over longer ranges; this comes at the cost of slower aim times.",
        ["loading_equip_skills_res_38"] = "近战武器的“扫击人数”表示一次攻击能命中多少名敌人；盾兵手中的盾牌不占用扫击人数。",  -- V14: 已核对并更新
        -- Misc Hints
        ["loading_misc_res_title"] = "恢复MOD劫匪小贴士(杂项)",
        ["loading_misc_res_1"] = "试试我们的新劫案吧！合约人\"胡狼\"里有两个，合约人\"弗拉德\"里有一个\"不速之客\"，此外还有官方地图的圣诞版本。",
        ["loading_misc_res_2"] = "突击步枪瞄准射击时的准星太抖？尝试在恢复Mod的武器习惯设置中关闭后坐力动画！",
        ["loading_misc_res_3"] = "恢复MOD在Discord上有一个专门的服务器！你可以在ModWorkShop上的Restoration Mod页面加入这个服务器，你可以在服务器上对模组的方方面面进行探讨和反馈。",
        -- Trivia Hints
        ["loading_fluff_res_title"] = "恢复MOD冷知识",
        ["loading_fluff_res_1"] = "OMNIA公司花了一大笔钱重整失败的武器开发项目。",
        ["loading_fluff_res_2"] = "维生部队的人经常欠同事几瓶啤酒。",
        ["loading_fluff_res_3"] = "维生部队的人和泰坦狙击手都是澳大利亚人。",
        ["loading_fluff_res_4"] = "纽约警察局的警察喜欢吃甜甜圈。",
        ["loading_fluff_res_5"] = "看到那名拿着UMP45的狂热突击队精英了吗？他的名字叫查德。",
        ["loading_fluff_res_6"] = "由于基因工程、人体实验和战斗用药的关系，像泰坦熊这样的兵种有着一双发出荧光的眼睛。",
        ["loading_fluff_res_7"] = "春日队长其实不是人类......他也许曾经是，很久以前......",
        ["loading_fluff_res_8"] = "恢复MOD原名RestorationMod，时常被国内玩家戏称为\"PDTH2.0\"、\"PAYDAY2.5\"和\"收获日2重制版\"。",
        ["loading_fluff_res_9"] = "OMNIA公司一直在试图开发新型加固的安全门，以防止恐龙袭击。对，你没听错。",
        ["loading_fluff_res_10"] = "掷弹兵过去从事的是害虫防治工作。",
        ["loading_fluff_res_11"] = "你从没遇到过泰坦幻影特工（",
        ["loading_fluff_res_12"] = "Omnia是一支自称为\"新凯尔特异教民谣\"的乐队，时常在爱尔兰演奏。其成员来源自爱尔兰、荷兰、康沃尔、比利时、印度尼西亚和波斯六个不同的地方。与OMNIA公司的关系未知。",
        ["loading_fluff_res_13"] = "不管是什么原因导致胡狼退出GenSec加入Crime.net，他都拒绝谈论这件事。他似乎对这件事有点儿神经过敏。",
        ["loading_fluff_res_14"] = "红红火火恍恍惚惚，爬。",
        ["loading_fluff_res_15"] = "夏日队长的四人组曾经是像PAYDAY帮四人组一样臭名昭著的劫匪。他们现在作为特种突击队为OMNIA公司效命。",
        ["loading_fluff_res_16"] = "有关部门对外宣称夏日队长的四人组在抢劫一家银行时死于建筑倒塌，这很明显是一个诡计。",
        ["loading_fluff_res_17"] = "秋日队长花了很多钱在手铐上，夏日队长花了很多钱在燃油上，春日队长花了很多钱在子弹和手雷上，冬日队长花了很多钱在盾和强力胶上。你有没有花很多钱在金皮上呢？",
        ["loading_fluff_res_18"] = "夏日队长不是美少女，穿的也不是泳装，不是泳装，不是泳装！真不知道你们一个两个膜法劫匪脑子里都在想些什么。",
        ["loading_fluff_res_19"] = "正统PAYDAY3，就在恢复MOD！\"OVK, FK YOU!\"。",
        ["loading_fluff_res_20"] = "恢复MOD在武器装备和技能天赋以及敌军等方面的平衡上下了很大的功夫，我们鼓励玩家组成四人小队携带不同的战术道具各司其职、互相掩护，而不是人手两个医疗箱满图跑。",
        ["loading_fluff_res_21"] = "你知道吗？由于多次友军伤害事件，掷弹兵花了很多钱在敌腐特灵上。其实你每打一场有掷弹兵参与的劫案，就会有数名警察因为掷弹兵的友伤事件而被送医。",
        ["loading_fluff_res_22"] = "鬼知道做恢复MOD汉化的人从开始汉化到完成汉化鸽了多久。",
        ["loading_fluff_res_23"] = "B站是唯一一个可以直播PAYDAY2的国内知名平台。",
        ["loading_fluff_res_24"] = "你知道吗？每当队长被你打死时，他们并不是真的死了，而是跟你一样进了局子。",
        ["loading_fluff_res_25"] = "作为联邦特警成立联邦泰坦计划的替代品，阿肯集团提供的D系列特种兵以更快更高效的执行速度，与低于OMNIA的报价，从同类竞品中脱颖而出。该集团有望使联邦特警在墨西哥与美国两地拥有接近OMNIA和黑水的势力。",

        ["menu_button_deploy_bipod"] = "切换为脚架/下挂榴弹",
        ["hint_short_max_pagers"] = "不回答对讲机将会极大地增加怀疑度。",

        -- And now we're doing it again--
        ["menu_infamy_desc_root_new"] = "犯罪界一颗冉冉升起的新星。你要做的第一件事就是整理一下穿着打扮，享受其他人对你投来的敬仰目光。\n\n增益：\n你的基本恶名物品掉落几率从 ##0.3%## 增加到 ##0.6%## 。\n你获取的经验将增加 ##5%## 。",

        -- Renaming some of the skill subtrees--
        ["st_menu_mastermind_single_shot"] = "突击系",
        ["st_menu_enforcer_armor"] = "坦克系",
        ["st_menu_enforcer_ammo"] = "支援系",
        ["st_menu_technician_auto"] = "工兵系",
        ["st_menu_technician_breaching"] = "爆破系",
        ["st_menu_technician_sentry"] = "堡垒系",
        ["st_menu_ghost_silencer"] = "杀手系",
        ["hud_instruct_mask_on"] = "按下 $BTN_USE_ITEM 戴上面具",
        ["hud_instruct_mask_on_alpha"] = "按下 $BTN_USE_ITEM 戴上面具",

        -- Default Suit String
        ["bm_suit_none_desc"] = "劫匪的默认服装及选择的护甲。在某些关卡默认服装会自动更换为劫案专属服装。",

        -- Ad Banner Change
        ["menu_changelog"] = "最近的更新日志",
        ["menu_discord"] = "Discord服务器",
        ["menu_guide"] = "大修指南",
        ["menu_captains"] = "四季队长信息",
        ["menu_content_updates"] = "指南/帮助",
        ["menu_content_updates_previous"] = "",

        -- Mutators
        ["menu_mutators_achievement_disabled"] = "", -- 启用突变模式将减少你获得的经验和金钱，同时也会禁用成就、大多数奖杯和劫案完成次数。",
        ["menu_mutators_category_holiday"] = "节日活动",
        ["menu_mutators_category_old_event"] = "活动事件",
        ["menu_mutators_category_crime_spree"] = "罪无止境",

        -- Enemy Replacers
        ["mutator_specials_override_boom"] = "掷弹兵",
        ["mutator_specials_override_sniper"] = "狙击手",

        ["mutator_titandozers_desc"] = "万圣节派对",
        ["mutator_titandozers_longdesc"] = "无头熊从沃尔夫的噩梦中逃出来进入了现实世界！一般的熊将变种成他们的无头版本，其它的万圣节效果也会启用！",

        ["mutator_medidozer_longdesc"] = "所有水军都将被替换为医疗兵，所有的特殊单位都将被替换为熊。",
        ["mutator_medicdozers"] = "医疗熊",
        ["mutator_medicdozers_desc"] = "在任意难度下生成医疗熊。",
        ["mutator_medicdozers_longdesc"] = "每当有一只熊生成时，这只熊都有50%的几率被替换为医疗熊。\n\n提示：如果启用了\"半自动喷子熊\"的突变，则黑熊只有33.3%的几率被替换为医疗熊。",

        --Alternative arsenal
        ["mutator_enemy_damage_longdesc"] = "玩家受到来源于敌人的伤害会不同。",

        --Because of Training
        ["mutator_enemy_health_longdesc"] = "敌人的血量在生成时不同。",

        ["mutator_notitans"] = "资金不足",
        ["mutator_notitans_desc"] = "取消生成泰坦单位。",
        ["mutator_notitans_longdesc"] = "新冠疫情过后，世界各国的经济均受重创，条子们也不例外。由于资金匮乏，各大安保公司和雇佣兵组织不得不紧缩他们的装备和训练用品。\n启用后不会有泰坦敌人单位生成。",

        ["mutator_onlytitans"] = "财力雄厚",
        ["mutator_onlytitans_desc"] = "所有非泰坦单位均会被替换为泰坦单位。",
        ["mutator_onlytitans_longdesc"] = "自然语言处理型人工智能在西方国家的兴起带动了当地的各大安保公司和雇佣兵组织的经济发展。现在你的敌人们有充足的资金堆装备了。\n启用后必定生成敌人单位对应的泰坦单位。",

        ["mutator_mememanonly"] = "哈哈哈哈，你们一帮傻逼！",
        ["mutator_mememanonly_desc"] = "受苦吧......",
        ["mutator_mememanonly_longdesc"] = "有去无回...无路可逃...救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命救命\n\n 警告：此突变可能在某些地图导致闪退或敌人生成异常。",

        ["MutatorMoreDonutsPlus"] = "我要甜甜圈",
        ["MutatorMoreDonutsPlus_desc"] = "所有的水军都将被替换为纽约警察局的便衣警察，所有的特殊单位都被替换为维生部队。",
        ["MutatorMoreDonutsPlus_longdesc"] = "所有的水军都将被替换为纽约警察局的便衣警察，所有的特殊单位都被替换为维生部队。\n\n警告：你玩这个突变模式就是在犯罪！\n\n\"太坏惹，准备拿手铐去抓。\"",

        ["MutatorJungleInferno"] = "丛林地狱",
        ["MutatorJungleInferno_desc"] = "所有敌人使用喷火器。",
        ["MutatorJungleInferno_longdesc"] = "所有非地图脚本生成的敌人都将使用喷火器。\n\n狙击手和盾兵依然会使用默认武器。",

        ["mutator_minidozers"] = "手雷熊",
        ["mutator_minidozers_desc"] = "在任意难度下生成手雷熊。",
        ["mutator_minidozers_longdesc"] = "每当有一只黑熊生成时，这只熊都有50%的几率被替换为一只手持M1014的手雷熊。\n\n提示：如果启用了\"医疗熊\"的突变，则黑熊只有33.3%的几率被替换为手雷熊。",

        ["mutator_fatroll"] = "死亡翻滚",
        ["menu_mutator_fatroll"] = "无敌帧（秒）",
        ["mutator_fatroll_desc"] = "自定义受击无敌帧长（秒）。",
        ["mutator_fatroll_longdesc"] = "将玩家和AI队友的受击无敌帧长设定为一个特定的值。无敌帧指的是你每次挨打后提供给你的无敌时间，它会影响你的最大受击频率，这个机制在大多数游戏中通常用于避免短时间内受到过多的伤害，更低的值表示你挨打的最大频率更高。",
        
        ["mutator_overheal"] = "超生专家",
        ["menu_mutator_overheal_mult_override"] = "超量治疗倍数",
        ["menu_mutator_overheal_mult_override_toggle"] = "包括队长单位",
        ["mutator_overheal_desc"] = "维生部队可以超量治疗大多数单位。",
        ["mutator_overheal_longdesc"] = "启用后会让维生部队可以超量治疗所有突击单位（幻影特工除外）。\n\n提示：部分单位仍会使用其自身的超量治疗倍数，不受突变模式影响。",
        
        ["mutator_asu_buff"] = "火力增强",
        ["menu_mutator_captain_asu_buff_toggle"] = "包括队长单位",
        ["mutator_asu_buff_desc"] = "支援兵可以强化大多数特种单位的伤害。",
        ["mutator_asu_buff_longdesc"] = "启用后会让支援兵可以强化大多数特种单位的伤害（幻影特工除外）。",
        
        ["mutator_bo_flashbang"] = "我不要你觉得—我要我觉得",
        ["menu_mutator_flashbang_cooking_time"] = "引线时间（秒）",
        ["mutator_bo_flashbang_desc"] = "让敌人的闪光弹无法被摧毁。",
        ["mutator_bo_flashbang_longdesc"] = "启用后会像死刑宣判一样，敌人的闪光弹无法被打掉。另外你可以自定义闪光弹从出现到引爆的时长。",
        
        ["mutator_grenade_mayhem"] = "残暴大屠杀",
        ["menu_mutator_grenade_mayhem_usuals_toggle"] = "普通单位及其精英单位",
        ["menu_mutator_grenade_mayhem_thugs_toggle"] = "黑帮单位",
        ["menu_mutator_grenade_mayhem_specials_toggle"] = "特种单位",
        ["menu_mutator_grenade_mayhem_bosses_toggle"] = "Boss单位",
        ["menu_mutator_grenade_mayhem_captains_toggle"] = "队长单位",
        --["menu_mutator_grenade_mayhem_sosa_cosplay_toggle"] = "Include Frag Underbarrels for Grenadiers",
        ["mutator_grenade_mayhem_desc"] = "非临界反应单位也可以丢高爆手雷。",
        ["mutator_grenade_mayhem_longdesc"] = "启用后让非Bravo临界反应部队也能丢出高爆手雷。\n\n提示：使用喷火器的敌人会丢燃烧瓶而不是雷；幻影特工则会丢毒而不是雷。",
        
        ["mutator_captain_replace"] = "永恒之季", 
        ["menu_mutator_captain_replace_1"] = "第一天的队长",
        ["menu_mutator_captain_replace_2"] = "第二天的队长",
        ["menu_mutator_captain_replace_3"] = "第三天的队长",
        ["menu_mutator_captain_replace_no_captain_override"] = "不改变",
        ["menu_mutator_captain_replace_captain_random"] = "随机",     
        ["menu_mutator_captain_replace_winter"] = "冬日队长",
        ["menu_mutator_captain_replace_autumn"] = "秋日队长",
        ["menu_mutator_captain_replace_spring"] = "春日队长",
        ["menu_mutator_captain_replace_summer"] = "夏日队长",
        ["menu_mutator_captain_replace_hvh"] = "无头熊队长",
        ["menu_mutator_winter_blacklist_toggle"] = "随机队长排除冬队",  -- V14: 已核对并更新
        ["menu_mutator_spring_blacklist_toggle"] = "Blacklist Spring for \"Random\" option",
        ["menu_mutator_summer_blacklist_toggle"] = "Blacklist Summers for \"Random\" option",
        ["menu_mutator_autumn_blacklist_toggle"] = "Blacklist Autumn for \"Random\" option",
        ["menu_mutator_hvh_blacklist_toggle"] = "Blacklist HHHTDFH for \"Random\" option",
        ["mutator_captain_replace_desc"] = "改变劫案内生成的队长。",
        ["mutator_captain_replace_longdesc"] = "让各劫案刷出指定的队长。\n\n提示：地图脚本生成的队长不会改变。若“随机”选项排除了全部队长，则改用“不改变”选项。",  -- V14: 已核对并更新

        ["mutator_no_outlines"] = "写实模式",
        ["mutator_no_outlines_desc"] = "禁用大多数的高亮和轮廓。",
        ["mutator_no_outlines_longdesc"] = "大多数物体或角色的高亮及轮廓会被禁用，玩家和AI队友的名字标签也不会显示。",
        ["menu_mutator_no_outlines_enemies_toggle"] = "禁用敌人高亮",
        ["menu_mutator_no_outlines_objectives_toggle"] = "禁用高亮轮廓（护送目标除外）",  -- V14: 已核对并更新

        ["mutator_spawn_mult"] = "犯罪响应增幅",
        ["menu_mutator_enemy_spawn"] = "刷兵倍率",
        ["mutator_spawn_mult_desc"] = "调整最大刷兵量。",
        ["mutator_spawn_mult_longdesc"] = "突击进行中会刷出更多（或更少）的敌人。Overkill™ 经典操作！",

        ["mutator_birthday"] = "气球派对",
        ["mutator_birthday_desc"] = "击杀特殊敌人将生成能提供增益的气球。",
        ["mutator_birthday_longdesc"] = "收获日-十周年活动事件：\n\n击杀特殊敌人将生成一个气球，射爆气球将能为全队带来增益效果，不同的单位会生成不同增益的气球。有些单位会更频繁地生成气球，不同种气球增益效果可以同时触发。",

        ["mutator_CG22"] = "犯罪颂歌",
        ["mutator_CG22_desc"] = "有些劫案会生成一颗掉落礼包的圣诞树，将礼包销毁或运到雪橇上。",
        ["mutator_CG22_longdesc"] = "收获日2-2022年圣诞节活动事件：\n\n一颗圣诞树会在某些劫案中出现，与其互动会使其持续掉落礼包。将礼包运送至销毁处销毁可使你获得一个效果增益，或送至雪橇上使你获得额外的经验、金钱或大陆币。每运一包礼物都有概率生成使用喷雪器的雪人熊。",

        --tra
        ["mutator_thecandlesburnoutforyou"] = "换弹马拉松",
        ["mutator_thecandlesburnoutforyou_desc"] = "弹匣打空时不再自动换弹，必须手动按换弹键。",
        ["mutator_thecandlesburnoutforyou_longdesc"] = "弹匣打空时不再自动换弹，必须手动按换弹键。",

        ["mutator_letthesleepinggoddie"] = "弹匣殉道者",
        ["mutator_letthesleepinggoddie_desc"] = "弹匣未空就进行换弹时，会丢失弹匣中剩余的子弹。",
        ["mutator_letthesleepinggoddie_longdesc"] = "弹匣未空时换弹，会丢失弹匣中剩余的子弹。\n\n提示：逐发装填、保留弹药的换弹方式，以及技能触发的换弹，不受此突变影响。",
        ["mutator_letthesleepinggoddie_no_effect"] = "不受“弹匣殉道者”突变影响。",

        ["menu_cg22_post_objective_1_desc"] = "使用任意狙击步枪击杀200名敌人。",
        ["menu_cg22_post_objective_2_desc"] = "在非常困难或更高的难度中，使用SA北极星狙击步枪击杀15个幻影特工。",
        ["menu_cg22_post_objective_3_desc"] = "在任意难度中，使用SA北极星狙击步枪完成50次一枪双杀。",
        ["menu_cg22_post_objective_4_desc"] = "在任意难度中，劫获10包战利品（成功完成劫案才计数）。 ",
        ["menu_cg22_post_objective_5_desc"] = "在枪林弹雨或更高的难度中，击杀10只熊。",
        ["menu_cg22_post_objective_6_desc"] = "在任意难度中，劫获25包战利品（成功完成劫案才计数）。",
        ["menu_cg22_post_objective_7_desc"] = "在任意难度中，劫获50包战利品（成功完成劫案才计数）。",
        ["menu_cg22_post_objective_8_desc"] = "在枪林弹雨或更高的难度中，击杀20只熊。",
        ["menu_cg22_post_objective_9_desc"] = "S在任意难度中，劫获75包战利品（成功完成劫案才计数）。",

        ["mutator_piggybank"] = "小猪小猪快长大",
        ["mutator_piggybank_desc"] = "警察爆金币啦！用小猪钞票喂饱金猪存钱罐吧！",
        ["mutator_piggybank_longdesc"] = "收获日2-九周年活动事件：\n\n特定劫案内，被击杀的敌人有几率掉落小猪钞票，每包小猪钞票只会暂时留在地上，你需要在它们消失前拿起并丢给巨大的金色小猪存钱罐，将存钱罐喂得越来越胖，然后打碎它。打碎小猪存钱罐时，小猪存钱罐越大，你在劫案结束时获得的经验和钱也越多。",

        ["mutator_piggyrevenge"] = "金猪的复仇",
        ["mutator_piggyrevenge_desc"] = "警察爆金币啦！用小猪钞票喂饱金猪来获得特殊效果和更多奖励吧！",
        ["mutator_piggyrevenge_longdesc"] = "收获日2-十周年活动事件：\n\n被击杀的敌人有几率掉落小猪钞票，每包小猪钞票只会暂时留在地上，你需要在它们消失前拿起并喂给巨大的金色小猪，将金猪喂得越来越胖。你会通过喂饱金猪来获得各种增益效果，金猪会越来越大，最后打碎金猪。打碎金猪时，金猪越大，你在劫案结束时获得的奖励也越多。但要小心，每当你为金猪投喂一定的钞票，都会有使用喷火器的疣猪熊出现来阻止你！",       

        ["menu_pda10_post_objective_3_desc"] = "任意难度下，完成25场劫案",
        ["menu_pda10_post_objective_5_desc"] = "使用狙击步枪击杀50名敌人",
        ["menu_pda10_post_objective_2_desc"] = "成功运走50包战利品",
        ["menu_pda10_post_objective_6_desc"] = "使用近战武器击杀50名敌人",
        ["menu_pda10_post_objective_1_desc"] = "累计击杀50个熊",
        ["menu_pda10_post_objective_4_desc"] = "收集50个盖奇包裹",

        ["mutator_bravos_only"] = "死亡地带",
        ["mutator_bravos_only_desc"] = "敌人将被替换为同等类别的有去无回单位。",
        ["mutator_bravos_only_longdesc"] = "突击生成的敌人会被替换为专家模式“有去无回”的对应单位。FBI特警替换蓝皮特警，Bravo临界反应部队替换FBI特警。\n\n使用随机概率方式时，达到最低突击次数后，每次突击都会提高替换概率，直至设定上限。\n\n使用模式13时，突击强度超过设定阈值就会触发替换。别拖太久，也别乱开枪！",
        ["menu_bravo_replacement_choice"] = "替换方式",
        ["menu_mutator_bravo_replacement_all"] = "所有单位",
        ["menu_mutator_bravo_replacement_random"] = "随机替换",
        ["menu_mutator_bravo_replacement_slider"] = "随机替换的概率（百分比）",

        ["mutator_zombie_outbreak"] = "行尸走肉",
        ["mutator_zombie_outbreak_desc"] = "所有敌军都将被替换为丧尸单位。",
        ["mutator_zombie_outbreak_longdesc"] = "死亡正在持续蔓延着......将所有敌方单位替换为丧尸单位。",

        ["mutator_faction_override"] = "敌人阵营覆盖",
        ["mutator_faction_override_desc"] = "",
        ["mutator_faction_override_longdesc"] = "",
        ["mutator_faction_override_"] = "",
        ["mutator_faction_override_select"] = "",
        ["mutator_faction_override_america"] = "美国",
        ["mutator_faction_override_russia"] = "俄罗斯",
        ["mutator_faction_override_zombie"] = "丧尸",
        ["mutator_faction_override_murkywater"] = "黑水",
        ["mutator_faction_override_nypd"] = "纽约市警察局",
        ["mutator_faction_override_lapd"] = "洛杉矶警察局",
        ["faction_selector_choice"] = "阵营: ",

        ["mutator_high_noon"] = "荒野大镖客：劫案",  -- V14: 已核对并更新
        ["menu_mutator_high_noon"] = "荒野大镖客：劫案",
        ["mutator_high_noon_desc"] = "西部狂野华盛顿。",
        ["mutator_high_noon_longdesc"] = "牛仔们好！准备在劫匪与警长之间的激烈交火中扳动击锤吧。\n\n毫无战术优势：只能使用牛仔时代的武器。\n\n提示：开启后再关闭此突变，菜单中的武器变化会保留到重新启动游戏或经过载入画面后。",
        ["bm_not_cowboy_sc"] = "CANNOT USE!!!",
        ["bm_not_cowboy_sc_desc"] = "#{important_1}#Not Rootin' Tootin'!##",

        ["mutator_cloakercuff"] = "膜法特工",
        ["mutator_cloakercuff_desc"] = "幻影特工的近战攻击会直接拷住玩家。",
        ["mutator_cloakercuff_longdesc"] = "幻影特工的近战攻击会直接导致玩家进入被手铐拷住的状态。",
        
        ["mutator_cloakerflashbang"] = "闪耀！优俊忍者",
        ["mutator_cloakerflashbang_desc"] = "幻影特工在进行翻滚等躲闪动作时有几率丢出一颗闪光弹。",
        ["mutator_cloakerflashbang_longdesc"] = "幻影特工在进行翻滚等躲闪动作时有50%的几率丢出一颗闪光弹。",
        
        ["mutator_fartsmella"] = "生化战争",
        ["mutator_fartsmella_desc"] = "烟雾弹都被替换为催泪瓦斯。",
        ["mutator_fartsmella_longdesc"] = "敌人部署的所有烟雾弹都被替换为毒气瓦斯。\n\n提示：不会替换\"不必怜惜\"突变产生的烟雾弹。",
        
        ["mutator_kaboom"] = "神风特攻队",
        ["mutator_kaboom_desc"] = "掷弹兵在死亡时会爆炸。",
        ["mutator_kaboom_longdesc"] = "掷弹兵在死亡时会爆炸。",
        
        ["mutator_fastresponse"] = "快速响应",
        ["mutator_fastresponse_desc"] = "警方突击现在直接以最高强度开始。",
        ["mutator_fastresponse_longdesc"] = "警方突击现在直接以最高强度（满diff）开始。",
        
        ["mutator_crazytaser"] = "电击过载",
        ["mutator_crazytaser_desc"] = "泰瑟单位在准备电击玩家时都是无延迟秒电。",
        ["mutator_crazytaser_longdesc"] = "泰坦单位在准备电击玩家时不再有瞄准延迟，一旦他们要电你那就直接无延迟秒电。\n\n提示：两次电击准备之间的冷却时间依然存在。",

        ["mutator_masterdodger"] = "闪！",
        ["mutator_masterdodger_desc"] = "设置反恐老兵闪避子弹的概率。",
        ["mutator_masterdodger_longdesc"] = "反恐老兵可以闪避子弹。",
        
        ["mutator_fullautoinbuilding"] = "疯狂射手",
        ["mutator_fullautoinbuilding_desc"] = "泰坦狙击手及与其对等的单位会在近距离使用全自动射击。",
        ["mutator_fullautoinbuilding_longdesc"] = "泰坦狙击手、临界神射手这样的单位在10米内会使用全自动射击。",
        
        ["mutator_quickscope360"] = "鹰眼",
        ["mutator_quickscope360_desc"] = "狙击手瞄准的速度加快100%。",
        ["mutator_quickscope360_longdesc"] = "狙击手瞄准的速度加快100%。",

        ["mutator_goldfarbdozers"] = "双重麻烦",
		["mutator_goldfarbdozers_desc"] = "熊可以成对登场。",
		["mutator_goldfarbdozers_longdesc"] = "熊可以成对登场。\n\n关闭“始终成对出现”后，每次生成一只还是两只由随机结果决定。",

        ["mutator_spoocsquad"] = "鬼鬼祟祟",
        ["mutator_spoocsquad_desc"] = "幻影特工一组一组地生成。",
        ["mutator_spoocsquad_longdesc"] = "幻影特工一组一组地生成。",

        --tra
        ["mutator_vanilla_police_call"] = "入侵警报",
        ["mutator_vanilla_police_call_desc"] = "让报警电话、对讲机和摄像头采用原版行为。",
        ["mutator_vanilla_police_call_longdesc"] = "让报警电话、对讲机和摄像头采用原版行为。",

        -- Crime spree modifier changes
        ["cn_crime_spree_brief"] = "\"罪无止境\"是一系列随机选取并需要连续完成的劫案组合。你完成的每次一次劫案都会为你增加罪无止境等级与奖励。每过20级或26级，你都需要选择一次附加难度因子；每过100级都会增加劫案的基础难度(如枪林弹雨到祸乱横行)，这会使劫案更难完成。等级600之后，玩家的无敌帧将会逐渐减少，Bravo临界反应部队将会开始生成。\n\n##如果你想邀请你的好友一起玩，请先确保他们开始了罪无止境以一起获得等级和奖励##",
        ["menu_cs_next_modifier_forced"] = "",
        ["menu_cs_modifier_dozers"] = "熊的生成上限增加1。",
        ["menu_cs_modifier_medics"] = "医疗兵的生成上限增加1。",
        ["menu_cs_modifier_no_hurt"] = "敌人获得50%的击倒抗性。",
        ["menu_cs_modifier_dozer_immune"] = "熊获得50%的爆炸伤害抗性。",
        ["menu_cs_modifier_bravos"] = "敌人有额外6.667%的概率被替换为一个Bravo临界反应部队的单位。",
        ["menu_cs_modifier_grace"] = "你的受击无敌时间减少六十分之一秒。",
        ["menu_cs_modifier_letstrygas"] = "烟雾弹被替换为毒气弹。",
        ["menu_cs_modifier_boomboom"] = "掷弹兵会在死亡时爆炸。",
        ["menu_cs_modifier_friendlyfire"] = "激活100%的友军伤害。",
        ["menu_cs_modifier_dodgethis"] = "反恐老兵现在会躲避所有子弹，你无法用子弹对他造成伤害。",
        ["menu_cs_modifier_sniper_aim"] = "狙击手瞄准所需时间减少100%。",
        ["menu_cs_modifier_health_damage_total"] = "",
        ["menu_cs_modifier_heavies"] = "所有使用步枪的轻型SWAT单位都会在生成时附带一个突击小组组长单位，每个小组中组长单位的上限提高1个。",
        ["menu_cs_modifier_heavy_sniper"] = "泰坦狙击手和狂暴神射手在近距离会使用武器的全自动射击模式。",
        ["menu_cs_modifier_dozer_medic"] = "每当有一只熊被生成时，它都有概率被替换为一只医疗熊。医疗熊与加特林熊共用一种生成上限。",
        ["menu_cs_modifier_dozer_minigun"] = "每当有一只绿熊或黑熊被生成时，它都有概率被替换为一只手持M1014的熊。",
        ["menu_cs_modifier_shield_phalanx"] = "所有标准的盾兵单位都有额外15%的概率被替换为泰坦盾兵。",
        ["menu_cs_modifier_taser_overcharge"] = "泰瑟警察在要电击你时不再受到瞄准延迟的影响，但两次电击之间依然存在冷却。",
        ["menu_cs_modifier_dozer_rage"] = "熊会在面甲被破坏后进入狂怒模式，此时他们的伤害增加10%。",
        ["menu_cs_modifier_medic_adrenaline"] = "所有的医疗单位都有额外15%的概率被替换为OMNIA维生部队或D-145“宏创”喷火兵，取决于敌人的派系如何。",
        ["menu_cs_modifier_cloaker_arrest"] = "幻影特工的飞踢倒地改为拷住玩家。",
        ["menu_cs_modifier_cloaker_smoke"] = "幻影特工现在有50%的概率在他们闪避时扔出一颗闪光弹。",
        ["menu_cs_modifier_cloaker_tear_gas"] = "所有人质救援队的单位都有额外15%的概率被替换为支援兵。",
        ["menu_cs_modifier_dozer_lmg"] = "每当有一只绿熊或黑熊被生成时，它都有概率被替换为一只骷髅熊。",
        ["menu_cs_modifier_10secondsresponsetime"] = "警方突击现在从最高强度开始。",
        ["menu_cs_modifier_dozerpairs"] = "熊总是成双成对地生成。",
        ["menu_cs_modifier_spoocsquad"] = "幻影特工现在会一组一组地生成。",

        ["bm_menu_skill"] = "小队加成",

        ["menu_crew_interact"] = "身手敏捷",
        ["menu_crew_interact_desc"] = "每个AI队友将使你的互动速度加快15%",

        ["menu_crew_inspire"] = "鼓舞士气",
        ["menu_crew_inspire_desc"] = "AI队友可以使用\"领袖鼓舞\"技能\n\n冷却时间为90秒，每名AI队友将使冷却时间减少15秒",

        ["menu_crew_scavenge"] = "明察秋毫",
        ["menu_crew_scavenge_desc"] = "每名AI队友会提高玩家10%的捡弹量",

        ["menu_crew_ai_ap_ammo"] = "穿甲弹",
        ["menu_crew_ai_ap_ammo_desc"] = "AI队友的武器伤害增加25%\n\nAI队友现在能射穿敌人护甲，且它们射击盾牌将使盾兵被击晕",

        ["menu_crew_healthy"] = "铜浇铁铸",
        ["menu_crew_healthy_desc"] = "所有玩家的血量增加30",

        ["menu_crew_sturdy"] = "稳固防线",
        ["menu_crew_sturdy_desc"] = "所有玩家的护甲值增加10%",

        ["menu_crew_evasive"] = "掩人耳目",
        ["menu_crew_evasive_desc"] = "所有玩家的闪避条每秒增加闪避点数的3%",

        ["menu_crew_motivated"] = "精力充沛",
        ["menu_crew_motivated_desc"] = "所有玩家的耐力增加15",

        ["menu_crew_regen"] = "平复如故",
        ["menu_crew_regen_desc"] = "所有玩家的血量每4秒回复1点",

        ["menu_crew_quiet"] = "无影无踪",
        ["menu_crew_quiet_desc"] = "所有玩家的灵活性增加2",

        ["menu_crew_generous"] = "有备无患",
        ["menu_crew_generous_desc"] = "所有玩家每击杀70名敌人将获得1个投掷物补充",

        ["menu_crew_eager"] = "灵敏快手",
        ["menu_crew_eager_desc"] = "所有玩家的换弹速度加快10%",

        --[[   SKILLTREES   ]] --
        -- {

        --[[   MASTERMIND   ]] --
        -- {
        --[[   MEDIC SUBTREE   ]] --
        -- {

        -- Combat Medic
        ["menu_combat_medic_beta_sc"] = "医疗兵",
        ["menu_combat_medic_beta_desc_sc"] = "掌握: #{risk}#$basic##\n救起队友时受到的伤害减少#{skill_color}#$skill_value_b1##，成功救起后仍持续#{skill_color}#$skill_value_b2##秒。\n\n#{risk}#提示：减伤仅适用于通过互动救起队友。##\n\n专精: #{risk}#$pro##\n救起队友时的减伤提高至#{skill_color}#$skill_value_b3##。\n\n被你救起的队友额外获得#{skill_color}#$skill_value_p1##的血量。",

        -- Quick Fix
        ["menu_tea_time_beta_sc"] = "快速包扎",
        ["menu_tea_time_beta_desc_sc"] = "掌握: #{risk}#$basic##\n减少#{skill_color}#$skill_value_b1##你放置 急救包 和 医疗箱 所需的时间。\n\n专精: #{risk}#$pro##\n使用你 急救包 的任何玩家将会在#{skill_color}#$skill_value_p2##秒内获得#{skill_color}#$skill_value_p1##的伤害减免。",

        -- Pain Killers
        ["menu_fast_learner_beta_sc"] = "止疼药",
        ["menu_fast_learner_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你救起的队友将在#{skill_color}#$skill_value_b2##秒内获得#{skill_color}#$skill_value_b1##的伤害减免。\n\n专精: #{risk}#$pro##\n你救起的队友再额外获得#{skill_color}#$skill_value_p1##的伤害减免。",

        -- Uppers
        ["menu_tea_cookies_beta_sc"] = "兴奋剂",
        ["menu_tea_cookies_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你可以多携带#{skill_color}#$skill_value_b1##个 急救包。\n\n专精: #{risk}#$pro##\n你可以再多携带#{skill_color}#$skill_value_p1##个 急救包\n\n你放置的急救包将会自动被#{skill_color}#5##米范围内受到致命伤害的玩家使用\n\n每位玩家在#{skill_color}#$skill_value_p2##秒内只能触发一次。\n\n#{important_1}#提示：进入 天鹅绝唱 时不可用##",

        -- Combat Doctor
        ["menu_medic_2x_beta_sc"] = "战地医师",
        ["menu_medic_2x_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的 医疗箱 可额外使用#{skill_color}#$skill_value_b1##次。\n\n专精: #{risk}#$pro##\n你可以携带#{skill_color}#$skill_value_p1##个 医疗箱。",

        -- Inspire
        ["menu_inspire_beta_sc"] = "领袖鼓舞",
        ["menu_inspire_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你救起倒地队友的速度加快#{skill_color}#$skill_value_b1##。\n\n呼喊你的队友会在#{skill_color}#$skill_value_b3##秒内提升他们#{skill_color}#$skill_value_b2##的移动速度和换弹速度。\n\n专精: #{risk}#$pro##\n现在呼喊你的队友（包括AI队友）还会在#{skill_color}#$skill_value_b3##秒内提升你自己#{skill_color}#$skill_value_zh_p1##的移动速度和换弹速度。\n\n你可以通过呼喊半径#{skill_color}#9米##范围内的倒地队友将他们救起，冷却时间#{skill_color}#$skill_value_p1##秒。\n\n#{important_1}#提示：队友必须在你视野范围内才可用，不能隔墙吼人##",

        -- }

        --[[   CONTROLLER SUBTREE   ]] --
        -- {

        -- Cable Guy
        ["menu_triathlete_beta_sc"] = "捆绑大师",
        ["menu_triathlete_beta_desc_sc"] = "掌握: #{risk}#$basic##\n增加#{skill_color}#$skill_value_b1##根初始可携带的绑带数量。\n\n专精: #{risk}#$pro##\n增加你最大绑带数#{skill_color}#$skill_value_p1##根。\n\n你从警察死亡掉落的弹药盒中捡到绑带的概率增加到#{skill_color}#30%##。",

        -- Clowns are Scary
        ["menu_cable_guy_beta_sc"] = "恐怖小丑",
        ["menu_cable_guy_beta_desc_sc"] = "掌握: #{risk}#$basic##\n平民被控制趴下的时间延长#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你的威慑强度和范围提高#{skill_color}#$skill_value_p1##。",

        -- Stockholm Syndrome   
        ["menu_joker_beta_sc"] = "人质综合征",
        ["menu_joker_beta_desc_sc"] = "掌握: #{risk}#$basic##\n如果你呼喊附近的平民或转化的警察，他们可能会在你倒地时救你并给你一盒弹药。\n\n专精: #{risk}#$pro##\n每名人质将使你和你的队友获得#{skill_color}#$skill_value_p1##点伤害吸收，最多叠加#{skill_color}#$skill_value_p2##次。\n\n#{important_1}#提示：该效果不能与拥有该技能的其它玩家叠加##",

        -- Joker    
        ["menu_stockholm_syndrome_beta_sc"] = "背盟败约",
        ["menu_stockholm_syndrome_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你可以转化一名普通警察为你作战，该技能不能在潜入时使用，你必须先制服一名警察才能转化它。\n\n你同时只能拥有一名转化的警察。\n被转化的警察会被视为人质，可以用于技能加成或换出监狱里的队友。\n\n你转化的警察受到的伤害减少#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你现在能同时拥有#{skill_color}#2##名转化的警察。\n\n你转化的警察受到的伤害再减少#{skill_color}#$skill_value_p1##。",

        -- Partners in Crime    
        ["menu_control_freak_beta_sc"] = "犯罪同伙",
        ["menu_control_freak_beta_desc_sc"] = "掌握: #{risk}#$basic##\n每名人质将增加你#{skill_color}#$skill_value_b1##的移动速度，可叠加#{skill_color}#4##次。\n\n专精: #{risk}#$pro##\n每名人质将提高你#{skill_color}#$skill_value_p1##的血量，可叠加#{skill_color}#4##次。",

        -- Hostage Taker
        ["menu_black_marketeer_beta_sc"] = "长久之策",
        ["menu_black_marketeer_beta_desc_sc"] = "掌握: #{risk}#$basic##\n每名人质将为你提供 \"每#{skill_color}#4##秒回复#{skill_color}#$skill_value_b1##点血量\" 的效果，该效果上限#{skill_color}#4##名人质。\n\n专精: #{risk}#$pro##\n当你有#{skill_color}#4##名或以上的人质时，该回血效果增强#{skill_color}#$skill_value_p1##。\n\n人质被救后#{skill_color}#不会逃走##。\n\n你进监狱后，可以让一名人质主动把你交换出来。该效果可以在突击进行中使用，但每场劫案只能使用#{skill_color}#1##次。",

        -- }

        --[[   ASSAULT SUBTREE, FORMERLY SHARPSHOOTER   ]] --
        -- {

        -- Leadership
        ["menu_stable_shot_beta_sc"] = "领导风范",
        ["menu_stable_shot_beta_desc_sc"] = "掌握: #{risk}#$basic##\n冲锋枪和轻重机枪的稳定性增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n全队所有武器的稳定性额外增加#{skill_color}#$skill_value_p1##点。\n\n#{important_1}#提示：该效果不能与拥有该技能的其它玩家叠加##",

        -- MG Handling
        ["menu_scavenger_sc"] = "控枪达人",
        ["menu_scavenger_desc_sc"] = "掌握: #{risk}#$basic##\n冲锋枪和轻重机枪的腰射精准度提高#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n冲锋枪和轻重机枪的腰射精准度额外提高#{skill_color}#$skill_value_p1##。\n\n冲锋枪和轻重机枪的换弹速度提高#{skill_color}#$skill_value_p2##。",

        -- MG Specialist
        ["menu_sharpshooter_sc"] = "机枪专家",
        ["menu_sharpshooter_desc_sc"] = "掌握: #{risk}#$basic##\n机枪移动时的精准度惩罚减少#{skill_color}#$skill_value_b1##。\n\n移动精准度惩罚也受稳定度影响。\n\n专精: #{risk}#$pro##\n机枪射速增加#{skill_color}#$skill_value_p1##。\n\n机枪连续开火时，每第#{skill_color}#$skill_value_p2##发子弹不消耗弹药。",

        -- Shock and Awe
        ["menu_spotter_teamwork_beta_sc"] = "来势汹汹",
        ["menu_spotter_teamwork_beta_desc_sc"] = "掌握: #{risk}#$basic##\n机枪弹容量增加#{skill_color}#$skill_value_b1##。\n\n#{risk}#提示：不适用于会自动恢复弹药的机枪。##\n\n专精: #{risk}#$pro##\n机枪弹容量额外增加#{skill_color}#$skill_value_p1##。",

        -- Heavy Impact
        ["menu_speedy_reload_sc"] = "沉重打击",
        ["menu_speedy_reload_desc_sc"] = "掌握: #{risk}#$basic##\n机枪有#{skill_color}#$skill_value_b1##的概率使敌人失衡，架起脚架时提高至#{skill_color}#$skill_value_b2##。\n\n#{risk}#提示：队长、熊、狙击手和盾兵免疫此失衡效果。##\n\n专精: #{risk}#$pro##\n机枪可以在奔跑时腰射，且移除冲刺转开火的延迟。\n\n#{item_stage_2}#可在恢复MOD的武器设置中选择保留奔跑动画。##\n\n蹲伏时受到的伤害减少#{skill_color}#$skill_value_p1##，架起脚架时提高至#{skill_color}#$skill_value_p2##。",

        -- Body Expertise
        ["menu_body_expertise_beta_sc"] = "血花四溅",
        ["menu_body_expertise_beta_desc_sc"] = "掌握: #{risk}#$basic##\n冲锋枪和轻重机枪可以#{skill_color}#穿透护甲##造成#{skill_color}#$skill_value_b2##的伤害。\n\n其余所有不能穿甲的武器都能#{skill_color}#穿透护甲##造成#{skill_color}#$skill_value_b1##的伤害。\n\n对于本身可以穿甲的武器，其穿透护甲造成的伤害百分比增加#{skill_color}#$skill_value_b1##，最多增加至#{skill_color}#100%##。\n\n专精: #{risk}#$pro##\n使用#{skill_color}#连发射击##的冲锋枪和轻重机枪在连续射击时，每击杀一名敌人就增加这些武器#{skill_color}#$skill_value_p2##的伤害，最多增加#{skill_color}#$skill_value_p3##，每#{skill_color}#$skill_value_p1##秒衰减一层。\n\n#{risk}#主副武器各自独立计算增益。##",
        -- 全头hud
        ["hud_buff_body_expertise_primary_weapon"] = "Pri",
        ["hud_buff_body_expertise_secondary_weapon"] = "Sec",
        -- }
        -- }

        --[[   ENFORCER   ]] --
        -- {
        --[[   SHOTGUNNER SUBTREE   ]] --
        -- {

        -- Underdog--
        ["menu_underdog_beta_sc"] = "落水狗",
        ["menu_underdog_beta_desc_sc"] = "掌握: #{risk}#$basic##\n当#{skill_color}#18##米内有至少#{risk}#3##名敌人瞄准你时，伤害增加#{skill_color}#$skill_value_b1##；范围内瞄准你的敌人少于3名后，效果仍持续#{skill_color}#$skill_value_b2##秒。\n\n霰弹枪和火焰喷射器对熊的装甲、泰坦盾兵和冬队的盾牌等物体造成的伤害增加#{skill_color}#$skill_value_b3##，不适用于爆炸伤害。\n\n专精: #{risk}#$pro##\n伤害加成生效时，受到的伤害减少#{skill_color}#$skill_value_p1##。\n\n霰弹枪和火焰喷射器对物体造成的伤害额外增加#{skill_color}#$skill_value_p3##。",

        -- Shotgun CQB  
        ["menu_shotgun_cqb_beta_sc"] = "巷斗战术",
        ["menu_shotgun_cqb_beta_desc_sc"] = "掌握: #{risk}#$basic##\n霰弹枪和火焰喷射器的开镜速度和冲刺转开火速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n霰弹枪和火焰喷射器的换弹速度加快#{skill_color}#$skill_value_p1##。",
        ["menu_shotgun_cqb_per_pellet_desc_sc"] = "掌握: #{risk}#$basic##\n霰弹枪和火焰喷射器的开镜速度和冲刺转开火速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n霰弹枪和火焰喷射器的换弹速度加快#{skill_color}#$skill_value_p1##。",--\n\n能射出多发弹丸的霰弹枪每颗弹丸都可以穿透#{skill_color}#1##名敌人。",

        -- Shotgun Impact
        ["menu_shotgun_impact_beta_sc"] = "强力冲击",
        ["menu_shotgun_impact_beta_desc_sc"] = "掌握: #{risk}#$basic##\n霰弹枪和火焰喷射器的稳定性增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n霰弹枪每发多射出#{skill_color}#$skill_value_p1##颗弹丸。\n\n#{important_1}#提示：该效果不适用于霰弹枪的独头弹和高爆弹##",
        ["menu_shotgun_impact_per_pellet_desc_sc"] = "掌握: #{risk}#$basic##\n霰弹枪和火焰喷射器的稳定性增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n霰弹枪的最小伤害增加#{skill_color}#$skill_value_p1##。\n\n#{important_1}#提示：该效果不适用于霰弹枪的独头弹和高爆弹##",

        -- Pigeon Shooting  
        ["menu_far_away_beta_sc"] = "飞靶射手",
        ["menu_far_away_beta_desc_sc"] = "掌握: #{risk}#$basic##\n霰弹枪和火焰喷射器开镜瞄准时，精准度和射程增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n发射多颗弹丸的霰弹枪，每颗弹丸均可穿透#{skill_color}#1##名敌人，并可穿透护甲造成#{skill_color}#$skill_value_p1##的伤害。\n\n此效果与武器已有的穿甲伤害叠加，最高#{skill_color}#100%##。",

        -- Gung Ho
        ["menu_close_by_beta_sc"] = "激情四\"射\"",
        ["menu_close_by_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你可以在冲刺时使用霰弹枪或火焰喷射器腰射，且不会有冲刺转开火时的硬直。\n\n专精: #{risk}#$pro##\n霰弹枪和火焰喷射器腰射时的射速提高#{skill_color}#$skill_value_p1##。",

        -- Overkill
        ["menu_overkill_sc"] = "疯狂杀戮",
        ["menu_overkill_desc_sc"] = "掌握: #{risk}#$basic##\n使用霰弹枪、火焰喷射器或OVE9000电锯的直接伤害，在衰减开始前击杀敌人，或在任意距离完成爆头击杀，使这些武器的最大伤害增加#{skill_color}#$skill_value_b1##，持续#{skill_color}#$skill_value_b2##秒。\n\n#{risk}#提示：爆炸和持续伤害无法触发此效果，也不享受加成。##\n\n专精: #{risk}#$pro##\n伤害加成适用于所有武器，持续时间改为#{skill_color}#$skill_value_p1##秒。\n\n#{risk}#提示：发射器不享受伤害加成。##\n\n霰弹枪、火焰喷射器和OVE9000电锯的拔出与收起速度加快#{skill_color}#$skill_value_p2##。",

        -- }

        --[[   ARMORER SUBTREE   ]] --
        -- {

        -- Stun Resistance--
        ["menu_oppressor_beta_sc"] = "不可撼动",
        ["menu_oppressor_beta_desc_sc"] = "掌握: #{risk}#$basic##\n每点护甲值使敌人对你的击退距离减少#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n闪光弹的致盲时间，以及敌人震撼弹的眩晕时间和冲击效果减少#{skill_color}#$skill_value_p1##。",

        -- Die Hard
        ["menu_show_of_force_sc"] = "不死小强",
        ["menu_show_of_force_desc_sc"] = "掌握: #{risk}#$basic##\n你受到对#{skill_color}#血量##的伤害减少#{skill_color}#$skill_value_b1##。\n\n对血量的减伤会在其他减伤计算完后再进行计算，你最多能有#{skill_color}#$deflection##的血量减伤分数。\n\n专精: #{risk}#$pro##\n你受到对#{skill_color}#血量##的伤害额外减少#{skill_color}#$skill_value_p1##。",

        -- Transporter
        ["menu_pack_mule_beta_sc"] = "运输者",
        ["menu_transporter_beta_desc_sc"] = "掌握: #{risk}#$basic##\n每#{skill_color}#10##点护甲值，使战利品袋的移速惩罚减少#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n每#{skill_color}#10##点护甲值，使背包超重时的耐力消耗惩罚减少#{skill_color}#$skill_value_p1##。\n\n最大背包载重增加#{skill_color}#$skill_value_p2##。\n\n#{risk}#提示：基础载重为30，背包造成的移速惩罚仍然存在。##",

        -- More Blood to Bleed--
        ["menu_iron_man_beta_sc"] = "血流成河",
        ["menu_iron_man_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的血量上限提高#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你的血量上限额外提高#{skill_color}#$skill_value_p1##。",

        -- Bullseye--
        ["menu_prison_wife_beta_sc"] = "正中靶心",
        ["menu_prison_wife_beta_desc_sc"] = "掌握: #{risk}#$basic##\n爆头回复#{skill_color}#$skill_value_b1##点护甲，冷却时间为#{important_1}#$skill_value_b2##秒。\n\n爆头击杀减少#{skill_color}#$skill_value_b3##秒冷却。\n\n若爆头击杀使冷却归零，会立即再次触发此技能并重新开始冷却。\n\n专精: #{risk}#$pro##\n爆头额外回复#{skill_color}#$skill_value_p1##点护甲。\n\n每次减少的冷却时间额外增加#{skill_color}#$skill_value_p2##秒。$anarc_disable",

        -- Iron Man
        ["menu_juggernaut_beta_sc"] = "钢铁之躯",
        ["menu_juggernaut_beta_desc_sc"] = "掌握: #{risk}#$basic##\n解锁#{skill_color}#改良型联合战术背心##。\n\n其它护甲的恢复速度加快#{skill_color}#$skill_value_b1##。\n\n近战攻击盾兵的盾牌可以使其失衡。\n\n#{risk}#提示：泰坦盾和冬队盾无法被此效果击退。##\n\n专精: #{risk}#$pro##\n改良型联合战术背心获得#{skill_color}#$skill_value_p3##血量减伤分数、#{skill_color}#$skill_value_p4##移速，恢复速度加快#{skill_color}#$skill_value_p2##。\n\n其它护甲的恢复速度额外加快#{skill_color}#$skill_value_p1##。\n\n远程武器也能使盾兵失衡，武器总伤害越高，概率越大。$anarc_disable",

        -- }

        --[[   AMMO SPECIALIST SUBTREE   ]] --
        -- {

        -- Scavenger    --到这
        ["menu_scavenging_sc"] = "拾荒者",
        ["menu_scavenging_desc_sc"] = "掌握: #{risk}#$basic##\n弹药盒拾取距离增加#{skill_color}#$skill_value_b1##；每#{skill_color}#$skill_value_b3##点基础护甲值，再增加#{skill_color}#$skill_value_b2##。\n\n专精: #{risk}#$pro##\n每击杀#{skill_color}#$skill_value_p1##名敌人，额外掉落一个弹药盒。",

        -- Bulletstorm--
        ["menu_ammo_reservoir_beta_sc"] = "子弹风暴",
        ["menu_ammo_reservoir_beta_desc_sc"] = "掌握: #{risk}#$basic##\n任何玩家使用你放置的弹药袋将获得#{skill_color}#无限弹药##的增益，持续时间取决于补充的弹药数量，最多持续#{skill_color}#5##秒。\n\n#{important_1}#提示：榴弹发射器、火箭筒、OVE9000电锯和任何其它使用爆炸类型弹药的武器都不受此技能的增益##\n\n专精: #{risk}#$pro##\n该技能的最长持续时间额外延长#{skill_color}#15##秒。",

        -- Specialist Equipment formally Rip and Tear
        ["menu_portable_saw_beta_sc"] = "专门训练",
        ["menu_portable_saw_beta_desc_sc"] = "掌握: #{risk}#$basic##\nOVE9000电锯的锯片损耗减少#{skill_color}#50%##。\n\n所有武器换弹速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n电锯、弓和发射器等特殊武器，换弹速度额外加快#{skill_color}#$skill_value_p1##。\n\n弹药盒的最低捡弹量增加#{skill_color}#$skill_value_p2##。",

        -- Extra Lead
        ["menu_ammo_2x_beta_sc"] = "储备充足",
        ["menu_ammo_2x_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你放置的弹药袋的弹药容量额外增加#{skill_color}#$skill_value_b1##\n\n专精: #{risk}#$pro##\n你现在可以放置#{skill_color}#$skill_value_p1##个弹药袋",

        -- Rip and Tear formally Carbon Blade
        ["menu_carbon_blade_beta_sc"] = "锯刃轰鸣",
        ["menu_carbon_blade_beta_desc_sc"] = "掌握: #{risk}#$basic##\nOVE9000电锯可以锯穿盾牌。\n\n武器可穿透护甲造成#{skill_color}#$skill_value_b1##的伤害，与已有穿甲能力叠加，最高为#{skill_color}#100%##。\n\n专精: #{risk}#$pro##\n电锯、弓和发射器等特殊武器击杀，有#{skill_color}#$skill_value_p1##的概率使你周围#{skill_color}#$skill_value_p2##米内的敌人恐慌，短暂失去行动能力。\n\n非特殊武器的弹容量增加#{skill_color}#$skill_value_p3##。\n\n#{risk}#提示：不适用于会自动恢复弹药的武器。##",

        -- Fully Loaded--
        ["menu_bandoliers_beta_sc"] = "全副武装",
        ["menu_bandoliers_desc_sc"] = "掌握: #{risk}#$basic##\n弹药盒捡弹量增加#{skill_color}#$skill_value_b1##。\n\n投掷物携带量增加#{skill_color}#$skill_value_b2##。\n\n#{risk}#提示：不适用于自动恢复或有冷却时间的投掷物。##\n\n专精: #{risk}#$pro##\n备弹量增加#{skill_color}#$skill_value_p1##。\n\n补充一枚投掷物所需的弹药盒数量减少#{skill_color}#$skill_value_p2##。\n\n#{risk}#提示：不适用于自动恢复或有冷却时间的投掷物。##",

        -- }
        -- }

        --[[   TECHNICIAN   ]] --
        -- {
        --[[   ENGINEER SUBTREE   ]] --
        -- {

        -- Logistician
        ["menu_defense_up_beta_sc"] = "后勤干员",
        ["menu_defense_up_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你放置和使用随身装备的速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你的放置和使用随身装备的速度都额外加快#{skill_color}#$skill_value_p1##，你队友则加快#{skill_color}#$skill_value_p2##。\n\n#{important_1}#提示：该效果不能与拥有该技能的其它玩家叠加##",

        -- Nerves of Steel--    
        ["menu_fast_fire_beta_sc"] = "钢铁意志",
        ["menu_fast_fire_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在可以#{skill_color}#在倒地时使用武器瞄准##。\n\n专精: #{risk}#$pro##\n你在互动时获得#{skill_color}#$skill_value_p1##的伤害减免。",

        -- Engineering
        ["menu_eco_sentry_beta_sc"] = "工程师",
        ["menu_eco_sentry_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的哨戒机枪血量上限增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你的哨戒机枪血量上限额外增加#{skill_color}#$skill_value_p1##。",

        -- Jack of all Trades
        ["menu_jack_of_all_trades_beta_sc"] = "万事通",
        ["menu_jack_of_all_trades_beta_desc_sc"] = "掌握: #{risk}#$basic##\n军需包每次使用额外补充#{skill_color}#$skill_value_b1##弹药。\n\n专精: #{risk}#$pro##\n军需包携带量从1个增加至#{skill_color}#$skill_value_p1##个。\n\n可以携带第二种随身装备，按#{skill_color}#$BTN_CHANGE_EQ##切换。\n\n第二种随身装备的携带量为通常的#{important_1}#50%##，至少为#{skill_color}#1##个。",

        -- Sentry Tower Defense--
        ["menu_tower_defense_beta_sc"] = "塔防机枪",
        ["menu_tower_defense_beta_desc_sc"] = "掌握: #{risk}#$basic##\n哨戒机枪可切换穿甲弹，伤害提高至正常的#{skill_color}#300%##，并能穿透敌人、护甲和盾牌；代价是射速降低#{important_1}#75%##，弹药消耗增加至正常的#{important_1}#300%##。\n\n部署哨戒机枪消耗备弹上限的#{skill_color}#25%##。\n\n专精: #{risk}#$pro##\n最多携带#{skill_color}#$skill_value_p1##台哨戒机枪。\n\n哨戒机枪获得正面的#{skill_color}#防弹盾##。",

        -- Bulletproof--
        ["menu_iron_man_sc"] = "刀枪不入",
        ["menu_iron_man_desc_sc"] = "掌握: #{risk}#$basic##\n阻止狙击手、泰坦熊、火焰和爆炸击破护甲后的溢出伤害继续伤及血量。\n\n#{risk}#提示：不保护自伤，也不保护幻影特工踢击和电击兵电击造成的直接血量伤害。##\n\n专精: #{risk}#$pro##\n护甲为满时，获得相当于护甲上限#{skill_color}#$skill_value_p1##的伤害吸收。\n\n护甲破坏后，每#{skill_color}#$skill_value_p4##点基础护甲值提供#{skill_color}#$skill_value_p3##秒受击无敌时间。",

        -- }

        --[[   BREACHER SUBTREE   ]] --
        -- {

        -- Hardware Expert-- 硬件专家  Silent Drilling
        ["menu_hardware_expert_beta_sc"] = "静音钻机",
        ["menu_hardware_expert_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的钻机和电锯现在#{skill_color}#完全静音##，平民和保安必须看到它们才会警觉。\n\n你修理钻机和电锯的速度加快#{skill_color}#$skill_value_p1##。\n\n专精: #{risk}#$pro##\n你修理钻机和电锯的速度额外加快#{skill_color}#$skill_value_p2##。",

        -- Danger Close 危险勿近  Demoman
        ["menu_trip_mine_expert_beta_sc"] = "恐怖分子",
        ["menu_combat_engineering_desc_sc"] = "掌握: #{risk}#$basic##\n你现在可以携带#{skill_color}#6##个聚能炸药。\n\n你放置聚能炸药和诡雷的速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你现在可以携带#{skill_color}#8##个聚能炸药。\n\n诡雷的爆炸半径增加#{skill_color}#$skill_value_p1##。",

        -- Drill Sawgeant 钻锯技工
        ["menu_drill_expert_beta_sc"] = "钻锯技工",
        ["menu_drill_expert_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的电锯和钻机工作所需时间减少#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你的电锯和钻机工作所需时间额外减少#{skill_color}#$skill_value_p1##。",

        -- Demoman-- 恐怖分子  Fire Trap
        ["menu_more_fire_power_sc"] = "火焰陷阱",
        ["menu_more_fire_power_desc_sc"] = "掌握: #{risk}#$basic##\n你现在可以携带并放置#{skill_color}#$skill_value_p1##个诡雷。\n\n诡雷爆炸后释放持续#{skill_color}#10##秒、半径#{skill_color}#7.5##米的火焰，不会伤害你和队友。\n\n专精: #{risk}#$pro##\n你现在可以携带并放置#{skill_color}#$skill_value_p2##个诡雷。\n\n诡雷伤害增加#{skill_color}#50%##。",

        -- Kickstarter 物理修复  Expert Hardware
        ["menu_kick_starter_beta_sc"] = "硬件专家",
        ["menu_kick_starter_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的电锯和钻机在组装完毕时有#{skill_color}#$skill_value_b1##的概率变成自动修复的电锯或钻机。\n\n专精: #{risk}#$pro##\n你的电锯和钻机变成自动修复版的概率提高#{skill_color}#$skill_value_p1##。\n\n试图破坏你钻机的敌人有#{skill_color}#$skill_value_p2##的概率被电击，以阻止他们的破坏行为。",

        -- Fire Trap 火焰陷阱  Kickstarter
        ["menu_fire_trap_beta_sc"] = "物理修复",
        ["menu_fire_trap_beta_desc_sc"] = "掌握: #{risk}#$basic##\n钻机或电锯损坏后，近战武器有#{skill_color}#75%##的概率在攻击钻机或电锯后将其修复。\n\n#{important_1}#提示：每次损坏只有一次机会，若修复失败则本次无法再使用近战武器修复##\n\n专精: #{risk}#$pro##\n你#{skill_color}#互动时不再收起武器##。\n\n你可以在互动时自由地转向、瞄准和开火。",

        -- }

        --[[  BATTLE SAPPER  SUBTREE   ]] --
        -- {

        -- }
        -- }

        --[[   GHOST   ]] --
        -- {
        --[[   COVERT OPS SUBTREE   ]] --
        -- {

        -- Alert--
        ["menu_jail_workout_sc"] = "警戒",
        ["menu_jail_workout_desc_sc"] = "掌握: #{risk}#$basic##\n敌人被你标记的时间延长#{skill_color}#100%##。\n\n专精: #{risk}#$pro##\n你现在可以#{skill_color}#通过开镜瞄准来标记特殊敌人和你潜入时看见的保安##。",

        -- Sixth Sense--
        ["menu_chameleon_beta_sc"] = "第六感",
        ["menu_chameleon_beta_desc_sc"] = "掌握: #{risk}#$basic##\n原地不动#{skill_color}#3.5##秒后，你会#{skill_color}#自动标记##半径#{skill_color}#10##米内的所有单位。\n\n专精: #{risk}#$pro##\n你现在可以#{skill_color}#解锁所有的内应有利条件##了。",

        -- ECM Overdrive--
        ["menu_cleaner_beta_sc"] = "ECM过载",
        ["menu_cleaner_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的ECM干扰器现在能用于#{skill_color}#打开部分电子门##。\n\n专精: #{risk}#$pro##\nECM干扰器的干扰与反馈的在你未被拘留时的持续时间提高#{skill_color}#25%##。\n\n你放置的ECM干扰器可以#{skill_color}#推迟对讲机应答##。",

        -- Nimble--
        ["menu_second_chances_beta_sc"] = "心灵手巧",
        ["menu_second_chances_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在可以无声地#{skill_color}#徒手打开部分保险箱##。\n\n你与电脑、摄像头、ECM干扰器等电子设备的互动速度加快#{skill_color}#30%##。\n\n专精: #{risk}#$pro##\n你的撬锁速度加快#{skill_color}#50%##。\n\n你与电脑、摄像头、ECM干扰器等电子设备的互动速度额外加快#{skill_color}#50%##。",

        -- ECM Specialist--
        ["menu_ecm_booster_beta_sc"] = "ECM专精",
        ["menu_ecm_booster_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在可以携带#{skill_color}#3##个ECM干扰器。\n\n专精: #{risk}#$pro##\n你现在可以携带#{skill_color}#4##个ECM干扰器。",

        -- Spotter--
        ["menu_ecm_2x_beta_sc"] = "侦察先锋",
        ["menu_ecm_2x_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你标记的敌人在#{skill_color}#$skill_value_b2##米外受到的伤害增加#{skill_color}#$skill_value_b1##，随着距离增加，伤害加成逐渐提高，在#{skill_color}#$skill_value_zh_b2##米的距离下达到最大值#{skill_color}#$skill_value_zh_b1##。\n\n专精: #{risk}#$pro##\n现在你标记的敌人在#{skill_color}#任何距离##下受到的伤害都额外增加#{skill_color}#$skill_value_p1##。",

        -- }

        --[[   COMMANDO SUBTREE   ]] --
        -- {

        -- Duck and Cover--
        ["menu_sprinter_beta_sc"] = "蹲防战术",
        ["menu_sprinter_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的耐力将提前#{skill_color}#25%##的时间进行恢复且恢复速度加快#{skill_color}#25%##。\n\n专精: #{risk}#$pro##\n蹲伏时，你的闪避条每秒增加你闪避点数的#{skill_color}#$skill_value_p1##。\n\n你的蹲伏移动速度加快#{skill_color}#$skill_value_p2##。",

        -- Deep Pockets--
        ["menu_thick_skin_beta_sc"] = "深层口袋",
        ["menu_thick_skin_beta_desc_sc"] = "掌握: #{risk}#$basic##\n近战武器的灵活性增加#{skill_color}#2##。\n\n专精: #{risk}#$pro##\n所有防弹背心的灵活性增加#{skill_color}#4##，其它护甲和西装则增加#{skill_color}#2##。",

        -- Moving Target--
        ["menu_dire_need_beta_sc"] = "移动目标",
        ["menu_dire_need_beta_desc_sc"] = "掌握: #{risk}#$basic##\n当你的敏蔽负荷低于#{skill_color}#$skill_value_b3##时，每降低#{skill_color}#$skill_value_b2##点敏蔽负荷都将获得#{skill_color}#$skill_value_b1##的移动速度加成，最多加快#{skill_color}#$skill_value_b4##。\n\n你瞄准时受到的移速惩罚降低#{skill_color}#$skill_value_b5##。\n#{important_1}#提示：瞄准时的移速会被限制在你的正常状态最大移速以内##\n\n专精: #{risk}#$pro##\n当你的敏蔽负荷低于#{skill_color}#$skill_value_p3##时，每降低#{skill_color}#$skill_value_p2##点敏蔽负荷都将获得#{skill_color}#$skill_value_p1##的移动速度加成，最多加快#{skill_color}#$skill_value_p4##。\n\n冲刺时，你的闪避条每秒增加你闪避点数的#{skill_color}#$skill_value_p5##（疲劳状态下减半）；\n滑索上，你的闪避条每秒增加你闪避点数的#{skill_color}#$skill_value_p6##。\n\n疲劳状态指体力用光时仍保持奔跑的状态。\n\n你现在可以在冲刺时使用武器腰射。\n#{item_stage_2}#保留冲刺动画的选项位于恢复MOD的武器设置菜单。##",

        -- Shockproof
        ["menu_insulation_beta_sc"] = "绝缘装甲",
        ["menu_insulation_beta_desc_sc"] = "掌握: #{risk}#$basic##\n被泰瑟警察电击时，你#{skill_color}#不会被强制开枪##且有#{skill_color}#$skill_value_b2##的几率反火并击晕电击你的泰瑟警察。\n\n提示：被电击时产生的精准和稳定惩罚及抖动幅度不变。\n\n敌人枪击造成的抖动降低#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n被泰瑟警察电击后的#{skill_color}#$skill_value_p1##秒内对它按[互动键]可以立即对电击你的泰瑟警察造成一次反火，并对其造成其最大血量#{skill_color}#$skill_value_p2##的伤害。\n\n泰坦泰瑟射击你造成的减速效果和时间减少#{skill_color}#50%##。",

        -- }

        --[[   CONTRACT KILLER SUBTREE   ]] --
        --FORMERLY "SILENT KILLER"
        -- {

        -- Second Wind
        ["menu_scavenger_beta_sc"] = "卷土重来",
        ["menu_scavenger_beta_desc_sc"] = "掌握: #{risk}#$basic##\n护甲被破坏后你将在#{skill_color}#$skill_value_b2##秒内获得#{skill_color}#$skill_value_b1##的移动速度加成\n\n专精: #{risk}#$pro##\n护甲被破坏后，你射出的第一发子弹将必定击倒敌人\n\n该效果在你护甲恢复后#{skill_color}#$skill_value_p1##秒内仍然有效",

        -- Optical Illusions--
        ["menu_optic_illusions_sc"] = "光学幻象",
        ["menu_optic_illusions_desc_sc"] = "掌握: #{risk}#$basic##\n你的切枪速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n所有武器的灵活性增加#{skill_color}#$skill_value_p1##。",

        -- The Professional--
        ["menu_silence_expert_beta_sc"] = "职业杀手",
        ["menu_silence_expert_beta_desc_sc"] = "掌握: #{risk}#$basic##\n开镜和冲刺转开火速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n远程武器爆头击杀特殊和精英敌人，使其#{skill_color}#额外掉落一个弹药盒##。",

        -- Unseen Strike, formally Dire Need--
        ["menu_backstab_beta_sc"] = "掩其无备",
        ["menu_backstab_beta_desc_sc"] = "掌握: #{risk}#$basic##\n如果你在#{skill_color}#$skill_value_b1##秒内没有受到任何伤害，你将获得#{skill_color}#$skill_value_b2##的暴击率加成，受到伤害后仍将持续#{skill_color}#$skill_value_b3##秒，随后失效，需要重新触发。\n\n成功暴击将使你造成的伤害提升#{skill_color}#50%##。\n\n#{important_1}#提示：\"杀手\"天赋的临时虚血自动衰减不算受到伤害，而临时虚血因非衰减因素降低都算受到伤害；爆炸伤害和持续伤害不受暴击影响##\n\n专精: #{risk}#$pro##\n现在在受到伤害后，暴击率加成仍将持续#{skill_color}#$skill_value_p1##秒。",

        -- Cleaner--
        ["menu_hitman_beta_sc"] = "清道夫",
        ["menu_hitman_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你对特殊敌人造成的伤害增加#{skill_color}#$skill_value_b1##。\n\n#{important_1}#提示：该效果不适用于榴弹发射器和火箭筒##\n\n专精: #{risk}#$pro##\n你对特殊敌人造成的伤害额外增加#{skill_color}#$skill_value_p1##。\n\n爆头击杀敌人将使你的闪避条增加闪避点数的#{skill_color}#$skill_value_p2##，击杀一名背对你的敌人将使你的闪避条增加闪避点数的#{skill_color}#$skill_value_p3##，两者可以叠加。\n\n#{important_1}#提示：使用爆炸物或火焰这样的持续伤害击杀敌人无法获得闪避条的增加##\n",

        -- Low Blow--
        ["menu_unseen_strike_beta_sc"] = "下作手段",
        ["menu_unseen_strike_beta_desc_sc"] = "掌握: #{risk}#$basic##\n当你的敏蔽负荷低于#{skill_color}#$skill_value_b3##时，每降低#{skill_color}#$skill_value_b2##点敏蔽负荷都将获得#{skill_color}#$skill_value_b1##的暴击率，最多增加#{skill_color}#$skill_value_b4##。\n\n成功暴击将使你造成的伤害提升#{skill_color}#50%##。\n\n#{important_1}#提示：爆炸伤害和持续伤害不受暴击影响##\n\n专精: #{risk}#$pro##\n当你的敏蔽负荷低于#{skill_color}#$skill_value_p3##时，每降低#{skill_color}#1##点敏蔽负荷都将获得#{skill_color}#$skill_value_p1##的暴击率，最多增加#{skill_color}#$skill_value_p4##。\n\n使用枪械或近战武器从背后攻击一名敌人的暴击几率额外增加#{skill_color}#$skill_value_p5##。",

        -- }
        -- }

        --[[   FUGITIVE   ]] --
        -- {
        --[[   GUNSLINGER SUBTREE   ]] --
        -- {

        -- }

        --[[   RELENTLESS SUBTREE   ]] --
        -- {

        -- Swan Song
        ["menu_perseverance_desc_sc"] = "掌握: #{risk}#$basic##\n血量归#{skill_color}#0##时，进入天鹅绝唱状态，仍可战斗#{skill_color}#$skill_value_b1##秒，但移动速度降低#{skill_color}#60%##。\n\n#{risk}#提示：效果结束后必定倒地；摔落和自伤不会触发天鹅绝唱。##\n\n专精: #{risk}#$pro##\n持续战斗时间增加至#{skill_color}#$skill_value_p1##秒。",

        -- }

        --[[   BRAWLER SUBTREE   ]] --
        -- {

        -- Counter-Strike--
        ["menu_drop_soap_beta_sc"] = "反\"控\"精英",
        ["menu_drop_soap_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在能通过按住#{skill_color}#[近战键]##在近战武器蓄力时反击幻影特工的飞踢并将其击倒。\n\n幻影特工的飞踢和泰瑟警察的电击使你倒地造成的伤害减少#{skill_color}#20%##。\n\n专精: #{risk}#$pro##\n你现在可以#{skill_color}#反击幻影特工的冲刺踢和盾兵的盾击##了。\n\n#{important_1}#提示：泰坦盾和冬队盾的盾击无法被反击##\n\n你手持近战武器时受到来自远程武器的伤害减少#{skill_color}#10%##。\n\n幻影特工的飞踢和泰瑟警察的电击使你倒地造成的伤害额外减少#{skill_color}#30%##。",

        -- Bloodthirst--
        ["menu_bloodthirst_sc"] = "血之渴望",
        ["menu_bloodthirst_desc_sc"] = "掌握: #{risk}#$basic##\n近战击杀使移动和换弹速度增加#{skill_color}#$skill_value_b1##，持续#{skill_color}#$skill_value_b2##秒。\n\n专精: #{risk}#$pro##\n每次非近战击杀使下一次近战攻击伤害增加#{skill_color}#25%##，最多增加#{skill_color}#100%##。\n\n近战命中敌人后重置此效果。",

        -- }
        -- }
        -- }

        -- Sneaky Bastard--
        ["menu_jail_diet_beta_desc_sc"] = "掌握: #{risk}#$basic##\n敏蔽负荷低于#{risk}#$skill_value_b3##时，每降低#{risk}#$skill_value_b2##点，获得#{skill_color}#$skill_value_b1##点闪避，最多增加#{skill_color}#$skill_value_b4##点。\n\n专精: #{risk}#$pro##\n同一负荷阈值下，改为每降低#{risk}#$skill_value_p1##点获得上述闪避。\n\n护甲破坏时，成功闪避可#{skill_color}#回复相当于闪避点数的护甲值##，并回复血量上限的#{skill_color}#$skill_value_p2##；冷却为#{important_1}#$skill_value_p3##秒。\n\n护甲破坏期间每次闪避减少#{skill_color}#$skill_value_p4##秒冷却。",

        -- Sharpshooter--
        ["menu_discipline_sc"] = "神枪手",
        ["menu_discipline_desc_sc"] = "掌握: #{risk}#$basic##\n步枪稳定度增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n步枪爆头击杀后，半自动或连发模式的射速增加#{skill_color}#$skill_value_p1##，持续#{skill_color}#$skill_value_p2##秒；全自动模式只增加#{skill_color}#$skill_value_p3##射速。",

        -- Kilmer-- 
        ["menu_heavy_impact_beta_sc"] = "基尔默",
        ["menu_heavy_impact_beta_desc_sc"] = "掌握: #{risk}#$basic##\n步枪换弹速度加快#{skill_color}#$skill_value_b2##，移动精准度惩罚减少#{skill_color}#$skill_value_b1##。\n\n移动精准度惩罚也受稳定度影响。\n\n专精: #{risk}#$pro##\n步枪换弹速度额外加快#{skill_color}#$skill_value_p1##，开镜与冲刺转开火速度加快#{skill_color}#$skill_value_p2##。",

        -- Mind Blown, formerly Explosive Headshot--
        ["menu_kilmer_sc"] = "脑\"洞\"大开",
        ["menu_kilmer_desc_sc"] = "掌握: #{risk}#$basic##\n步枪爆头可连锁擦伤目标周围#{skill_color}#$skill_value_b2##米内最近的敌人，造成原伤害的#{skill_color}#$skill_value_b1##，冷却为#{important_1}#$skill_value_b5##秒。\n\n半自动或连发模式下，目标每距你#{skill_color}#$skill_value_b3##米，额外连锁一名敌人，最多增加#{skill_color}#$skill_value_b4##次。\n\n专精: #{risk}#$pro##\n连锁半径增加#{skill_color}#$skill_value_p1##米。\n\n半自动或连发模式的爆头伤害#{skill_color}#无距离衰减##，目标每距你#{skill_color}#$skill_value_b3##米，连锁伤害额外增加#{skill_color}#$skill_value_p2##，最多增加#{skill_color}#$skill_value_p3##。",

        -- Ammo Efficiency--
        ["menu_single_shot_ammo_return_sc"] = "弹无虚发",
        ["menu_single_shot_ammo_return_desc_sc"] = "掌握: #{risk}#$basic##\n使用步枪在#{skill_color}#$skill_value_b2##秒内完成#{skill_color}#$skill_value_b1##次爆头击杀，将武器捡弹量的#{skill_color}#$skill_value_b4##补充进备弹。\n\n#{risk}#提示：补充量向上取整，至少获得###{skill_color}#1###{risk}#发子弹。##\n\n专精: #{risk}#$pro##\n触发所需的爆头击杀减少至#{skill_color}#$skill_value_p1##次，弹药会优先#{skill_color}#直接补进未满的弹匣##。",  -- 弹药漏斗这块的

        -- Rifleman
        ["menu_rifleman_sc"] = "步枪精通",
        ["menu_rifleman_desc_sc"] = "掌握: #{risk}#$basic##\n静止瞄准时，步枪精准度增加#{skill_color}#$skill_value_b1##。\n\n步枪稳定度额外增加#{skill_color}#$skill_value_b2##。\n\n专精: #{risk}#$pro##\n瞄准时步枪射程增加#{skill_color}#$skill_value_p1##，精准度加成在移动时也生效。\n\n步枪至少可穿透护甲造成#{skill_color}#$skill_value_p2##的伤害。\n\n#{risk}#提示：不与步枪已有的穿甲能力叠加。##",

        -- Aggressive Reload
        ["menu_engineering_beta_sc"] = "迅猛装填",
        ["menu_engineering_beta_desc_sc"] = "掌握: #{risk}#$basic##\n步枪爆头击杀使换弹与开镜速度加快#{skill_color}#$skill_value_b1##，持续#{skill_color}#$skill_value_b2##秒。\n\n专精: #{risk}#$pro##\n非爆头击杀也可以触发，换弹速度加成提高至#{skill_color}#$skill_value_p1##。",

        -- Evasion--
        ["menu_awareness_beta_sc"] = "紧急回避",
        ["menu_awareness_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你的移动速度加快#{skill_color}#$skill_value_b1##。\n\n你受到的摔落伤害减少#{skill_color}#$skill_value_b2##。\n\n专精: #{risk}#$pro##\n#{skill_color}#跑步换弹##——你现在可以在冲刺时换弹。\n\n你可以在模组设置中选择是否依然在起跑时打断换弹",

        -- Equilibrium--
        ["menu_equilibrium_beta_sc"] = "沉着冷静",
        ["menu_equilibrium_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你与你队友的手枪稳定性增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n手枪的切枪速度加快#{skill_color}#$skill_value_p1##，双持武器的切枪速度加快#{skill_color}#$skill_value_p2##。",

        -- Gun Nut--
        ["menu_dance_instructor_sc"] = "手枪狂徒",
        ["menu_dance_instructor_desc_sc"] = "掌握: #{risk}#$basic##\n腰射时，手枪的精准度增加#{skill_color}#$skill_value_b1##，双持武器的精准度也增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n手枪的射速增加#{skill_color}#$skill_value_p1##。\n\n你的手枪现在可以#{skill_color}#穿透护甲##造成#{skill_color}#$skill_value_p2##的伤害。\n\n你的双持武器现在也可以#{skill_color}#穿透护甲##造成#{skill_color}#$skill_value_p3##的伤害，对于本身可以穿甲的，其穿透护甲造成的伤害百分比增加#{skill_color}#$skill_value_p3##，最多增加至#{skill_color}#100%##。",

        -- Over Pressurized/Gunfighter--
        ["menu_gun_fighter_sc"] = "手枪斗士",
        ["menu_gun_fighter_desc_sc"] = "掌握: #{risk}#$basic##\n手枪换弹速度加快#{skill_color}#$skill_value_b1##，移动精准度惩罚减少#{skill_color}#$skill_value_b2##。\n\n移动精准度惩罚也受稳定度影响。\n\n专精: #{risk}#$pro##\n手枪换弹速度额外加快#{skill_color}#$skill_value_p1##，移动精准度惩罚额外减少#{skill_color}#$skill_value_p2##。",

        -- Akimbo--
        ["menu_akimbo_skill_sc"] = "孤岛飞鹰",
        ["menu_akimbo_skill_desc_sc"] = "掌握: #{risk}#$basic##\n手枪（包括双持手枪）可以在奔跑时腰射，且移除冲刺转开火的延迟。\n\n#{item_stage_2}#可在恢复MOD的武器设置中选择保留奔跑动画。##\n\n双持武器稳定度增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n所有双持武器都可在奔跑时腰射，且移除冲刺转开火的延迟。\n\n双持武器精准度增加#{skill_color}#$skill_value_p1##。",

        -- Desperado--
        ["menu_expert_handling_sc"] = "亡命之徒",
        ["menu_expert_handling_desc_sc"] = "掌握: #{risk}#$basic##\n手枪爆头使所有武器精准度和射程增加#{skill_color}#$skill_value_b1##，持续#{skill_color}#$skill_value_b2##秒。\n\n最多叠加#{skill_color}#$skill_value_b3##层，每次爆头刷新各层持续时间。\n\n手枪瞄准时的精准度增加#{skill_color}#$skill_value_b4##。\n\n专精: #{risk}#$pro##\n加成持续时间额外增加#{skill_color}#$skill_value_p1##秒。\n\n手枪瞄准时的射程增加#{skill_color}#$skill_value_p2##。",

        -- Trigger Happy--
        ["menu_trigger_happy_beta_sc"] = "乱枪狂人",
        ["menu_trigger_happy_beta_desc_sc"] = "掌握: #{risk}#$basic##\n使用手枪完成爆头会在#{skill_color}#$skill_value_b2##秒内提高手枪#{skill_color}#$skill_value_b1##的伤害。\n该效果可叠加#{skill_color}#$skill_value_b3##次，每次使用手枪#{skill_color}#爆头##可以使效果持续时间刷新。\n\n专精: #{risk}#$pro##\n该效果的可叠加次数增加至#{skill_color}#$skill_value_zh_p1##次，持续时间延长至#{skill_color}#$skill_value_p1##秒，刷新后的持续时间也是如此。",

        -- Running From Death--
        ["menu_nine_lives_beta_sc"] = "死里逃生",
        ["menu_nine_lives_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你倒地起身后在#{skill_color}#$skill_value_b2##秒内移动速度加快#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你倒地起身后在#{skill_color}#$skill_value_p2##秒内受到的伤害减少#{skill_color}#$skill_value_p1##，且起身后你的#{skill_color}#武器会立即装填完毕##。",

        -- Undying--
        ["menu_running_from_death_beta_sc"] = "苟延残喘",
        ["menu_running_from_death_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你倒地时的血量增加#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n你倒地时的血量额外增加#{skill_color}#$skill_value_p1##。\n\n你现在可以#{skill_color}#在倒地时使用主武器##。",

        -- What Doesn't Kill You Only Makes You Stronger--
        ["menu_what_doesnt_kill_beta_sc"] = "越挫越勇",
        ["menu_what_doesnt_kill_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你获得#{skill_color}#X##点伤害吸收。\n#{skill_color}#X##=(#{skill_color}#初始倒地次数##-#{skill_color}#剩余倒地次数##)*#{skill_color}#$skill_value_b1##\n\n专精: #{risk}#$pro##\n该技能提供的伤害吸收效果变为原来的#{skill_color}#$skill_value_p1##倍。",

        -- Haunt--
        ["menu_haunt_sc"] = "恐惧弥漫",
        ["menu_haunt_desc_sc"] = "掌握: #{risk}#$basic##\n击杀一名在你半径#{skill_color}#18##米内的敌人有概率在附近#{skill_color}#12##米的敌人中#{skill_color}#散播恐慌##，初始概率为#{skill_color}#$skill_value_b1##，每次倒地会提升该效果触发概率的#{skill_color}#$skill_value_b1##，该效果会随着你倒地次数的恢复而减少。\n\n恐慌会使敌人短暂地失去行动能力\n\n专精: #{risk}#$pro##\n初始概率提高至#{skill_color}#$skill_value_p1##。",

        -- Messiah--
        ["menu_pistol_beta_messiah_sc"] = "弥赛亚",
        ["menu_pistol_beta_messiah_desc_sc"] = "掌握: #{risk}#$basic##\n倒地时，击杀一名敌人可以让你自起。\n\n你只有#{skill_color}#1##次机会，每次从监狱复活出来会让你恢复这次机会。\n\n在你第一次被逮捕之前，可倒地次数增加#{skill_color}#1##次。\n\n专精: #{risk}#$pro##\n你现在有#{skill_color}#无限##的自起次数，自起冷却时间为#{skill_color}#120##秒，倒地击杀敌人可以减少当前剩余冷却时间#{skill_color}#10##秒",

        -- Martial Arts--
        ["menu_martial_arts_beta_sc"] = "武术训练",
        ["menu_martial_arts_beta_desc_sc"] = "掌握: #{risk}#$basic##\n受到的近战伤害减少#{skill_color}#$skill_value_b1##。\n\n专精: #{risk}#$pro##\n近战武器的击倒指数增加#{skill_color}#$skill_value_p1##。\n\n击倒指数决定何时使敌人失衡、透过非泰坦盾牌造成的伤害，以及对熊护甲、泰坦盾和冬队盾的破坏伤害。",

        -- Pumping Iron--
        ["menu_steroids_beta_sc"] = "铁拳无敌",
        ["menu_steroids_beta_desc_sc"] = "掌握: #{risk}#$basic##\n近战攻击与蓄力速度加快#{skill_color}#$skill_value_b1##。\n\n#{item_stage_2}#可在恢复MOD的武器设置中启用完全蓄力提示。##\n\n专精: #{risk}#$pro##\n近战攻击与蓄力速度额外加快#{skill_color}#$skill_value_p1##。",

        -- Frenzy--
        ["menu_wolverine_beta_sc"] = "狂乱",
        ["menu_wolverine_beta_desc_sc"] = "掌握: #{risk}#$basic##\n越接近满血，治疗量减少越多，最多减少#{important_1}#$skill_value_b2##。\n\n越接近倒地，血量减伤分数越高，最多增加#{skill_color}#$skill_value_b1##。\n\n血量减伤分数在其它减伤之后结算，最高为#{skill_color}#$deflection##。\n\n专精: #{risk}#$pro##\n治疗量最多减少#{important_1}#$skill_value_p2##，血量减伤分数最多增加#{skill_color}#$skill_value_p1##。",

        -- Berserker--
        ["menu_frenzy_sc"] = "狂战士",
        ["menu_frenzy_desc_sc"] = "掌握: #{risk}#$basic##\n你的血量越少，伤害就越高。\n\n你的血量低于#{skill_color}#100%##时，你将会获得最高#{skill_color}#$skill_value_b1##的#{skill_color}#近战武器和电锯##伤害加成。\n\n专精: #{risk}#$pro##\n你的血量越少，伤害就越高。\n\n你的血量低于#{skill_color}#100%##时，你将获得最高#{skill_color}#$skill_value_p1##的#{skill_color}#远程武器##伤害加成。\n\n#{important_1}#提示：不适用于榴弹发射器和火箭筒##"

    
        ,
        -- V14: dev-64bit localization additions.
        ["intimidated_guard_checkin_active"] = "保安将在$CHECKIN_TIME秒后报到。（怀疑值增加$SUSP_INC）",
        ["intimidated_guard_checkin_inactive"] = "不影响保安报到。",
        ["loading_gameplay_res_29"] = "电击兵和榴弹兵的弱点位于身体右侧的装备包。虽然不易击中，摧毁这些装备包可以分别使警察触电或眩晕。",
        ["loading_stealth_res_22"] = "被威吓的保安会定期向接线员报到，使怀疑值逐渐增加。不过，报到本身永远不会触发警报。",
        ["loading_stealth_res_23"] = "将准星悬停在被威吓的保安身上，可以看到距离下次报到的时间，以及届时增加的怀疑值。",
        ["loading_equip_skills_res_39"] = "每次射击发射多颗弹丸的武器，例如不使用独头弹的霰弹枪，会在近距离击退多数敌人。",
        ["loading_equip_skills_res_40"] = "武器的精准度数值也会影响水平后坐力。",
        ["loading_equip_skills_res_41"] = "武器的稳定度数值也会影响腰射精准度。",
        ["loading_equip_skills_res_42"] = "在找旧版骑手天赋？它现在已经并入水蛭天赋了。",
        ["loading_equip_skills_res_43"] = "骑手天赋经过重做，鼓励队伍保持紧密。队员聚在一起越久，就越能享受到你在牌组中选择的加成。",
        ["loading_equip_skills_res_44"] = "骑手天赋只关心凝聚力的层数，不在乎其来源。两名骑手选择不同卡牌效果，可以为队伍提供大部分加成。",
        ["menu_mutator_captain_cooldown"] = "队长登场冷却（秒）",
        ["menu_mutator_no_outlines_deployables_toggle"] = "禁用部署装备的轮廓",
        ["menu_mutator_no_outlines_ammo_pickups_toggle"] = "禁用弹药盒和投掷物的轮廓",
        ["mutator_no_ammo_drops"] = "弹药匮乏",
        ["menu_mutator_ammo_drop_chance"] = "弹药掉落概率（%）",
        ["menu_mutator_ammo_drop_chance_ingame"] = "弹药掉落概率",
        ["menu_mutator_no_ammo_drops"] = "禁用弹药掉落",
        ["mutator_no_ammo_drops_desc"] = "调整弹药盒掉落概率，或完全禁用掉落。",
        ["mutator_no_ammo_drops_longdesc"] = "调整弹药盒掉落概率，或完全禁用掉落。",
        ["mutator_advancedtraining"] = "强化训练",
        ["mutator_advancedtraining_desc"] = "敌方单位采用死刑难度的血量和伤害。",
        ["mutator_advancedtraining_longdesc"] = "敌方单位经过强化训练，采用死刑难度的血量、伤害和能力。",
        ["menu_mutator_bravo_replacement_mode_13"] = "模式13",
        ["menu_mutator_bravo_replacement_increase_slider"] = "替换概率增量（%）",
        ["menu_mutator_bravo_replacement_max_slider"] = "替换概率上限（%）",
        ["menu_mutator_bravo_replacement_increase_min_assaults_slider"] = "开始增加概率的最低突击次数",
        ["menu_mutator_bravo_replacement_mode_13_slider"] = "模式13阈值（%）",
        ["mutator_faction_replace"] = "敌方阵营替换",
        ["mutator_faction_replace_desc"] = "替换劫案中的敌方阵营。",
        ["mutator_faction_replace_longdesc"] = "将敌方阵营替换为选择的阵营。",
        ["menu_mutator_faction_replace"] = "阵营",
        ["menu_mutator_faction_replace_america"] = "美国",
        ["menu_mutator_faction_replace_russia"] = "俄罗斯",
        ["menu_mutator_faction_replace_zombie"] = "丧尸",
        ["menu_mutator_faction_replace_murkywater"] = "浑水",
        ["menu_mutator_faction_replace_federales"] = "联邦警察",
        ["menu_mutator_faction_replace_nypd"] = "纽约警察",
        ["menu_mutator_faction_replace_lapd"] = "洛杉矶警察",
        ["menu_mutator_masterdodger"] = "闪避概率（%）",
        ["menu_mutator_goldfarbdozers_always_pairs_toggle"] = "始终成对出现",
        ["menu_mutator_goldfarbdozers_always_pairs"] = "始终",
        ["menu_mutator_goldfarbdozers_sometimes_pairs"] = "有时",
    })

    if not easterless then
        local butt = math.rand(1)
        local frame = 0.01
        if Month == "4" and Day == "1" then
            frame = 1
        end
        if butt <= frame then
            LocalizationManager:add_localized_strings({
                ["menu_drop_soap_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在能通过按住#{skill_color}#[近战键]##在近战武器蓄力时反击幻影特工的#{risk}#RIDER-KICK##并将其击倒。\n\n幻影特工的#{risk}#RIDER-KICK##和泰瑟警察的电击使你倒地造成的伤害减少#{skill_color}#20%##。\n\n专精: #{risk}#$pro##\n你现在可以#{skill_color}#反击幻影特工的冲刺踢和盾兵的肘击##了。\n\n#{important_1}#提示：对于泰坦盾和冬队盾，只有他们肘你的份儿##\n\n你手持近战武器时受到来自远程武器的伤害减少#{skill_color}#10%##。\n\n幻影特工的#{risk}#RIDER-KICK#和泰瑟警察的电击使你倒地造成的伤害额外减少#{skill_color}#30%##。",
                ["bm_wskn_famas_hypno"] = "巴适之鹰",
                ["menu_st_spec_23"] = "瑞典蠢驴",
                ["menu_st_spec_23_desc"] = "谁抄袭一堆MOD当DLC卖？谁的BUG的修了一个又一个，还是没修完？谁的游戏闪退成为日常？\n\n\n#{important_1}#只有我——Overkill。##\n\n\n",
                ["menu_difficulty_sm_wish"] = "钢铁之路",
                ["menu_risk_sm_wish"] = "钢铁之路，为那些掌控了秘密诀窍并寻求挑战的人而准备。"
            })
        end
    end

    if Daring_Target_Enable then
        LocalizationManager:add_localized_strings({
            ["bm_equipment_trip_mine_desc"] = "要使用诡雷，你需要按住#{skill_color}#$BTN_USE_ITEM##将其部署下来。诡雷一旦被安置就不能被移动，安置后靠近并对其按下#{skill_color}#$BTN_INTERACT##以在感应模式和爆炸模式之间切换。\n感应模式：潜入中，保安经过会被标记并发出声音；强袭中，敌人经过会被标记并发出声音。\n爆炸模式：敌人经过时引爆。\n潜入中放下时会默认使用感应模式，强袭中放下时会默认使用爆炸模式。\n\n要使用聚能炸药，你需要先靠近可爆破的目标，并对准目标上的炸药标志按住#{skill_color}#$BTN_INTERACT##以部署一枚聚能炸药上去。聚能炸药一旦被安置就不能收回，当爆破目标所需的全部炸药被安置完毕后，聚能炸药就会在几秒后炸开目标。\n\n诡雷是一种基础陷阱，能将触碰镭射的敌人炸残或炸死。\n聚能炸药可用于炸开部分保险箱和门。\n两者都是战斗中的好帮手。",
            ["menu_jail_workout_desc_sc"] = "掌握: #{risk}#$basic##\n敌人被你标记的时间延长#{skill_color}#100%##。\n\n专精: #{risk}#$pro##\n你现在可以#{skill_color}#通过开镜瞄准来标记大多数敌人和你潜入时看见的保安##。\n\n\n提示1：轻型突击步枪可以标记所有敌人，重型突击步枪可以标记除轻甲水军以外所有敌人。\n\n提示2：要区分轻重型武器，请转到\"模组设置-恢复Mod设置-其它设置\"处，将\"购买菜单分类方式\"改为\"细节分类方式\"。"
        })   
    end

end)

Hooks:Add("LocalizationManagerPostInit", "SC_Localization_Perk_Decks_CSF", function(loc)
    LocalizationManager:add_localized_strings({
        ["bm_menu_dodge"] = "闪避点数",
        ["menu_st_category_activated"] = "激活",
        ["menu_st_category_challenge"] = "白卡",
        ["menu_st_category_mod"] = "模组",

        -- Shared Perks--
        ["menu_deckall_2_desc_sc"] = "你的爆头伤害增加#{skill_color}#$perk_value_1##。\n\n你造成的伤害增加#{skill_color}#$perk_value_2##。\n\n#{risk}#注意：伤害增幅对投掷物、榴弹发射器和火箭筒## #{important_1}#无效##。",
        ["menu_deckall_4_desc_sc"] = "你的灵活性增加#{skill_color}#$perk_value_1##。\n\n防弹背心带来的移动速度惩罚减少#{skill_color}#$perk_value_2##。\n\n你完成单日劫案和整个合约后获得的经验值增加#{skill_color}#$perk_value_3##。\n\n#{risk}#在非专家模式下##，你的换弹速度提升#{skill_color}#$perk_value_4##。\n\n你造成的伤害额外增加#{skill_color}#$perk_value_5##。\n\n#{risk}#注意：伤害增幅对投掷物、榴弹发射器和火箭筒## #{important_1}#无效##。",
        ["menu_deckall_6_desc_sc"] = "解锁#{skill_color}#手雷箱##以供你使用，手雷箱可用于在劫案期间#{skill_color}#完全补充##投掷物。\n\n#{risk}#在非专家模式下##，你的捡弹率提升#{skill_color}#$perk_value_1##，该效果在离线模式下将会翻倍。\n\n你造成的伤害再额外增加#{skill_color}#$perk_value_2##。\n\n#{risk}#注意：伤害增幅对投掷物、榴弹发射器和火箭筒## #{important_1}#无效##。",
        ["menu_deckall_8_desc_sc"] = "你使用医疗箱的速度加快#{skill_color}#$perk_value_1##。\n\n你造成的伤害再次额外增加#{skill_color}#$perk_value_2##。\n\n#{risk}#注意：伤害增幅对投掷物、榴弹发射器和火箭筒## #{important_1}#无效##。",

        -- Crook--

        ["menu_deck6_1_desc_sc"] = "你被#{risk}#$perk_value_1##米内的敌人瞄准时，受到的伤害减少#{skill_color}#$perk_value_2##。范围内不再有敌人瞄准你后，效果仍持续#{skill_color}#$perk_value_4##秒。\n\n你的闪避点数增加#{skill_color}#$perk_value_3##。",
        ["menu_deck6_3_desc_sc"] = "被敌人瞄准带来的减伤生效时，你还会获得#{skill_color}#$perk_value_6##点闪避。\n\n击杀敌人回复#{skill_color}#$perk_value_1##点护甲值，并使闪避条增加闪避点数的#{skill_color}#$perk_value_7##。\n\n该效果的冷却时间为#{important_1}#$perk_value_2##秒。每次击杀减少#{skill_color}#$perk_value_3##秒冷却，近战击杀减少#{skill_color}#$perk_value_4##秒。\n\n若某次击杀使冷却归零，会立即触发对应天赋效果并重新开始冷却。",
        ["menu_deck6_5_desc_sc"] = "近战击杀回复#{skill_color}#$perk_value_1##点血量，并恢复#{skill_color}#$perk_value_2##的耐力。\n\n与卡牌3共用冷却，即使本卡牌效果没有触发也会进入冷却。\n\n你的撬锁速度加快#{skill_color}#$perk_value_3##。",
        ["menu_deck6_7_desc_sc"] = "击杀#{risk}#$perk_value_1##米内的敌人回复#{skill_color}#$perk_value_2##点护甲值，近战击杀的回复量翻倍。\n\n与卡牌3共用冷却，即使本卡牌效果没有触发也会进入冷却。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_3##。",
        ["menu_deck6_9_desc_sc"] = "击杀#{risk}#$perk_value_1##米内的敌人，有#{skill_color}#$perk_value_2##的概率使你周围#{skill_color}#$perk_value_3##米内的敌人恐慌；近战击杀的概率翻倍。\n\n恐慌会使敌人短暂地失去行动能力。\n\n与卡牌3共用冷却，即使本卡牌效果没有触发也会进入冷却。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- Rogue
        ["menu_deck4_1_desc_sc"] = "你的闪避点数增加##$perk_value_1##。\n\n你的切枪速度加快##$perk_value_2##。",
        ["menu_deck4_3_desc_sc"] = "你的闪避点数额外增加##$perk_value_1##。",
        ["menu_deck4_5_desc_sc"] = "倒地起身后，你的闪避条增加至其正常状态上限的##200%##。\n\n你回路的摄像头，失效的时间增加##20##秒。",
        ["menu_deck4_7_desc_sc"] = "你的闪避点数再额外增加##$perk_value_1##。",
        ["menu_deck4_9_desc_sc"] = "完成一次闪避后的##$perk_value_2##秒内，你的血量每##0.4##秒将增加##$perk_value_1##点；该效果可以叠加，但每当你受到了对血量的伤害，回血量就变为原来的##75%##，最少每层每次回##0.35##点血量，所有回血叠加失效后重置。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",

        -- Hitman--
        ["menu_deck5_1_sc"] = "刀枪并进",
        ["menu_deck5_3_sc"] = "进阶杀手",
        ["menu_deck5_5_sc"] = "铅笔杀神",
        ["menu_deck5_7_sc"] = "终极杀手",

        ["menu_deck5_1_desc_sc"] = "使用非近战武器击杀一名敌人将为你储存#{skill_color}#$perk_value_1##点血量，储存血量的上限为#{risk}#$perk_value_2##点。\n\n使用近战武器杀敌将使储存的血量转化为临时虚血，临时虚血跟血量一样是你的生命值，临时虚血会以每秒#{important_1}#$perk_value_3##点的速度减少。\n\n临时虚血可以超出你的血量上限，你最多能拥有#{risk}#$perk_value_4##点临时虚血。",
        ["menu_deck5_3_desc_sc"] = "护甲开始恢复时，你的闪避条增加闪避点数的##$perk_value_1##。\n\n你的闪避点数增加##$perk_value_2##。",
        ["menu_deck5_5_desc_sc"] = "你的存血量增加##$perk_value_1##。\n\n拥有临时虚血时，你获得##$perk_value_3##点闪避。\n\n你初始携带的尸体袋数量增加##$perk_value_2##。",
        ["menu_deck5_7_desc_sc"] = "你倒地起身后获得##$perk_value_1##点临时虚血。\n\n你的闪避点数额外增加##$perk_value_2##。",
        ["menu_deck5_9_desc_sc"] = "当你有临时虚血时，你受到的对##血量##的伤害减少##$perk_value_1##且你的移动速度额外增加##$perk_value_2##。\n\n对血量的减伤会在其他减伤计算完后再进行计算，你最多能有##$perk_value_3##的血量减伤分数。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",

        -- Muscle

        ["menu_deck2_1_desc_sc"] = "你的血量上限增加##$perk_value_1##。",
        ["menu_deck2_3_desc_sc"] = "你的血量上限额外增加##$perk_value_1##。\n\n你的闪避点数增加##$perk_value_2##。",
        ["menu_deck2_5_desc_sc"] = "你的血量上限额外增加##$perk_value_1##。\n\n每##$perk_value_4##秒回复##$perk_value_3##点血量；每拥有##$perk_value_6##点当前血量，就额外回复##$perk_value_5##点，最多每##$perk_value_4##秒回复##$perk_value_7##点血量。\n\n你打包尸体和与人质互动的速度加快##$perk_value_2##。",
        ["menu_deck2_7_desc_sc"] = "每次开枪有##$perk_value_1##的概率在敌人中散播恐慌，伤害更高的枪械更容易使敌人恐慌。\n\n恐慌会使敌人短暂地失去行动能力。\n\n你的闪避点数额外增加##$perk_value_2##。",
        ["menu_deck2_9_desc_sc"] = "你的血量上限再次额外增加##$perk_value_1##。\n\n你倒地起身后，额外恢复你最大血量的##$perk_value_2##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",

        -- Crew Chief

        ["menu_deck1_3_desc_sc"] = "你和队友的耐力增加#{skill_color}#$perk_value_1##。\n\n#{risk}#提示：团队天赋效果不能叠加。##\n\n你的呼喊距离增加#{skill_color}#$perk_value_2##。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_3##。",
        ["menu_deck1_5_desc_sc"] = "你的血量上限额外增加#{skill_color}#$perk_value_1##。\n\n队友的血量上限增加#{skill_color}#$perk_value_2##。\n\n#{risk}#提示：团队天赋效果不能叠加。##\n\n你回答对讲机的速度加快#{skill_color}#$perk_value_3##。",
        ["menu_deck1_7_desc_sc"] = "你的护甲值提高#{skill_color}#$perk_value_1##。\n\n#{risk}#注意：该效果不能由多个使用领队天赋的玩家叠加。##\n\n你的闪避点数额外增加#{skill_color}#$perk_value_2##。",
        ["menu_deck1_9_desc_sc"] = "每位人质使你和队友的血量上限增加#{skill_color}#$perk_value_1##，耐力增加#{skill_color}#$perk_value_2##，最多叠加#{skill_color}#$perk_value_3##次。\n\n#{risk}#提示：团队天赋效果不能叠加。##\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",
        -- I only had to put these in to fix Overkill's shitty rebalance attempt--
        -- Armorer--

        ["menu_deck3_1_desc_sc"] = "你的护甲值增加##$perk_value_1##。\n\n防弹背心与两件式西装额外增加##$perk_value_2##护甲值。",
        ["menu_deck3_3_desc_sc"] = "你的护甲值额外增加##$perk_value_1##。\n\n你的闪避点数增加##$perk_value_2##。",
        ["menu_deck3_5_desc_sc"] = "你的护甲值再额外增加##$perk_value_1##。\n\n你的闪避点数额外增加##$perk_value_3##。\n\n你可以放置##$perk_value_2##个尸体袋箱。",
        ["menu_deck3_7_desc_sc"] = "你的护甲恢复速度加快##$perk_value_1##。\n\n你的闪避点数额外增加##$perk_value_2##。",
        ["menu_deck3_9_desc_sc"] = "你和队友的护甲恢复速度加快##$perk_value_3##。\n\n#{risk}#提示：团队天赋效果不能叠加。##\n\n防弹背心与两件式西装额外增加##$perk_value_2##护甲值。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##。",

        -- Burglar--

        ["menu_deck7_1_desc_sc"] = "你的闪避点数增加##$perk_value_1##。\n\n蹲伏时，你的闪避条每秒增加闪避点数的##$perk_value_2##。",
        ["menu_deck7_3_desc_sc"] = "你的闪避点数额外增加##$perk_value_1##。",
        ["menu_deck7_5_desc_sc"] = "你蹲伏的移动速度加快##$perk_value_1##。\n\n蹲伏时，你的闪避条每秒额外增加闪避点数的##$perk_value_2##。",
        ["menu_deck7_7_desc_sc"] = "你的闪避点数再额外增加##$perk_value_1##。",
        ["menu_deck7_9_desc_sc"] = "你的护甲恢复速度加快##$perk_value_1##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##。",

        -- Gambler--

        ["menu_deck10_1_desc_sc"] = "拾取弹药盒时获得医疗补给，回复#{skill_color}#$perk_value_1##至#{skill_color}#$perk_value_2##点血量。\n\n治疗的冷却时间为#{important_1}#$perk_value_3##秒，每个拾取的弹药盒减少#{skill_color}#$perk_value_4##至#{skill_color}#$perk_value_5##秒冷却。\n\n若某个弹药盒使冷却归零，会立即触发对应天赋效果并重新开始冷却。",
        ["menu_deck10_3_desc_sc"] = "你从敌人掉落的弹药盒中获得弹药时，你的团队成员会获得##$perk_value_1##个弹药盒的弹药补充。\n\n你的闪避点数增加##$perk_value_2##。",
        ["menu_deck10_5_desc_sc"] = "你捡起一个弹药盒回复的血量增加至##$perk_value_1##至##$perk_value_2##点。\n\n当你拾取弹药盒时，你的闪避条将增加你闪避点数的##$perk_value_3##。\n\n你回答对讲机所需的时间减少##$perk_value_4##。",
        ["menu_deck10_7_desc_sc"] = "当你触发捡弹回血时，你的队友也回复你回血量##$perk_value_1##的血量。\n\n你的闪避点数额外增加##$perk_value_2##。",
        ["menu_deck10_9_desc_sc"] = "你捡起一个弹药盒回复的血量增加至##$perk_value_1##至##$perk_value_2##点。\n\n当你触发捡弹回血时，你的护甲值也回复##$perk_value_3##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",
        ["menu_deck10_7"] = "狡诈灵药",
        ["menu_deck10_9"] = "满贯神药",

        -- Infiltrator--  --渗透者

        ["menu_deck8_1_desc_sc"] = "远程击杀获得一层情报，最多#{skill_color}#$perk_value_1##层。近战击杀会消耗全部情报并标记周围敌人，每消耗一层情报，标记半径增加#{skill_color}#$perk_value_2##米。\n\n被#{skill_color}#$perk_value_3##米内的敌人瞄准时，你受到敌人的伤害减少#{skill_color}#$perk_value_4##。",
        ["menu_deck8_3_desc_sc"] = "击杀被标记的敌人回复#{skill_color}#$perk_value_1##点血量。特殊和精英敌人的回复量为#{skill_color}#$perk_value_2##倍，熊和队长为#{skill_color}#$perk_value_3##倍。近战击杀无论目标是否被标记，都会按敌人类型回复对应血量。\n\n敌人标记的持续时间增加#{skill_color}#$perk_value_4##。\n\n你的闪避点数增加#{skill_color}#$perk_value_5##。",
        ["menu_deck8_5_desc_sc"] = "击杀被标记的敌人时，其周围#{skill_color}#$perk_value_1##米内最近的未标记敌人会被标记；若没有未标记敌人，则刷新附近最近的已标记敌人的标记时间。\n\n被#{skill_color}#$perk_value_3##米内的敌人瞄准时，你还获得#{skill_color}#$perk_value_4##点闪避。\n\n敌人标记的持续时间增加#{skill_color}#$perk_value_2##。",
        ["menu_deck8_7_desc_sc"] = "近战击杀的标记半径增加#{skill_color}#$perk_value_1##米；每消耗一层情报，获得的治疗量增加#{skill_color}#$perk_value_2##。\n\n敌人标记的持续时间增加#{skill_color}#$perk_value_3##。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_4##。",
        ["menu_deck8_9_desc_sc"] = "通过任何方式被你标记的敌人，对你和队友造成的伤害减少#{skill_color}#$perk_value_1##。\n\n#{risk}#提示：多名渗透者标记同一敌人时，此效果不会叠加。##\n\n敌人标记的持续时间增加#{skill_color}#$perk_value_2##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- Sociopath--  --反社会

        ["menu_deck9_1_sc"] = "非礼勿言",
        ["menu_deck9_1_desc_sc"] = "你获得连击条。\n\n近战击杀的基础连击收益为#{skill_color}#$perk_value_1##点，最多累积#{skill_color}#$perk_value_2##点。精英和特殊敌人会倍增连击收益，熊和队长提供更多连击。\n\n连击每#{risk}#$perk_value_4##秒衰减#{important_1}#$perk_value_3##点。\n\n每位未被拘留的队友使基础连击收益和连击持续时间增加#{skill_color}#$perk_value_11##，最多计算#{risk}#3##位队友。\n\n受到血量伤害时损失#{important_1}#$perk_value_5##点连击，触发间隔至少为#{skill_color}#$perk_value_6##秒。倒地时损失#{important_1}#$perk_value_7##点连击。\n\n每#{risk}#$perk_value_8##点连击使你受到的伤害减少#{skill_color}#$perk_value_9##，最多减少#{skill_color}#$perk_value_10##。",
        ["menu_deck9_3_desc_sc"] = "未击杀敌人的近战命中和非近战击杀都会刷新连击衰减倒计时。\n\n每#{risk}#$perk_value_1##点连击使移动速度加快#{skill_color}#$perk_value_2##，最多加快#{skill_color}#$perk_value_3##。\n\n你的闪避点数增加#{skill_color}#$perk_value_4##。",
        ["menu_deck9_5_desc_sc"] = "近战击杀恢复#{skill_color}#$perk_value_1##的耐力。\n\n每#{risk}#$perk_value_2##点连击，使近战击杀回复#{skill_color}#$perk_value_3##点血量，最多回复#{skill_color}#$perk_value_4##点。\n\n你初始携带的尸体袋数量增加#{skill_color}#$perk_value_5##。",
        ["menu_deck9_7_desc_sc"] = "每#{risk}#$perk_value_2##点护甲值使基础连击收益增加#{skill_color}#$perk_value_1##点，并将血量伤害引起的连击损失间隔延长#{skill_color}#$perk_value_8##秒。\n\n每#{risk}#$perk_value_3##点连击，使击杀敌人时闪避条增加闪避点数的#{skill_color}#$perk_value_4##，最多增加#{skill_color}#$perk_value_5##。近战击杀的增量提高#{skill_color}#$perk_value_7##。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_6##。",
        ["menu_deck9_9_desc_sc"] = "每次连击衰减的损失改为#{skill_color}#$perk_value_1##点。\n\n每#{risk}#$perk_value_2##点连击，使直接伤害击杀有#{skill_color}#$perk_value_3##的概率令你周围#{skill_color}#$perk_value_4##米内敌人恐慌，概率最高为#{skill_color}#$perk_value_5##。近战击杀的概率提高#{skill_color}#$perk_value_6##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- Grinder--

        ["menu_deck11_1_desc_sc"] = "身穿#{risk}#防爆弹衣##时，伤害敌人使你在#{skill_color}#$perk_value_2##秒内每秒回复#{skill_color}#$perk_value_1##点血量，最多叠加#{skill_color}#$perk_value_3##层，每#{important_1}#$perk_value_4##秒只能增加一层。\n防爆弹衣的护甲值减少#{important_1}#$perk_value_5##，血量减伤分数减少#{important_1}#$perk_value_7##，灵活性增加#{skill_color}#$perk_value_6##。\n\n#{risk}#提示：哨戒机枪和持续伤害无法叠加回血效果。##",
        ["menu_deck11_3_desc_sc"] = "每层增益中每秒回复的血量额外增加##$perk_value_1##点。",
        ["menu_deck11_5_desc_sc"] = "每层增益的持续时间额外增加##$perk_value_1##秒。\n\n你可以放置##$perk_value_2##个尸体袋箱。",
        ["menu_deck11_7_desc_sc"] = "每层增益中每秒回复的血量再额外增加##$perk_value_1##点。",
        ["menu_deck11_9_desc_sc"] = "每层增益将使你的移动速度加快##$perk_value_1##。\n\n每次受到敌人对血量造成的伤害时，均会触发一次当前护甲的破甲无敌帧效果。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",

        -- Open your mind--

        ["menu_deck13_1_desc_sc"] = "有护甲时，每次击杀都会储存血量，最多储存##$perk_value_1##。\n\n护甲完全耗尽后开始恢复时，回复与储存量相等的血量。\n\n每次击杀的存血量取决于护甲，较重的护甲存血更少。",
        ["menu_deck13_3_desc_sc"] = "每次杀敌储存的血量增加##$perk_value_1##点。\n\n你的闪避点数增加##$perk_value_2##。",
        ["menu_deck13_5_desc_sc"] = "提高你血量储存上限的##$perk_value_1##。\n\n你和你队友控制的平民趴下的时间延长##$perk_value_2##。",
        ["menu_deck13_7_desc_sc"] = "每次杀敌储存的血量额外增加##$perk_value_1##点。\n\n你的闪避点额外增加##$perk_value_2##。",
        ["menu_deck13_9_desc_sc"] = "每击杀一名敌人都可以#{skill_color}#加快你的护甲恢复速度##，#{risk}#加快的程度取决于你穿的是什么护甲，更轻的护甲能获得更快的恢复速度。##\n\n护甲成功恢复后该效果需要#{important_1}#重新叠加##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",

        -- THIS IS WAR BABY--

        ["menu_deck14_1_desc_sc"] = "造成的伤害转化为狂乱度，最多累积#{skill_color}#$perk_value_1##层。\n\n每#{risk}#$perk_value_3##层狂乱度提供#{skill_color}#$perk_value_2##点伤害吸收，并使闪避条增加闪避点数的#{skill_color}#$perk_value_2%##。\n\n狂乱度每#{risk}#8##秒衰减#{important_1}#$perk_value_4##层。",
        ["menu_deck14_3_desc_sc"] = "队友也获得你的狂乱度伤害吸收效果。\n\n#{risk}#提示：多名队员的狂乱度效果不叠加，采用最高的伤害吸收效果。##\n\n你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck14_5_desc_sc"] = "狂乱度改为每#{risk}#$perk_value_2##秒衰减#{important_1}#$perk_value_1##层。\n\n你和队友威吓的平民，保持被威吓状态的时间延长#{skill_color}#$perk_value_3##。",
        ["menu_deck14_7_desc_sc"] = "现在每##$perk_value_2##层狂乱度提供伤害吸收和闪避条恢复效果。\n\n你的闪避点数额外增加##$perk_value_3##。",
        ["menu_deck14_9_desc_sc"] = "狂乱度对你自身的效果增强##$perk_value_1##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##。",

        -- Anarchist--
        ["menu_st_spec_15"] = "无政府主义者", -- there's a random space at the end of the original string
        ["menu_deck15_1_desc_sc"] = "你的护甲不再一次性回满，改为周期性恢复，速率相当于每秒#{skill_color}#8##点护甲值。较重的护甲每次回复更多，但回复间隔更长。\n\n#{risk}#提示：提高护甲恢复速度，以及通过恢复护甲减少冷却时间的技能与天赋效果，在此牌组下无效。##",
        ["menu_deck15_3_desc_sc"] = "你#{risk}#$perk_value_1的血量##转化为#{skill_color}#$perk_value_2的护甲值##。",
        ["menu_deck15_5_desc_sc"] = "#{risk}#$perk_value_1的血量##转化为#{skill_color}#$perk_value_2的护甲值##。\n\n你和队友威吓的平民，保持被威吓状态的时间延长##$perk_value_3##。",
        ["menu_deck15_7_desc_sc"] = "你#{risk}#$perk_value_1的血量##转化为#{skill_color}#$perk_value_2的护甲值##。",
        ["menu_deck15_9_desc_sc"] = "#{skill_color}#造成伤害会为你回复护甲值##——该效果的冷却时间为#{important_1}#$perk_value_1##秒，穿越重型的防弹背心就能回复越多的护甲。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##",
        ["menu_anarc_disable"] = "\n\n#{important_1}#提示：无政府主义者无法享受加快护甲恢复，以及通过护甲恢复减少冷却时间的技能效果。##",

        -- Scarface--

        ["menu_deck17_1_desc_sc"] = "解锁#{skill_color}#注射器##，替代投掷物使用。\n\n激活后#{skill_color}#$perk_value_2##秒内，将受到或闪避的伤害的#{skill_color}#$perk_value_1##转化为治疗；期间仍会受到伤害。\n\n#{risk}#提示：用于治疗的闪避伤害，最多按你的护甲上限计算。##\n\n注射器的冷却时间为#{important_1}#$perk_value_3##秒，每次击杀减少#{skill_color}#$perk_value_4##秒冷却。",
        ["menu_deck17_3_desc_sc"] = "注射器生效时，移动速度加快#{skill_color}#$perk_value_1##。\n\n你的闪避点数增加#{skill_color}#$perk_value_2##。",
        ["menu_deck17_5_desc_sc"] = "注射器的持续时间增加至#{skill_color}#$perk_value_2##秒。\n\n生效时获得#{skill_color}#$perk_value_3##点闪避，且#{risk}#附近敌人会尽可能优先攻击你##。",
        ["menu_deck17_7_desc_sc"] = "血量低于#{skill_color}#$perk_value_2##时，注射器的治疗量增加#{skill_color}#$perk_value_1##。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_3##。",
        ["menu_deck17_9_desc_sc"] = "注射器生效时，在满血状态下每获得#{skill_color}#$perk_value_1##点治疗，减少#{skill_color}#$perk_value_2##秒冷却。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- 10 feet higher--

        ["menu_deck18_1_desc_sc"] = "被#{risk}#$perk_value_1##米内的敌人瞄准时，受到的伤害减少#{skill_color}#$perk_value_2##，并获得#{skill_color}#$perk_value_3##点闪避。范围内不再有敌人瞄准你后，两种效果仍持续#{skill_color}#$perk_value_4##秒。",
        ["menu_deck18_3_desc_sc"] = "被敌人瞄准时的减伤额外增加##$perk_value_2##。\n\n你的闪避点数增加##$perk_value_3##。",
        ["menu_deck18_5_desc_sc"] = "被敌人瞄准时的减伤额外增加##$perk_value_2##。\n\n每次近战命中增加##$perk_value_3##近战伤害，持续##$perk_value_4##秒或至攻击落空，最多叠加##$perk_value_5##层。\n\n你回路的摄像头失效时间增加##$perk_value_6##秒。",
        ["menu_deck18_7_desc_sc"] = "每次近战命中的伤害加成额外增加##$perk_value_1##，持续##$perk_value_2##秒或至攻击落空，最多叠加##$perk_value_3##层。\n\n你的闪避点数额外增加##$perk_value_4##。",
        ["menu_deck18_9_desc_sc"] = "每次近战命中使你在##$perk_value_2##秒内每##$perk_value_zh_1##秒回复##$perk_value_1##点血量，最多叠加##$perk_value_3##层。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##。",

        -- Sweet liquor eases the pain--

        ["menu_deck19_1_desc_sc"] = "解锁#{skill_color}#酒壶##，替代投掷物使用。\n\n血量受到伤害时，其中#{skill_color}#$perk_value_1##在#{skill_color}#$perk_value_2##秒内以持续伤害形式结算。\n\n使用酒壶立即消除剩余持续伤害。\n\n每次消除持续伤害时，在#{skill_color}#$perk_value_8##秒内回复剩余持续伤害#{skill_color}#$perk_value_3##的血量。\n\n酒壶冷却时间为#{important_1}#$perk_value_4##秒。\n\n失去#{important_1}#$perk_value_5##护甲值，血量上限增加#{skill_color}#$perk_value_6##。\n\n护甲破坏时，受击无敌时间缩短#{important_1}#$perk_value_7##；消除持续伤害后的下一次受击除外。\n#{risk}#提示：闪避无敌时间不受影响。##",
        ["menu_deck19_3_desc_sc"] = "每次击杀敌人减少酒壶##$perk_value_1##秒冷却。\n\n你的闪避点数增加#{skill_color}#$perk_value_2##。",
        ["menu_deck19_5_desc_sc"] = "##$perk_value_1##秒内不受到伤害，自动消除剩余持续伤害，并回复剩余持续伤害#{skill_color}#$perk_value_3##的血量。\n\n你回答对讲机的速度加快##$perk_value_2##。",
        ["menu_deck19_7_desc_sc"] = "你的血量低于##$perk_value_1##时，你每击杀一名敌人将减少修士酒壶的冷却时间##$perk_value_2##秒。",
        ["menu_deck19_9_desc_sc"] = "你倒地被救起后的剩余血量提高##$perk_value_1##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##",

        -- it's not a war crime if they're not people--

        ["menu_deck20_1_desc_sc"] = "解锁#{skill_color}#电子烟##以供你使用。\n\n要使用电子烟，你需要看向一名没有视野遮挡的#{skill_color}#$perk_value_1##米内的队友并按下使用投掷物的按键标记他。\n\n你和你标记的队友每击杀一名敌人都会为你回复#{skill_color}#$perk_value_2##点血量，并且为你标记的队友回复#{skill_color}#$perk_value_3##点血量。\n\n电子烟的持续时间为#{skill_color}#$perk_value_4##秒，冷却时间为#{important_1}#$perk_value_5##秒。",
        ["menu_deck20_3_desc_sc"] = "你和你标记的队友每击杀一名敌人都会延长电子烟的持续时间##$perk_value_1##秒。每次杀敌将减少下次杀敌延长时间的##$perk_value_2##秒。",
        ["menu_deck20_5_desc_sc"] = "你和你标记的队友每击杀一名敌人都会为你获得##$perk_value_1##的伤害减免，最多获得##$perk_value_2##点伤害减免，电子烟效果结束时失效。\n\n你回路的摄像头，失效的时间增加##$perk_value_3##秒。",
        ["menu_deck20_7_desc_sc"] = "电子烟效果回复的血量变为原来的##$perk_value_1##。",
        ["menu_deck20_9_desc_sc"] = "你每击杀一名敌人都会减少电子烟的冷却时间##$perk_value_1##秒。\n\n电子烟效果持续时间内，你标记的队友击杀敌人也能为你减少电子烟的冷却时间##$perk_value_2##秒。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##。",

        -- Biker--

        ["menu_deck16_1_desc_sc"] = "未倒地时，你提供#{skill_color}#$perk_value_1##米的光环，你和光环内的队友获得凝聚力。\n凝聚力趋向#{skill_color}#$perk_value_2×光环内队员人数##的目标值（包括你自己）：低于目标时增加，高于目标时减少，差距越大调整越快。\n队员每受到#{skill_color}#$perk_value_4##点伤害，损失#{important_1}#$perk_value_3##层凝聚力，血量伤害按双倍计算。\n\n牌组中选择的卡牌决定凝聚力带来的效果。\n\n#{risk}#提示：多个骑手光环重叠时，采用最高目标值；凝聚力获取速度不叠加。相同卡牌效果不叠加，但任何来源的凝聚力都能享受全部已选效果。##",
        ["menu_deck16_3_desc_sc"] = "计算本天赋加成时，始终视为你比实际#{skill_color}#多拥有$perk_value_1层凝聚力##。\n\n你的闪避点数增加#{skill_color}#$perk_value_2##。",
        ["menu_deck16_5_desc_sc"] = "你打包尸体和与人质互动的速度加快##$perk_value_1##。",
        ["menu_deck16_7_desc_sc"] = "你的闪避点数额外增加#{skill_color}#$perk_value_1##。",
        ["menu_deck16_9_desc_sc"] = "队员的凝聚力目标值改为#{skill_color}#$perk_value_1＋$perk_value_2×附近队员人数##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- Yakuza--

        ["menu_deck12_1_desc_sc"] = "你的血量低于##100%##时，血量越少，你的闪避条被动增长的速度越快，最快可以达到每秒增加闪避点数的##$perk_value_1##。\n\n你的闪避点数增加##$perk_value_2##。",
        ["menu_deck12_3_desc_sc"] = "你的血量低于##100%##时，血量越少，你杀敌增加的闪避条越多，最多可以达到每击杀一个敌人增加闪避点数的##$perk_value_1##。",
        ["menu_deck12_5_desc_sc"] = "你的血量低于##100%##时，血量越少，你受到的伤害越少，最多可以获得##$perk_value_1##的伤害减免。\n\n你打包尸体和与人质互动的速度加快##$perk_value_2##。",
        ["menu_deck12_7_desc_sc"] = "血量越低，近战击杀恢复的闪避条越多。\n\n血量低于##100%##时，每次近战击杀最多使闪避条增加闪避点数的##$perk_value_1##，与“蛇之刺青”（卡牌3）的效果叠加。\n\n你的闪避点数额外增加##$perk_value_4##。", --恢复制作组自己都不走心...
        ["menu_deck12_9_desc_sc"] = "你的血量减伤分数上限提高至#{skill_color}#$perk_value_1##。\n\n每次倒地间隔内有一次机会：本应倒地时，改为以#{skill_color}#1##点血量存活，并回复#{skill_color}#$perk_value_2##点护甲。\n\n#{risk}#提示：由###{important_1}#摔落、自伤、幻影特工踢击或电击兵电击###{risk}#造成的倒地，不会触发或刷新此效果。##\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",
        ["menu_yakuza_deflection_add"] = "（因极道增加）",

        -- Hacker--

        --["menu_deck21_1_desc_sc"] = "解锁#{skill_color}#便携式ECM干扰器##以供你使用。\n\n游戏中你可以按#{skill_color}#$BTN_ABILITY;##键激活便携式ECM干扰器。\n\n警报响起前使用便携式ECM干扰器会带来电子干扰的效果，所有电子设备都将失效，对讲机也会被延迟，干扰持续#{skill_color}#$perk_value_1##秒。\n\n警报响起后使用便携式ECM干扰器会带来反馈效果，反馈开始时有#{skill_color}#$perk_value_3##的概率使所有半径#{skill_color}#$perk_value_2##米内的敌人失去行动能力，随后每#{skill_color}#$perk_value_4##秒都有#{skill_color}#$perk_value_5##的几率眩晕范围内的敌人，反馈持续#{skill_color}#$perk_value_1##秒。\n\n便携式ECM干扰器每#{important_1}#$perk_value_6##秒的冷却时间可以充能一次$perk_value_8，击杀一名敌人将使冷却时间减少#{skill_color}#$perk_value_7##秒。",
		["menu_deck21_1_desc_sc"] = "解锁#{skill_color}#便携式ECM干扰器##以供你使用。\n\n游戏中你可以按#{skill_color}#$BTN_ABILITY;##键激活便携式ECM干扰器。\n\n警报响起前使用便携式ECM干扰器会带来电子干扰的效果，所有电子设备都将失效，对讲机也会被延迟，干扰持续#{skill_color}#$perk_value_1##秒。\n\n警报响起后使用便携式ECM干扰器会带来反馈效果，反馈开始时有#{skill_color}#$perk_value_3##的概率使所有半径#{skill_color}#$perk_value_2##米内的敌人失去行动能力，随后每#{skill_color}#$perk_value_4##秒都有#{skill_color}#$perk_value_5##的几率眩晕范围内的敌人，反馈持续#{skill_color}#$perk_value_1##秒。\n\n便携式ECM干扰器每#{important_1}#$perk_value_6##秒的冷却时间可以充能一次，击杀一名敌人将使冷却时间减少#{skill_color}#$perk_value_7##秒。",
        ["menu_deck21_3_desc_sc"] = "你的闪避点数增加##$perk_value_1##。",
        ["menu_deck21_5_desc_sc"] = "便携式ECM干扰器的反馈生效时，击杀一名敌人将为你回复##$perk_value_1##点血量。",
        ["menu_deck21_7_desc_sc"] = "你的护甲恢复速度加快##$perk_value_1##。\n\n你的闪避点数额外增加##$perk_value_2##。",
        ["menu_deck21_9_desc_sc"] = "反馈生效时，你获得##$perk_value_2##点闪避。\n\n反馈生效时，队友击杀敌人回复##$perk_value_1##点血量。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##。",

        -- Leech

        ["menu_deck22_1_desc_sc"] = "解锁#{skill_color}#安瓿##，替代投掷物使用。\n\n激活安瓿会回复血量上限的#{skill_color}#$perk_value_1##，#{risk}#禁用闪避##并#{risk}#储存护甲##，持续#{important_1}#$perk_value_2##秒。\n\n生效时，血量划分为每格#{skill_color}#$perk_value_3##点，受击扣除一格；击杀#{skill_color}#$perk_value_4##名敌人回复一格，并阻止#{skill_color}#$perk_value_5##秒内的伤害。\n\n效果结束时，取回储存的护甲，以及期间通过靶心等效果获得的额外护甲。\n\n安瓿冷却时间为#{important_1}#$perk_value_6##秒。\n\n安瓿未生效时，你或队友每次击杀敌人使你回复#{skill_color}#$perk_value_7##点血量，冷却时间为#{important_1}#$perk_value_8##秒。",
        ["menu_deck22_3_desc_sc"] = "安瓿生效时，受到伤害使队友回复#{skill_color}#$perk_value_1##点血量。\n\n你每#{skill_color}#$perk_value_3##秒回复#{skill_color}#$perk_value_2##点护甲。\n\n你的闪避点数增加#{skill_color}#$perk_value_4##。",
        ["menu_deck22_5_desc_sc"] = "安瓿持续时间增加至#{skill_color}#$perk_value_1##秒，每次击杀减少#{skill_color}#$perk_value_2##秒冷却。\n\n安瓿未生效时，每缺少#{skill_color}#$perk_value_3##点护甲，击杀回血的冷却缩短#{skill_color}#$perk_value_4##秒。\n\n你打包尸体和与人质互动的速度加快#{skill_color}#$perk_value_5##。",
        ["menu_deck22_7_desc_sc"] = "安瓿生效时，每格血量改为#{skill_color}#$perk_value_1##点，击杀#{skill_color}#$perk_value_2##名敌人回复#{skill_color}#$perk_value_3##格血量。\n\n护甲恢复改为每#{skill_color}#$perk_value_5##秒回复#{skill_color}#$perk_value_4##点。\n\n近战击杀使下一次护甲回复提前#{skill_color}#$perk_value_6##秒。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_7##。",
        ["menu_deck22_9_desc_sc"] = "倒地时也可激活安瓿，在效果期间暂时起身，但额外增加#{important_1}#$perk_value_1##秒冷却。\n\n受击使队友回复的血量提高至#{skill_color}#$perk_value_2##点。\n\n安瓿未生效时，每缺少#{skill_color}#$perk_value_3##点护甲，击杀回血量增加#{skill_color}#$perk_value_4##。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- CopyCat--
        ["menu_deck23_1_desc"] = "使用当前武器击杀#{skill_color}#$perk_value_1##名敌人，自动装填收起的武器。\n\n#{risk}#提示：两把武器独立统计击杀，只有触发收起武器的装填时，对应计数才会重置。##\n\n你的切枪速度加快#{skill_color}#$perk_value_2##。",
        ["menu_deck23_1_short"] = "使用主武器时，击杀#{skill_color}#$perk_value_1##名敌人会自动装填副武器，反之亦然。\n\n你武器切换速度增快#{skill_color}#$perk_value_2##。",
        ["menu_deck23_1_1_desc"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_1_short"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_2_desc"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_2_short"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_3_desc"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_3_short"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_4_desc"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",
        ["menu_deck23_1_4_short"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",

        ["menu_deck23_3_desc"] = "你每次完成爆头可恢复#{skill_color}#$perk_value_1##点血量，每#{important_1}#$perk_value_2##秒只能触发一次。\n\n若#{skill_color}#正中靶心##技能可用，可与其同时触发并共享冷却。",
        ["menu_deck23_3_short"] = "你每次完成爆头可恢复#{skill_color}#$perk_value_1##点血量，每#{important_1}#$perk_value_2##秒只能触发一次。\n\n若#{skill_color}#正中靶心##技能可用，可与其同时触发并共享冷却。",
        ["menu_deck23_3_1_desc"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_1_short"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_2_desc"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_2_short"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_3_desc"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_3_short"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_4_desc"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",
        ["menu_deck23_3_4_short"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",

        ["menu_deck23_5_desc"] = "闪避成功将使敌人攻击的#{skill_color}#100%##伤害反弹回开火的敌人身上。\n\n打破你护甲的子弹会伤害反弹回开火的敌人身上并额外附加#{skill_color}#$perk_value_1##的伤害，冷却时间为#{important_1}#$perk_value_2##秒。",
        ["menu_deck23_5_short"] = "闪避成功将使敌人攻击的#{skill_color}#100%##伤害反弹回开火的敌人身上。\n\n打破你护甲的子弹会伤害反弹回开火的敌人身上并额外附加#{skill_color}#$perk_value_1##的伤害，冷却时间为#{important_1}#$perk_value_2##秒。",
        ["menu_deck23_5_1_desc"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_1_short"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_2_desc"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_2_short"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_3_desc"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_3_short"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_4_desc"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",
        ["menu_deck23_5_4_short"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",

        ["menu_deck23_7_desc"] = "当你的血量低于#{skill_color}#$perk_value_1##时，你会免疫对血量的伤害#{skill_color}#$perk_value_2##秒，每#{important_1}#$perk_value_3##秒只能触发一次。",
        ["menu_deck23_7_short"] = "当你的血量低于#{skill_color}#$perk_value_1##时，你会免疫对血量的伤害#{skill_color}#$perk_value_2##秒，每#{important_1}#$perk_value_3##秒只能触发一次。",
        ["menu_deck23_7_1_desc"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_1_short"] = "你的血量上限增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_2_desc"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_2_short"] = "你的护甲量增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_3_desc"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_3_short"] = "你的闪避点数增加#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_4_desc"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",
        ["menu_deck23_7_4_short"] = "你蹲下时和背包时的移动速度加快#{skill_color}#$perk_value_1##。",
        -- Final Card
        -- Crew Chief
        ["menu_deck1_mrwi_desc"] = "你呼喊的距离增加#{skill_color}#$perk_value_1.##。\n\n你和你队友的耐力提高#{skill_color}#$perk_value_2##。\n\n#{risk}#注意：不与其它同天赋（包括原版领队）玩家的效果叠加##\n\n你回答对讲机所需的时间减少#{skill_color}#$perk_value_3##。",
        -- Muscle
        ["menu_deck2_mrwi_desc"] = "每次的开火射击有##$perk_value_1##的几率在敌人中##散播恐慌##，恐慌会使敌人短暂地失去行动能力。\n\n你打包尸体和与人质互动的速度加快##$perk_value_2##。",
        -- Armorer
        ["menu_deck3_mrwi_desc"] = "你的护甲恢复速度加快##$perk_value_1##。\n\n防弹背心额外增加##$perk_value_3##护甲值。\n\n你可以放置##$perk_value_2##个尸体袋箱。",
        -- Rouge
        ["menu_deck4_mrwi_desc"] = "你的闪避点数额外增加##$perk_value_1##。\n\n切枪速度额外加快##$perk_value_2##。\n\n你回路的摄像头失效时间增加##$perk_value_3##秒。",
        -- Hitman
        ["menu_deck5_mrwi_desc"] = "使用非近战武器击杀一名敌人将为你储存#{skill_color}#$perk_value_1##点血量，储存血量的上限为#{risk}#$perk_value_2##点。\n\n使用近战武器杀敌将使储存的血量转化为临时虚血，临时虚血跟血量一样是你的生命值，临时虚血会以每秒#{important_1}#$perk_value_3##点的速度减少。\n\n临时虚血可以超出你的血量上限，你最多能拥有#{risk}#$perk_value_4##点临时虚血。\n\n你初始携带的尸体袋数量增加#{skill_color}#$perk_value_5##。",
        -- Crook
        ["menu_deck6_mrwi_desc"] = "击杀敌人回复#{skill_color}#$perk_value_1##点护甲值。\n\n冷却时间为#{important_1}#$perk_value_2##秒，每次击杀减少#{skill_color}#$perk_value_3##秒，近战击杀额外减少#{skill_color}#$perk_value_4##秒。\n\n若某次击杀使冷却归零，会立即触发对应天赋效果并重新开始冷却。\n\n你的撬锁速度加快##$perk_value_5##。",
        -- Burglar
        ["menu_deck7_mrwi_desc"] = "你的闪避点数额外增加##$perk_value_1##。\n\n蹲伏时，闪避条每秒增加闪避点数的##$perk_value_2##。\n\n蹲伏移动速度加快##$perk_value_3##。",
        -- Infiltrator
        ["menu_deck8_mrwi_desc"] = "远程击杀获得一层情报，最多#{skill_color}#$perk_value_1##层。近战击杀消耗全部情报并标记周围敌人，每消耗一层，标记半径增加#{skill_color}#$perk_value_2##米。\n\n处于敌人#{skill_color}#$perk_value_3##米范围内时，受到敌人的伤害减少#{skill_color}#$perk_value_4##。\n\n敌人标记的持续时间增加#{skill_color}#$perk_value_5##。",
        -- Sociopath
        ["menu_deck9_mrwi_desc"] = "你获得连击条。\n近战击杀的基础连击收益为#{skill_color}#$perk_value_1##点，上限为#{skill_color}#$perk_value_2##点。\n\n连击每#{risk}#$perk_value_4##秒衰减#{important_1}#$perk_value_3##点。\n受到血量伤害损失#{important_1}#$perk_value_5##点连击，触发间隔至少为#{skill_color}#$perk_value_6##秒。\n倒地时损失#{important_1}#$perk_value_7##点连击。\n\n每#{risk}#$perk_value_8##点连击提供#{skill_color}#$perk_value_9##减伤，最多减少#{skill_color}#$perk_value_10##伤害。\n\n每#{risk}#$perk_value_13##点连击使移速加快#{skill_color}#$perk_value_14##，最多加快#{skill_color}#$perk_value_15##。\n近战击杀恢复#{skill_color}#$perk_value_11##的耐力。\n\n初始携带的尸体袋增加#{skill_color}#$perk_value_12##个。",
        -- Gambler
        ["menu_deck10_mrwi_desc"] = "拾取弹药盒使你回复##$perk_value_1##至##$perk_value_2##点血量。\n\n冷却时间为##$perk_value_3##秒，每次拾取弹药盒减少##$perk_value_4##至##$perk_value_5##秒冷却。\n\n若某个弹药盒使冷却归零，会立即触发对应天赋效果并重新开始冷却。\n\n拾取弹药盒时，队友获得正常捡弹量##$perk_value_6##的弹药。\n\n你回答对讲机的速度加快##$perk_value_7##。",
        -- Grinder
        ["menu_deck11_mrwi_desc"] = "身穿#{risk}#防爆弹衣##时，伤害敌人使你在#{skill_color}#$perk_value_2##秒内每秒回复#{skill_color}#$perk_value_1##点血量，最多叠加#{skill_color}#$perk_value_3##层，每#{important_1}#$perk_value_4##秒只能增加一层。\n防爆弹衣的护甲值减少#{important_1}#$perk_value_5##，血量减伤分数减少#{important_1}#$perk_value_8##，灵活性增加#{skill_color}#$perk_value_6##。\n\n#{risk}#提示：哨戒机枪和持续伤害无法叠加回血效果。##\n\n你可以放置#{skill_color}#$perk_value_7##个尸体袋箱。",
        -- Yakuza
        ["menu_deck12_mrwi_desc"] = "你的血量低于##100%##时，血量越少，你杀敌增加的闪避条越多，最多可以达到每击杀一个敌人增加闪避点数的##$perk_value_1##。\n\n你打包尸体和与人质互动的速度加快##$perk_value_2##。",
        -- Ex-Pres
        ["menu_deck13_mrwi_desc"] = "有护甲时，每次击杀都会储存血量，最多储存##$perk_value_1##。\n\n护甲完全耗尽后开始恢复时，回复与储存量相等的血量。\n\n每次击杀的存血量取决于护甲，较重的护甲存血更少。\n\n你和队友威吓的平民，保持被威吓状态的时间延长##$perk_value_2##。",
        -- Maniac
        ["menu_deck14_mrwi_desc"] = "你所造成伤害的##100%##将会转化为狂乱度，狂乱度最多可以叠##$perk_value_1##层。\n\n关于狂乱度：\n每累积##$perk_value_3##点狂乱度，你受到的伤害就减少##$perk_value_2##点。狂乱度每##$perk_value_5##秒减少##$perk_value_4##层。\n\n你和你队友控制的平民趴下的时间延长##$perk_value_6##。",
        -- Anarchist
        ["menu_deck15_mrwi_desc"] = "护甲不再一次性回满，改为周期性恢复，速率相当于每秒##8##点护甲值。较重的护甲每次回复更多，但回复间隔更长。\n\n提示：提高护甲恢复速度的技能与天赋效果，在此牌组下无效。\n\n你和队友威吓的平民，保持被威吓状态的时间延长##$perk_value_1##。",
        -- Biker
        ["menu_deck16_mrwi_desc"] = "未倒地时，你提供#{skill_color}#$perk_value_1##的光环，你和光环内的队友获得凝聚力。\n凝聚力趋向#{skill_color}#$perk_value_2×光环内队员人数##的目标值（包括你自己），低于目标时增加，高于目标时减少，差距越大调整越快。\n每受到#{skill_color}#$perk_value_4##点伤害损失#{important_1}#$perk_value_3##层凝聚力，血量伤害按双倍计算。\n每8层凝聚力使队员移动速度加快#{skill_color}#$perk_value_5##。\n\n#{risk}#提示：多个骑手光环重叠时，采用最高目标值；凝聚力获取速度不叠加。相同卡牌效果不叠加，但任何来源的凝聚力都能享受全部已选效果。##\n\n你打包尸体和与人质互动的速度加快#{skill_color}#$perk_value_6##。",
        -- Kingpin
        ["menu_deck17_mrwi_desc"] = "解锁#{skill_color}#注射器##，替代投掷物使用。\n\n激活后#{skill_color}#$perk_value_2##秒内，将受到或闪避的伤害的#{skill_color}#$perk_value_1##转化为治疗。\n\n#{risk}#提示：用于治疗的闪避伤害，最多按护甲上限计算。##\n\n期间仍会受到伤害。\n\n注射器生效时，移动速度加快#{skill_color}#$perk_value_3##。\n\n冷却时间为#{important_1}#$perk_value_4##秒，每次击杀减少#{skill_color}#$perk_value_5##秒冷却。",
        -- Sicario
        ["menu_deck18_mrwi_desc"] = "处于敌人##$perk_value_1##米范围内时，受到敌人的伤害减少##$perk_value_2##。\n\n每次近战命中增加##$perk_value_3##近战伤害，持续##$perk_value_4##秒或至攻击落空，最多叠加##$perk_value_5##层。\n\n你回路的摄像头失效时间增加##$perk_value_6##秒。",
        -- Stoic
        ["menu_deck19_mrwi_desc"] = "解锁#{skill_color}#酒壶##，替代投掷物使用。\n\n血量受到伤害时，其中#{skill_color}#$perk_value_1##在#{skill_color}#$perk_value_2##秒内以持续伤害形式结算。\n\n使用酒壶立即消除剩余持续伤害。\n\n每次消除持续伤害时，在#{skill_color}#$perk_value_9##秒内回复剩余持续伤害#{skill_color}#$perk_value_3##的血量。\n\n酒壶冷却时间为#{important_1}#$perk_value_4##秒。\n\n失去#{important_1}#$perk_value_5##护甲值，血量上限增加#{skill_color}#$perk_value_6##。\n\n护甲破坏时，受击无敌时间缩短#{important_1}#$perk_value_8##；消除持续伤害后的下一次受击除外。\n#{risk}#提示：闪避无敌时间不受影响。##\n\n你回答对讲机的速度加快#{skill_color}#$perk_value_7##。",
        -- Tag Team
        ["menu_deck20_mrwi_desc"] = "解锁#{skill_color}#电子烟##以供你使用。\n\n要使用电子烟，你需要看向一名没有视野遮挡的#{skill_color}#$perk_value_1##米内的队友并按下使用投掷物的按键标记他。\n\n你和你标记的队友每击杀一名敌人都会为你回复#{skill_color}#$perk_value_2##点血量，并且为你标记的队友回复#{skill_color}#$perk_value_3##点血量。\n\n电子烟的持续时间为#{skill_color}#$perk_value_4##秒，冷却时间为#{important_1}#$perk_value_5##秒。\n\n你回路的摄像头，失效的时间增加##$perk_value_6##秒。",
        -- Hacker
        --["menu_deck21_mrwi_desc"] = "解锁#{skill_color}#便携式ECM干扰器##以供你使用。\n\n游戏中你可以按#{skill_color}#$BTN_ABILITY;##键激活便携式ECM干扰器。\n\n警报响起前使用便携式ECM干扰器会带来电子干扰的效果，所有电子设备都将失效，对讲机也会被延迟，干扰持续#{skill_color}#$perk_value_1##秒。\n\n警报响起后使用便携式ECM干扰器会带来反馈效果，反馈开始时有#{skill_color}#$perk_value_3##的概率使所有半径#{skill_color}#$perk_value_2##米内的敌人失去行动能力，随后每#{skill_color}#$perk_value_4##秒都有#{skill_color}#$perk_value_5##的几率眩晕范围内的敌人，反馈持续#{skill_color}#$perk_value_1##秒。\n\n便携式ECM干扰器每#{important_1}#$perk_value_6##秒的冷却时间可以充能一次$perk_value_8，击杀一名敌人将使冷却时间减少#{skill_color}#$perk_value_7##秒。",
		["menu_deck21_mrwi_desc"] = "解锁#{skill_color}#便携式ECM干扰器##以供你使用。\n\n游戏中你可以按#{skill_color}#$BTN_ABILITY;##键激活便携式ECM干扰器。\n\n警报响起前使用便携式ECM干扰器会带来电子干扰的效果，所有电子设备都将失效，对讲机也会被延迟，干扰持续#{skill_color}#$perk_value_1##秒。\n\n警报响起后使用便携式ECM干扰器会带来反馈效果，反馈开始时有#{skill_color}#$perk_value_3##的概率使所有半径#{skill_color}#$perk_value_2##米内的敌人失去行动能力，随后每#{skill_color}#$perk_value_4##秒都有#{skill_color}#$perk_value_5##的几率眩晕范围内的敌人，反馈持续#{skill_color}#$perk_value_1##秒。\n\n便携式ECM干扰器每#{important_1}#$perk_value_6##秒的冷却时间可以充能一次，击杀一名敌人将使冷却时间减少#{skill_color}#$perk_value_7##秒。",
        -- Leech
        ["menu_deck22_mrwi_desc"] = "解锁#{skill_color}#安瓿##，替代投掷物使用。\n\n激活后回复血量上限的#{skill_color}#$perk_value_1##，#{risk}#禁用闪避##并#{risk}#储存护甲##，持续#{important_1}#$perk_value_2##秒。\n\n血量划分为每格#{skill_color}#$perk_value_3##点，受击扣除一格；击杀#{skill_color}#$perk_value_4##名敌人回复一格，并阻止#{skill_color}#$perk_value_5##秒内的伤害。\n\n效果结束时，取回储存的护甲，以及期间通过靶心等效果获得的额外护甲。\n\n冷却时间为#{important_1}#$perk_value_6##秒。\n\n安瓿未生效时，你或队友每次击杀使你回复#{skill_color}#$perk_value_7##点血量，冷却时间为#{important_1}#$perk_value_8##秒。\n\n你打包尸体和与人质互动的速度加快#{skill_color}#$perk_value_9##。",

        ["menu_deck23_9_desc"] = "天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",

        -- Better Description in Chinese
        ["menu_st_spec_6_desc"] = "骗术师是一个多面手，他和犯罪这个词一样古老。\n\n说真的，骗术师是无所不能的。他能偷会盗、花言巧语，一两句话就能将一个滔天大罪瞒天过海。他一生都以欺骗和犯罪为活。",
        ["menu_st_spec_4_desc"] = "浪人是无声无息的罪犯。各种无声且致命的技巧都是他的招牌。诡计多端的浪人经常被雇佣来做一些见不得人的勾当，比如偷窃，暗杀等等。\n\n诡计多端是浪人的代名词——力量不够，技术来凑。",
        ["menu_st_spec_5_desc"] = "杀手是精通各种杀人手段的行家。对于犯罪团伙来说，杀手一般被雇佣来刺杀敌对团伙的首脑，从而确保自己的统治。",
        ["menu_st_spec_2_desc"] = "肌肉男一般都是受雇于黑帮老大，用最暴力的手段向其他人或帮会传递一些信息的危险人物。他们也是所有犯罪团伙的核心。\n\n当你需要一些暴力手段比如打断腿、敲破脑壳以及其他一些方法来提醒其他人谁才是老大的时候，肌肉男是你的不二选择。",
        ["menu_st_spec_1_desc"] = "领队，有些时候也被称之为头目，是绝大部分犯罪团伙的组织者。领队一般都是带领一些喽啰并听命于犯罪团伙的高层领导，完成领导安排的任务。\n\n当犯罪团伙有某些事情要解决的时候，领队与他的喽啰们确保这些事情解决的干净利落。",
        ["menu_st_spec_3_desc"] = "军械士曾经是军队里的专家。他们的工作主要是维护和升级各类防弹衣和护甲。\n\n任何有野心的犯罪团伙都会有一名军械士来确保所有的团伙成员在进行犯罪活动时得到最佳的保护。",
        ["menu_st_spec_7_desc"] = "窃贼的天生敏捷可不是仅限于溜门撬锁而已。窃贼们潜入中的移动速度都比其他人快上许多。\n\n他们在战斗中更难被击中，对窃贼来说，生存的信条就是避开交战，远走高飞。",
        ["menu_st_spec_10_desc"] = "幸运的本质难以捉摸。古希腊人相信运气是由神赐予的。但是与其说是一种天赋，不如说它是一种能力。这种能力需要你做万全的打算，同时对即将发生的事有一定的计划，才能让你在每一次行动中如有神助。真正的赌徒是无论手里有什么牌都会想方设法打赢的玩家。\n\n赌徒天赋是辅助型天赋之一，虽然任何人都可以让团队赢，但是赌徒可以让团队的胜利更加完美。",
        ["menu_st_spec_8_desc"] = "渗透者一般受雇与政府机构或是大型商业公司，用来刺探机密情报或是获取竞争对手的商业机密。\n\n渗透者是近距离格斗的好手，懂得利用环境来逆转劣势。",
        ["menu_st_spec_9_desc"] = "反社会者是公认最有效率的犯罪者，效率高到大型犯罪团伙都对他另眼相看。\n\n胆大包天，毫无感情且凶狠毒辣使得反社会者经常在最暴力的案件中现身。不知负罪感为何物使得反社会者成为最危险的罪犯。",
        ["menu_st_spec_11_desc"] = "一个典型的冲锋手是属于闷声干实事的那种类型，他们可以控制现场的突发状况并扭转不利局面。\n\n冲锋手顾名思义就是永远冲在最前面，承担最多的那个人。他是那种能对敌人造成大量的伤害同时也能承担大量的伤害的狠角色。",
        ["menu_st_spec_13_desc"] = "前总统帮是最勇敢无畏的帮会之一。一群热爱挑战极限的人们组成了这个帮会。同样的理想使得帮会成员之间亲如手足。\n\n前总统帮的成员们的最高信条是完成尾崎八项挑战，通过完成一系列最高难度的极限挑战来达到自然与天性的平衡。",
        ["menu_st_spec_14_desc"] = "瘾君子是一群不知危险为何物的人物。在勇往直前大杀四方的时候，所有的团队成员都会受到瘾君子的影响而获得一层临时护盾。",
        ["menu_st_spec_15_desc"] = "无政府主义者一直都在与极权统治对抗。他们对国王，女王或总统都嗤之以鼻。无拘无束是他们的座右铭。无政府主义者不相信那些被他们称之为被操纵的真相的东西，他们走自己的非常规路线，用他们自己的方法来完成那些几乎不可能完成的任务。",
        ["menu_st_spec_17_desc"] = "首脑是真正的大亨，大亨中的大亨，所有人都得听命于他。首先你得有钱，有钱就会有权。但是你要记住：在这个世界上，想成大事？你得有种！",
        ["menu_st_spec_18_desc"] = "刺客是每一个贩毒团伙中必不可少的一份子。刺客用最简单的方法来处理最复杂的问题，无论是什么样的情况，刺客都能确保完成任务。",
        ["menu_st_spec_19_desc"] = "你是一面无法被摧毁的墙。意识上的修炼可以使修士轻松面对许多让其他人惊慌失措的局面。佛教徒传授的呼吸控制法和物我两忘的技巧可以让你在最恶劣的环境下生存最长的时间。",
        ["menu_st_spec_20_desc"] = "一个好汉三个帮，好东西需要分享！比如能增强属性的电子烟！让你与你的朋友联系更加紧密，无论是在抢劫银行还是在大杀四方。",
        ["menu_st_spec_16_desc"] = "在世界范围内，飞车党都家喻户晓和臭名远扬。想成为飞车党的一员你必须忠诚且强硬，并且全面遵守飞车党的规定。飞车党是一群冷血且暴力的恶棍，敢于挑战拦在他们路上的一切。",
        ["menu_st_spec_12_desc"] = "极道是世界上最恶名昭著的犯罪团伙。由组长和若头组成的领导层控制着整个组织。极道以严于律己的信条，高度的组织性及遍布全身的文身而广为人知。",
        ["menu_st_spec_21_desc"] = "靠你的聪明才智和得力工具，你只需轻轻一按就能使任何安保系统陷入瘫痪。你永远不会被摄像头或保安发现，但是事情一旦闹大，你也可以轻易骇入敌人的通讯系统，给所有的敌人来一个小小的惊喜。",
        ["menu_st_spec_22_desc"] = "你在战斗中是个有选择的寄生虫，吸收敌人的力量来强化你和你的队友。不过，你对砖厕里的玩意可不屑一顾。你能够发泄你的痛苦并且将这份斗气加强到你的队友身上。",

        -- Blank Perk Deck--
        ["menu_st_spec_0"] = "白板",
        ["menu_st_spec_0_desc"] = "有一种假说曾提出人生来并不具有天生的思想，观念或者意识形态，而这些都是通过后天多样的经历所习得的行为。某种意义上这会让一个人经历巨大的困难，另一种意义上这可以看作一种优势。白板天赋在初期提供的益处并不明显甚至有害于进行劫案，但挑战更大有时意味着回报更大。", -- \n\n完成全部牌组后的效果：\n##-##你购买武器和有利条件的花费减少##60%##。\n##-##你捡起的零散物品的价值提高##30%##。\n##-##你完成劫案获得的经验奖励增加##135%##。\n##-##你结束劫案后翻牌获得稀有物品的概率增加##20%##。",
        ["menu_st_spec_0_desc_short"] = "有一种假说曾提出人生来并不具有天生的思想，观念或者意识形态，而这些都是通过后天多样的经历所习得的行为。某种意义上这会让一个人经历巨大的困难，另一种意义上这可以看作一种优势。白板天赋在初期提供的益处并不明显甚至有害于进行劫案，但挑战更大有时意味着回报更大。",
        ["menu_deck0_1"] = "内应",
        ["menu_deck0_1_desc"] = "你购买武器和有利条件的花费减少##30%##。",
        ["menu_deck0_2"] = "黑市商人",
        ["menu_deck0_2_desc"] = "你购买武器和有利条件的花费额外减少##30%##。",
        ["menu_deck0_3"] = "为钱卖命",
        ["menu_deck0_3_desc"] = "你捡起的零散物品的价值提高##15%##。",
        ["menu_deck0_4"] = "退伍军人节",
        ["menu_deck0_4_desc"] = "你捡起的零散物品的价值额外提高##15%##。",
        ["menu_deck0_5"] = "萌新上路",
        ["menu_deck0_5_desc"] = "你完成劫案获得的经验奖励增加##45%##。",
        ["menu_deck0_6"] = "快速入门",
        ["menu_deck0_6_desc"] = "你完成劫案获得的经验奖励额外增加##45%##。",
        ["menu_deck0_7"] = "神奇博士",
        ["menu_deck0_7_desc"] = "你完成劫案获得的经验奖励再额外增加##45%##。",
        ["menu_deck0_8"] = "四叶草",
        ["menu_deck0_8_desc"] = "你结束劫案后翻牌获得稀有物品的概率增加##10%##。",
        ["menu_deck0_9"] = "幸运挂件",
        ["menu_deck0_9_desc"] = "你结束劫案后翻牌获得稀有物品的概率额外增加##20%##。",

        ["menu_st_spec_00"] = "先天异禀",
        ["menu_st_spec_00_desc"] = "有些人试图论证大脑中存在着天生的本能和知识，所以每个人本质上并不是一张白纸。先天异禀天赋包含每一个银行劫匪都理应具备的基础能力，只为个人所得加成留了部分空间。这种信念会给自己带来各方面的损失。这就是屈服于我们自身原始本能的代价吗？", -- \n\n完成全部牌组后的效果：\n##-##你购买武器和有利条件的花费减少##30%##。\n##-##你捡起的零散物品的价值提高##15%##。\n##-##你完成劫案获得的经验奖励增加##90%##。\n##-##你结束劫案后翻牌获得稀有物品的概率增加##20%##。",
        ["menu_st_spec_00_desc_short"] = "有些人试图论证大脑中存在着天生的本能和知识，所以每个人本质上并不是一张白纸。先天异禀天赋包含每一个银行劫匪都理应具备的基础能力，只为个人所得加成留了部分空间。这种信念会给自己带来各方面的损失。这就是屈服于我们自身原始本能的代价吗？",
        ["menu_deck00_9_desc"] = "你结束劫案后翻牌获得稀有物品的概率增加##20%##。",

        ["rpd_menu_button"] = "重置天赋牌组",
        ["rpd_menu_dialog_title"] = "你确定吗？",
        ["rpd_menu_dialog_text"] = "如果你重置 $perk_deck_name 天赋，你会被返还 $points_to_refund 天赋点。",


        -- 飞鹰空袭、轨道战备等
        ["bm_wpn_prj_hd2offensive_eagle_airstrike"] = "“飞鹰”空袭",
        ["bm_wpn_prj_hd2offensive_eagle_airstrike_desc"] = "发动无目标的榴弹火力网，进行小范围地毯式轰炸。\n\n将战备扔出去后，榴弹会排成一列垂直于你扔出时的朝向从空中落下。\n\n最大数量：#{skill_color}#4##\n使用次数限制：#{skill_color}#无限制##\n冷却时间：#{skill_color}#180##秒",
        ["bm_wpn_prj_hd2offensive_orbital_120mm"] = "轨道120mm高爆弹火力网",
        ["bm_wpn_prj_hd2offensive_orbital_120mm_desc"] = "向小范围区域齐射的火力打击，可以解决集中在一起的敌方单位并留下几滩火焰阻挡敌人的行动。\n\n最大数量：#{skill_color}#1##\n使用次数限制：#{skill_color}#无限制##\n冷却时间：#{skill_color}#360##秒\n持续时间：#{skill_color}#30##秒\n炮弹数量：#{skill_color}#20##个",
        ["bm_wpn_prj_hd2offensive_orbital_gas"] = "轨道毒气攻击",
        ["bm_wpn_prj_hd2offensive_orbital_gas_desc"] = "释放多个腐蚀性气团的射弹，可以使敌人陷入呕吐状态以控制它们的行动并造成少量的持续性伤害。\n\n最大数量：#{skill_color}#2##\n使用次数限制：#{skill_color}#无限制##\n冷却时间：#{skill_color}#150##秒",
        ["bm_wpn_prj_hd2offensive_orbital_precision"] = "轨道精准攻击",
        ["bm_wpn_prj_hd2offensive_orbital_precision_desc"] = "来自异次元的驱逐舰“阿特拉斯”轨道加农炮的一发精准攻击。\n\n最大数量：#{skill_color}#1##\n使用次数限制：#{skill_color}#无限制##\n冷却时间：#{skill_color}#30##秒",
        ["hud_hd2offensive_inbound"] = "即将抵达",
	    ["hud_hd2offensive_impact"] = "下落中",
	    ["hud_hd2offensive_ongoing"] = "进行中",
        ["hud_hd2offensive_m"] = "m",

        --Strings for Lobby Player Info
		["menu_st_spec_24"] = "白板",
		["menu_st_spec_25"] = "先天异禀",
        ["menu_st_spec_26"] = "佣兵",
		["menu_st_spec_27"] = "解放者",
        -- MOD PERK DECKS
        -- OFFYERROCKER'S MERCENARY PERK DECK  --check
        --[[["menu_deck_kmerc_1_desc_sc"] = "Years of battle have made your skin tough. Take greatly reduced damage from heavy hits to your health so that ##no single attack can kill you##.\n\nYou gain ##5%## more health.",
        ["menu_deck_kmerc_3_desc_sc"] = "Stand strong and meet force with force! Gain ##1%## critical chance for every ##20## points of armor you have.\n\nYou gain ##10%## more armor.",
        ["menu_deck_kmerc_5_desc_sc"] = "When your health would become ##0##, it becomes ##1## instead and you gain ##2## seconds of invulnerability.\n\nYou cannot sprint while under the effects of this invulnerability.\nThis effect cannot occur again until you are restored to full health.\n\nYou gain an additional ##5%## more health.",
        ["menu_deck_kmerc_7_desc_sc"] = "The inner layer of your armor is lined with coagulant agents and hemostatic gel. After having armor for at least ##2## seconds, heal health equal to ##1%## of your max armor every ##5## seconds so long as you have armor.",--]]
		["menu_deck_kmerc_title"] = "佣兵",
		["menu_deck_kmerc_desc"] = "这位专家佣兵经过上万种的生存训练，更将上万种消灭敌军的诀窍校记于心。即便是在枪林弹雨之中，专家级别的佣兵也会凭借着可怕的毅力，坚持不懈的精神和强大的意志力杀出一条血路。生存是佣兵的第一法则：当一切结束后，尘埃落定之时，那上百万美元的报酬对一个死人来说又算什么呢？",
		["menu_deck_kmerc_1"] = "伤痕累累",
		["menu_deck_kmerc_3"] = "越战越勇",
		["menu_deck_kmerc_5"] = "冷静片刻",
		["menu_deck_kmerc_7"] = "一线希冀",
		["menu_deck_kmerc_9"] = "至强一面",
		["menu_deck_kmerc_1_desc_sc"] = "敌人对你血量造成的伤害减少。减伤效率会随着你的最大血量提升与敌人伤害的提升而提升。\n\n你获得##5%##的额外血量。",
		["menu_deck_kmerc_3_desc_sc"] = "你每有##5##点最大护甲值，就会获得##1%##的换弹速度加成与##2%##的武器切换速度加成。\n\n你获得##5%##的额外护甲。",
		["menu_deck_kmerc_5_desc_sc"] = "当你的血量降低至##0##，它将会提升至##1##且你将获得##2##秒的无敌时间。\n你在无敌效果的持续时间内不能冲刺。\n该效果在你重新回复满血量之前都无法再次触发。\n\n你再获得##5%##的额外血量。",
		["menu_deck_kmerc_7_desc_sc"] = "在获取护甲至少##2##秒后，只要你有护甲，你就会在每##5##秒获取相当于你最大护甲值的##1%##的治疗量。",
		["menu_deck_kmerc_9_desc_sc"] = "当你受到的伤害使你的血量降低至你血量的##30%##或更低时，你将获取相当于上一击##50%##的伤害量的护甲值。\n该效果冷却##1##秒钟且不会与“冷静片刻”（卡牌5）的无敌效果同时触发。",

        -- OFFYERROCKER'S LIBERATOR PERK DECK
		["bm_tachi"] = "Tachi-2B 急救注射器",
		["bm_tachi_desc"] = "这些注射器含有强效药物和微型机器人的混合物。使用时，注射器里的机器人会进入身体，并迅速修复其注入点周围的任何受损组织。这些特殊变种的注射器还会暂时提升使用者的肾上腺素水平——尤其适合去找到一个不错的掩体，让机器人们得以发挥它们的作用。",
		["menu_deck_liberator_title"] = "解放者",
		["menu_deck_liberator_desc"] = "解放者有着悠久的历史，他们通常以数字文档的形式“回收”政府和企业的财物。由于缺乏斗争的经验，解放者时常需要停下来调整一下自己的状态，但是这并不妨碍他们继续与那些坐在钢铁王座之端的暴君作斗争。",
		["menu_deck_liberator_1"] = "生存捷径",
		["menu_deck_liberator_3"] = "预先干扰",
		["menu_deck_liberator_5"] = "缺乏经验",
		["menu_deck_liberator_7"] = "问题实体",
		["menu_deck_liberator_9"] = "新兴力量",
		["menu_deck_liberator_1_desc_sc"] = "解锁##急救注射器##以供你使用。注射器会使用你的投掷物栏。使用急救注射器将立即回复##15##点耐力，并在接下来的##6##秒内每秒回复##1##点血量，玩家受到对血量的伤害后，将会在下一次回血时回复这两次回血间隔中损失的血量，随后停止后续的血量回复。\n注射器每##30##秒充能##1##次，每次击杀可以减少冷却时间##1##秒。\n\n你的闪避点数增加##5##。",
		["menu_deck_liberator_3_desc_sc"] = "急救注射器的回血效果延长##2##秒，\n\n回血效果因被打断而停止后，在剩余的持续时间内，你将获得##15%##的伤害抗性。",
		["menu_deck_liberator_5_desc_sc"] = "使用急救注射器将额外回复##15##点体力且每秒的血量回复点数额外增加##1##。\n\n你的闪避点数额外增加##5##。",
		["menu_deck_liberator_7_desc_sc"] = "你的血量提升##10%##。\n\n急救注射器的回血效果额外延长##2##秒。",
		["menu_deck_liberator_9_desc_sc"] = "使用急救注射器时每秒的血量回复点数额外增加##1##。\n\n你的闪避点数再额外增加##5##。"

        --[[ Original Blank Perk Deck--
        ["menu_st_spec_0"] = "空白天赋",    
        ["menu_st_spec_0_desc"] = "这个天赋没有任何增益",
        ["menu_st_spec_00"] = "通用天赋",       
        ["menu_st_spec_00_desc"] = "这个天赋只有所有天赋共同拥有的牌组的效果",
        ["menu_deck0_1"] = "",
        ["menu_deck0_1_desc"] = "",     --]]
    
        ,
        -- V14: dev-64bit localization additions.
        ["menu_deck6_1"] = "被捕",
        ["menu_deck6_5_short_sc"] = "近战击杀回复#{skill_color}#$perk_value_1##点血量，并恢复#{skill_color}#$perk_value_2##的耐力。\n\n你的撬锁速度加快#{skill_color}#$perk_value_3##。",
        ["menu_deck6_7_short_sc"] = "击杀#{risk}#$perk_value_1##米内的敌人回复#{skill_color}#$perk_value_2##点护甲值，近战击杀的回复量翻倍。\n\n你的闪避点数额外增加#{skill_color}#$perk_value_3##。",
        ["menu_deck6_9"] = "释放",
        ["menu_deck6_9_short_sc"] = "击杀#{risk}#$perk_value_1##米内的敌人，有#{skill_color}#$perk_value_2##的概率使你周围#{skill_color}#$perk_value_3##米内的敌人恐慌；近战击杀的概率翻倍。\n\n恐慌会使敌人短暂地失去行动能力。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加#{skill_color}#10%##。",
        ["menu_deck1_1_desc_sc"] = "你的血量上限增加#{skill_color}#$perk_value_1##。\n\n你的闪避点数增加#{skill_color}#$perk_value_2##。",
        ["menu_deck8_1"] = "侦察",
        ["menu_deck8_3"] = "优先目标",
        ["menu_deck8_5"] = "洞察",
        ["menu_deck8_7"] = "审讯",
        ["menu_deck8_9"] = "报点",
        ["menu_deck9_richard"] = "理查德",
        ["menu_deck9_richard_desc_sc"] = "没有额外效果。",
        ["menu_deck9_tony"] = "托尼",
        ["menu_deck9_tony_desc_sc"] = "#{skill_color}#拳头##的伤害增加#{skill_color}#$perk_value_1##。\n\n#{risk}#队长和VIP目标##受到的#{risk}#拳头##伤害减少#{important_1}#$perk_value_9##。\n#{risk}#“过量”的击杀回闪避和“决战”的击杀恐慌##效果减弱#{important_1}#33%##。\n连击上限减少#{important_1}#$perk_value_6##。\n连击衰减倒计时缩短#{important_1}#$perk_value_7##秒。\n受到血量伤害时，额外损失#{important_1}#$perk_value_5##点连击。\n总弹药量减少#{important_1}#$perk_value_2##，捡弹量减少#{important_1}#$perk_value_3##。",
        ["menu_deck9_aubrey"] = "奥布里",
        ["menu_deck9_aubrey_desc_sc"] = "非近战直接伤害击杀也能增加连击，基础收益为#{skill_color}#$perk_value_1##点。\n\n这类击杀只能为已生效的连击衰减倒计时增加#{risk}#$perk_value_2##秒。\n#{risk}#爆炸和持续伤害击杀###{important_1}#不再刷新连击衰减倒计时##。",
        ["menu_deck9_rufus"] = "鲁弗斯",
        ["menu_deck9_rufus_desc_sc"] = "每#{risk}#$perk_value_2##点连击提供的减伤改为#{skill_color}#$perk_value_1##，最多减少#{skill_color}#$perk_value_3##伤害。\n\n受到血量伤害时，额外损失#{important_1}#$perk_value_4##点连击。#{risk}#“过量”的击杀回闪避##效果减弱#{important_1}#50%##。",
        ["menu_deck9_zack"] = "扎克",
        ["menu_deck9_zack_desc_sc"] = "连击衰减倒计时延长#{skill_color}#$perk_value_1##秒；每次衰减的连击损失增加#{important_1}#$perk_value_2##点。",
        ["menu_deck9_rick"] = "里克",
        ["menu_deck9_rick_desc_sc"] = "近战击杀的基础连击收益改为#{skill_color}#$perk_value_1##点；连击上限减少#{important_1}#$perk_value_2##，特殊敌人的击杀收益倍率降低。",
        ["menu_deck9_brandon"] = "布兰登",
        ["menu_deck9_brandon_desc_sc"] = "每#{risk}#$perk_value_2##点连击提供的移速加成改为#{skill_color}#$perk_value_1##，最多加快#{skill_color}#$perk_value_3##。\n\n连击衰减倒计时缩短#{important_1}#$perk_value_4##秒。",
        ["menu_deck9_earl"] = "厄尔",
        ["menu_deck9_earl_desc_sc"] = "受到血量伤害时，连击损失改为#{skill_color}#0##点。\n\n#{risk}#“干净利落”的治疗##效果减弱#{important_1}#50%##。\n倒地时连击归#{important_1}#0##。",
        ["menu_deck9_tonyr"] = "托尼的复仇",
        ["menu_deck9_tonyr_desc_sc"] = "#{skill_color}#指虎##的伤害增加#{skill_color}#$perk_value_1##。\n\n#{risk}#队长和VIP目标##受到的#{risk}#指虎##伤害减少#{important_1}#$perk_value_9##。\n#{risk}#“过量”的击杀回闪避和“决战”的击杀恐慌##效果减弱#{important_1}#66%##。\n连击上限减少#{important_1}#$perk_value_6##。\n连击衰减倒计时缩短#{important_1}#$perk_value_7##秒，每次衰减的损失增加#{important_1}#$perk_value_8##点。\n受到血量伤害时，额外损失#{important_1}#$perk_value_5##点连击。\n总弹药量减少#{important_1}#$perk_value_2##，捡弹量减少#{important_1}#$perk_value_3##。",
        ["menu_deck9_mark"] = "马克",
        ["menu_deck9_mark_desc_sc"] = "将#{risk}#“过量”的击杀回闪避##改为#{skill_color}#加快护甲恢复##。\n\n每#{risk}#$perk_value_1##点连击使护甲恢复速度加快#{skill_color}#$perk_value_2##，最多加快#{skill_color}#$perk_value_3##。\n\n#{risk}#“危急情形”的移速加成##和#{risk}#“干净利落”的近战击杀回耐力##效果#{important_1}#移除##。",
        ["menu_deck9_swan"] = "亚历克斯与阿什",
        ["menu_deck9_swan_desc_sc"] = "交替进行近战和非近战击杀时，基础连击收益改为#{skill_color}#$perk_value_1##点；#{risk}#连续采用相同方式击杀只会刷新连击衰减倒计时##。\n\n#{risk}#“过量”的击杀回闪避##效果#{important_1}#不再获得近战击杀加成##。",
        ["menu_deck9_corey"] = "科里",
        ["menu_deck9_corey_desc_sc"] = "修改#{risk}#“过量”的击杀回闪避##：每#{risk}#$perk_value_2##点连击，使闪避条增加闪避点数的#{skill_color}#$perk_value_1##，最多增加#{skill_color}#$perk_value_3##。近战击杀的增量提高#{skill_color}#$perk_value_5##。\n\n受到血量伤害时，额外损失#{important_1}#$perk_value_4##点连击。\n#{risk}#“决战”的击杀恐慌##效果#{important_1}#不再获得近战击杀加成##。",
        ["menu_deck18_1"] = "无形之影",
        ["menu_deck18_3"] = "灵巧之盾",
        ["menu_deck18_7"] = "抽搐",
        ["menu_deck18_9"] = "生命汲取",
        ["menu_deck16_1_short_sc"] = "队员获得凝聚力，靠近队友时逐渐增加，远离队友或受到伤害时减少。凝聚力带来的效果由所选卡牌决定。",
        ["menu_deck16_1_1_sc"] = "团结一致！",
        ["menu_deck16_1_1_desc_sc"] = "队员每拥有8层凝聚力，获得的治疗效果增强#{skill_color}#$perk_value_1##。",
        ["menu_deck16_1_2_sc"] = "节约弹药！",
        ["menu_deck16_1_2_desc_sc"] = "队员每拥有8层凝聚力，从弹药盒获得的弹药增加#{skill_color}#$perk_value_1##。",
        ["menu_deck16_3_1_sc"] = "以身作则！",
        ["menu_deck16_3_1_desc_sc"] = "靠近队友时获取的凝聚力增加#{skill_color}#$perk_value_1##。\n远离队友或倒地时损失的凝聚力增加#{important_1}#$perk_value_2##。",
        ["menu_deck16_3_2_sc"] = "坚守阵线！",
        ["menu_deck16_3_2_desc_sc"] = "靠近队友时获取的凝聚力减少#{important_1}#$perk_value_1##。\n远离队友或倒地时损失的凝聚力减少#{skill_color}#$perk_value_2##。",
        ["menu_deck16_3_3_sc"] = "常规战术！",
        ["menu_deck16_3_3_desc_sc"] = "没有额外效果。",
        ["menu_deck16_5_1_sc"] = "保持移动！",
        ["menu_deck16_5_1_desc_sc"] = "队员每拥有8层凝聚力，移动速度加快#{skill_color}#$perk_value_1##。",
        ["menu_deck16_5_2_sc"] = "打了就跑！",
        ["menu_deck16_5_2_desc_sc"] = "队员每拥有8层凝聚力，换弹速度加快#{skill_color}#$perk_value_1##。",
        ["menu_deck16_7_1_sc"] = "重返战场！",
        ["menu_deck16_7_1_desc_sc"] = "被救起时，获得#{skill_color}#$perk_value_1##层凝聚力。",
        ["menu_deck16_7_2_sc"] = "各尽其责！",
        ["menu_deck16_7_2_desc_sc"] = "你每击杀#{skill_color}#$perk_value_2##名敌人，为自己和附近队友提供#{skill_color}#$perk_value_1##层凝聚力。\n多名骑手选择此卡牌时，效果可以叠加。\n\n#{risk}#提示：通过此方式获得的凝聚力无法超过队员通常应趋向的目标值。##",
        ["menu_deck16_7_2_short_sc"] = "你每击杀#{skill_color}#$perk_value_2##名敌人，为自己和附近队友提供#{skill_color}#$perk_value_1##层凝聚力。",
        ["menu_deck16_9_1_sc"] = "寸步不让！",
        ["menu_deck16_9_1_desc_sc"] = "队员改为每受到#{skill_color}#$perk_value_1##点伤害才损失凝聚力。\n此外，每拥有8层凝聚力，就每$perk_value_3秒回复#{skill_color}#$perk_value_2##点血量。",
        ["menu_deck16_9_2_sc"] = "屹立不倒！",
        ["menu_deck16_9_2_desc_sc"] = "队员每拥有8层凝聚力，护甲恢复速度加快#{skill_color}#$perk_value_1##，并获得#{skill_color}#$perk_value_2##的额外护甲值。\n\n#{risk}#提示：额外护甲按基础护甲值计算，并在斯多葛“美德”（卡牌1）等其它护甲倍率之前加入。##",
        ["menu_deck16_9_2_short_sc"] = "队员每拥有8层凝聚力，护甲恢复速度加快#{skill_color}#$perk_value_1##，并获得#{skill_color}#$perk_value_2##的额外护甲值。",
        ["menu_deck16_9_3_sc"] = "继续前进！",
        ["menu_deck16_9_3_desc_sc"] = "队员每拥有8层凝聚力，耐力恢复速度加快#{skill_color}#$perk_value_1##。\n此外，“保持移动！”（卡牌5选项1）和“打了就跑！”（卡牌5选项2）的效果增强#{skill_color}#$perk_value_2##。",
        ["menu_deck16_9_4_sc"] = "乘胜追击！",
        ["menu_deck16_9_4_desc_sc"] = "队员自身或附近队友每击杀#{skill_color}#$perk_value_2##名敌人，就获得#{skill_color}#$perk_value_1##层凝聚力。\n每位队员的击杀数独立计算。\n\n与“各尽其责！”（卡牌7选项2）不同，此效果可以超过凝聚力通常应趋向的目标值。",
        ["menu_deck16_9_4_short_sc"] = "队员自身或附近队友每击杀#{skill_color}#$perk_value_2##名敌人，就获得#{skill_color}#$perk_value_1##层凝聚力。",
    })
    

    if MetroLine_BodyExpert_Convert then
        LocalizationManager:add_localized_strings({
            ["menu_body_expertise_beta_desc_sc"] = "掌握: #{risk}#$basic##\n冲锋枪和轻重机枪可以#{skill_color}#穿透护甲##造成#{skill_color}#$skill_value_b2##的伤害。\n\n不能穿甲的武器都能#{skill_color}#穿透护甲##造成#{skill_color}#$skill_value_b1##的伤害，能穿甲的穿透护甲造成的伤害百分比增加#{skill_color}#$skill_value_b1##，最多增加至#{skill_color}#100%##。\n\n专精: #{risk}#$pro##\n使用#{skill_color}#连发射击##的冲锋枪和轻重机枪在连续射击时，每杀一名敌人就增加#{skill_color}#$skill_value_p2##的伤害，最多加至#{skill_color}#$skill_value_p3##，每停止射击#{skill_color}#$skill_value_p1##秒后丢失#{skill_color}#$skill_value_Metro_lost_damage_stack##的效果。\n\n这些武器在连续射击敌人身体时还会附带#{skill_color}#$skill_value_Metro_base_damage##的原定爆头伤害，每杀一名敌人就多加#{skill_color}#$skill_value_Metro_damage_increased##的效果，最多加至#{skill_color}#$skill_value_Metro_max_damage##，每停止射击#{skill_color}#$skill_value_Metro_reset_time##秒后丢失#{skill_color}#$skill_value_Metro_reset_stack##的效果。"
        })
    end

    if Counter_Strike_Revert then --近战反击，以及它的彩蛋文本...
	
		LocalizationManager:add_localized_strings({
			["menu_drop_soap_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在能通过按住#{skill_color}#[近战键]##在近战武器蓄力时#{skill_color}#反击幻影特工的飞踢与冲刺踢并将其击倒，且可以反击盾兵的盾击##。\n\n幻影特工的飞踢和泰瑟警察的电击使你倒地造成的伤害减少#{skill_color}#20%##\n\n#{important_1}#提示：泰坦盾和冬队盾的盾击无法被反击##。\n\n专精: #{risk}#$pro##\n你手持近战武器时受到来自远程武器的伤害减少#{skill_color}#10%##。\n\n幻影特工的飞踢和泰瑟警察的电击使你倒地造成的伤害额外减少#{skill_color}#30%##。",
		})
	
		if not easterless then
			local butt = math.rand(1)
			local frame = 0.01
			if Month == "4" and Day == "1" then
				frame = 1
			end
			if butt <= frame then
				LocalizationManager:add_localized_strings({
					["menu_drop_soap_beta_desc_sc"] = "掌握: #{risk}#$basic##\n你现在能通过按住#{skill_color}#[近战键]##在近战武器蓄力时#{skill_color}#反击##幻影特工的#{risk}#RIDER-KICK##与冲刺踢并将其击倒，且#{skill_color}#可以反击盾兵的肘击##。\n\n幻影特工的#{risk}#RIDER-KICK##和泰瑟警察的电击使你倒地造成的伤害减少#{skill_color}#20%##\n\n#{important_1}#提示：对于泰坦盾和冬队盾，只有他们肘你的份儿##。\n\n专精: #{risk}#$pro##\n你手持近战武器时受到来自远程武器的伤害减少#{skill_color}#10%##。\n\n幻影特工的#{risk}#RIDER-KICK##和泰瑟警察的电击使你倒地造成的伤害额外减少#{skill_color}#30%##。",
					["bm_wskn_famas_hypno"] = "巴适之鹰",
					["menu_st_spec_23"] = "瑞典蠢驴",
					["menu_st_spec_23_desc"] = "谁抄袭一堆MOD当DLC卖？谁的BUG的修了一个又一个，还是没修完？谁的游戏闪退成为日常？\n\n\n#{important_1}#只有我——Overkill。##\n\n\n",
					["menu_difficulty_sm_wish"] = "钢铁之路",
					["menu_risk_sm_wish"] = "钢铁之路，为那些掌控了秘密诀窍并寻求挑战的人而准备。"
				})
			end
		end
		
    end

    --[[if ViNight_PECM then --我相信恢复的新代码会让这些数据自动填上去...
        LocalizationManager:add_localized_strings({
            --Hacker itself
            ["menu_deck21_1_desc_sc"] = "解锁##便携式ECM干扰器##以供你使用。\n\n游戏中你可以按##$BTN_ABILITY;##键激活便携式ECM干扰器。\n\n警报响起前使用便携式ECM干扰器会带来电子干扰的效果，所有电子设备都将失效，对讲机也会被延迟，干扰持续##1.5##秒。\n\n警报响起后使用便携式ECM干扰器会带来反馈效果，反馈开始时必定使所有半径##12##米内的敌人失去行动能力，随后每##0.3##秒都有##60%##的几率眩晕范围内的敌人，反馈持续##1.5##秒。\n\n便携式ECM干扰器每##25##秒的冷却时间可以充能一次，最多有##6##次充能，击杀一名敌人将使冷却时间减少##0.5##秒。",
            ["menu_deck21_5_desc_sc"] = "便携式ECM干扰器的反馈生效时，击杀一名敌人将为你回复##8##点血量。",
            --Copycat
            ["menu_deck21_mrwi_desc"] = "解锁##便携式ECM干扰器##以供你使用。\n\n游戏中你可以按##$BTN_ABILITY;##键激活便携式ECM干扰器。\n\n警报响起前使用便携式ECM干扰器会带来电子干扰的效果，所有电子设备都将失效，对讲机也会被延迟，干扰持续##1.5##秒。\n\n警报响起后使用便携式ECM干扰器会带来反馈效果，反馈开始时必定使所有半径##12##米内的敌人失去行动能力，随后每##0.3##秒都有##60%##的几率眩晕范围内的敌人，反馈持续##1.5##秒。\n\n便携式ECM干扰器每##25##秒的冷却时间可以充能一次，最多有##6##次充能，击杀一名敌人将使冷却时间减少##0.5##秒。"
        })
    end]]

    --hecu--
    --[[local get_steam_id = Steam:userid()
    if get_steam_id and get_steam_id == '76561198917228747' then
        LocalizationManager:add_localized_strings({
            ["menu_deck9_3_desc_sc"] = "击杀一名敌人将为你回复##20##点护甲值。\n\n该效果的冷却时间为##5##秒，每击杀一名敌人可使冷却时间减少##0.5##秒，近战击杀将额外减少##1.5##秒。\n\n如果某次杀敌把冷却时间减少到0，那么该效果会立刻触发，然后再次进入冷却。\n\n你的闪避点数增加##5##。",
            ["menu_deck9_5_desc_sc"] = "使用近战武器击杀一名敌人将为你回复##2%##的血量。\n\n这与“##危急情形##”（牌组三）同时计算冷却。\n\n你初始携带的尸体袋数量增加##1##。",
            ["menu_deck9_9_desc_sc"] = "击杀一名距你##18##米内的敌人将有##25%##的几率在附近##12##米的敌人中##散播恐慌##，若是近战击杀则概率额外增加##25%##，恐慌会使敌人短暂地失去行动能力。\n\n这与“##危急情形##”（牌组三）同时计算冷却。\n\n天赋牌组完成奖励：你结束劫案后翻牌获得稀有物品的概率增加##10%##"
        })
    end--]]

end)


-- Retain the upstream probability and April 1 condition for the pattern-name easter egg.
Hooks:Add("LocalizationManagerPostInit", "CSF_V14_Pattern_EasterEgg", function(loc)
    local chance = Month == "4" and Day == "1" and 1 or 0.02
    if not easterless and math.rand(1) <= chance then
        loc:add_localized_strings({
            ["menu_pattern_scale_small"] = "正义",
            ["menu_pattern_scale_medium"] = "尊享",
            ["menu_pattern_scale_large"] = "真理",
        })
    end
end)
