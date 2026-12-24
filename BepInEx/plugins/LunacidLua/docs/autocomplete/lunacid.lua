---@meta
-- Made from the game. Only for autocomplete, nothing here runs.

---@class Ach_On_Enable : MonoBehaviour
Ach_On_Enable = {}
function Ach_On_Enable:Start() end
function Ach_On_Enable:Update() end

---@class Act_Button_scr : MonoBehaviour
---@field other GameObject
---@field near boolean
---@field once boolean
---@field PreAct number
---@field toggle_other boolean
Act_Button_scr = {}
function Act_Button_scr:OnTriggerEnter() end
function Act_Button_scr:OnTriggerExit() end
function Act_Button_scr:ACT() end
function Act_Button_scr:Update() end

---@class ACT_Group : MonoBehaviour
---@field Group GameObject[]
---@field ACTIVE boolean
ACT_Group = {}
function ACT_Group:OnEnable() end

---@class Act_on_trig : MonoBehaviour
---@field ACT GameObject
Act_on_trig = {}
---@param other Collider
function Act_on_trig:OnTriggerEnter(other) end

---@class Act_other_scr : MonoBehaviour
---@field delay number
---@field other GameObject
---@field Kill_self boolean
Act_other_scr = {}
function Act_other_scr:Start() end
function Act_other_scr:Update() end

---@class ACT_RAND : MonoBehaviour
---@field Min number
---@field Max number
---@field OBJS GameObject[]
ACT_RAND = {}
function ACT_RAND:Start() end

---@class ACT_when_off : MonoBehaviour
---@field Destroy boolean
---@field TARGET GameObject
---@field ACT GameObject
ACT_when_off = {}
function ACT_when_off:Update() end

---@class ActWhenObjsOff : MonoBehaviour
---@field Objects GameObject[]
---@field ActTarget GameObject
ActWhenObjsOff = {}
function ActWhenObjsOff:FixedUpdate() end

---@class ActWithRepeating : MonoBehaviour
---@field ACT GameObject
---@field KILL GameObject
ActWithRepeating = {}
function ActWithRepeating:OnEnable() end

---@class AddShopItem : MonoBehaviour
---@field SHOP Shop_Inventory
---@field ITEM Shop_Inventory.INV_ITEMS
AddShopItem = {}
function AddShopItem:OnEnable() end

---@class AddShopItem.INV_ITEMS
---@field item string
---@field alt_name string
---@field OBJ GameObject
---@field count number
---@field cost number
---@field saved_slot number
---@field type number
---@field Model GameObject
AddShopItem.INV_ITEMS = {}

---@class Adjust_Player_Stats : MonoBehaviour
---@field CON CONTROL
---@field Life number
---@field Force Vector3
---@field EffectSkills boolean
---@field jump number
---@field speed number
---@field delay number
Adjust_Player_Stats = {}
function Adjust_Player_Stats:OnEnable() end
---@return IEnumerator
function Adjust_Player_Stats:GO() end
function Adjust_Player_Stats:OnDestroy() end

---@class Advanced_AI : MonoBehaviour
---@field agent NavMeshAgent
---@field Attack_Target Transform
---@field tracking number
---@field moving_speed number
---@field speed number
---@field EYE Transform
---@field player Transform
---@field hit RaycastHit
---@field distance number
---@field give_up_time number
---@field initial_pos Vector3
---@field re_pos Vector3
---@field busy_time number
---@field Mask LayerMask
---@field STATS NPC_stats
---@field sight number
---@field see_player boolean
---@field not_moving string
---@field moving string
Advanced_AI = {}
function Advanced_AI:OnEnable() end
---@return IEnumerator
function Advanced_AI:Attack() end
---@param overrule number
function Advanced_AI:FindTarget(overrule) end
function Advanced_AI:Update() end

---@class Aestheticcc_scr : MonoBehaviour
---@field Styles PostProcessProfile[]
---@field FOG_PLANE GameObject
---@field CurrentStyle number
---@field CurrectAspectRatio number
---@field PX PixelNostalgia
Aestheticcc_scr = {}
function Aestheticcc_scr:OnEnable() end
---@param distance number
function Aestheticcc_scr:ChangeDraw(distance) end
function Aestheticcc_scr:ChangePixelNose() end
---@return IEnumerator
function Aestheticcc_scr:SpawnPIX() end
---@param newStyle number
function Aestheticcc_scr:ChangeStyle(newStyle) end

---@class AfterForce : MonoBehaviour
---@field Rigi Rigidbody
---@field FORCE Vector3
---@field local boolean
---@field Randy Vector2
AfterForce = {}
function AfterForce:OnEnable() end

---@class AI_adjust_move : MonoBehaviour
---@field AI AI_simple
---@field which number
---@field chance number
AI_adjust_move = {}
function AI_adjust_move:OnEnable() end

---@class AI_companion : MonoBehaviour
---@field CURRENT_AI_TARGET AI_simple
---@field CON CONTROL
---@field HURTS Damage_Trigger[]
---@field PL Transform
---@field NormalSpeed number
---@field health_drain number
---@field mana_reliant_drain number
---@field Agent NavMeshAgent
---@field Animate Animation
---@field ABH AI_companion.Behavious[]
---@field sight number
---@field health_max number
---@field health number
---@field Masky LayerMask
---@field Target Transform
---@field tracking number
---@field backing number
---@field tracking_target number
---@field Stamina Vector2
---@field busy_time number
---@field aggro_run_speed number
---@field aggro_dist number
---@field min_dist number
---@field moving_anims AnimationClip[]
---@field moving_ani string
---@field not_moving_ani string
---@field attack_move_speed number
---@field CHECK Coroutine
---@field state number
---@field HUNT_POS HuntPOS_Place
---@field Dead string
---@field HUNT_BACKUP GameObject
---@field MAX_DIST_FROM_PL number
---@field OLD_POS Vector3
---@field FixMinDistance boolean
AI_companion = {}
---@return IEnumerator
function AI_companion:DistCheck() end
function AI_companion:Start() end
function AI_companion:FIXHunt() end
function AI_companion:FollowPL() end
---@return IEnumerator
function AI_companion:CHECK_FOR_AI() end
---@param damage number
function AI_companion:HURT(damage) end
function AI_companion:Die() end
---@return IEnumerator
function AI_companion:Track() end
function AI_companion:Update() end
---@return IEnumerator
function AI_companion:Drain() end
function AI_companion:Alert() end
function AI_companion:TryAttack() end
---@param which number
function AI_companion:Run_Aggro(which) end
---@param spd number
function AI_companion:SetMovinSpeed(spd) end
function AI_companion:FixMinDist() end

---@class AI_companion.Behavious
---@field name string
---@field accuracy number
---@field stamina_cost number
---@field speed_adjust number
---@field Retreat number
---@field DoneOnRetreat boolean
---@field anim AnimationClip
---@field anim_speed number
---@field length number
---@field Dist Vector2
---@field Chance Vector2
---@field Cool Vector2
AI_companion.Behavious = {}

---@class AI_feet : MonoBehaviour
---@field FOOT GameObject
---@field OLD Vector3
---@field leg_length number
AI_feet = {}
function AI_feet:Step() end
function AI_feet:Update() end

---@class AI_NEST : MonoBehaviour
---@field Active_Members AI_simple[]
AI_NEST = {}
function AI_NEST:AlertMemebers() end

---@class AI_Nest_Spawner : MonoBehaviour
---@field Min_NPCs number
---@field Min_Dist number
---@field rand_chance number
---@field PL GameObject
---@field BAR NPC_Bar
---@field SpawnPoints Transform[]
---@field NPCS GameObject[]
---@field ActiveNPCs GameObject[]
---@field Active number
AI_Nest_Spawner = {}
function AI_Nest_Spawner:Start() end
---@param SP number
function AI_Nest_Spawner:Spawn(SP) end
---@return IEnumerator
function AI_Nest_Spawner:Check() end

---@class AI_simple : MonoBehaviour
---@field DEV boolean
---@field BAR NPC_Bar
---@field Processing_Range number
---@field FORGOR_DIST number
---@field Level number
---@field SpawnPoint Vector3
---@field Aggressive boolean
---@field Agent NavMeshAgent
---@field Animate Animation
---@field Current_BH number
---@field HasIdle boolean
---@field NoRupt boolean
---@field Alerted boolean
---@field PBH AI_simple.Peacefull_Behaviours[]
---@field ABH AI_simple.Alerted_Behavious[]
---@field Dead string
---@field sight number
---@field sight_cone number
---@field health_max number
---@field health number
---@field Masky LayerMask
---@field DOCILE boolean
---@field UNDETH boolean
---@field Player Transform
---@field HUNT_POS HuntPOS_Place
---@field BackPOS Transform
---@field Target Transform
---@field tracking number
---@field backing number
---@field tracking_target number
---@field Stamina Vector2
---@field busy_time number
---@field aggro_run_speed number
---@field aggro_dist number
---@field min_dist number
---@field moving_anims AnimationClip[]
---@field hurt_anim AnimationClip
---@field moving_ani string
---@field not_moving_ani string
---@field attack_move_speed number
---@field NEST AI_NEST
---@field alert_nest boolean
---@field CHECK Coroutine
---@field state number
---@field freez_spd number
---@field no_xp boolean
---@field Gore BossGore
---@field NoFreeze boolean
---@field EnableFix boolean
---@field CanCatalog boolean
AI_simple = {}
function AI_simple:Start() end
function AI_simple:OnEnable() end
---@return IEnumerator
function AI_simple:CHECK_FOR_AI() end
function AI_simple:FoundPlayer() end
function AI_simple:Freeze() end
---@return IEnumerator
function AI_simple:Thaw() end
function AI_simple:UnFreeze() end
function AI_simple:Forget() end
function AI_simple:Die() end
function AI_simple:Flinch() end
---@param damage number
---@param P Vector3
function AI_simple:ExtraFlinch(damage, P) end
---@param damage number
function AI_simple:Hurt(damage) end
---@param dist number
---@param normal boolean
function AI_simple:NewWanderPOS(dist, normal) end
---@param spd number
function AI_simple:SetMovinSpeed(spd) end
---@param wait number
---@return IEnumerator
function AI_simple:TryPBH(wait) end
function AI_simple:TryAttack() end
---@return IEnumerator
function AI_simple:Looky() end
---@return IEnumerator
function AI_simple:Track() end
function AI_simple:Look() end
function AI_simple:Alert() end
function AI_simple:Update() end
---@param which number
function AI_simple:Run(which) end
---@param which number
function AI_simple:Run_Aggro(which) end

---@class AI_simple.Peacefull_Behaviours
---@field name string
---@field wander boolean
---@field wander_dist number
---@field speed number
---@field anim_speed number
---@field length number
---@field length_rand Vector2
---@field anim AnimationClip
---@field Chance Vector2
AI_simple.Peacefull_Behaviours = {}

---@class AI_simple.Alerted_Behavious
---@field name string
---@field accuracy number
---@field stamina_cost number
---@field speed_adjust number
---@field Retreat number
---@field NoInterrupt boolean
---@field DoneOnRetreat boolean
---@field anim AnimationClip
---@field anim_speed number
---@field length number
---@field Dist Vector2
---@field Chance Vector2
---@field Cool Vector2
---@field Reliant_Parts OBJ_HEALTH[]
AI_simple.Alerted_Behavious = {}

---@class AI_Use_Move : MonoBehaviour
---@field AI AI_simple
---@field which number
---@field delay number
AI_Use_Move = {}
function AI_Use_Move:OnEnable() end
---@return IEnumerator
function AI_Use_Move:Delay() end

---@class Alert_Trig : MonoBehaviour
---@field AI AI_simple
---@field EnableTrig boolean
Alert_Trig = {}
function Alert_Trig:OnEnable() end
---@param other Collider
function Alert_Trig:OnTriggerEnter(other) end

---@class AlertOther : MonoBehaviour
---@field NPCS AI_simple[]
---@field dist number
AlertOther = {}
function AlertOther:OnEnable() end

---@class Alki : MonoBehaviour
---@field CON CONTROL
---@field Recipes Alki.Recipe[]
---@field Valid_Recipes Alki.Recipe[]
---@field ACCEPT string[]
---@field MATS string[]
---@field current_0 string
---@field current_1 number
---@field current_2 number
---@field current_3 number
---@field has_made string
Alki = {}
function Alki:OnEnable() end
function Alki:Reset() end
function Alki:CheckRec() end
---@param which number
---@param value number
function Alki:Set(which, value) end
---@param add string
function Alki:ADD_ACCEPT(add) end
---@return boolean
function Alki:FORGE() end
---@param check string
---@return boolean
function Alki:REMOVE(check) end
function Alki:POP_LIST() end

---@class Alki.Recipe
---@field name string
---@field des string
---@field unlocked number
---@field need_1 number
---@field need_2 number
---@field need_3 number
---@field SPAWN GameObject
Alki.Recipe = {}

---@class Alpha_Dist : MonoBehaviour
---@field MAT Material
---@field COL1 Color
---@field COL2 Color
---@field DIST Vector2
Alpha_Dist = {}
function Alpha_Dist:Start() end
function Alpha_Dist:FixedUpdate() end

---@class Analyz_NPC : MonoBehaviour
---@field NORMAL_MULT number
---@field FIRE_MULT number
---@field ICE_MULT number
---@field POISON_MULT number
---@field LIGHT_MULT number
---@field DARK_MULT number
---@field NPC_NAME string
---@field NPC_H number
---@field COM boolean
---@field best number
---@field PAPPY POP_text_scr
---@field CON CONTROL
Analyz_NPC = {}
function Analyz_NPC:Start() end
---@param NPC GameObject
function Analyz_NPC:Analysis(NPC) end
---@param other Collider
function Analyz_NPC:OnTriggerEnter(other) end

---@class Anim_Die_scr : MonoBehaviour
---@field Mesh SkinnedMeshRenderer
---@field DeathMat Material
---@field Death_time number
---@field MOM GameObject
Anim_Die_scr = {}
function Anim_Die_scr:Start() end

---@class Anim_Order : MonoBehaviour
---@field anims string[]
---@field other Animation
---@field loop boolean
Anim_Order = {}
function Anim_Order:Start() end

---@class Anim_Speed : MonoBehaviour
---@field NewSpeed number
Anim_Speed = {}
function Anim_Speed:Start() end

---@class Animation_Swap : MonoBehaviour
---@field Machine Animation_SwapMachine
---@field which number
---@field add boolean
Animation_Swap = {}
function Animation_Swap:OnEnable() end

---@class Animation_SwapMachine : MonoBehaviour
---@field CurrentState number
---@field States Animation_SwapMachine.State[]
Animation_SwapMachine = {}
---@param which number
---@param add boolean
function Animation_SwapMachine:SetState(which, add) end
function Animation_SwapMachine:Start() end

---@class Animation_SwapMachine.State
---@field ANIMS Animation[]
---@field CLIPS string[]
---@field Queue boolean
Animation_SwapMachine.State = {}

---@class AnimationSpeedByVel : MonoBehaviour
---@field ANIM Animation
---@field moveSpeed number
---@field OLD_POS Vector3
AnimationSpeedByVel = {}
function AnimationSpeedByVel:Start() end
function AnimationSpeedByVel:FixedUpdate() end

---@class AREA_ITEM_ACT : MonoBehaviour
---@field new_value number
---@field MAS AREA_SAVED_ITEM
---@field add boolean
---@field reload boolean
---@field min boolean
AREA_ITEM_ACT = {}
function AREA_ITEM_ACT:OnEnable() end

---@class AREA_SAVED_ITEM : MonoBehaviour
---@field CON CONTROL
---@field Zone number
---@field Slot number
---@field value number
---@field STATES GameObject[]
---@field current_string string
AREA_SAVED_ITEM = {}
function AREA_SAVED_ITEM:Load() end
function AREA_SAVED_ITEM:OnEnable() end
---@return IEnumerator
function AREA_SAVED_ITEM:DelayLoad() end
function AREA_SAVED_ITEM:Save() end

---@class ArmGrow : MonoBehaviour
---@field ARM_MAT Material
---@field Arm_Size number
ArmGrow = {}
function ArmGrow:FixedUpdate() end

---@class Audio_fade_in : MonoBehaviour
---@field max number
---@field duration number
---@field t number
---@field SND AudioSource
Audio_fade_in = {}
function Audio_fade_in:OnEnable() end
function Audio_fade_in:Update() end

---@class Auto_Kill : MonoBehaviour
---@field delay number
Auto_Kill = {}
function Auto_Kill:Start() end
function Auto_Kill:Update() end

---@class AutoDisable : MonoBehaviour
---@field Delay number
---@field tim number
AutoDisable = {}
function AutoDisable:OnEnable() end
function AutoDisable:Update() end

---@class AutoSave : MonoBehaviour
---@field CON CONTROL
AutoSave = {}
function AutoSave:Start() end

---@class AutoSubs : MonoBehaviour
---@field current number
---@field LINES AutoSubs.LINE[]
---@field TXT TextMeshProUGUI
AutoSubs = {}
function AutoSubs:OnEnable() end
---@return IEnumerator
function AutoSubs:Go() end

---@class AutoSubs.LINE
---@field TEXT string
---@field LENGTH number
AutoSubs.LINE = {}

---@class Banner_Place : MonoBehaviour
Banner_Place = {}
function Banner_Place:Start() end

---@class Basic_AI : MonoBehaviour
---@field agent NavMeshAgent
---@field Attack_Target Transform
---@field EYE Transform
---@field player Transform
---@field hit RaycastHit
---@field distance number
---@field give_up_time number
---@field initial_pos Vector3
---@field re_pos Vector3
---@field busy_time number
---@field Mask LayerMask
---@field STATS NPC_stats
---@field tracking number
---@field tracking_norm number
---@field attack_movement number
---@field Pieces OBJ_HEALTH[]
---@field alignment number
---@field speed number
---@field sight number
---@field taunts AudioClip[]
---@field taunt_delay number
---@field last_taunt number
---@field see_player boolean
---@field not_moving string
---@field moving string
Basic_AI = {}
function Basic_AI:OnEnable() end
---@param attack_gump number
---@param sp number
function Basic_AI:GumptionCheck(attack_gump, sp) end
function Basic_AI:Update() end
function Basic_AI:Taunt() end
function Basic_AI:Retreat() end
---@param overrule number
function Basic_AI:FindTarget(overrule) end
---@return IEnumerator
function Basic_AI:Attack() end
---@param pos Vector3
function Basic_AI:TravelToPoint(pos) end
---@param spd number
function Basic_AI:SetSpeed(spd) end

---@class Bill_scr : MonoBehaviour
Bill_scr = {}
function Bill_scr:LateUpdate() end

---@class BindingButtons : MonoBehaviour
---@field _InputActions InputActionAsset
BindingButtons = {}
function BindingButtons:ResetAll() end

---@class BleedMode
---@field NTSCOld3Phase BleedMode
---@field NTSC3Phase BleedMode
---@field NTSC2Phase BleedMode
---@field customBleeding BleedMode
BleedMode = {}

---@class bleedModeParameter : ParameterOverride_BleedMode_
bleedModeParameter = {}

---@class BlendingMode
---@field Normal BlendingMode
---@field Darken BlendingMode
---@field Multiply BlendingMode
---@field ColorBurn BlendingMode
---@field LinearBurn BlendingMode
---@field DarkerColor BlendingMode
---@field Lighten BlendingMode
---@field Screen BlendingMode
---@field ColorDodge BlendingMode
---@field LinearDodge BlendingMode
---@field LighterColor BlendingMode
---@field Overlay BlendingMode
---@field SoftLight BlendingMode
---@field HardLight BlendingMode
---@field VividLight BlendingMode
---@field LinearLight BlendingMode
---@field PinLight BlendingMode
---@field HardMix BlendingMode
---@field Difference BlendingMode
---@field Exclusion BlendingMode
---@field Subtract BlendingMode
---@field Divide BlendingMode
BlendingMode = {}

---@class BlendModeParameter : ParameterOverride_BlendingMode_
BlendModeParameter = {}

---@class Blink_scr : MonoBehaviour
---@field Alternate boolean
---@field AltSpeed number
---@field blend_number number
---@field blinking boolean
---@field blinky number
---@field blendShapeCount number
---@field skinnedMeshRenderer SkinnedMeshRenderer
---@field skinnedMesh Mesh
Blink_scr = {}
function Blink_scr:Awake() end
function Blink_scr:Start() end
function Blink_scr:Update() end
---@return IEnumerator
function Blink_scr:AltBlink() end
function Blink_scr:blink() end

---@class Blobshadow : MonoBehaviour
---@field _parent Transform
---@field _parentOffset Vector3
---@field _layerMask LayerMask
---@field ScaleChange number
Blobshadow = {}
function Blobshadow:Update() end

---@class BloodTrigger : MonoBehaviour
---@field type number
---@field TARG GameObject
---@field blood_needed number
---@field once boolean
BloodTrigger = {}
---@param other Collider
function BloodTrigger:OnTriggerEnter(other) end
function BloodTrigger:ACT() end

---@class Boat_Ride : MonoBehaviour
---@field PL Transform
---@field BOAT Transform
---@field SKIP boolean
Boat_Ride = {}
function Boat_Ride:Start() end
function Boat_Ride:Begin() end
function Boat_Ride:OnTriggerEnter() end

---@class Boss : MonoBehaviour
---@field CON CONTROL
---@field Phase number
---@field ANIM Animation
---@field ROUT Coroutine
---@field Stages Boss.Stage[]
---@field HT Head_Track
---@field t number
---@field START_POS Vector3
---@field Shake_Mult number
---@field Shake_Rout Coroutine
---@field Shake1Clip AnimationClip
---@field KEEP string[]
Boss = {}
---@return IEnumerator
function Boss:Shake() end
function Boss:Start() end
function Boss:End() end
---@return IEnumerator
function Boss:Regen() end
---@return IEnumerator
function Boss:GO() end
---@param which number
function Boss:Skip(which) end
function Boss:Hurt() end

---@class Boss.Stage
---@field CLIP AnimationClip
---@field LENGTH number
---@field LENGTH_RANDOM Vector2
---@field NEXT number
---@field SHAKE boolean
---@field STOP_LOOK boolean
---@field ENDING boolean
Boss.Stage = {}

---@class BOSS_bar : MonoBehaviour
---@field AI AI_simple
---@field value number
---@field Phases BOSS_bar.Phase[]
---@field current_phase number
BOSS_bar = {}
function BOSS_bar:Update() end
function BOSS_bar:ChangePhase() end

---@class BOSS_bar.Phase
---@field name string
---@field activate number
---@field attack number
---@field attacks_mods number[]
---@field attacks_chance number[]
---@field OBJ GameObject
BOSS_bar.Phase = {}

---@class Boss_Part : MonoBehaviour
---@field BO Boss
---@field which number
---@field done boolean
---@field no_remove boolean
Boss_Part = {}
function Boss_Part:OnEnable() end

---@class BossField : MonoBehaviour
---@field PL Transform
---@field MaxBounds number
BossField = {}
function BossField:Update() end

---@class BossGore : MonoBehaviour
---@field Pieces BossGore.Piece[]
---@field AI AI_simple
---@field Health_Max number
---@field Health number
---@field H_mult number
BossGore = {}
function BossGore:OnEnable() end
---@param power number
function BossGore:Damage(power) end

---@class BossGore.Piece
---@field Live GameObject
---@field Ded GameObject
BossGore.Piece = {}

---@class Break_from_parent : MonoBehaviour
Break_from_parent = {}
function Break_from_parent:Start() end

---@class Bridge_scr : MonoBehaviour
---@field ROPE1 LineRenderer
---@field ROPE2 LineRenderer
---@field BOARDS GameObject[]
Bridge_scr = {}
function Bridge_scr:OnEnable() end
function Bridge_scr:Update() end
function Bridge_scr:DEAD() end

---@class But_wait : MonoBehaviour
---@field cool number
But_wait = {}
function But_wait:OnEnable() end
---@return IEnumerator
function But_wait:DO() end

---@class C_NPC_BILL : MonoBehaviour
---@field AI AI_companion
---@field offset Vector3
C_NPC_BILL = {}
function C_NPC_BILL:LateUpdate() end

---@class Catalog : MonoBehaviour
---@field Wanted string
---@field CON CONTROL
Catalog = {}
function Catalog:Start() end
---@param Enemy string
function Catalog:Log(Enemy) end
function Catalog:Success() end

---@class ChangeClass : MonoBehaviour
---@field currentScene number
ChangeClass = {}
function ChangeClass:Start() end
---@return IEnumerator
function ChangeClass:Delay() end
function ChangeClass:SET() end

---@class Char_Create_scr : MonoBehaviour
Char_Create_scr = {}

---@class Character_Creation_scr : MonoBehaviour
Character_Creation_scr = {}

---@class CheckForNPC : MonoBehaviour
---@field Wanted Transform
---@field Done boolean
CheckForNPC = {}
---@param other Collider
function CheckForNPC:OnTriggerEnter(other) end
function CheckForNPC:Act() end

---@class CinematicBars_Renderer : PostProcessEffectRenderer_RLProCinematicBars_
CinematicBars_Renderer = {}
---@param context PostProcessRenderContext
function CinematicBars_Renderer:Render(context) end

---@class Click_Snd : MonoBehaviour
---@field maus boolean
---@field wait number
---@field delay number
---@field thing_type number
Click_Snd = {}
function Click_Snd:OnMouseEnter() end
function Click_Snd:OnMouseExit() end
function Click_Snd:Update() end
function Click_Snd:DoThing() end

---@class ClickBox : MonoBehaviour
---@field slot Vector2
---@field movement Vector2
---@field Menu GameObject
ClickBox = {}
function ClickBox:OnMouseEnter() end
function ClickBox:OnMouseExit() end

---@class CloudsEvent : MonoBehaviour
---@field cloudMaterial Material
---@field eventThreshold number
---@field events CloudsEvent.CloudEvent[]
---@field showDebugCubes boolean
---@field debugCubeCount number
---@field debugCubeSize number
---@field showEventTrigger boolean
---@field matInfo CloudsEvent.MaterialInfo
CloudsEvent = {}
function CloudsEvent:Update() end
function CloudsEvent:CheckEvent() end
---@return number
function CloudsEvent:CloudCenterBounds() end
---@return number
function CloudsEvent:CloudUpperBounds() end
---@param samplePos Vector3
---@return number
function CloudsEvent:SampleClouds(samplePos) end
---@param _CloudTransform Vector4
---@return number
function CloudsEvent:CloudCenterBounds(_CloudTransform) end
function CloudsEvent:UpdateMaterialInfo() end

---@class CloudsEvent.CloudEvent
---@field eventName string
---@field monitoredTransform Transform
---@field IsInside boolean
---@field OnEnter UnityEvent
---@field OnExit UnityEvent
CloudsEvent.CloudEvent = {}

---@class CloudsEvent.MaterialInfo
---@field _Spherical boolean
---@field _CloudSpherePosition Vector3
---@field _SphereHorizonStretch number
---@field _WindDirection Vector4
---@field _CloudTransform Vector4
---@field _Tiling number
---@field _TimeMult number
---@field _TimeMultSecondLayer number
---@field _Alpha number
---@field density number
---@field _Time Vector4
---@field _PerlinNormalMap Texture2D
CloudsEvent.MaterialInfo = {}

---@class ColorPalettePreset : ScriptableObject
---@field preset effectPreset
ColorPalettePreset = {}

---@class CombineMeshes : MonoBehaviour
CombineMeshes = {}
function CombineMeshes:COMBINE2() end
function CombineMeshes:COMBINE() end
function CombineMeshes:Remove() end

---@class Compass_control : MonoBehaviour
---@field MDL Transform
---@field Needles GameObject[]
---@field style number
---@field PL Player_Control_scr
Compass_control = {}
function Compass_control:Load() end
function Compass_control:OnEnable() end
---@return IEnumerator
function Compass_control:wait() end
function Compass_control:Update() end

---@class ContinuosForce : MonoBehaviour
---@field Force number
---@field Length number
---@field Cool number
---@field CON CONTROL
ContinuosForce = {}
function ContinuosForce:OnEnable() end
---@return IEnumerator
function ContinuosForce:Apply() end

---@class CONTROL : MonoBehaviour
---@field CURRENT_PL_DATA PlayerData
---@field CURRENT_SYS_DATA SystemData
---@field RES_TO_APPLY Vector2
---@field EQ_WEP Weapon_scr
---@field EQ_MAG1 Magic_scr
---@field EQ_MAG2 Magic_scr
---@field EQ_ITEMS Useable_Item[]
---@field old_hold number
---@field EQ_SLOT number
---@field ITM_SLOT number
---@field bypass_thing boolean
---@field PL Player_Control_scr
---@field PAPPY POP_text_scr
---@field MENU Menus
---@field Current_Gameplay_State number
---@field CURSOR GameObject
---@field NORMAL_MULT number
---@field FIRE_MULT number
---@field ICE_MULT number
---@field POISON_MULT number
---@field LIGHT_MULT number
---@field DARK_MULT number
---@field PLAYER_MAX_HP number
---@field PLAYER_MAX_MP number
---@field PLAYER_BLOOD number
---@field Fade_t number
---@field Fade_Speed number
---@field Fading Coroutine
---@field NEW_AMB Color
---@field NEW_FOG Color
---@field NewBounds Vector2
---@field OLD_AMB Color
---@field OLD_FOG Color
---@field old_v number
---@field ST boolean
---@field RG boolean
---@field RGG GameObject
---@field ACHY GameObject
---@field LOADED boolean
---@field TIMER_FOR_RESET number
CONTROL = {}
---@param focus boolean
function CONTROL:OnApplicationFocus(focus) end
function CONTROL:Start() end
---@param value InputValue
function CONTROL:OnClick(value) end
---@param value InputValue
function CONTROL:OnSpin(value) end
function CONTROL:SkillSet() end
function CONTROL:OnSwap() end
function CONTROL:SetSpd() end
function CONTROL:SetFPS() end
function CONTROL:OnReset() end
function CONTROL:OnUseITEM() end
function CONTROL:OnNextITEM() end
function CONTROL:OnMaus_On() end
function CONTROL:OnMaus_Off() end
function CONTROL:OnLastITEM() end
function CONTROL:GIVE_WEP_XP() end
---@param value InputValue
function CONTROL:OnFire(value) end
function CONTROL:OnNavigate() end
---@param value InputValue
function CONTROL:OnCancel(value) end
---@return IEnumerator
function CONTROL:ResetTimer() end
---@return IEnumerator
function CONTROL:DemoDeathSpawn() end
function CONTROL:CheckForAllWeps() end
function CONTROL:CheckForAllSpells() end
---@param value number
function CONTROL:Luna(value) end
---@param value InputValue
function CONTROL:OnMagic1(value) end
---@param value InputValue
function CONTROL:OnMagic2(value) end
function CONTROL:EQMagic() end
function CONTROL:EQITEMS() end
---@param value InputValue
function CONTROL:OnBlock(value) end
---@param value InputValue
function CONTROL:OnStrafe(value) end
---@param value InputValue
function CONTROL:OnMove(value) end
---@param value InputValue
function CONTROL:OnLook(value) end
---@param value InputValue
function CONTROL:OnSprint(value) end
function CONTROL:OnResetLook() end
---@param value InputValue
function CONTROL:OnMoveLegacy(value) end
function CONTROL:OnJump() end
function CONTROL:OnActivate() end
---@param which number
function CONTROL:Refill(which) end
function CONTROL:ToggleDialog() end
function CONTROL:OpenMenu() end
function CONTROL:OpenShop() end
---@param LEVELED_XP number
function CONTROL:GiveXP(LEVELED_XP) end
---@param ITEM string
---@param replacement string
function CONTROL:RemoveItem(ITEM, replacement) end
---@param matt string
function CONTROL:RemoveMatter(matt) end
function CONTROL:StackMatter() end
---@param fade_speed number
---@param NEW_C Color
---@param NEW_F Color
---@param NEW_B Vector2
function CONTROL:Lighting(fade_speed, NEW_C, NEW_F, NEW_B) end
---@param OldBounds Vector2
---@return IEnumerator
function CONTROL:FadeLighting(OldBounds) end
function CONTROL:OnINV() end
---@param which number
---@param full boolean
---@param only_check boolean
function CONTROL:SetResoltuion(which, full, only_check) end

---@class CopyPLStats : MonoBehaviour
---@field CON CONTROL
---@field HIT_BOXES OBJ_HEALTH[]
CopyPLStats = {}
function CopyPLStats:Start() end

---@class CRIMPUS : MonoBehaviour
---@field EXACT boolean
CRIMPUS = {}
function CRIMPUS:OnEnable() end

---@class CustomGameOver : MonoBehaviour
---@field Setter boolean
---@field Which number
CustomGameOver = {}
function CustomGameOver:Start() end

---@class CutScene : MonoBehaviour
---@field duration number
---@field CON CONTROL
---@field GOD_MODE boolean
---@field reset_god boolean
CutScene = {}
function CutScene:Start() end
---@return IEnumerator
function CutScene:GO() end
function CutScene:LockPL() end
function CutScene:UnLockPL() end

---@class CutScene_Dialog : MonoBehaviour
---@field npc_name string
---@field talk_speed number
---@field mouth_mult number
---@field LINES CutScene_Dialog.Line[]
---@field Current_Line CutScene_Dialog.Line
---@field stage number
---@field busy boolean
---@field Mouth SkinnedMeshRenderer
---@field Eyes SkinnedMeshRenderer
---@field Animate Coroutine
---@field OBJS TextMeshProUGUI[]
---@field TALK_SND GameObject
---@field use_z boolean
---@field CON CONTROL
---@field Jaw Transform
CutScene_Dialog = {}
function CutScene_Dialog:OnEnable() end
function CutScene_Dialog:LOAD() end
function CutScene_Dialog:Speak() end
---@return IEnumerator
function CutScene_Dialog:AnimateText() end

---@class CutScene_Dialog.Line
---@field value string
---@field exprssion Vector3
---@field LOAD_LINE number
---@field delay number
CutScene_Dialog.Line = {}

---@class Damage_Trigger : MonoBehaviour
---@field power number
---@field element number
---@field shake number
---@field shake_length number
---@field force number
---@field IMP boolean
---@field physical boolean
---@field hurting boolean
---@field EffectPlayer boolean
---@field OnlyPL boolean
---@field Delay number
---@field Constant boolean
---@field frequency number
---@field last number
---@field Child_Effect boolean
---@field arrow boolean
---@field no_stop boolean
---@field Trail Transform
---@field FIX_DELAY boolean
Damage_Trigger = {}
function Damage_Trigger:OnEnable() end
---@param obj Collider
function Damage_Trigger:OnTriggerEnter(obj) end
---@param obj Transform
function Damage_Trigger:Die(obj) end
---@param obj Collider
---@param which number
function Damage_Trigger:Hurt(obj, which) end
---@param obj Collider
function Damage_Trigger:OnTriggerStay(obj) end

---@class Decal : MonoBehaviour
---@field material Material
---@field sprite Sprite
---@field maxAngle number
---@field pushDistance number
---@field affectedLayers LayerMask
Decal = {}
function Decal:OnDrawGizmosSelected() end
---@return Bounds
function Decal:GetBounds() end

---@class DeepWater : MonoBehaviour
---@field CON CONTROL
---@field COL Color
---@field FIX boolean
DeepWater = {}
function DeepWater:Start() end
function DeepWater:OnDisable() end
---@param other Collider
function DeepWater:OnTriggerEnter(other) end
---@param other Collider
function DeepWater:OnTriggerExit(other) end

---@class DEMO_RESET : MonoBehaviour
DEMO_RESET = {}
function DEMO_RESET:Start() end

---@class DemoMode : MonoBehaviour
---@field DEMO boolean
---@field DEMO_TIMER number
---@field BARRICADE boolean
---@field DEATH GameObject
---@field PL GameObject
---@field CON CONTROL
---@field dist number
---@field GRIMMY Transform
---@field Spawned boolean
---@field BARR GameObject
DemoMode = {}
function DemoMode:Awake() end

---@class DevSpell : MonoBehaviour
---@field which number
DevSpell = {}
function DevSpell:OnEnable() end

---@class Dialog : MonoBehaviour
---@field npc_name string
---@field talk_speed number
---@field CutScene boolean
---@field mouth_mult number
---@field use_z boolean
---@field LINES Dialog.Line[]
---@field Current_Line Dialog.Line
---@field said number
---@field state number
---@field busy boolean
---@field Mouth SkinnedMeshRenderer
---@field Eyes SkinnedMeshRenderer
---@field Animate Coroutine
---@field OBJS TextMeshProUGUI[]
---@field TALK_SND GameObject
---@field OBJS2 GameObject[]
---@field CON CONTROL
---@field Jaw Transform
---@field LeaveFix boolean
---@field MUSIC NPC_Play_Music
---@field SAVED AREA_SAVED_ITEM
---@field ReloadOnBye boolean
---@field OnDialog OnDialogActivate
Dialog = {}
function Dialog:OnEnable() end
function Dialog:OnDisable() end
---@return IEnumerator
function Dialog:DELAY_LOAD() end
function Dialog:LOAD() end
function Dialog:Greet() end
---@return IEnumerator
function Dialog:WaitATick() end
function Dialog:Bye() end
function Dialog:ReloadBye() end
function Dialog:Speak() end
function Dialog:SayNo() end
function Dialog:SkipSpeech() end
function Dialog:ACT() end
function Dialog:Yes() end
---@return IEnumerator
function Dialog:AnimateText() end

---@class Dialog.Line
---@field value string
---@field NXT number
---@field NEW_SAID number
---@field exprssion Vector3
---@field LOAD_LINE number
---@field special number
Dialog.Line = {}

---@class DLC_CHECKER : MonoBehaviour
---@field CON CONTROL
---@field opHandle AsyncOperationHandle_GameObject_
DLC_CHECKER = {}
---@return IEnumerator
function DLC_CHECKER:CheckForDLC() end
function DLC_CHECKER:Start() end

---@class DLC_Scaling : MonoBehaviour
---@field CON CONTROL
---@field Scaling_Type number
---@field scale_str number
---@field AI AI_simple
---@field AddedLvl number
DLC_Scaling = {}
function DLC_Scaling:OnEnable() end
---@return IEnumerator
function DLC_Scaling:Delay() end
function DLC_Scaling:Scale_NPC() end

---@class DLC_SkullDialog : MonoBehaviour
---@field State number
---@field EndAct GameObject
---@field Busy boolean
---@field TXT TextMeshProUGUI
---@field CON CONTROL
DLC_SkullDialog = {}
---@param damage Vector2
function DLC_SkullDialog:Hurt(damage) end
---@return IEnumerator
function DLC_SkullDialog:Speak() end

---@class Door_scr : MonoBehaviour
---@field CON CONTROL
---@field DOOR GameObject
---@field done boolean
Door_scr = {}
function Door_scr:ACT() end

---@class DynamicBone : MonoBehaviour
---@field m_Root Transform
---@field m_UpdateRate number
---@field m_UpdateMode DynamicBone.UpdateMode
---@field m_Damping number
---@field m_DampingDistrib AnimationCurve
---@field m_Elasticity number
---@field m_ElasticityDistrib AnimationCurve
---@field m_Stiffness number
---@field m_StiffnessDistrib AnimationCurve
---@field m_Inert number
---@field m_InertDistrib AnimationCurve
---@field m_Friction number
---@field m_FrictionDistrib AnimationCurve
---@field m_Radius number
---@field m_RadiusDistrib AnimationCurve
---@field m_EndLength number
---@field m_EndOffset Vector3
---@field m_Gravity Vector3
---@field m_Force Vector3
---@field m_Colliders List_DynamicBoneColliderBase_
---@field m_Exclusions List_Transform_
---@field m_FreezeAxis DynamicBone.FreezeAxis
---@field m_DistantDisable boolean
---@field m_ReferenceObject Transform
---@field m_DistanceToObject number
---@field m_LocalGravity Vector3
---@field m_ObjectMove Vector3
---@field m_ObjectPrevPosition Vector3
---@field m_BoneTotalLength number
---@field m_ObjectScale number
---@field m_Time number
---@field m_Weight number
---@field m_DistantDisabled boolean
---@field m_Particles List_DynamicBone.Particle_
DynamicBone = {}
function DynamicBone:Start() end
function DynamicBone:FixedUpdate() end
function DynamicBone:Update() end
function DynamicBone:LateUpdate() end
function DynamicBone:PreUpdate() end
function DynamicBone:CheckDistance() end
function DynamicBone:OnEnable() end
function DynamicBone:OnDisable() end
function DynamicBone:OnValidate() end
function DynamicBone:OnDrawGizmosSelected() end
---@param w number
function DynamicBone:SetWeight(w) end
---@return number
function DynamicBone:GetWeight() end
---@param t number
function DynamicBone:UpdateDynamicBones(t) end
function DynamicBone:SetupParticles() end
---@param b Transform
---@param parentIndex number
---@param boneLength number
function DynamicBone:AppendParticles(b, parentIndex, boneLength) end
function DynamicBone:UpdateParameters() end
function DynamicBone:InitTransforms() end
function DynamicBone:ResetParticlesPosition() end
---@param timeVar number
function DynamicBone:UpdateParticles1(timeVar) end
---@param timeVar number
function DynamicBone:UpdateParticles2(timeVar) end
function DynamicBone:SkipUpdateParticles() end
---@param v Vector3
---@param axis Vector3
---@return Vector3
function DynamicBone.MirrorVector(v, axis) end
function DynamicBone:ApplyParticlesToTransforms() end

---@class DynamicBone.UpdateMode
---@field Normal DynamicBone.UpdateMode
---@field AnimatePhysics DynamicBone.UpdateMode
---@field UnscaledTime DynamicBone.UpdateMode
---@field Default DynamicBone.UpdateMode
DynamicBone.UpdateMode = {}

---@class DynamicBone.FreezeAxis
---@field None DynamicBone.FreezeAxis
---@field X DynamicBone.FreezeAxis
---@field Y DynamicBone.FreezeAxis
---@field Z DynamicBone.FreezeAxis
DynamicBone.FreezeAxis = {}

---@class DynamicBone.Particle
---@field m_Transform Transform
---@field m_ParentIndex number
---@field m_Damping number
---@field m_Elasticity number
---@field m_Stiffness number
---@field m_Inert number
---@field m_Friction number
---@field m_Radius number
---@field m_BoneLength number
---@field m_isCollide boolean
---@field m_Position Vector3
---@field m_PrevPosition Vector3
---@field m_EndOffset Vector3
---@field m_InitLocalPosition Vector3
---@field m_InitLocalRotation Quaternion
DynamicBone.Particle = {}

---@class DynamicBoneCollider : DynamicBoneColliderBase
---@field m_Radius number
---@field m_Height number
DynamicBoneCollider = {}
function DynamicBoneCollider:OnValidate() end
---@param particlePosition Vector3
---@param particleRadius number
---@return boolean
function DynamicBoneCollider:Collide(particlePosition, particleRadius) end
---@param particlePosition Vector3
---@param particleRadius number
---@param sphereCenter Vector3
---@param sphereRadius number
---@return boolean
function DynamicBoneCollider.OutsideSphere(particlePosition, particleRadius, sphereCenter, sphereRadius) end
---@param particlePosition Vector3
---@param particleRadius number
---@param sphereCenter Vector3
---@param sphereRadius number
---@return boolean
function DynamicBoneCollider.InsideSphere(particlePosition, particleRadius, sphereCenter, sphereRadius) end
---@param particlePosition Vector3
---@param particleRadius number
---@param capsuleP0 Vector3
---@param capsuleP1 Vector3
---@param capsuleRadius number
---@return boolean
function DynamicBoneCollider.OutsideCapsule(particlePosition, particleRadius, capsuleP0, capsuleP1, capsuleRadius) end
---@param particlePosition Vector3
---@param particleRadius number
---@param capsuleP0 Vector3
---@param capsuleP1 Vector3
---@param capsuleRadius number
---@return boolean
function DynamicBoneCollider.InsideCapsule(particlePosition, particleRadius, capsuleP0, capsuleP1, capsuleRadius) end
function DynamicBoneCollider:OnDrawGizmosSelected() end

---@class DynamicBoneColliderBase : MonoBehaviour
---@field m_Direction DynamicBoneColliderBase.Direction
---@field m_Center Vector3
---@field m_Bound DynamicBoneColliderBase.Bound
DynamicBoneColliderBase = {}
---@param particlePosition Vector3
---@param particleRadius number
---@return boolean
function DynamicBoneColliderBase:Collide(particlePosition, particleRadius) end

---@class DynamicBoneColliderBase.Direction
---@field X DynamicBoneColliderBase.Direction
---@field Y DynamicBoneColliderBase.Direction
---@field Z DynamicBoneColliderBase.Direction
DynamicBoneColliderBase.Direction = {}

---@class DynamicBoneColliderBase.Bound
---@field Outside DynamicBoneColliderBase.Bound
---@field Inside DynamicBoneColliderBase.Bound
DynamicBoneColliderBase.Bound = {}

---@class DynamicBonePlaneCollider : DynamicBoneColliderBase
DynamicBonePlaneCollider = {}
function DynamicBonePlaneCollider:OnValidate() end
---@param particlePosition Vector3
---@param particleRadius number
---@return boolean
function DynamicBonePlaneCollider:Collide(particlePosition, particleRadius) end
function DynamicBonePlaneCollider:OnDrawGizmosSelected() end

---@class EFF_on_HIT : MonoBehaviour
---@field Trigger Damage_Trigger
---@field PARTICLE ParticleSystem
EFF_on_HIT = {}
function EFF_on_HIT:Start() end
function EFF_on_HIT:EFFECT() end

---@class Effect_scr : MonoBehaviour
---@field Effect_mat Material
---@field v number
---@field t number
---@field t2 number
---@field autofade boolean
---@field durrr number
Effect_scr = {}
function Effect_scr:OnEnable() end
---@param source RenderTexture
---@param destination RenderTexture
function Effect_scr:OnRenderImage(source, destination) end
---@param duration number
---@param start_value number
function Effect_scr:FADY(duration, start_value) end
function Effect_scr:Update() end

---@class effectPreset
---@field effectName string
---@field numberOfColors number
---@field palette Color32[]
---@field changed boolean
---@field pixels Color32[]
effectPreset = {}

---@class effectPresets : ScriptableObject
---@field presetsList List_ColorPalettePreset_
effectPresets = {}

---@class Elevator_Control : MonoBehaviour
---@field STATE number
---@field busy boolean
---@field speed number
---@field TOP_H number
---@field BOTTOM_H number
---@field SNDS AudioSource[]
---@field ANIM Animation
---@field PL GameObject
---@field IN boolean
---@field LEVERS GameObject[]
---@field One_Sided boolean
Elevator_Control = {}
function Elevator_Control:Start() end
---@param other Collider
function Elevator_Control:OnTriggerEnter(other) end
---@param other Collider
function Elevator_Control:OnTriggerExit(other) end
function Elevator_Control:GO() end
function Elevator_Control:OpenMenu() end
---@return IEnumerator
function Elevator_Control:MOVE() end

---@class Elevator_Leave : MonoBehaviour
---@field ELE Elevator_Control
Elevator_Leave = {}
---@param other Collider
function Elevator_Leave:OnTriggerEnter(other) end

---@class EnableCameraDepthInForward : MonoBehaviour
EnableCameraDepthInForward = {}
function EnableCameraDepthInForward:Start() end
function EnableCameraDepthInForward:Set() end

---@class ENDing : MonoBehaviour
---@field delay number
---@field Lines ENDing.Line[]
---@field TEX TextMeshProUGUI
---@field talk_speed number
---@field current number
---@field current_wait number
---@field Animate Coroutine
---@field Fade boolean
---@field DLC boolean
---@field PL_D PlayerData
ENDing = {}
function ENDing:Start() end
---@return IEnumerator
function ENDing:Wait() end
---@return IEnumerator
function ENDing:GO() end
---@return IEnumerator
function ENDing:Flash() end
---@return IEnumerator
function ENDing:AnimateText() end

---@class ENDing.Line
---@field txt string
---@field wait number
ENDing.Line = {}

---@class Ending_Switch : MonoBehaviour
---@field END_A GameObject
---@field END_E GameObject
---@field CON CONTROL
---@field NEED GameObject
Ending_Switch = {}
---@return IEnumerator
function Ending_Switch:DelayLoad() end
function Ending_Switch:Start() end
function Ending_Switch:Check() end

---@class Example_ZPlayerPrefs : MonoBehaviour
---@field txtStatus Text
Example_ZPlayerPrefs = {}
function Example_ZPlayerPrefs:Start() end
---@return IEnumerator
function Example_ZPlayerPrefs:BlinkStatus() end
function Example_ZPlayerPrefs:SetPlayerPrefs() end
function Example_ZPlayerPrefs:GetPlayerPrefs() end

---@class Fake_Dist : MonoBehaviour
---@field ACC_DIST Vector2
---@field PL Transform
---@field max_lerp number
---@field Actual_POS Vector3
---@field SC number
Fake_Dist = {}
function Fake_Dist:Start() end
function Fake_Dist:Update() end

---@class FakeCursor : MonoBehaviour
---@field myCanvas Canvas
---@field ON boolean
---@field Trails GameObject[]
---@field COLS Color[]
FakeCursor = {}
function FakeCursor:Update() end

---@class FallFix : MonoBehaviour
---@field PL GameObject
---@field LOC Vector3
FallFix = {}
function FallFix:Awake() end
---@param other Collider
function FallFix:OnTriggerEnter(other) end
function FallFix:FIX() end

---@class False_Wall_scr : MonoBehaviour
---@field open boolean
---@field MDL GameObject
---@field delay number
---@field done number
False_Wall_scr = {}
function False_Wall_scr:ACT() end
---@return IEnumerator
function False_Wall_scr:Reset() end

---@class Field_King : MonoBehaviour
---@field yy number
---@field FLOORS GameObject[]
---@field MOUNTS GameObject[]
---@field NPCS GameObject[]
---@field dist number
---@field CURRENT_POS Vector3
---@field CON CONTROL
---@field Music Muse_fire
---@field TXT TextMeshProUGUI
Field_King = {}
function Field_King:Start() end
---@return IEnumerator
function Field_King:Delay() end
---@param SIZE Vector2
---@param OFFSET Vector2
function Field_King:SpawnChunk(SIZE, OFFSET) end
---@param floor boolean
---@param POS Vector3
function Field_King:Spawn(floor, POS) end
function Field_King:Update() end
---@param PLUS number
function Field_King:StepX(PLUS) end
---@param PLUS number
function Field_King:StepY(PLUS) end

---@class FieldBoss : MonoBehaviour
---@field AI AI_simple
---@field BAR GameObject
---@field Active_Bar GameObject
---@field value number
---@field PL_ROOT Transform
---@field Boss_Name string
---@field BossHappening boolean
---@field LOOT GameObject
---@field SAVED AREA_SAVED_ITEM
---@field REG_BAR GameObject
---@field REG_BAR_POS Vector3
---@field MUSIC AudioSource
---@field Track_Info string
---@field MUSIC_MAX number
---@field fading boolean
FieldBoss = {}
function FieldBoss:Start() end
function FieldBoss:Die() end
function FieldBoss:PlayMusic() end
---@return IEnumerator
function FieldBoss:FadeOutMusic() end
function FieldBoss:Update() end

---@class FisheyeTypeEnum
---@field Default FisheyeTypeEnum
---@field Hyperspace FisheyeTypeEnum
FisheyeTypeEnum = {}

---@class FisheyeTypeParameter : ParameterOverride_FisheyeTypeEnum_
FisheyeTypeParameter = {}

---@class Fishing : MonoBehaviour
---@field StartPoint Transform
---@field EndPoint Transform
---@field Casted boolean
---@field Reeling boolean
---@field LineDistance number
---@field Mask LayerMask
---@field Mask2 LayerMask
---@field Slack number
---@field Spool Transform
---@field Hand_Anim Animation
---@field Bones Transform[]
---@field Ropes Transform[]
---@field particles List_Fishing.LineParticle_
---@field Iterations number
---@field Segments number
---@field lineRenderer LineRenderer
---@field line2 LineRenderer
---@field SegmentLength number
---@field Gravity Vector3
---@field EndStartPos Vector3
---@field wanted_w number
---@field real_w number
---@field FISHES FishType[]
---@field MiniGame Coroutine
---@field Visuals GameObject
---@field current_fishy number
---@field fish_stage number
---@field PL Player_Control_scr
---@field SNDS AudioClip[]
---@field AUD AudioSource
---@field AUD2 AudioSource
Fishing = {}
function Fishing:Start() end
function Fishing:OnEnable() end
function Fishing:Update() end
---@param which number
---@param pitch number
---@param volume number
function Fishing:PlaySound(which, pitch, volume) end
function Fishing:FixedUpdate() end
---@param state number
function Fishing:OnFire(state) end
---@param p Fishing.LineParticle
---@param dt number
function Fishing:Verlet(p, dt) end
---@param p1 Fishing.LineParticle
---@param p2 Fishing.LineParticle
---@param restLength number
function Fishing:PoleConstraint(p1, p2, restLength) end
---@return IEnumerator
function Fishing:FishingMinigame() end
function Fishing:WinFish() end
function Fishing:LostFish() end
---@return IEnumerator
function Fishing:FishingAgain() end
---@return IEnumerator
function Fishing:HookFish() end
function Fishing:OnDestroy() end

---@class Fishing.LineParticle
---@field Pos Vector3
---@field OldPos Vector3
---@field Acceleration Vector3
Fishing.LineParticle = {}

---@class FishingRodBend : MonoBehaviour
---@field Bones Transform[]
---@field RodBendY number
---@field RodBendX number
---@field StartPoint Transform
---@field EndPoint Transform
---@field Segments number
---@field lineRenderer LineRenderer
---@field SegmentLength number
---@field startSegmentLength number
---@field currentTargetLength number
---@field maxSegmentLength number
---@field Gravity Vector3
---@field Iterations number
---@field tensionConstant number
---@field SecondHasRigidbody boolean
---@field LerpSpeed number
---@field Delay number
---@field isChangingLength boolean
---@field Reeling boolean
---@field Casted boolean
---@field WEP Weapon_scr
---@field particles List_FishingRodBend.LineParticle_
FishingRodBend = {}
function FishingRodBend:Start() end
function FishingRodBend:Update() end
---@param POS Vector3
---@param OBJ Transform
function FishingRodBend:CastLine(POS, OBJ) end
---@param delay number
---@return IEnumerator
function FishingRodBend:IncreaseLengthAfterDelay(delay) end
function FishingRodBend:FixedUpdate() end
---@param p FishingRodBend.LineParticle
---@param dt number
function FishingRodBend:Verlet(p, dt) end
---@param p1 FishingRodBend.LineParticle
---@param p2 FishingRodBend.LineParticle
---@param restLength number
function FishingRodBend:PoleConstraint(p1, p2, restLength) end
function FishingRodBend:SetBend() end

---@class FishingRodBend.LineParticle
---@field Pos Vector3
---@field OldPos Vector3
---@field Acceleration Vector3
FishingRodBend.LineParticle = {}

---@class FishType
---@field Levels string
---@field Chance number
---@field InitialDelay Vector2
---@field Delay Vector2
---@field BiteChance number
---@field EscapeDelay Vector2
---@field Strength number
---@field PICKUP GameObject
---@field MDL Mesh
FishType = {}

---@class Fix_Quality : MonoBehaviour
---@field CON CONTROL
Fix_Quality = {}
function Fix_Quality:Start() end

---@class FIX_Rot : MonoBehaviour
---@field ROT Vector3
FIX_Rot = {}
function FIX_Rot:Start() end
---@return IEnumerator
function FIX_Rot:DO() end

---@class FixOPInter : MonoBehaviour
---@field STATE boolean
---@field TARGET GameObject
FixOPInter = {}
function FixOPInter:OnEnable() end

---@class Flash_scr : MonoBehaviour
---@field IMG Image
---@field COOL_BOY Color
---@field t number
---@field t2 number
Flash_scr = {}
function Flash_scr:Start() end
---@param COL Color
---@param timey number
function Flash_scr:Flash(COL, timey) end
function Flash_scr:Update() end

---@class Flashlight : MonoBehaviour
---@field speed number
---@field HUD Menus
---@field MAUS GameObject
Flashlight = {}
function Flashlight:Start() end
function Flashlight:FixedUpdate() end

---@class FloatCam_Track : MonoBehaviour
---@field CAM GameObject
---@field POS Transform[]
---@field speed number
---@field turn_speed number
---@field current number
---@field min_dist number
FloatCam_Track = {}
function FloatCam_Track:OnEnable() end
function FloatCam_Track:Update() end

---@class FloatToPlayer : MonoBehaviour
---@field delay number
---@field speed number
---@field speed_increase number
---@field speed_cap number
FloatToPlayer = {}
function FloatToPlayer:Start() end
---@return IEnumerator
function FloatToPlayer:GO() end

---@class FlyingSceneryNPC : MonoBehaviour
---@field speed_range Vector2
---@field current_speed number
---@field turn_speed number
---@field pos_threshold number
---@field POS Transform[]
---@field Wait_time Vector2
---@field current number
---@field wait number
FlyingSceneryNPC = {}
function FlyingSceneryNPC:Start() end
function FlyingSceneryNPC:FixedUpdate() end

---@class ForceSave : MonoBehaviour
---@field CON CONTROL
ForceSave = {}
function ForceSave:Start() end

---@class Fountain : MonoBehaviour
---@field CON CONTROL
---@field near boolean
---@field blood boolean
---@field VAMP boolean
---@field UNDEAD boolean
---@field delay number
Fountain = {}
function Fountain:OnTriggerEnter() end
function Fountain:OnTriggerExit() end
function Fountain:Start() end
function Fountain:ACT() end

---@class FULL_bill_scr : MonoBehaviour
FULL_bill_scr = {}
function FULL_bill_scr:LateUpdate() end

---@class gameover_messages : MonoBehaviour
---@field MESSES string[]
---@field TXTS TextMeshProUGUI[]
gameover_messages = {}
function gameover_messages:OnEnable() end
function gameover_messages:PLAY() end
---@return IEnumerator
function gameover_messages:Flicker() end
---@return IEnumerator
function gameover_messages:Wait() end

---@class GamepadAlphabet : MonoBehaviour
GamepadAlphabet = {}
function GamepadAlphabet:Start() end

---@class GetTime : MonoBehaviour
GetTime = {}
function GetTime:Update() end

---@class Ghost_Disapper : MonoBehaviour
---@field MOM GameObject
---@field OTHER GameObject
---@field Desired Color
---@field speed number
---@field MAT Material
---@field MAT2 Material
Ghost_Disapper = {}
function Ghost_Disapper:Start() end
function Ghost_Disapper:Update() end

---@class Ghost_Sounds : MonoBehaviour
---@field AUD AudioSource
---@field chance number
---@field cooldown number
---@field last number
Ghost_Sounds = {}
---@param other Collider
function Ghost_Sounds:OnTriggerEnter(other) end
function Ghost_Sounds:Fire() end

---@class Glitch1Renderer : PostProcessEffectRenderer_RLProGlitch1_
---@field T number
Glitch1Renderer = {}
---@param context PostProcessRenderContext
function Glitch1Renderer:Render(context) end

---@class Glitch2Renderer : PostProcessEffectRenderer_RLProGlitch2_
---@field T number
---@field _trashFrame1 RenderTexture
---@field _trashFrame2 RenderTexture
---@field _noiseTexture Texture2D
---@field trashFrame RenderTexture
Glitch2Renderer = {}
---@param context PostProcessRenderContext
function Glitch2Renderer:Render(context) end
---@param g_2Res number
function Glitch2Renderer:SetUpResources(g_2Res) end
---@param g_2Res number
function Glitch2Renderer:UpdateNoiseTexture(g_2Res) end
---@return Color
function Glitch2Renderer.RandomColor() end

---@class Glitch3Renderer : PostProcessEffectRenderer_RLProGlitch3_
---@field T number
Glitch3Renderer = {}
---@param context PostProcessRenderContext
function Glitch3Renderer:Render(context) end

---@class GO_corpse : MonoBehaviour
---@field wait number
---@field PL Transform
---@field PITCH Vector2
---@field max number
GO_corpse = {}
function GO_corpse:Start() end
function GO_corpse:Pulse() end
---@return IEnumerator
function GO_corpse:Wait() end
function GO_corpse:Update() end

---@class GoblinFade : MonoBehaviour
---@field SKIN1 SkinnedMeshRenderer
---@field EXTRA1S MeshRenderer[]
---@field SHADE1 MaterialPropertyBlock
---@field t1 number
---@field ANIM Animation
---@field DADDY ParentConstraint
GoblinFade = {}
function GoblinFade:Start() end
---@return IEnumerator
function GoblinFade:Fade() end
function GoblinFade:SetColors() end

---@class GODDY : MonoBehaviour
---@field CON CONTROL
GODDY = {}
function GODDY:Start() end
---@return IEnumerator
function GODDY:GODDYDIDDY() end

---@class GOTO_LEVEL : MonoBehaviour
---@field LVL string
---@field POS Vector3
---@field ROT number
---@field OVERLAY Level_Load_Effect
---@field CON CONTROL
GOTO_LEVEL = {}
function GOTO_LEVEL:OnEnable() end

---@class GOTO_PL : MonoBehaviour
GOTO_PL = {}
function GOTO_PL:Start() end

---@class GrabBox : MonoBehaviour
---@field HoldDuration number
---@field GrabbingDuration number
---@field Grabbing number
---@field Holding number
---@field GrabbingPlayer boolean
---@field HeldPos Vector3
---@field Old_PL_POS Vector3
---@field PL Player_Control_scr
---@field AI AI_simple
GrabBox = {}
function GrabBox:OnEnable() end
---@param other Collider
function GrabBox:OnTriggerEnter(other) end
function GrabBox:Update() end
function GrabBox:OnDisable() end
function GrabBox:Grab() end
function GrabBox:LetGo() end

---@class Grim_AI : MonoBehaviour
---@field PL Transform
---@field ANIMS AnimationClip[]
---@field Attacking boolean
---@field speed number
---@field real_speed number
---@field DED GameObject
---@field dist number
Grim_AI = {}
function Grim_AI:Start() end
---@return IEnumerator
function Grim_AI:Attack() end
---@param spd number
---@param max_dist number
function Grim_AI:SetSpeed(spd, max_dist) end
function Grim_AI:DIE() end
---@return IEnumerator
function Grim_AI:Speed_up() end
function Grim_AI:Update() end

---@class HalfBill : MonoBehaviour
HalfBill = {}
function HalfBill:FixedUpdate() end
function HalfBill:Flip() end

---@class HALLO : MonoBehaviour
---@field AltLightingDir Texture2D
---@field AltLightingLight Texture2D
---@field AltLightingShad Texture2D
HALLO = {}
function HALLO:OnEnable() end
function HALLO:ITISTHETIMEFORHALLOWEENMYFRENS() end
function HALLO:LoadLM() end

---@class HarpPlay : MonoBehaviour
---@field BPM number
---@field current number
HarpPlay = {}
function HarpPlay:Start() end
---@return IEnumerator
function HarpPlay:Note() end

---@class Head_Bob : MonoBehaviour
---@field old Vector2
---@field now Vector2
---@field tempCamAngles Quaternion
---@field tempCamPos Vector3
---@field returnSpeedAmt number
---@field lookRoll number
---@field Player Player_Control_scr
---@field bobAngles Vector3
---@field roll number
---@field old_roll number
---@field BobTimer number
---@field Bobby number
---@field BobAmt number
---@field dampVelocity Vector3
Head_Bob = {}
function Head_Bob:FixedUpdate() end

---@class Head_Track : MonoBehaviour
---@field speed number
---@field max_angles Vector2
---@field target Transform
---@field FetchPL boolean
---@field MinDist number
---@field current Vector3
Head_Track = {}
function Head_Track:OnEnable() end
function Head_Track:Update() end

---@class Heal_on_Enable : MonoBehaviour
---@field amount number
---@field CON CONTROL
---@field duration number
Heal_on_Enable = {}
function Heal_on_Enable:OnEnable() end
---@return IEnumerator
function Heal_on_Enable:Heelies() end

---@class Highlight_on_enable : MonoBehaviour
---@field TARGET GameObject
Highlight_on_enable = {}
function Highlight_on_enable:OnEnable() end

---@class HighscoreUIMan : MonoBehaviour
---@field holder Transform
---@field highscorePrefab GameObject
---@field highscorePrefabs List_GameObject_
---@field saved boolean
---@field ST ShadowTower_CON
---@field CON CONTROL
---@field LM LeadMan
---@field score_test number
---@field details number[]
---@field OBJS GameObject[]
HighscoreUIMan = {}
function HighscoreUIMan:OnEnable() end
---@return IEnumerator
function HighscoreUIMan:Wait() end
---@return IEnumerator
function HighscoreUIMan:Wait2() end
function HighscoreUIMan:BtnBeginFillLeaderboardLocal() end
function HighscoreUIMan:BtnBeginFillLeaderboardGlobal() end
function HighscoreUIMan:BtnBeginFillLeaderboardFriends() end
---@param lDataset List_LeadMan.LeaderboardData_
function HighscoreUIMan:FillLeaderboard(lDataset) end
---@param _prefab GameObject
---@param _lData LeadMan.LeaderboardData
function HighscoreUIMan:FillHighscorePrefab(_prefab, _lData) end

---@class Hold_Data
---@field HD PlayerData
Hold_Data = {}

---@class HUD_flare : MonoBehaviour
---@field handle Transform
---@field t number
---@field COL Color
HUD_flare = {}
function HUD_flare:Start() end
function HUD_flare:Fade() end
function HUD_flare:Update() end

---@class HuntPOS_Place : MonoBehaviour
---@field turn_speed number
---@field DAD Transform
HuntPOS_Place = {}
---@param PLAYER Transform
---@param which number
function HuntPOS_Place:HUNT(PLAYER, which) end
function HuntPOS_Place:Update() end

---@class Idle_Sounds : MonoBehaviour
---@field SNDS AudioClip[]
---@field pitch Vector2
---@field silence_chance number
---@field frequency number
---@field cool number
---@field Throats AudioSource[]
---@field Muffler GameObject
---@field muffled boolean
Idle_Sounds = {}
function Idle_Sounds:OnEnable() end
function Idle_Sounds:Say() end
---@return IEnumerator
function Idle_Sounds:wait_to_speak() end

---@class InSolid : MonoBehaviour
---@field HIT boolean
InSolid = {}
---@param collision Collision
function InSolid:OnCollisionEnter(collision) end

---@class InterpolationFactorController : MonoBehaviour
---@field ORDER_EXECUTION number
---@field Instance InterpolationFactorController
---@field _lastFixedUpdates number[]
---@field _lastIndex number
---@field Factor number
InterpolationFactorController = {}
function InterpolationFactorController:Awake() end
function InterpolationFactorController:Start() end
function InterpolationFactorController:FixedUpdate() end
function InterpolationFactorController:Update() end
---@return number
function InterpolationFactorController:NextIndex() end

---@class InterpolationObjectController : MonoBehaviour
---@field ORDER_EXECUTION number
---@field _transforms InterpolationObjectController.TransformData[]
---@field _index number
InterpolationObjectController = {}
function InterpolationObjectController:Awake() end
function InterpolationObjectController:OnEnable() end
function InterpolationObjectController:BeforeFixedUpdate() end
function InterpolationObjectController:AfterFixedUpdate() end
function InterpolationObjectController:Update() end
function InterpolationObjectController:RestoreActualTransform() end
function InterpolationObjectController:SaveActualTransform() end
function InterpolationObjectController:SetInterpolatedTransform() end
function InterpolationObjectController:ResetTransforms() end
---@return InterpolationObjectController.TransformData
function InterpolationObjectController:CurrentTransformData() end
---@return number
function InterpolationObjectController:NextIndex() end
---@return IEnumerator
function InterpolationObjectController:WaitForEndOfFrame() end
---@return IEnumerator
function InterpolationObjectController:WaitForFixedUpdate() end

---@class InterpolationObjectController.TransformData
---@field position Vector3
---@field rotation Quaternion
---@field scale Vector3
InterpolationObjectController.TransformData = {}

---@class InTrigger : MonoBehaviour
---@field IN boolean
---@field NPC_CHECK boolean
---@field PERSON GameObject
InTrigger = {}
---@param other Collider
function InTrigger:OnTriggerEnter(other) end
---@param other Collider
function InTrigger:OnTriggerExit(other) end

---@class Item_Adjust : MonoBehaviour
---@field CON CONTROL
---@field type number
---@field item string
---@field amount number
---@field ACT GameObject
Item_Adjust = {}
function Item_Adjust:OnEnable() end

---@class Item_Emit : MonoBehaviour
---@field Pl boolean
---@field speed_increase number
---@field force number
Item_Emit = {}
function Item_Emit:Start() end
---@return IEnumerator
function Item_Emit:FIXARC() end
---@return IEnumerator
function Item_Emit:SpeedUp() end

---@class Item_Follow : MonoBehaviour
---@field Target Transform
---@field Offset Vector3
---@field delay number
---@field dist number
---@field PL boolean
Item_Follow = {}
function Item_Follow:Start() end
function Item_Follow:Go() end
function Item_Follow:Update() end

---@class Item_Pickup_scr : MonoBehaviour
---@field type number
---@field Name string
---@field Alt_Name string
---@field PAPPY POP_text_scr
---@field DIS boolean
---@field CON CONTROL
---@field inChest boolean
---@field SAVED AREA_SAVED_ITEM
Item_Pickup_scr = {}
function Item_Pickup_scr:Start() end
---@param other Collider
function Item_Pickup_scr:OnTriggerEnter(other) end
function Item_Pickup_scr:PlsPICKUP() end
---@return IEnumerator
function Item_Pickup_scr:Delay() end
function Item_Pickup_scr:Pickup() end

---@class KanjiText : Text
---@field isKanji boolean
---@field m_TempVerts UIVertex[]
KanjiText = {}
---@param toFill VertexHelper
function KanjiText:OnPopulateMesh(toFill) end

---@class KeyBindTest : MonoBehaviour
---@field actionSet InputActionAsset
---@field TEMP_TEXT string[]
KeyBindTest = {}
---@param focus boolean
function KeyBindTest:OnApplicationFocus(focus) end
function KeyBindTest:LOAD() end
function KeyBindTest:SAVE() end

---@class KeyTrigger : MonoBehaviour
---@field LOOKING_FOR string
---@field failure_message string
---@field check number
---@field CON CONTROL
---@field DAD Useable_Item
---@field did boolean
---@field oth GameObject
KeyTrigger = {}
function KeyTrigger:OnEnable() end
function KeyTrigger:Update() end
---@param other Collider
function KeyTrigger:OnTriggerEnter(other) end
function KeyTrigger:FAIL() end
function KeyTrigger:SUCC() end

---@class Kill_Other : MonoBehaviour
---@field other GameObject
---@field everytime boolean
Kill_Other = {}
function Kill_Other:Start() end
function Kill_Other:OnEnable() end

---@class Ladder_scr : MonoBehaviour
---@field PL Player_Control_scr
---@field use boolean
---@field speed number
---@field step_dist number
---@field last_step Vector3
Ladder_scr = {}
---@param other Collider
function Ladder_scr:OnTriggerEnter(other) end
---@param other Collider
function Ladder_scr:OnTriggerStay(other) end
function Ladder_scr:SND() end
---@param other Collider
function Ladder_scr:OnTriggerExit(other) end

---@class Lant_scr : MonoBehaviour
---@field POI Player_Poison
---@field crystal boolean
Lant_scr = {}
function Lant_scr:Start() end
function Lant_scr:Update() end

---@class LeadMan : MonoBehaviour
---@field s_currentLeaderboard SteamLeaderboard_t
---@field s_initialized boolean
---@field m_findResult CallResult_LeaderboardFindResult_t_
---@field m_uploadResult CallResult_LeaderboardScoreUploaded_t_
---@field m_downloadResult CallResult_LeaderboardScoresDownloaded_t_
---@field busy boolean
---@field LeaderboardDataset List_LeadMan.LeaderboardData_
LeadMan = {}
---@param score number
---@param details number[]
function LeadMan:UpdateScore(score, details) end
function LeadMan:Load() end
---@param pCallback LeaderboardFindResult_t
---@param failure boolean
function LeadMan:OnLeaderboardFindResult(pCallback, failure) end
---@param pCallback LeaderboardScoreUploaded_t
---@param failure boolean
function LeadMan:OnLeaderboardUploadResult(pCallback, failure) end
---@param _type ELeaderboardDataRequest
---@param entries number
function LeadMan:GetLeaderBoardData(_type, entries) end
---@param pCallback LeaderboardScoresDownloaded_t
---@param failure boolean
function LeadMan:OnLeaderboardDownloadResult(pCallback, failure) end

---@class LeadMan.LeaderboardData
---@field username string
---@field rank number
---@field score number
---@field lvl number
---@field clas number
LeadMan.LeaderboardData = {}

---@class Lerp_effect : MonoBehaviour
---@field POS Vector3[]
---@field SCALE Vector3[]
---@field ROT Vector3[]
---@field speed number
---@field t number
---@field loop boolean
---@field offset number
Lerp_effect = {}
---@return IEnumerator
function Lerp_effect:LOOPY() end
function Lerp_effect:OnEnable() end
function Lerp_effect:Update() end

---@class Level_Load_Effect : MonoBehaviour
---@field LEVEL string
---@field TXT TextMeshProUGUI
---@field Carried_DATA PlayerData
---@field Build_Override number
Level_Load_Effect = {}
---@param LVL string
---@return IEnumerator
function Level_Load_Effect:CoLoadNextScene(LVL) end
---@param LVL string
---@return IEnumerator
function Level_Load_Effect:CoLoadNextSceneDLC(LVL) end
function Level_Load_Effect:OnEnable() end

---@class LevelName
---@field MainMenu LevelName
---@field CHAR_CREATE LevelName
---@field PITT_A1 LevelName
---@field HUB_01 LevelName
---@field Gameover LevelName
---@field FOREST_A1 LevelName
---@field SEWER_A1 LevelName
---@field LAKE LevelName
---@field HAUNT LevelName
---@field ARCHIVES LevelName
---@field CAS_1 LevelName
---@field PITT_B1 LevelName
---@field FOREST_B1 LevelName
---@field CAS_2 LevelName
---@field CAVE LevelName
---@field WALL_01 LevelName
---@field CAS_3 LevelName
---@field TOWER LevelName
---@field END_E LevelName
---@field PRISON LevelName
---@field ARENA LevelName
---@field ARENA2 LevelName
---@field WhatWillBeAtTheEnd LevelName
---@field END_TOWN LevelName
---@field END_B LevelName
---@field VOID LevelName
---@field END_EVID LevelName
---@field END_A LevelName
---@field CAS_PITT LevelName
---@field DETHLAND LevelName
---@field DLC_LOB LevelName
---@field DLC_HUB LevelName
---@field DLC_WELL LevelName
---@field DLC_SEWER LevelName
---@field DLC_LAKE LevelName
---@field DLC_GARDEN LevelName
---@field DLC_CHASM LevelName
---@field DLC_HAUNT LevelName
---@field NULL LevelName
LevelName = {}

---@class Light_Fade : MonoBehaviour
---@field LT Light
---@field COL Color
---@field t number
---@field CURR_ROUT Coroutine
---@field CURR_ROUT2 Coroutine
Light_Fade = {}
---@return IEnumerator
function Light_Fade:FADE_OUT() end
---@return IEnumerator
function Light_Fade:FADE_IN() end
function Light_Fade:OnEnable() end
function Light_Fade:UNLOAD() end

---@class Lighting_Zone : MonoBehaviour
---@field CON CONTROL
---@field AmbientLight Color
---@field FogColor Color
---@field FogBounds Vector2
---@field Auto boolean
---@field speed number
---@field OldAmb Color
---@field OldFog Color
---@field OldBounds Vector2
Lighting_Zone = {}
function Lighting_Zone:Start() end
---@param other Collider
function Lighting_Zone:OnTriggerEnter(other) end

---@class LightSourceSharing : MonoBehaviour
---@field Sources number
---@field MaxIntense number
---@field MaxRange number
LightSourceSharing = {}
function LightSourceSharing:Start() end
function LightSourceSharing:Update() end

---@class LITNIN_WATER : MonoBehaviour
LITNIN_WATER = {}
function LITNIN_WATER:OnEnable() end

---@class Load_Area : MonoBehaviour
---@field Load GameObject
---@field UnLoad GameObject
---@field Fade boolean
---@field AutoOff boolean
Load_Area = {}
---@param other Collider
function Load_Area:OnTriggerEnter(other) end
---@param other Collider
function Load_Area:OnTriggerExit(other) end

---@class Load_IMG : MonoBehaviour
---@field HUD Menus
Load_IMG = {}
---@param focus boolean
function Load_IMG:OnApplicationFocus(focus) end
function Load_IMG:OnEnable() end
---@param filePath string
---@return Texture2D
function Load_IMG:LoadPNG(filePath) end

---@class LoadAltText : MonoBehaviour
---@field index number
LoadAltText = {}
function LoadAltText:Awake() end

---@class LoadRebinds : MonoBehaviour
---@field actionSet InputActionAsset
LoadRebinds = {}
function LoadRebinds:Awake() end

---@class LOB_CON : MonoBehaviour
---@field PL GameObject
---@field type number
---@field off_z number
---@field off_y number
---@field PROP_Z number
---@field PROP_Y number
---@field ROOM1 GameObject
---@field ROOM2 GameObject
---@field LAYOUTS1 GameObject[]
---@field LAYOUTS2 GameObject[]
LOB_CON = {}
function LOB_CON:FixedUpdate() end
function LOB_CON:SetProps() end
---@param Offset Vector3
function LOB_CON:Frag(Offset) end

---@class LocalizationSetting : MonoBehaviour
---@field LABEL TextMeshProUGUI
---@field DROP TMP_Dropdown
---@field MENU Menus
---@field LABEL2 TextMeshProUGUI
---@field NAMEPLATE GameObject
---@field FONTS TMP_FontAsset[]
LocalizationSetting = {}
function LocalizationSetting:OnEnable() end
function LocalizationSetting:FixFallbacks() end
function LocalizationSetting:Start() end
function LocalizationSetting:Set() end

---@class LocalizeAssets : MonoBehaviour
---@field ON_TAR GameObject[]
---@field LANGS string[]
LocalizeAssets = {}
function LocalizeAssets:OnEnable() end
function LocalizeAssets:Set() end

---@class LocalTextHolder : MonoBehaviour
---@field HELD_TXTS string[]
---@field HELD_ITEMS string[]
LocalTextHolder = {}
function LocalTextHolder:Awake() end

---@class Loot_scr : MonoBehaviour
---@field LOOTS Loot_scr.Reward[]
Loot_scr = {}
---@param NEW_ITEM GameObject
---@param NEW_CHANCE number
function Loot_scr:AddLoot(NEW_ITEM, NEW_CHANCE) end
function Loot_scr:OnEnable() end

---@class Loot_scr.Reward
---@field ITEM GameObject
---@field CHANCE number
Loot_scr.Reward = {}

---@class Lore_Loader : MonoBehaviour
---@field Babies Lore_Loader.Baby[]
Lore_Loader = {}
function Lore_Loader:OnEnable() end

---@class Lore_Loader.Baby
---@field OBJ GameObject
---@field type number
Lore_Loader.Baby = {}

---@class LoreBlock : MonoBehaviour
---@field stage number
---@field PL Player_Control_scr
---@field PAP POP_text_scr
---@field test_string string
---@field which number
---@field cooling boolean
LoreBlock = {}
function LoreBlock:ACT() end
function LoreBlock:GenerateLOB() end
---@param other Collider
function LoreBlock:OnTriggerExit(other) end
---@return IEnumerator
function LoreBlock:Cool() end

---@class LunacyGain : MonoBehaviour
---@field amount number
---@field CON CONTROL
LunacyGain = {}
---@param other Collider
function LunacyGain:OnTriggerStay(other) end

---@class LVG_obj : MonoBehaviour
---@field obj number
---@field Prefabs GameObject[]
---@field MEL GameObject
---@field AI AI_simple
---@field ROOT Transform
---@field BABY GameObject
---@field SND Random_Snd_scr
---@field BAB GameObject
LVG_obj = {}
function LVG_obj:Start() end
function LVG_obj:SpawnAlt() end
function LVG_obj:Spawn() end
---@return IEnumerator
function LVG_obj:Check() end

---@class LVL_Effect : MonoBehaviour
---@field TXT1 TextMeshProUGUI
---@field AUD AudioSource
---@field PL_LVL number
---@field PL_NEW_LVL number
LVL_Effect = {}
function LVL_Effect:LVL_GO_UPPERS() end
---@param which number
function LVL_Effect:LVL_STAT_GO_UPPERS(which) end
---@return IEnumerator
function LVL_Effect:ANIMATE() end

---@class Magic_scr : MonoBehaviour
---@field Player GameObject
---@field MAG GameObject
---@field cooling number
---@field charge number
---@field stats string
---@field desc string
---@field ICON2 Sprite
---@field snds AudioClip[]
---@field MAG_COOLDOWN number
---@field ICON_SPR Image
---@field ICON_SPR2 Image
---@field ICON_SPR3 Image
---@field IsCharging boolean
---@field ICON Sprite
---@field MAG_TYPE number
---@field MAG_DAMAGE number
---@field MAG_CHARGE_TIME number
---@field MAG_CHILD string
---@field MAG_COST number
---@field MAG_COLOR Color
---@field MAG_COLOR2 Color
---@field MAG_FADE number
---@field MAG_LIFE number
---@field MAG_BL boolean
---@field MAG_ELEM number
---@field last_cast number
---@field cast_time_build number
---@field MIN_CHARGE_TIME number
---@field TXT_ID number
Magic_scr = {}
function Magic_scr:OnEnable() end
function Magic_scr:SetValues() end
---@param amount number
function Magic_scr:Charging(amount) end
---@return IEnumerator
function Magic_scr:FILL() end
function Magic_scr:Update() end
function Magic_scr:Cast() end

---@class MainMenu : MonoBehaviour
---@field SKIP boolean
---@field busy_time number
---@field menu number
---@field SLOT Vector2
---@field SLOT_MAX Vector2
---@field slot_max number
---@field h_slot number
---@field snds AudioClip[]
---@field MENUS GameObject[]
---@field main_objs GameObject[]
---@field Boxy GameObject
---@field Colors Color[]
---@field t number
---@field old_pos Vector3
---@field old_scale Vector3
---@field Aest_Names string[]
---@field menu_txt TextMeshProUGUI[]
MainMenu = {}
function MainMenu:Start() end
function MainMenu:CANCEL() end
function MainMenu:SUBMIT() end
---@param clip number
function MainMenu:Audio(clip) end
---@param value number
function MainMenu:HOR(value) end
---@param value number
function MainMenu:VERT(value) end
---@param snappy Vector2
function MainMenu:SNAP(snappy) end
---@param change_to number
---@param slot_to number
function MainMenu:MenuChange(change_to, slot_to) end
function MainMenu:GoOpening() end
function MainMenu:Update() end
---@param adjust number
function MainMenu:SetColor(adjust) end
---@param Box number
function MainMenu:SetBox(Box) end

---@class Make_PL_Face : MonoBehaviour
---@field CON CONTROL
---@field NEW_ROT Vector3
Make_PL_Face = {}
function Make_PL_Face:OnEnable() end

---@class Manual : MonoBehaviour
---@field current_page number
---@field cool number
---@field TEXS Texture2D[]
---@field MAT1 Material
---@field MAT2 Material
---@field SNDs AudioClip[]
Manual = {}
function Manual:Start() end
---@param dir number
function Manual:Turn(dir) end
---@return IEnumerator
function Manual:LoadData() end
---@return IEnumerator
function Manual:Back() end

---@class Material_A_fade_scr : MonoBehaviour
---@field Colors Color[]
---@field time number
---@field Skinned boolean
---@field Current_Col Color
---@field t number
Material_A_fade_scr = {}
function Material_A_fade_scr:Update() end

---@class Material_Effect : MonoBehaviour
---@field SKIN SkinnedMeshRenderer
---@field value number
Material_Effect = {}
function Material_Effect:Update() end

---@class Material_Flash : MonoBehaviour
---@field MAT Material
---@field E boolean
---@field E2 boolean
---@field Main boolean
---@field COL1 Color
---@field COL2 Color
---@field fade_speed number
---@field once boolean
---@field inst boolean
---@field scroll_speed_x number
---@field scroll_speed_y number
---@field t number
---@field offset Vector2
---@field water_fix boolean
Material_Flash = {}
function Material_Flash:OnEnable() end
function Material_Flash:Update() end

---@class MAX_CHECK : MonoBehaviour
---@field NAME string
---@field MAX number
---@field COUNT number
---@field ME boolean
MAX_CHECK = {}
function MAX_CHECK:OnEnable() end

---@class Menu_Control_scr : MonoBehaviour
---@field CON CONTROL
---@field MENU_CON Menus
---@field HUD GameObject
---@field Cur Texture2D
---@field stuck boolean
---@field mouse boolean
---@field smooth_hor boolean
---@field frame_based boolean
---@field cutoff number
---@field mouse_move Vector2
---@field MOVE Vector2
Menu_Control_scr = {}
---@param OnMaus boolean
function Menu_Control_scr:MAUS(OnMaus) end
---@param value InputValue
function Menu_Control_scr:OnNavigate(value) end
function Menu_Control_scr:OnSubmit() end
function Menu_Control_scr:OnCancel() end
---@param slot Vector2
function Menu_Control_scr:SNAP(slot) end
function Menu_Control_scr:OnJump_R() end
---@param mov Vector2
function Menu_Control_scr:SET_MAUS_MOVE(mov) end
function Menu_Control_scr:OnJump_L() end
---@param value InputValue
function Menu_Control_scr:OnClick(value) end
function Menu_Control_scr:OnINV() end
function Menu_Control_scr:Start() end
function Menu_Control_scr:OnMaus_On() end
function Menu_Control_scr:OnMaus_Off() end
function Menu_Control_scr:Update() end

---@class Menus : MonoBehaviour
---@field CON CONTROL
---@field SHOP Shop_Inventory
---@field ALKI Alki
---@field MATTER_TXT string[]
---@field COMP Compass_control
---@field current_menu number
---@field sub_menu number
---@field wait_time number
---@field EQ_SEL number
---@field EQ_SLOT number
---@field EQ_SLOT2 number
---@field current_query number
---@field TXT TextMeshProUGUI[]
---@field SEL Image
---@field SEL_B Coroutine
---@field SEL_BB boolean
---@field MAUS GameObject
---@field MENUS GameObject[]
---@field SUBMENUS GameObject[]
---@field ITEMS GameObject[]
---@field Sliders Slider[]
---@field SNDS AudioClip[]
---@field Classes Menus.CharClass[]
---@field C_ART Sprite[]
---@field ELEM Sprite[]
---@field Last_Clicked GameObject
---@field Return_Clicked GameObject
---@field Last_Timeout number
---@field HeldAltText string[]
Menus = {}
function Menus:SET() end
---@param NW number
function Menus:SETSLOT(NW) end
---@param which number
function Menus:Audio(which) end
function Menus:AskQuestion() end
function Menus:Cancel() end
function Menus:Update() end
---@return IEnumerator
function Menus:SEL_BOUNCE() end
function Menus:LoadSub() end
function Menus:LoadMenu() end
---@param which number
function Menus:Click(which) end
---@param adjust string
function Menus:FixItems(adjust) end
function Menus:MATTERLOAD() end
---@return boolean
function Menus:DoubleClick() end
function Menus:RECIPELOAD() end
function Menus:Navi() end
function Menus:ItemLoad() end
---@param which number
---@return IEnumerator
function Menus:FIX(which) end
---@param which number
function Menus:SET_E(which) end
function Menus:SortArray() end
function Menus:SortArray2() end
function Menus:SortArray3() end
---@param text2load number
function Menus:LoadText(text2load) end

---@class Menus.CharClass
---@field name string
---@field desc string
---@field LVL number
---@field STR number
---@field DEF number
---@field SPD number
---@field DEX number
---@field INT number
---@field RES number
Menus.CharClass = {}

---@class Merchant_scr : MonoBehaviour
---@field type number
---@field CON CONTROL
---@field POP POP_text_scr
---@field cool_bro number
Merchant_scr = {}
function Merchant_scr:Awake() end
function Merchant_scr:ACT() end

---@class Mid_Attack_Stat : MonoBehaviour
---@field AI AI_simple
---@field speed_adjust number
---@field accuracy number
---@field AI2 AI_companion
Mid_Attack_Stat = {}
function Mid_Attack_Stat:OnEnable() end

---@class Migo_Vis : MonoBehaviour
---@field CON CONTROL
---@field LIT number
---@field Adjuster boolean
---@field MOM Migo_Vis
Migo_Vis = {}
function Migo_Vis:OnEnable() end
---@return IEnumerator
function Migo_Vis:Check() end

---@class Money_Damage : MonoBehaviour
---@field power number
---@field scaled_power number
---@field hold_power number
---@field CON CONTROL
---@field POPPY POP_text_scr
---@field REG_DAMAGE Damage_Trigger
Money_Damage = {}
function Money_Damage:Start() end
---@param obj Collider
function Money_Damage:OnTriggerEnter(obj) end

---@class MoneySpawn : MonoBehaviour
---@field CON CONTROL
---@field amount number
MoneySpawn = {}
function MoneySpawn:Start() end
---@return IEnumerator
function MoneySpawn:SPAWN() end

---@class Moon_Light : MonoBehaviour
---@field NORM_COLOR Color
---@field MOON_COLOR Color
---@field NORM_COLOR2 Color
---@field MOON_COLOR2 Color
---@field Lights Light[]
---@field Mats Material[]
---@field MOON SimpleMoon
Moon_Light = {}
function Moon_Light:OnEnable() end

---@class Moon_scr : MonoBehaviour
---@field Is2D boolean
---@field LightSource GameObject
---@field Disk GameObject
---@field AX GameObject
---@field Moon_Size number
---@field Moon_Phase number
---@field distance number
---@field Moon_ang Vector3
---@field real_dist number
---@field testy number
---@field first_moon number
Moon_scr = {}
function Moon_scr:Start() end
function Moon_scr:LoadMoon() end
function Moon_scr:Update() end

---@class MoonHeal : MonoBehaviour
---@field MOON SimpleMoon
---@field AI AI_simple
---@field RatePerSecond number
---@field Always boolean
MoonHeal = {}
function MoonHeal:Start() end
---@return IEnumerator
function MoonHeal:Check() end
---@return IEnumerator
function MoonHeal:Heal() end

---@class MoonHero_Note : MonoBehaviour
---@field direction number
---@field speed number
---@field safety number
---@field RG RythmGame
MoonHero_Note = {}
function MoonHero_Note:OnEnable() end
function MoonHero_Note:FixedUpdate() end
---@return IEnumerator
function MoonHero_Note:HurtPL() end

---@class MoveItem : MonoBehaviour
---@field Target Transform
---@field POS Vector3
MoveItem = {}
function MoveItem:OnEnable() end

---@class MoveToPlayer : MonoBehaviour
---@field ResetRotation boolean
---@field Speed number
MoveToPlayer = {}
function MoveToPlayer:Start() end
function MoveToPlayer:FixedUpdate() end

---@class Muse_fire : MonoBehaviour
---@field track AudioClip
---@field track_info string
---@field volume number
---@field Auto boolean
---@field Trigger boolean
---@field mute boolean
---@field delay number
Muse_fire = {}
function Muse_fire:Start() end
---@param other Collider
function Muse_fire:OnTriggerEnter(other) end

---@class MUSE_scr : MonoBehaviour
---@field MIXER AudioMixer
---@field SRC1 AudioSource
---@field SRC2 AudioSource
---@field SRC1_VOL number
---@field SRC2_VOL number
---@field LAST AudioSource
---@field NEXT AudioSource
---@field current number
---@field T number
---@field MAX_VOL number
MUSE_scr = {}
function MUSE_scr:Awake() end
---@param vol number
function MUSE_scr:SetVol(vol) end
function MUSE_scr:Undeth() end
function MUSE_scr:Mute() end
---@param track AudioClip
---@param Track_Info string
---@param vol number
function MUSE_scr:NewTrack(track, Track_Info, vol) end
function MUSE_scr:Update() end
---@param name string
---@param fade number
function MUSE_scr:ChangeSnapShot(name, fade) end

---@class MUSE_TRIG : MonoBehaviour
---@field MOM MUSE_scr
---@field shot string
---@field fade number
MUSE_TRIG = {}
function MUSE_TRIG:Start() end
---@param other Collider
function MUSE_TRIG:OnTriggerEnter(other) end
function MUSE_TRIG:Fire() end

---@class NAMEPLATE_LOC : MonoBehaviour
---@field MATS Material[]
NAMEPLATE_LOC = {}
function NAMEPLATE_LOC:OnEnable() end

---@class NPC_Bar : MonoBehaviour
---@field SLID Slider
---@field TXT TextMeshProUGUI
---@field wait_time number
---@field fading boolean
NPC_Bar = {}
function NPC_Bar:OnEnable() end
---@param h number
---@param max_h number
---@param n string
function NPC_Bar:Splash(h, max_h, n) end
---@return IEnumerator
function NPC_Bar:Fade() end

---@class NPC_behavior : MonoBehaviour
---@field STAT NPC_stats
---@field AI Basic_AI
---@field Can_Retreat boolean
---@field Has_Ranged boolean
---@field MOVES string[]
---@field MOVE_DELAY number[]
---@field MOVE_ANIM AnimationClip[]
---@field ZONES InTrigger[]
---@field MOVE_DAMAGE number[]
---@field ATK_snds AudioClip[]
---@field ATK string
---@field ATK_SLOT number
---@field attack_wait number
---@field zoney number
NPC_behavior = {}
function NPC_behavior:Start() end
function NPC_behavior:Update() end
---@param zone number
function NPC_behavior:Check4Damage(zone) end
function NPC_behavior:DetermineAtk() end
function NPC_behavior:Attack() end

---@class NPC_Color : MonoBehaviour
---@field MATS Material[]
---@field Desired Color
---@field speed number
NPC_Color = {}
function NPC_Color:FixedUpdate() end

---@class NPC_Control : MonoBehaviour
---@field STAT NPC_stats
---@field AI Basic_AI
---@field target_distance number
---@field Move_ANIMS AnimationClip[]
---@field Attack_ANIMS AnimationClip[]
---@field Attack_RANGES Vector2[]
---@field Attack_Chance Vector2[]
---@field Attack_Cooldown Vector2[]
---@field Attack_Stamina number[]
---@field Stamina Vector2
---@field UseZones boolean
---@field ZONES InTrigger[]
---@field MinMax_Range Vector2
NPC_Control = {}
function NPC_Control:Start() end
function NPC_Control:TryAttack() end
---@param att number
function NPC_Control:RunAttack(att) end
function NPC_Control:Retreat() end
function NPC_Control:Update() end

---@class NPC_damage : MonoBehaviour
---@field range number
---@field force number
---@field amount number
---@field element number
---@field Mask LayerMask
NPC_damage = {}
function NPC_damage:OnEnable() end

---@class NPC_Dialog : MonoBehaviour
---@field Character string
---@field first_intro string
---@field random_intros string[]
---@field speech string[]
---@field exprssion Vector3[]
---@field special_speech string[]
---@field talk_speed number
---@field CutScene boolean
---@field mouth_mult number
---@field TALK_TEXT TMP_Text
---@field Mouth SkinnedMeshRenderer
---@field Eyes SkinnedMeshRenderer
---@field PLAYER_NAME string
---@field Current_Text string
---@field busy boolean
---@field talked number
---@field DIALOG GameObject
---@field DIA_NAME TextMeshProUGUI
NPC_Dialog = {}
function NPC_Dialog:Awake() end
function NPC_Dialog:ACT() end
function NPC_Dialog:OnTriggerEnter() end
function NPC_Dialog:OnTriggerExit() end
function NPC_Dialog:Hello() end
function NPC_Dialog:Goodbye() end
---@param what string
function NPC_Dialog:Say(what) end
function NPC_Dialog:SkipSpeech() end
---@return IEnumerator
function NPC_Dialog:AnimateText() end

---@class NPC_Play_Music : MonoBehaviour
---@field HT Head_Track
---@field AUD AudioSource
---@field CLIPS AnimationClip[]
---@field ANIM Animation
---@field FACES GameObject[]
---@field MAX_VOL number
---@field DEMI boolean
---@field POS Transform[]
NPC_Play_Music = {}
function NPC_Play_Music:OnEnable() end
function NPC_Play_Music:StopMusic() end
---@return IEnumerator
function NPC_Play_Music:FadeIN() end
function NPC_Play_Music:PlayMusic() end

---@class NPC_Scaling : MonoBehaviour
---@field Scaling_Type number
---@field BODY_PARTS OBJ_HEALTH[]
---@field HURTS Damage_Trigger[]
---@field AI AI_simple
---@field CON CONTROL
---@field MOON SimpleMoon
---@field scale_str number
NPC_Scaling = {}
function NPC_Scaling:OnEnable() end
---@return IEnumerator
function NPC_Scaling:Delay() end
function NPC_Scaling:Scale_NPC() end

---@class NPC_stats : MonoBehaviour
---@field ATK number
---@field INT number
---@field HP number
---@field START_HP number
---@field SPD number
---@field DEX number
---@field GUMPTION number
---@field CHASE_TIME number
---@field EXP number
---@field DED string
---@field FEAR number
---@field AGR number
---@field ELEMENT number
NPC_stats = {}
function NPC_stats:Die() end
function NPC_stats:Start() end
function NPC_stats:Update() end

---@class NPC_SYS : MonoBehaviour
---@field CON CONTROL
---@field FABS GameObject[]
---@field NPCS AI_simple[]
NPC_SYS = {}
function NPC_SYS:Start() end
---@return IEnumerator
function NPC_SYS:DELAY() end
function NPC_SYS:LOAD() end

---@class NPC_Turrent : MonoBehaviour
---@field AI_TARGET AI_simple
---@field TURRENT Transform
---@field Cooldown number
---@field Ammo number
---@field KILL Auto_Kill
---@field Behavior Coroutine
NPC_Turrent = {}
---@param other Collider
function NPC_Turrent:OnTriggerEnter(other) end
---@param other Collider
function NPC_Turrent:OnTriggerExit(other) end
function NPC_Turrent:Alert() end
---@return IEnumerator
function NPC_Turrent:Attack() end
function NPC_Turrent:Die() end
function NPC_Turrent:Shoot() end

---@class NPC_wait : MonoBehaviour
NPC_wait = {}
function NPC_wait:OnEnable() end

---@class OBJ_HEALTH : MonoBehaviour
---@field DED string
---@field Health number
---@field Shake boolean
---@field shake_time number
---@field type number
---@field dest_type number
---@field attack_controlled number
---@field POS Vector3
---@field MOM GameObject
---@field Damage_Mult number[]
---@field temperature number
---@field threshold number
---@field poi number
---@field HURTED GameObject
---@field use_MOM_thres boolean
---@field shk Coroutine
---@field NPCbar ShowNPCBar
OBJ_HEALTH = {}
---@param which number
function OBJ_HEALTH:BURN(which) end
function OBJ_HEALTH:OnEnable() end
---@param damage Vector2
function OBJ_HEALTH:Hurt(damage) end
---@return IEnumerator
function OBJ_HEALTH:SHAKE() end
---@param length number
function OBJ_HEALTH:Start_Shake(length) end
function OBJ_HEALTH:Die() end

---@class ObjectBlock : MonoBehaviour
---@field POS Vector3
---@field living boolean
ObjectBlock = {}
function ObjectBlock:Start() end
function ObjectBlock:BecomeAlive() end
---@return IEnumerator
function ObjectBlock:Alive() end

---@class Objectmacy_scr : MonoBehaviour
Objectmacy_scr = {}
---@param obj Collider
function Objectmacy_scr:OnTriggerEnter(obj) end

---@class OFF_ALKI : MonoBehaviour
---@field HUD Menus
---@field AL Alki
OFF_ALKI = {}
---@param other Collider
function OFF_ALKI:OnTriggerExit(other) end
---@param other Collider
function OFF_ALKI:OnTriggerEnter(other) end

---@class Offset_Body_scr : MonoBehaviour
---@field offset Vector2
---@field scale_change number
---@field Attach Transform
---@field distance number
---@field NormScale Vector3
---@field MaxScale Vector3
Offset_Body_scr = {}
function Offset_Body_scr:Start() end
function Offset_Body_scr:Update() end

---@class OnDialogActivate : MonoBehaviour
---@field OnObj GameObject
---@field OffObj GameObject
OnDialogActivate = {}
function OnDialogActivate:OnGreet() end
function OnDialogActivate:OnBye() end

---@class OnOn : MonoBehaviour
---@field ACT GameObject
OnOn = {}
function OnOn:OnEnable() end

---@class Parent_Trig : MonoBehaviour
---@field Target Transform
---@field Target2 Transform
Parent_Trig = {}
---@param other Collider
function Parent_Trig:OnTriggerEnter(other) end
---@param other Collider
function Parent_Trig:OnTriggerExit(other) end

---@class PB_ActiveTab
---@field About PB_ActiveTab
---@field PrefabPaint PB_ActiveTab
---@field Settings PB_ActiveTab
---@field Saves PB_ActiveTab
---@field PrefabErase PB_ActiveTab
PB_ActiveTab = {}

---@class PB_Direction
---@field Up PB_Direction
---@field Down PB_Direction
---@field Left PB_Direction
---@field Right PB_Direction
---@field Forward PB_Direction
---@field Backward PB_Direction
PB_Direction = {}

---@class PB_DragModType
---@field Position PB_DragModType
---@field Rotation PB_DragModType
---@field Scale PB_DragModType
PB_DragModType = {}

---@class PB_EraseDetectionType
---@field Collision PB_EraseDetectionType
---@field Distance PB_EraseDetectionType
PB_EraseDetectionType = {}

---@class PB_EraseTypes
---@field PrefabsInBrush PB_EraseTypes
---@field PrefabsInBounds PB_EraseTypes
PB_EraseTypes = {}

---@class PB_PaintType
---@field Surface PB_PaintType
---@field Physics PB_PaintType
---@field Single PB_PaintType
PB_PaintType = {}

---@class PB_ParentingStyle
---@field None PB_ParentingStyle
---@field Surface PB_ParentingStyle
---@field SingleParent PB_ParentingStyle
---@field ClosestFromList PB_ParentingStyle
---@field RoundRobin PB_ParentingStyle
PB_ParentingStyle = {}

---@class PB_PrefabDisplayType
---@field Icon PB_PrefabDisplayType
---@field List PB_PrefabDisplayType
PB_PrefabDisplayType = {}

---@class PB_SaveApplicationType
---@field Set PB_SaveApplicationType
---@field Multiply PB_SaveApplicationType
PB_SaveApplicationType = {}

---@class PB_SaveObject : ScriptableObject
---@field prefabList List_GameObject_
---@field paintType PB_PaintType
---@field brushSize number
---@field minBrushSize number
---@field maxBrushSize number
---@field paintDeltaDistance number
---@field maxPaintDeltaDistance number
---@field minPaintDeltaDistance number
---@field prefabsPerStroke number
---@field maxprefabsPerStroke number
---@field minprefabsPerStroke number
---@field spawnHeight number
---@field addRigidbodyToPaintedPrefab boolean
---@field physicsIterations number
---@field checkLayer boolean
---@field checkTag boolean
---@field checkSlope boolean
---@field requiredTagMask number
---@field requiredLayerMask number
---@field minRequiredSlope number
---@field maxRequiredSlope number
---@field prefabOriginOffset Vector3
---@field prefabRotationOffset Vector3
---@field draggingAction PB_DragModType
---@field rotationAxis PB_Direction
---@field rotationSensitivity number
---@field parentingStyle PB_ParentingStyle
---@field parent GameObject
---@field rotateToMatchSurface boolean
---@field rotateSurfaceDirection PB_Direction
---@field randomizeRotation boolean
---@field minXRotation number
---@field maxXRotation number
---@field minYRotation number
---@field maxYRotation number
---@field minZRotation number
---@field maxZRotation number
---@field scaleType PB_ScaleType
---@field scaleApplicationType PB_SaveApplicationType
---@field minScale number
---@field maxScale number
---@field minXScale number
---@field maxXScale number
---@field minYScale number
---@field maxYScale number
---@field minZScale number
---@field maxZScale number
---@field parentList List_GameObject_
---@field eraseBrushSize number
---@field minEraseBrushSize number
---@field maxEraseBrushSize number
---@field eraseType PB_EraseTypes
---@field checkLayerForErase boolean
---@field checkTagForErase boolean
---@field checkSlopeForErase boolean
---@field requiredTagMaskForErase number
---@field requiredLayerMaskForErase number
---@field minRequiredSlopeForErase number
---@field maxRequiredSlopeForErase number
---@field eraseDetection PB_EraseDetectionType
---@field paintBrushHotKey KeyCode
---@field paintBrushHoldKey boolean
---@field removeBrushHotKey KeyCode
---@field removeBrushHoldKey boolean
---@field disableBrushHotKey KeyCode
---@field disableBrushHoldKey boolean
PB_SaveObject = {}

---@class PB_SaveOptions
---@field New PB_SaveOptions
---@field Open PB_SaveOptions
---@field Save PB_SaveOptions
---@field SaveAs PB_SaveOptions
---@field ComfirationOverwrite PB_SaveOptions
---@field ComfirmationDelete PB_SaveOptions
---@field ComfirmationOpen PB_SaveOptions
PB_SaveOptions = {}

---@class PB_ScaleType
---@field None PB_ScaleType
---@field SingleValue PB_ScaleType
---@field MultiAxis PB_ScaleType
PB_ScaleType = {}

---@class PhalaxSummon : MonoBehaviour
---@field PL Player_Control_scr
---@field COUNT number
---@field RANK number
---@field Others PhalaxSummon[]
---@field CRAP InputValue
---@field Gone boolean
PhalaxSummon = {}
function PhalaxSummon:OnEnable() end
function PhalaxSummon:OnFire() end
---@return IEnumerator
function PhalaxSummon:GO() end
function PhalaxSummon:FixedUpdate() end

---@class PixelNostalgia : MonoBehaviour
---@field _settings PixelNostalgiaSettings
---@field cameraPixelDim Vector2Int
---@field renderContext PixelNostalgia.RenderContext
---@field settings PixelNostalgiaSettings
PixelNostalgia = {}
function PixelNostalgia:OnEnable() end
function PixelNostalgia:FIX() end
function PixelNostalgia:OnDisable() end
function PixelNostalgia:UpdateEffectSettings() end
function PixelNostalgia:Update() end
function PixelNostalgia:Init() end
---@param context PixelNostalgia.RenderContext
function PixelNostalgia:Render(context) end

---@class PixelNostalgia.RenderContext
---@field camera Camera
---@field isSceneView boolean
---@field command CommandBuffer
---@field source RenderTargetIdentifier
---@field destination RenderTargetIdentifier
PixelNostalgia.RenderContext = {}

---@class PixelNostalgiaSettings : ScriptableObject
---@field pixelNostalgiaMaterial Material
---@field bayerTextures Texture2D[]
---@field asciiLUT Texture
---@field bayerIndex number
---@field pixelatedTexture RenderTexture
---@field windowSize Vector2
---@field rBitDepth number
---@field gBitDepth number
---@field bBitDepth number
---@field grayscaleDepth number
---@field grayscale boolean
---@field autoSelectSeparation number
---@field ditherSeparation number
---@field doDithering boolean
---@field matchCameraSize boolean
---@field doAscii boolean
---@field doCRT boolean
---@field scalarSize number
---@field disableInScene boolean
---@field customWindowSize Vector2
---@field selectedSizeOption number
---@field selectedBitDepthOption number
---@field recreateTexture boolean
PixelNostalgiaSettings = {}
function PixelNostalgiaSettings:RecreateTexture() end
function PixelNostalgiaSettings:CreateMaterial() end
function PixelNostalgiaSettings:ReleaseResources() end

---@class PL_Freeze : MonoBehaviour
---@field PL Player_Control_scr
---@field frozen boolean
PL_Freeze = {}
function PL_Freeze:Start() end

---@class Place_on_Ground : MonoBehaviour
---@field LOOTED boolean
Place_on_Ground = {}
function Place_on_Ground:OnEnable() end
function Place_on_Ground:BOUNCE() end

---@class PlanarReflectionCaster : MonoBehaviour
---@field _reflectionTex number
---@field _reflectionDepth number
---@field _reflectionFog number
---@field _blurReflectionTex number
---@field castFromRenderer PlanarReflectionRenderer
---@field BlurMaterial Material
---@field castDepth boolean[]
---@field castReflection boolean[]
---@field castFog boolean[]
---@field blurSettings PlanarReflectionCaster.BlurSettings[]
---@field rend Renderer
---@field mBlock MaterialPropertyBlock
PlanarReflectionCaster = {}
function PlanarReflectionCaster:OnEnable() end
function PlanarReflectionCaster:OnDisable() end
---@param context ScriptableRenderContext
---@param cam Camera
function PlanarReflectionCaster:BlackReflection(context, cam) end
---@param cam Camera
function PlanarReflectionCaster:AssignReflections(cam) end

---@class PlanarReflectionCaster.BlurSettings
---@field blurredMap RenderTexture
---@field blurredDepth RenderTexture
---@field useBlur boolean
---@field forceFakeBlur boolean
---@field blurPassMode number
---@field blurRadius number
---@field blurDownscale number
PlanarReflectionCaster.BlurSettings = {}

---@class PlanarReflectionRenderer : MonoBehaviour
---@field reflectionPlane Plane
---@field internalPostFXResources PostProcessResources
---@field worldFogMaterial Material
---@field _settings PlanarReflectionSettings
---@field externalReflectionTex RenderTexture
---@field externalReflectionDepth RenderTexture
---@field _reflectionData Dictionary_Camera__ReflectionData_
---@field _reflectionCameras List_Camera_
---@field timer number
---@field Settings PlanarReflectionSettings
PlanarReflectionRenderer = {}
---@param cam Camera
---@return Texture
function PlanarReflectionRenderer:GetReflection(cam) end
---@param cam Camera
---@return Texture
function PlanarReflectionRenderer:GetReflectionDepth(cam) end
---@param cam Camera
---@return Texture
function PlanarReflectionRenderer:GetReflectionFog(cam) end
function PlanarReflectionRenderer:OnEnable() end
function PlanarReflectionRenderer:OnDisable() end
function PlanarReflectionRenderer:ApplySettings() end
---@param cam Camera
function PlanarReflectionRenderer:RenderLegacyReflection(cam) end
---@param forCamera Camera
---@param planeCenter Vector3
---@param planeNormal Vector3
---@return Vector4
function PlanarReflectionRenderer:CameraSpacePlane(forCamera, planeCenter, planeNormal) end

---@class PlanarReflectionSettings
---@field nearClipPlane number
---@field farClipPlane number
---@field reflectLayers LayerMask
---@field customLODBias number
---@field maxLODLevel number
---@field renderShadows boolean
---@field usePostFX boolean
---@field postFXVolumeMask LayerMask
---@field accurateMatrix boolean
---@field camerasTag string
---@field screenBasedResolution boolean
---@field explicitResolution Vector2
---@field outputResolutionMultiplier number
---@field reflectionFramerate number
---@field useMipMaps boolean
---@field useAntialiasing boolean
---@field clearToColor boolean
---@field backgroundColor Color
---@field renderDepth boolean
---@field renderFog boolean
---@field forceHDR boolean
---@field updateOnCastOnly boolean
---@field framerateByDistance boolean
---@field framerateThreshold number
---@field customSkybox Material
PlanarReflectionSettings = {}

---@class Play_Anim : MonoBehaviour
---@field CLIP string
---@field ANIM Animation
---@field FADE number
---@field high_priority boolean
Play_Anim = {}
function Play_Anim:Start() end
function Play_Anim:OnEnable() end

---@class Player_Control_scr : MonoBehaviour
---@field CON CONTROL
---@field Poison Player_Poison
---@field Freeze boolean
---@field PL PlayerData
---@field GPL Coroutine
---@field NAW Coroutine
---@field velocity_vec Vector2
---@field ROT Vector3
---@field OLD_ROT Vector3
---@field New_rotation Vector2
---@field damage_mult number
---@field BODY Rigidbody
---@field HEAD GameObject
---@field HANDS GameObject
---@field CAM1 Camera
---@field CAM2 Camera
---@field smoothing number
---@field gravity number
---@field current_speed Vector3
---@field vertical number
---@field horizontal number
---@field ACT_TRIGGER GameObject
---@field Normalize_Movement Vector2
---@field hands_rot Quaternion
---@field HAND_offset Vector3
---@field Old_Vel Vector3
---@field dampVelocity Vector3
---@field magni number
---@field canJump boolean
---@field canSprint boolean
---@field sprinting boolean
---@field grounded boolean
---@field jumpHeight number
---@field speed number
---@field sprint_mult number
---@field max_acel number
---@field air_control number
---@field Shakey Vector3
---@field shaken boolean
---@field shake_decrease number
---@field SHAKE_COR Coroutine
---@field ded boolean
---@field Swimming boolean
---@field REDICLE GameObject
---@field GOD boolean
---@field ground_cool number
---@field AttackEvent UnityEvent
Player_Control_scr = {}
function Player_Control_scr:OnEnable() end
---@return IEnumerator
function Player_Control_scr:GroundPL() end
---@param damage Vector2
---@param bypass_block boolean
function Player_Control_scr:Hurt(damage, bypass_block) end
function Player_Control_scr:Die() end
---@return IEnumerator
function Player_Control_scr:MAKE_SURE_PL_IS_DED() end
---@param length number
---@param strength number
function Player_Control_scr:StartShake(length, strength) end
---@param strength number
---@param length number
---@return IEnumerator
function Player_Control_scr:Shake(strength, length) end
---@param length number
---@return IEnumerator
function Player_Control_scr:StopShake(length) end
---@param other Collider
function Player_Control_scr:OnTriggerEnter(other) end
---@param other Collider
function Player_Control_scr:OnTriggerExit(other) end
function Player_Control_scr:OnActivate() end
---@param value InputValue
function Player_Control_scr:OnSprint(value) end
---@param value InputValue
function Player_Control_scr:OnStrafe(value) end
---@param value InputValue
function Player_Control_scr:OnFire(value) end
---@param value InputValue
function Player_Control_scr:OnLook(value) end
---@param value InputValue
function Player_Control_scr:OnMove(value) end
function Player_Control_scr:Update() end
function Player_Control_scr:FixedUpdate() end
function Player_Control_scr:Hand() end
function Player_Control_scr:Stop() end
function Player_Control_scr:PLMOVE() end
function Player_Control_scr:PL_LOOK() end
function Player_Control_scr:OnJump() end
---@param other Collision
function Player_Control_scr:OnCollisionStay(other) end
---@param other Collision
function Player_Control_scr:OnCollisionExit(other) end
---@return IEnumerator
function Player_Control_scr:GroundTown() end
---@param delay number
function Player_Control_scr:NawJump(delay) end
---@param delay number
---@return IEnumerator
function Player_Control_scr:NoJump(delay) end
---@return number
function Player_Control_scr:CalculateJumpVerticalSpeed() end

---@class Player_Feet : MonoBehaviour
---@field leg_length number
---@field FS AudioClip[]
---@field FS2 AudioClip
---@field FS3 AudioClip
---@field FAS AudioSource
---@field FAS2 AudioSource
---@field FAS3 AudioSource
---@field Player Player_Control_scr
---@field OLD Vector3
---@field falling boolean
---@field fall_dist number
---@field DEF_FS AudioClip[]
---@field KNIGHT_FS AudioClip[]
---@field WITCH_FS AudioClip[]
---@field SKL_FS AudioClip[]
---@field CLTH_FS AudioClip[]
---@field EXTRA AudioClip[]
---@field SWIM AudioClip[]
---@field AUD_LEN number
---@field current_clip number
Player_Feet = {}
function Player_Feet:Awake() end
function Player_Feet:Reload() end
---@return IEnumerator
function Player_Feet:DelayLoad() end
function Player_Feet:Step() end
function Player_Feet:Fall() end
function Player_Feet:Jump() end
function Player_Feet:Update() end

---@class Player_Poison : MonoBehaviour
---@field PL GameObject
---@field SNDS AudioClip[]
---@field IMG Image
---@field IMG2 Image
---@field CON CONTROL
---@field Active_Effects number
---@field COLS Color[]
---@field BLEED_DUR number
---@field BLEED_slot number
---@field POISON_DUR number
---@field POISON_slot number
---@field CURSE_DUR number
---@field CURSE_slot number
---@field WATER_DUR number
---@field WATER_slot number
---@field SLOW_DUR number
---@field SLOW_slot number
---@field BLIND_DUR number
---@field BLIND_slot number
---@field DRAIN_DUR number
---@field DRAIN_slot number
---@field XP_DRAIN_DUR number
---@field XP_DURP number
---@field XP_DRAIN_slot number
---@field GRAB_DUR number
---@field GRAB_slot number
---@field INFECTION_DUR number
---@field INFECTION_slot number
---@field HUMAN_DUR number
---@field HUMAN_slot number
---@field PARTS ParticleSystem[]
Player_Poison = {}
function Player_Poison:Start() end
---@param which number
function Player_Poison:Audio(which) end
function Player_Poison:OnEnable() end
---@return boolean
function Player_Poison:BlockStatus() end
---@param type number
---@param duration number
function Player_Poison:Harm(type, duration) end
function Player_Poison:Update() end

---@class PlayerArmFlip : MonoBehaviour
---@field CON CONTROL
PlayerArmFlip = {}
function PlayerArmFlip:Start() end

---@class PlayerData
---@field PLAYER_NAME string
---@field PLAYER_ART number
---@field PLAYER_LVL number
---@field PLAYER_STR number
---@field PLAYER_DEF number
---@field PLAYER_SPD number
---@field PLAYER_DEX number
---@field PLAYER_INT number
---@field PLAYER_RES number
---@field PLAYER_CLASS string
---@field AREA number
---@field POS_X number
---@field POS_Y number
---@field POS_Z number
---@field ZONE_0 string
---@field ZONE_1 string
---@field ZONE_2 string
---@field ZONE_3 string
---@field ZONE_4 string
---@field ZONE_5 string
---@field ZONE_6 string
---@field ZONE_7 string
---@field ZONE_8 string
---@field ZONE_9 string
---@field ZONE_10 string
---@field ZONE_11 string
---@field ZONE_12 string
---@field ZONE_13 string
---@field ZONE_14 string
---@field ZONE_15 string
---@field ZONE_16 string
---@field ZONE_17 string
---@field ZONE_18 string
---@field ZONE_19 string
---@field ZONE_20 string
---@field ZONE_21 string
---@field ZONE_22 string
---@field ZONE_23 string
---@field ZONE_24 string
---@field PLAYER_NOUN string
---@field PLAYER_H number
---@field PLAYER_B number
---@field PLAYER_M number
---@field PLAYER_L number
---@field ROT number
---@field WEPS string[]
---@field SPELLS string[]
---@field ITEMS string[]
---@field MATER string[]
---@field WEP1 string
---@field WEP2 string
---@field MAG1 string
---@field MAG2 string
---@field ITEM1 string
---@field ITEM2 string
---@field ITEM3 string
---@field ITEM4 string
---@field ITEM5 string
---@field XP number
---@field GOLD number
---@field HP_BOOST number
---@field MP_BOOST number
---@field ITM_SLOTT number
---@field WEP_SLOTT number
---@field DLC_LVL number
PlayerData = {}

---@class POP_on_enable : MonoBehaviour
---@field POPPY POP_text_scr
---@field msg string
---@field speed number
---@field clip number
---@field localize boolean
POP_on_enable = {}
function POP_on_enable:OnEnable() end

---@class POP_text_scr : MonoBehaviour
---@field ANIM Animation
---@field AUDIO AudioSource
---@field TM TextMeshProUGUI
---@field snds AudioClip[]
---@field EX GameObject
---@field OVER GameObject
---@field return_anim string
---@field DED boolean
---@field DETH GameObject
POP_text_scr = {}
function POP_text_scr:Reset() end
---@param texty string
---@param speed number
---@param clip number
function POP_text_scr:POP(texty, speed, clip) end

---@class PostProcessHeightFog : MonoBehaviour
---@field camera Camera
---@field material Material
PostProcessHeightFog = {}
function PostProcessHeightFog:Start() end
---@param source RenderTexture
---@param destination RenderTexture
function PostProcessHeightFog:OnRenderImage(source, destination) end

---@class preLParameter : ParameterOverride_effectPresets_
preLParameter = {}

---@class Pressure_Plate : MonoBehaviour
---@field reset_speed number
---@field trap_delay number
---@field Pressed boolean
---@field On boolean
---@field MDL GameObject
---@field FACE GameObject
---@field SHOOT GameObject
Pressure_Plate = {}
function Pressure_Plate:Start() end
---@param other Collider
function Pressure_Plate:OnTriggerEnter(other) end
---@param other Collider
function Pressure_Plate:OnTriggerExit(other) end
function Pressure_Plate:Press() end
---@return IEnumerator
function Pressure_Plate:Delay() end
---@return IEnumerator
function Pressure_Plate:Reset() end

---@class PushEnemy : MonoBehaviour
---@field Force Vector3
PushEnemy = {}
---@param other Collider
function PushEnemy:OnTriggerEnter(other) end

---@class Rand_Eff_Act : MonoBehaviour
---@field Delay Vector2
---@field X_OFF Vector2
---@field Y_OFF Vector2
---@field Z_OFF Vector2
---@field EFFS GameObject[]
Rand_Eff_Act = {}
function Rand_Eff_Act:Start() end
---@return IEnumerator
function Rand_Eff_Act:Wait() end
function Rand_Eff_Act:Spawn() end

---@class RAND_scale : MonoBehaviour
---@field SCALES Vector2
RAND_scale = {}
function RAND_scale:Start() end

---@class Random_Anim_list_scr : MonoBehaviour
---@field ANIM Animation
---@field CLIPS AnimationClip[]
---@field slot number
---@field wait number
---@field once boolean
---@field add_delay number
---@field crossfade boolean
---@field rand_start boolean
---@field WaveFix boolean
Random_Anim_list_scr = {}
function Random_Anim_list_scr:Start() end
function Random_Anim_list_scr:Fix() end
function Random_Anim_list_scr:Next() end
function Random_Anim_list_scr:Update() end

---@class Random_shake_scr : MonoBehaviour
---@field FREQ Vector2
---@field force_mult number
---@field next number
Random_shake_scr = {}
function Random_shake_scr:Shake() end
function Random_shake_scr:Start() end
function Random_shake_scr:Update() end

---@class Random_Snd_Delay : MonoBehaviour
---@field min number
---@field max number
---@field delay number
Random_Snd_Delay = {}
function Random_Snd_Delay:Start() end
function Random_Snd_Delay:Update() end

---@class Random_Snd_scr : MonoBehaviour
---@field snds AudioClip[]
---@field pitch number[]
Random_Snd_scr = {}
function Random_Snd_scr:OnEnable() end
function Random_Snd_scr:Play() end

---@class RandomChance : MonoBehaviour
---@field needed_roll number
---@field ACT GameObject
RandomChance = {}
function RandomChance:Start() end

---@class RandomPosition : MonoBehaviour
---@field Min Vector3
---@field Max Vector3
---@field local boolean
RandomPosition = {}
function RandomPosition:Start() end

---@class Rat_Check : MonoBehaviour
---@field NPCS AI_simple[]
---@field CON CONTROL
---@field CRILALL boolean
Rat_Check = {}
function Rat_Check:OnEnable() end
---@return IEnumerator
function Rat_Check:Check() end

---@class RaymarchedClouds : MonoBehaviour
---@field materialUsed Material
---@field hidePlane boolean
---@field planeOffset number
---@field attachToEditorCam boolean
---@field editorCamScript RaymarchedClouds
---@field pointLights Light[]
---@field lastPointLights Light[]
---@field emptyCleanupArray Vector4[]
---@field splitShadowRendering boolean
---@field materialShadows Material
---@field syncMaterial boolean
---@field shadowRenderOffset number
---@field activateHandleDrawing boolean
---@field shadowPlane GameObject
---@field plane GameObject
---@field mRendererShadow MeshRenderer
---@field mRendererClouds MeshRenderer
---@field thisCam Camera
---@field instances List_RaymarchedClouds_
RaymarchedClouds = {}
function RaymarchedClouds:Start() end
function RaymarchedClouds:OnEnable() end
function RaymarchedClouds:OnDisable() end
function RaymarchedClouds:OnDestroy() end
function RaymarchedClouds:Clear() end
function RaymarchedClouds:LateUpdate() end
function RaymarchedClouds:OnPreCull() end
function RaymarchedClouds:OnPostRender() end
function RaymarchedClouds:OnDrawGizmos() end
function RaymarchedClouds:PrepareRendering() end
function RaymarchedClouds:ValidateRenderPlane() end
function RaymarchedClouds:PerformOldVersionCheck() end
function RaymarchedClouds:SetupShaderVariables() end
function RaymarchedClouds:ValidatePointLights() end
---@param light Light
---@return Vector4
function RaymarchedClouds:LightToSphere(light) end
---@param lights Light[]
---@param cam Camera
---@return Light[]
function RaymarchedClouds:ComputeVisibleLightToShader(lights, cam) end
---@param pos Vector3
---@param radius number
---@param cam Camera
---@return boolean
function RaymarchedClouds:IsPointLightLooselyInsideFrustum(pos, radius, cam) end
---@param newPointLights Light[]
function RaymarchedClouds:UpdateLocalLights(newPointLights) end
function RaymarchedClouds:ValidateSplitShadow() end
function RaymarchedClouds:ValidateEditorCam() end
---@param planeGO GameObject
---@param planeRenderer MeshRenderer
---@param material Material
---@param defaultName string
function RaymarchedClouds:LazyValidatePlane(planeGO, planeRenderer, material, defaultName) end
---@param planeGO GameObject
---@param defaultName string
function RaymarchedClouds:CreatePlane(planeGO, defaultName) end
---@param planeGO GameObject
---@param shadowGO GameObject
function RaymarchedClouds:FitPlane(planeGO, shadowGO) end
---@return boolean
function RaymarchedClouds:IsEditorCamera() end
---@param o Object
function RaymarchedClouds:DestroySafe(o) end

---@class Real_Timer : MonoBehaviour
---@field length number
---@field Begin boolean
---@field label string
---@field ACT GameObject
Real_Timer = {}
function Real_Timer:OnEnable() end

---@class ReflectionData
---@field _reflectionCam Camera
---@field _reflectionTex RenderTexture
---@field _reflectionDepth RenderTexture
---@field _reflectionFog RenderTexture
---@field screenRes Vector2Int
---@field recursionLevel number
---@field timer number
---@field ReflectionCamera Camera
ReflectionData = {}
---@param cam Camera
function ReflectionData:ForceSetCamera(cam) end
---@param settings PlanarReflectionSettings
function ReflectionData:RegenerateTextures(settings) end

---@class ReloadBye : MonoBehaviour
---@field DIALOG Dialog
ReloadBye = {}
function ReloadBye:Start() end

---@class ReloadThing : MonoBehaviour
---@field ITEM AREA_SAVED_ITEM
ReloadThing = {}
---@param other Collider
function ReloadThing:OnTriggerEnter(other) end

---@class rename : MonoBehaviour
---@field new_name string
rename = {}
function rename:Start() end

---@class ReplaceMaterial : MonoBehaviour
---@field SKINS SkinnedMeshRenderer[]
ReplaceMaterial = {}
function ReplaceMaterial:Start() end

---@class resModeParameter : ParameterOverride_ResolutionMode_
resModeParameter = {}

---@class ResolutionMode
---@field ConstantResolution ResolutionMode
---@field ConstantPixelSize ResolutionMode
ResolutionMode = {}

---@class RLPro_NTSC : PostProcessEffectSettings
---@field brightness FloatParameter
---@field blur FloatParameter
---@field lineSpeed FloatParameter
RLPro_NTSC = {}

---@class RLPRO_SRP_AnalogTVNoise_Renderer : PostProcessEffectRenderer_RLProAnalogTVNoise_
---@field TimeX number
RLPRO_SRP_AnalogTVNoise_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_AnalogTVNoise_Renderer:Render(context) end

---@class RLPRO_SRP_BleedRenderer : PostProcessEffectRenderer_RLProBleed_
---@field cu AnimationCurve
---@field max_curve_length number
---@field texCurves Texture2D
---@field curvesOffest Vector4
---@field curvesData number[]
RLPRO_SRP_BleedRenderer = {}
function RLPRO_SRP_BleedRenderer:Init() end
---@param context PostProcessRenderContext
function RLPRO_SRP_BleedRenderer:Render(context) end
---@param mat PropertySheet
---@param paramValue boolean
---@param paramName string
function RLPRO_SRP_BleedRenderer:ParamSwitch(mat, paramValue, paramName) end
function RLPRO_SRP_BleedRenderer:Curves() end

---@class RLPRO_SRP_BottomNoise_Renderer : PostProcessEffectRenderer_RLProBottomNoise_
---@field T number
RLPRO_SRP_BottomNoise_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_BottomNoise_Renderer:Render(context) end

---@class RLPRO_SRP_BottomStretch_Renderer : PostProcessEffectRenderer_RLProBottomStretch_
---@field T number
RLPRO_SRP_BottomStretch_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_BottomStretch_Renderer:Render(context) end

---@class RLPRO_SRP_ColormapPaletteRenderer : PostProcessEffectRenderer_RLProColormapPalette_
---@field tempPresetIndex number
---@field m_Init boolean
---@field colormapPalette Texture2D
---@field colormapTexture Texture3D
RLPRO_SRP_ColormapPaletteRenderer = {}
function RLPRO_SRP_ColormapPaletteRenderer:Init() end
---@param context PostProcessRenderContext
function RLPRO_SRP_ColormapPaletteRenderer:Render(context) end
---@param bl MaterialPropertyBlock
function RLPRO_SRP_ColormapPaletteRenderer:ApplyMaterialVariables(bl) end
---@param bl MaterialPropertyBlock
function RLPRO_SRP_ColormapPaletteRenderer:ApplyColormapToMaterial(bl) end
---@param bl MaterialPropertyBlock
function RLPRO_SRP_ColormapPaletteRenderer:ApplyPalette(bl) end
---@param bl MaterialPropertyBlock
function RLPRO_SRP_ColormapPaletteRenderer:ApplyMap(bl) end
---@param A number
---@param B number
---@return boolean
function RLPRO_SRP_ColormapPaletteRenderer:intHasChanged(A, B) end

---@class RLPRO_SRP_CustomTexture_Renderer : PostProcessEffectRenderer_RLProCustomTexture_
RLPRO_SRP_CustomTexture_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_CustomTexture_Renderer:Render(context) end

---@class RLPRO_SRP_FisheyeRenderer : PostProcessEffectRenderer_RLProFisheye_
RLPRO_SRP_FisheyeRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_FisheyeRenderer:Render(context) end
---@param mat PropertySheet
---@param paramValue boolean
---@param paramName string
function RLPRO_SRP_FisheyeRenderer:ParamSwitch(mat, paramValue, paramName) end

---@class RLPRO_SRP_JitterRenderer : PostProcessEffectRenderer_RLProJitter_
---@field start number
---@field _time number
---@field once boolean
RLPRO_SRP_JitterRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_JitterRenderer:Render(context) end
---@param mat PropertySheet
---@param paramValue boolean
---@param paramName string
function RLPRO_SRP_JitterRenderer:ParamSwitch(mat, paramValue, paramName) end

---@class RLPRO_SRP_LowRes_Renderer : PostProcessEffectRenderer_RLProLowRes_
RLPRO_SRP_LowRes_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_LowRes_Renderer:Render(context) end

---@class RLPRO_SRP_NegativeRenderer : PostProcessEffectRenderer_RLProNegative_
---@field T number
RLPRO_SRP_NegativeRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_NegativeRenderer:Render(context) end

---@class RLPRO_SRP_NoiseRenderer : PostProcessEffectRenderer_RLProNoise_
---@field _time number
---@field texTape RenderTexture
RLPRO_SRP_NoiseRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_NoiseRenderer:Render(context) end
---@param mat PropertySheet
---@param paramValue boolean
---@param paramName string
function RLPRO_SRP_NoiseRenderer:ParamSwitch(mat, paramValue, paramName) end

---@class RLPRO_SRP_NTSC_Renderer : PostProcessEffectRenderer_RLPro_NTSC_
---@field T number
RLPRO_SRP_NTSC_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_NTSC_Renderer:Render(context) end

---@class RLPRO_SRP_OldFilmRenderer : PostProcessEffectRenderer_RLProOldFilm_
---@field T number
RLPRO_SRP_OldFilmRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_OldFilmRenderer:Render(context) end

---@class RLPRO_SRP_Phosphor_Renderer : PostProcessEffectRenderer_RLProPhosphor_
---@field texTape RenderTexture
---@field stop boolean
---@field T number
RLPRO_SRP_Phosphor_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_Phosphor_Renderer:Render(context) end

---@class RLPRO_SRP_PictureCorrectionRenderer : PostProcessEffectRenderer_RLProPictureCorrection_
RLPRO_SRP_PictureCorrectionRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_PictureCorrectionRenderer:Render(context) end

---@class RLPRO_SRP_PulsatingVignetteRenderer : PostProcessEffectRenderer_RLProPulsatingVignette_
---@field T number
RLPRO_SRP_PulsatingVignetteRenderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_PulsatingVignetteRenderer:Render(context) end

---@class RLPRO_SRP_TVEffect_Renderer : PostProcessEffectRenderer_RLProTVEffect_
RLPRO_SRP_TVEffect_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_TVEffect_Renderer:Render(context) end

---@class RLPRO_SRP_VHSEffect_Renderer : PostProcessEffectRenderer_RLProVHSEffect_
---@field T number
RLPRO_SRP_VHSEffect_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_VHSEffect_Renderer:Render(context) end

---@class RLPRO_SRP_Warp_Renderer : PostProcessEffectRenderer_RLProWarp_
RLPRO_SRP_Warp_Renderer = {}
---@param context PostProcessRenderContext
function RLPRO_SRP_Warp_Renderer:Render(context) end

---@class RLProAnalogTVNoise : PostProcessEffectSettings
---@field staticNoise BoolParameter
---@field Horizontal BoolParameter
---@field Fade FloatParameter
---@field barHeight FloatParameter
---@field tile Vector2Parameter
---@field textureAngle FloatParameter
---@field edgeCutOff FloatParameter
---@field CutOff FloatParameter
---@field barSpeed FloatParameter
---@field texture TextureParameter
RLProAnalogTVNoise = {}

---@class RLProArtefacts : PostProcessEffectSettings
---@field cutOff FloatParameter
---@field amount FloatParameter
---@field fade FloatParameter
---@field color ColorParameter
---@field debugArtefacts BoolParameter
RLProArtefacts = {}

---@class RLProArtefactsRenderer : PostProcessEffectRenderer_RLProArtefacts_
RLProArtefactsRenderer = {}
---@param context PostProcessRenderContext
function RLProArtefactsRenderer:Render(context) end
---@param mat PropertySheet
---@param paramValue boolean
---@param paramName string
function RLProArtefactsRenderer:ParamSwitch(mat, paramValue, paramName) end

---@class RLProBleed : PostProcessEffectSettings
---@field bleedMode bleedModeParameter
---@field bleedModeIndex number
---@field bleedAmount FloatParameter
---@field bleedLength IntParameter
---@field bleedDebug BoolParameter
---@field editCurves BoolParameter
---@field syncYQ BoolParameter
---@field curveY SplineParameter
---@field curveI SplineParameter
---@field curveQ SplineParameter
RLProBleed = {}

---@class RLProBottomNoise : PostProcessEffectSettings
---@field height FloatParameter
---@field intencity FloatParameter
---@field noiseTexture TextureParameter
---@field tile Vector2Parameter
RLProBottomNoise = {}

---@class RLProBottomStretch : PostProcessEffectSettings
---@field height FloatParameter
---@field distort BoolParameter
---@field frequency FloatParameter
---@field amplitude FloatParameter
---@field distortRandomly BoolParameter
RLProBottomStretch = {}

---@class RLProCinematicBars : PostProcessEffectSettings
---@field amount FloatParameter
---@field fade FloatParameter
RLProCinematicBars = {}

---@class RLProColormapPalette : PostProcessEffectSettings
---@field resolutionMode resModeParameter
---@field pixelSize IntParameter
---@field resolution Vector2IntParameter
---@field opacity FloatParameter
---@field dither FloatParameter
---@field presetsList preLParameter
---@field presetIndex IntParameter
---@field bluenoise TextureParameter
RLProColormapPalette = {}

---@class RLProCRTAperture : PostProcessEffectSettings
---@field GlowHalation FloatParameter
---@field GlowDifusion FloatParameter
---@field MaskColors FloatParameter
---@field MaskStrength FloatParameter
---@field GammaInput FloatParameter
---@field GammaOutput FloatParameter
---@field Brightness FloatParameter
RLProCRTAperture = {}

---@class RLProCRTAperture_Renderer : PostProcessEffectRenderer_RLProCRTAperture_
RLProCRTAperture_Renderer = {}
---@param context PostProcessRenderContext
function RLProCRTAperture_Renderer:Render(context) end

---@class RLProCustomTexture : PostProcessEffectSettings
---@field texture TextureParameter
---@field fade FloatParameter
RLProCustomTexture = {}

---@class RLProFisheye : PostProcessEffectSettings
---@field fisheyeType FisheyeTypeParameter
---@field bend FloatParameter
---@field cutOffX FloatParameter
---@field cutOffY FloatParameter
---@field fadeX FloatParameter
---@field fadeY FloatParameter
---@field size FloatParameter
RLProFisheye = {}

---@class RLProGlitch1 : PostProcessEffectSettings
---@field amount FloatParameter
---@field stretch FloatParameter
---@field speed FloatParameter
---@field fade FloatParameter
---@field rMultiplier FloatParameter
---@field gMultiplier FloatParameter
---@field bMultiplier FloatParameter
---@field x FloatParameter
---@field y FloatParameter
---@field angleY FloatParameter
---@field mask BoolParameter
---@field maskTexture TextureParameter
RLProGlitch1 = {}

---@class RLProGlitch2 : PostProcessEffectSettings
---@field intencity FloatParameter
---@field resolutionMultiplier FloatParameter
---@field stretchMultiplier FloatParameter
RLProGlitch2 = {}

---@class RLProGlitch3 : PostProcessEffectSettings
---@field speed FloatParameter
---@field density FloatParameter
---@field maxDisplace FloatParameter
---@field mask BoolParameter
---@field maskTexture TextureParameter
RLProGlitch3 = {}

---@class RLProJitter : PostProcessEffectSettings
---@field twitchHorizontal BoolParameter
---@field horizontalFreq FloatParameter
---@field twitchVertical BoolParameter
---@field verticalFreq FloatParameter
---@field twitchVerticalInterval FloatParameter
---@field stretch BoolParameter
---@field stretchResolution FloatParameter
---@field jitterHorizontal BoolParameter
---@field jitterHorizontalAmount FloatParameter
---@field jitterVertical BoolParameter
---@field jitterVerticalAmount FloatParameter
---@field jitterVerticalSpeed FloatParameter
---@field unscaledTime BoolParameter
RLProJitter = {}

---@class RLProLowRes : PostProcessEffectSettings
---@field pixelSize IntParameter
RLProLowRes = {}

---@class RLProNegative : PostProcessEffectSettings
---@field luminosity FloatParameter
---@field vignette FloatParameter
---@field negative FloatParameter
RLProNegative = {}

---@class RLProNoise : PostProcessEffectSettings
---@field stretchResolution FloatParameter
---@field n_NoiseLinesAmountY FloatParameter
---@field f_Granularity BoolParameter
---@field f_GranularityAmount FloatParameter
---@field f_TapeNoise BoolParameter
---@field n_NoiseSignalProcessing FloatParameter
---@field f_TapeNoiseAmount FloatParameter
---@field tapeLinesAmount FloatParameter
---@field f_TapeNoiseTH FloatParameter
---@field f_TapeNoiseSpeed FloatParameter
---@field f_LineNoise BoolParameter
---@field f_LineNoiseAmount FloatParameter
---@field f_LineNoiseSpeed FloatParameter
---@field f_SignalNoise BoolParameter
---@field f_SignalNoisePower FloatParameter
---@field f_SignalNoiseAmount FloatParameter
---@field mask BoolParameter
---@field maskTexture TextureParameter
---@field unscaledTime BoolParameter
RLProNoise = {}

---@class RLProOldFilm : PostProcessEffectSettings
---@field fps FloatParameter
---@field contrast FloatParameter
---@field burn FloatParameter
---@field sceneCut FloatParameter
---@field fade FloatParameter
RLProOldFilm = {}

---@class RLProPhosphor : PostProcessEffectSettings
---@field fade FloatParameter
---@field width FloatParameter
---@field amount FloatParameter
RLProPhosphor = {}

---@class RLProPictureCorrection : PostProcessEffectSettings
---@field signalAdjustY FloatParameter
---@field signalAdjustI FloatParameter
---@field signalAdjustQ FloatParameter
---@field signalShiftY FloatParameter
---@field signalShiftI FloatParameter
---@field signalShiftQ FloatParameter
---@field gammaCorection FloatParameter
RLProPictureCorrection = {}

---@class RLProPulsatingVignette : PostProcessEffectSettings
---@field speed FloatParameter
---@field amount FloatParameter
RLProPulsatingVignette = {}

---@class RLProTVEffect : PostProcessEffectSettings
---@field fade FloatParameter
---@field maskDark FloatParameter
---@field maskLight FloatParameter
---@field hardScan FloatParameter
---@field resScale FloatParameter
---@field hardPix FloatParameter
---@field warpMode WarpModeParameter
---@field warp Vector2Parameter
---@field scale FloatParameter
RLProTVEffect = {}

---@class RLProUltimateVignette : PostProcessEffectSettings
---@field vignetteShape VignetteModeParameter
---@field center Vector2Parameter
---@field vignetteAmount FloatParameter
---@field vignetteFineTune FloatParameter
---@field edgeSoftness FloatParameter
---@field edgeBlend FloatParameter
---@field innerColorAlpha FloatParameter
---@field innerColor ColorParameter
RLProUltimateVignette = {}

---@class RLProUltimateVignetteRenderer : PostProcessEffectRenderer_RLProUltimateVignette_
---@field m_Horizontal number
RLProUltimateVignetteRenderer = {}
---@param context PostProcessRenderContext
function RLProUltimateVignetteRenderer:Render(context) end

---@class RLProVHSEffect : PostProcessEffectSettings
---@field colorOffset FloatParameter
---@field colorOffsetAngle FloatParameter
---@field verticalOffsetFrequency FloatParameter
---@field verticalOffset FloatParameter
---@field offsetDistortion FloatParameter
---@field noiseTexture TextureParameter
---@field blendMode BlendModeParameter
---@field tile Vector2Parameter
---@field _textureIntensity FloatParameter
---@field smoothCut BoolParameter
---@field iterations IntParameter
---@field smoothSize FloatParameter
---@field deviation FloatParameter
---@field _textureCutOff FloatParameter
---@field stripes FloatParameter
---@field unscaledTime BoolParameter
RLProVHSEffect = {}

---@class RLProVHSScanlines : PostProcessEffectSettings
---@field scanLinesColor ColorParameter
---@field scanLines FloatParameter
---@field speed FloatParameter
---@field fade FloatParameter
---@field horizontal BoolParameter
---@field distortion FloatParameter
---@field distortion1 FloatParameter
---@field distortion2 FloatParameter
---@field scale FloatParameter
RLProVHSScanlines = {}

---@class RLProVHSScanlinesRenderer : PostProcessEffectRenderer_RLProVHSScanlines_
---@field pass number
---@field T number
RLProVHSScanlinesRenderer = {}
---@param context PostProcessRenderContext
function RLProVHSScanlinesRenderer:Render(context) end

---@class RLProWarp : PostProcessEffectSettings
---@field fade FloatParameter
---@field warpMode WarpModeParameter
---@field warp Vector2Parameter
---@field scale FloatParameter
RLProWarp = {}

---@class rope : MonoBehaviour
---@field endPoint Vector3
---@field Points number
---@field Sag number
---@field Drag number
---@field LR LineRenderer
---@field PTS Transform[]
rope = {}
function rope:Start() end
function rope:GenerateRope() end
---@param US Transform
---@param END1 Transform
---@param END2 Transform
function rope:GenerateJoint(US, END1, END2) end
function rope:Update() end

---@class Rotate_Constant : MonoBehaviour
---@field Speed Vector3
Rotate_Constant = {}
function Rotate_Constant:Update() end

---@class rotateCube : MonoBehaviour
---@field speed Vector3
rotateCube = {}
function rotateCube:Update() end

---@class RT_CAM_BLUR : MonoBehaviour
---@field speed number
RT_CAM_BLUR = {}
function RT_CAM_BLUR:Start() end
---@return IEnumerator
function RT_CAM_BLUR:REND() end

---@class RythmGame : MonoBehaviour
---@field Recorder boolean
---@field Load boolean
---@field Skip boolean
---@field Freeze boolean
---@field Cooldown number
---@field AttackCooldown number
---@field DeadZone number
---@field RotationSpeed number
---@field H Slider
---@field M Slider
---@field ANIM Animation
---@field PL Transform
---@field CAM Transform
---@field ShakePower Vector3
---@field PlaybackTime number
---@field SONG AudioClip
---@field BPM number
---@field BPM_REST number
---@field NOTE_TIME number
---@field PARTS ParticleSystem[]
---@field Notes RythmGame.Note[]
---@field Note_ID number
---@field WIGGLE_CLIPS AnimationClip[]
---@field WinThreshold number
---@field LM LayerMask
---@field ITEMS GameObject[]
---@field SNDS AudioClip[]
---@field AUD1 AudioSource
---@field AUD2 AudioSource
---@field AUD3 AudioSource
---@field CLIP number
---@field RecordedNotes RythmGame.NN[]
---@field LoadedNotes RythmGame.NN[]
---@field CurrentNote number
---@field lastFlap number
---@field lastFlap2 number
---@field CON CONTROL
---@field stage number
RythmGame = {}
---@param dir number
function RythmGame:RecordNote(dir) end
function RythmGame:RecordData() end
function RythmGame:LoadData() end
function RythmGame:Effect() end
function RythmGame:Start() end
---@return IEnumerator
function RythmGame:Begin() end
---@param start number
---@param speed number
---@return IEnumerator
function RythmGame:FadeIn(start, speed) end
---@return IEnumerator
function RythmGame:SpawnNote() end
function RythmGame:FixedUpdate() end
---@return IEnumerator
function RythmGame:FadeOutHelp() end
---@param which number
---@return IEnumerator
function RythmGame:Tele(which) end
---@param which number
---@return boolean
function RythmGame:Check(which) end
---@param dir number
function RythmGame:Hurt(dir) end
function RythmGame:Update() end
---@return IEnumerator
function RythmGame:Shake() end
---@param value InputValue
function RythmGame:OnMove(value) end
function RythmGame:OnFire() end
---@param which number
function RythmGame:Swing(which) end

---@class RythmGame.Note
---@field dir number
---@field special number
RythmGame.Note = {}

---@class RythmGame.NN
---@field dir number
---@field beat number
RythmGame.NN = {}

---@class Sand_Scroll_Scr : MonoBehaviour
Sand_Scroll_Scr = {}
function Sand_Scroll_Scr:Start() end
function Sand_Scroll_Scr:Update() end

---@class Save
Save = {}
---@param Save_Slot number
---@param POS Vector3
---@param CON CONTROL
function Save.SAVE_FILE(Save_Slot, POS, CON) end
---@param CON CONTROL
function Save.SAVE_SYSTEM(CON) end
---@param Save_Slot number
---@return PlayerData
function Save.LOAD_FILE(Save_Slot) end
---@return PlayerData
function Save.ResetData() end
---@param OLD_SYS SystemData
---@return SystemData
function Save.ResetSYS(OLD_SYS) end
---@return SystemData
function Save.LOAD_SYSTEM() end

---@class SaveTrigger : MonoBehaviour
SaveTrigger = {}

---@class Scale_Holder_Scr : MonoBehaviour
---@field HOLD_SCALE Vector3
Scale_Holder_Scr = {}
function Scale_Holder_Scr:Start() end

---@class ScareCrow : MonoBehaviour
---@field TXT TextMeshPro
---@field DPS number
ScareCrow = {}
---@param damage number
function ScareCrow:HURT(damage) end

---@class SceneChangeKeep : MonoBehaviour
SceneChangeKeep = {}
function SceneChangeKeep:Awake() end

---@class ScholarControl : MonoBehaviour
---@field TALK_STATES GameObject[]
---@field CURRENT_STATE number
---@field CON CONTROL
---@field HasBook number
ScholarControl = {}
function ScholarControl:OnEnable() end
---@return IEnumerator
function ScholarControl:DelayLoad() end
function ScholarControl:Load() end
---@param remove boolean
---@return boolean
function ScholarControl:CheckForBook(remove) end

---@class scroll_speed_PL : MonoBehaviour
---@field FLASH Material_Flash
---@field OLD_POS Vector3
---@field NEW_POS Vector3
---@field PL GameObject
---@field adjust number
scroll_speed_PL = {}
function scroll_speed_PL:Start() end
function scroll_speed_PL:FixedUpdate() end

---@class ScrollFix : MonoBehaviour
---@field SEL Transform
---@field BAR Scrollbar
---@field offset1 number
---@field offset2 number
ScrollFix = {}
function ScrollFix:OnEnable() end
---@param dir number
function ScrollFix:Scroll(dir) end
function ScrollFix:Update() end

---@class Season_Con : MonoBehaviour
Season_Con = {}
function Season_Con:OnEnable() end

---@class Sel_on_Enable : MonoBehaviour
---@field TARGET GameObject
Sel_on_Enable = {}
function Sel_on_Enable:OnEnable() end
---@return IEnumerator
function Sel_on_Enable:Wait() end

---@class Set_Other_Scale : MonoBehaviour
---@field other Transform
---@field SCL Vector3
Set_Other_Scale = {}
function Set_Other_Scale:OnEnable() end

---@class SetROT : MonoBehaviour
---@field ROT Vector3
SetROT = {}
function SetROT:OnEnable() end

---@class ShadowTower_CON : MonoBehaviour
---@field dev_skip boolean
---@field room number
---@field floor number
---@field current number
---@field CON CONTROL
---@field LAYOUTS ShadowTower_CON.Layout[]
---@field LOOKS ShadowTower_CON.Look[]
---@field NPC_DAD Transform
---@field BAR NPC_Bar
---@field Block GameObject
---@field OVERLAY GameObject
---@field STAIRS GameObject[]
---@field CHEST GameObject
---@field LEVEL_TXT TextMeshProUGUI
---@field OBJS GameObject[]
---@field started boolean
---@field REWY GameObject
---@field NOTTIME number
ShadowTower_CON = {}
function ShadowTower_CON:OnTriggerEnter() end
function ShadowTower_CON:SCORE() end
---@return IEnumerator
function ShadowTower_CON:Check() end
function ShadowTower_CON:WIN_ROOM() end
function ShadowTower_CON:SpawnRoom() end
function ShadowTower_CON:Tower() end
---@param ROOM boolean
function ShadowTower_CON:Audio(ROOM) end
function ShadowTower_CON:Win() end
function ShadowTower_CON:Door() end
---@param which number
function ShadowTower_CON:Randomize(which) end
function ShadowTower_CON:Reskin() end

---@class ShadowTower_CON.Look
---@field Name string
---@field FOG_COLOR Color
---@field FOG_END Vector2
---@field AMB_COLOR Color
ShadowTower_CON.Look = {}

---@class ShadowTower_CON.Layout
---@field Name string
---@field LK number
---@field NPCS GameObject[]
---@field REWARD GameObject
ShadowTower_CON.Layout = {}

---@class Shake_OnEnable : MonoBehaviour
---@field MAX_DIST number
---@field length number
---@field strength number
---@field PL Player_Control_scr
Shake_OnEnable = {}
function Shake_OnEnable:OnEnable() end

---@class Sherl_Mad_scr : MonoBehaviour
---@field hike number
---@field Ownership GameObject[]
---@field SHOP Shop_Inventory
---@field Saying string
---@field Done boolean
Sherl_Mad_scr = {}
function Sherl_Mad_scr:OnEnable() end
function Sherl_Mad_scr:RaisePrices() end
---@return IEnumerator
function Sherl_Mad_scr:Check() end

---@class Shop_Inventory : MonoBehaviour
---@field MENU Menus
---@field CON CONTROL
---@field INV Shop_Inventory.INV_ITEMS[]
---@field SHOP_ID number
---@field SHOP_GREETING string
---@field ForceFix boolean
---@field DLC number
---@field NAME GameObject
Shop_Inventory = {}
function Shop_Inventory:NULL_ITEM() end
function Shop_Inventory:Awake() end
---@param ITEM Shop_Inventory.INV_ITEMS
function Shop_Inventory:AddItem(ITEM) end
function Shop_Inventory:OnEnable() end
function Shop_Inventory:Close() end
function Shop_Inventory:Load() end
---@param arr T[]
---@param index number
function Shop_Inventory:RemoveElement(arr, index) end
---@param which number
function Shop_Inventory:Buy(which) end

---@class Shop_Inventory.INV_ITEMS
---@field item string
---@field alt_name string
---@field OBJ GameObject
---@field count number
---@field cost number
---@field saved_slot number
---@field type number
---@field Model GameObject
Shop_Inventory.INV_ITEMS = {}

---@class ShopChanger : MonoBehaviour
---@field SHOP Shop_Inventory
---@field DLC_CHANGE number
---@field ItemChanges ShopChanger.INV_ITEMS[]
ShopChanger = {}
function ShopChanger:OnEnable() end

---@class ShopChanger.INV_ITEMS
---@field item string
---@field cost number
ShopChanger.INV_ITEMS = {}

---@class ShopNameFix : MonoBehaviour
ShopNameFix = {}
function ShopNameFix:OnEnable() end

---@class ShowNPCBar : MonoBehaviour
---@field BAR NPC_Bar
---@field NAME string
---@field HP_MAX number
ShowNPCBar = {}
function ShowNPCBar:Start() end
function ShowNPCBar:Hurt() end

---@class SimpleMoon : MonoBehaviour
---@field MOONS Texture2D[]
---@field MOON_SPR Texture2D
---@field first_moon number
---@field testy number
---@field MOON_MULT number
SimpleMoon = {}
function SimpleMoon:Start() end

---@class skip_con : MonoBehaviour
---@field hold_time number
---@field holded number
---@field TARGET GameObject
---@field TXT TextMeshProUGUI
---@field IMG Image
---@field canvas Canvas
skip_con = {}
function skip_con:Skip() end
function skip_con:Update() end

---@class Skip_to_Scene : MonoBehaviour
---@field scene string
Skip_to_Scene = {}
function Skip_to_Scene:Start() end

---@class SoftNormalsToVertexColor : MonoBehaviour
---@field method SoftNormalsToVertexColor.Method
---@field generateOnAwake boolean
---@field generateNow boolean
SoftNormalsToVertexColor = {}
function SoftNormalsToVertexColor:OnDrawGizmos() end
function SoftNormalsToVertexColor:Awake() end
function SoftNormalsToVertexColor:TryGenerate() end
---@param m Mesh
function SoftNormalsToVertexColor:Generate(m) end

---@class SoftNormalsToVertexColor.Method
---@field Simple SoftNormalsToVertexColor.Method
---@field AngularDeviation SoftNormalsToVertexColor.Method
SoftNormalsToVertexColor.Method = {}

---@class Spawn_After_Time : MonoBehaviour
---@field time number
---@field rand_time_add number
---@field Thing GameObject
---@field ROUT Coroutine
Spawn_After_Time = {}
function Spawn_After_Time:OnEnable() end
function Spawn_After_Time:OnDisable() end
---@return IEnumerator
function Spawn_After_Time:Spawn() end

---@class Spawn_Class_Item : MonoBehaviour
---@field CON CONTROL
---@field ITEMS GameObject[]
Spawn_Class_Item = {}
function Spawn_Class_Item:Start() end

---@class Spawn_if_moon : MonoBehaviour
---@field MOON SimpleMoon
---@field TARGETS GameObject[]
---@field Reverse boolean
Spawn_if_moon = {}
function Spawn_if_moon:OnEnable() end

---@class Spawn_on_enable : MonoBehaviour
---@field item string
---@field MAG GameObject
---@field NPC_MAGIC boolean
---@field WEPPY Weapon_scr
---@field power number
---@field FORWARD boolean
---@field OVERRIDE GameObject
---@field FromCam boolean
Spawn_on_enable = {}
function Spawn_on_enable:OnEnable() end
---@return IEnumerator
function Spawn_on_enable:FixCenter() end

---@class Spawn_On_Hit : MonoBehaviour
---@field EffectPlayer boolean
---@field DAD string
Spawn_On_Hit = {}
---@param obj Collider
function Spawn_On_Hit:OnTriggerEnter(obj) end

---@class SpecialSpell : MonoBehaviour
---@field hurting boolean
---@field power number
---@field type number
---@field Child_Effect boolean
SpecialSpell = {}
---@param obj Collider
function SpecialSpell:OnTriggerEnter(obj) end
---@param obj Collider
function SpecialSpell:Hurt(obj) end

---@class SpiderLeg : MonoBehaviour
---@field BODY Transform
---@field FOOT Transform
---@field ELBOW Transform
---@field END Transform
---@field STEP_POS Vector3
---@field SQUISH Vector3
---@field OUTSTRETCHED Vector3
---@field StepOffset number
---@field LastDist Vector3
SpiderLeg = {}
function SpiderLeg:Start() end
function SpiderLeg:Update() end

---@class SpriteAnimate : MonoBehaviour
---@field frames number
---@field speed number
---@field frame number
SpriteAnimate = {}
function SpriteAnimate:OnEnable() end
---@return IEnumerator
function SpriteAnimate:Animate() end

---@class Squish_trig : MonoBehaviour
---@field MDL GameObject
---@field GATE_OPEN GameObject
---@field fall_speed number
---@field real_fall_speed number
---@field length number
---@field height number
---@field start_h number
---@field damage_to_obj number
---@field damage_to_pl number
---@field reset_delay number
---@field BEGIN boolean
---@field AUDS AudioSource[]
---@field AUD_STATE number
Squish_trig = {}
function Squish_trig:OnEnable() end
function Squish_trig:Update() end
---@param other Collision
function Squish_trig:OnCollisionStay(other) end

---@class ST_DOOR : MonoBehaviour
---@field CON CONTROL
---@field ST_CON ShadowTower_CON
---@field DOOR GameObject
---@field SND GameObject
---@field done boolean
ST_DOOR = {}
function ST_DOOR:ACT() end
---@return IEnumerator
function ST_DOOR:GO() end

---@class StaticFuncs
StaticFuncs = {}
---@param check string
---@return boolean
function StaticFuncs.IS_NULL(check) end
---@param which number
---@param check string
---@return string
function StaticFuncs.GET_STRING_PART(which, check) end
---@param check string
---@return string
function StaticFuncs.REMOVE_NUMS(check) end
---@param which number
---@param stat number
---@param PL PlayerData
---@return number
function StaticFuncs.calcStat(which, stat, PL) end
---@param target Transform
---@return number
function StaticFuncs.RemoveTMPSUB(target) end
---@param LVL string
---@return LevelName
function StaticFuncs.MatchLVLString(LVL) end
---@param Wanted string
---@param Replacement string
---@param CON CONTROL
function StaticFuncs.ReplacePlayerWeapon(Wanted, Replacement, CON) end
---@param Wanted string
---@param Replacement string
---@param CON CONTROL
function StaticFuncs.ReplacePlayerItem(Wanted, Replacement, CON) end
---@param Checked string
---@return boolean
function StaticFuncs.IsOnSealedList(Checked) end
---@param Checked string
---@param CON CONTROL
---@return boolean
function StaticFuncs.HasEquippedItem(Checked, CON) end

---@class Status_effect : MonoBehaviour
---@field type number
---@field dur number
---@field AUD AudioSource
---@field Once boolean
Status_effect = {}
---@param other Collider
function Status_effect:OnTriggerStay(other) end
---@param other Collider
function Status_effect:OnTriggerEnter(other) end

---@class Steam_Check : MonoBehaviour
Steam_Check = {}
function Steam_Check:OnEnable() end

---@class SteamManager : MonoBehaviour
---@field s_EverInitialized boolean
---@field s_instance SteamManager
---@field m_bInitialized boolean
---@field m_SteamAPIWarningMessageHook SteamAPIWarningMessageHook_t
---@field Instance SteamManager
---@field Initialized boolean
SteamManager = {}
---@param nSeverity number
---@param pchDebugText StringBuilder
function SteamManager.SteamAPIDebugTextHook(nSeverity, pchDebugText) end
function SteamManager.InitOnPlayMode() end
function SteamManager:Awake() end
function SteamManager:OnEnable() end
function SteamManager:OnDestroy() end
function SteamManager:Update() end

---@class Stick_to_pos : MonoBehaviour
---@field POS Transform
---@field NO_Y boolean
Stick_to_pos = {}
function Stick_to_pos:Update() end

---@class StickToCam : MonoBehaviour
StickToCam = {}
function StickToCam:Start() end

---@class SWIM_EFFECT : MonoBehaviour
---@field Effect_mat Material
---@field Under boolean
---@field Wet GameObject
---@field SwimJump boolean
---@field InWater boolean
---@field old_dist number
---@field old_start number
---@field PARTS ParticleSystem[]
---@field SNDS AudioClip[]
---@field UseMult boolean
---@field DEV boolean
SWIM_EFFECT = {}
function SWIM_EFFECT:Start() end
---@param source RenderTexture
---@param destination RenderTexture
function SWIM_EFFECT:OnRenderImage(source, destination) end
---@param Wetter GameObject
---@param State boolean
---@param COLR Color
function SWIM_EFFECT:Water(Wetter, State, COLR) end
---@return IEnumerator
function SWIM_EFFECT:Swim() end
---@param which number
function SWIM_EFFECT:Audio(which) end
---@param which number
function SWIM_EFFECT:Effect(which) end

---@class SwimmingNPC : MonoBehaviour
---@field PL Player_Control_scr
---@field AI AI_simple
---@field Start_Y number
SwimmingNPC = {}
function SwimmingNPC:OnEnable() end
function SwimmingNPC:FixedUpdate() end

---@class SystemData
---@field SAVE0_INFO string
---@field SAVE1_INFO string
---@field SAVE2_INFO string
---@field SAVE3_INFO string
---@field SENS number
---@field FOV number
---@field INVERT number
---@field SETT_FILTER number
---@field SETT_LEFT_HAND number
---@field SETT_VOL number
---@field SETT_BOB number
---@field SETT_GAMMA number
---@field SETTING_RES number
---@field SETTING_FULL number
---@field SETTING_QUALITY number
---@field SETTING_COMPASS number
---@field SETTING_RUN number
---@field SETTING_NPC_HEALTH number
---@field SETTING_HUD number
---@field SETTING_DIFF number
---@field SETTING_EX0 number
---@field SETTING_EX1 number
---@field SETTING_EX2 number
---@field SETTING_EX3 number
---@field SETTING_EX4 number
---@field SETTING_EX5 number
---@field SETTING_EX6 number
---@field SETTING_EX7 number
---@field SETTING_EX8 number
---@field SETTING_EX9 number
---@field SETTING_EX10 number
---@field SETT_MUSE number
SystemData = {}

---@class Teleport_scr : MonoBehaviour
---@field PL GameObject
---@field TAR GameObject
---@field auto boolean
---@field Veil boolean
Teleport_scr = {}
function Teleport_scr:Start() end
---@param other Collider
function Teleport_scr:OnTriggerEnter(other) end
function Teleport_scr:ACT() end

---@class Tent_Item : MonoBehaviour
---@field SELF GameObject
---@field PAPPY GameObject
---@field delay_check number
---@field Mask LayerMask
---@field NPC_MASK LayerMask
---@field placed number
Tent_Item = {}
function Tent_Item:OnEnable() end
---@param reason number
function Tent_Item:Invalid(reason) end
function Tent_Item:CheckPlacement() end
function Tent_Item:Update() end

---@class TestMotion : MonoBehaviour
---@field _speed number
TestMotion = {}
function TestMotion:FixedUpdate() end

---@class Timer : MonoBehaviour
---@field TXT TextMeshProUGUI
---@field start_time number
Timer = {}
function Timer:Start() end
function Timer:Update() end

---@class tmp_eff : MonoBehaviour
---@field which number
---@field speed number
---@field TXT TextMeshProUGUI
---@field t number
---@field t2 number
---@field t3 number
---@field t4 number
tmp_eff = {}
function tmp_eff:Start() end
function tmp_eff:Update() end

---@class ToDToggle : MonoBehaviour
---@field CON CONTROL
---@field near boolean
---@field busy boolean
---@field OBJS GameObject[]
---@field COLS Color[]
ToDToggle = {}
function ToDToggle:OnTriggerEnter() end
function ToDToggle:OnTriggerExit() end
function ToDToggle:ACT() end
function ToDToggle:Start() end
---@return IEnumerator
function ToDToggle:DelayLoad() end
---@param Day boolean
---@param speedy number
function ToDToggle:ChangeLighting(Day, speedy) end
---@param Day boolean
---@return IEnumerator
function ToDToggle:Change(Day) end

---@class ToggleOnTrig : MonoBehaviour
---@field Target GameObject
---@field Delay Vector2
---@field Cooldown number
---@field Cool number
ToggleOnTrig = {}
---@param other Collider
function ToggleOnTrig:OnTriggerEnter(other) end
---@return IEnumerator
function ToggleOnTrig:Wait() end
function ToggleOnTrig:Toggle() end

---@class TXT_light_Spin : MonoBehaviour
---@field MAT Material
---@field t number
TXT_light_Spin = {}
function TXT_light_Spin:OnEnable() end
function TXT_light_Spin:Update() end

---@class UIRenderTexture : MonoBehaviour
---@field size Vector2
---@field useScreenSize boolean
---@field UICamera Camera
---@field UIImage RawImage
---@field newTexture RenderTexture
---@field width number
---@field height number
UIRenderTexture = {}
function UIRenderTexture:Update() end

---@class Undeth_setter : MonoBehaviour
---@field CON CONTROL
---@field Setter boolean
---@field State boolean
---@field Gameover boolean
---@field ITEM GameObject
---@field value number
---@field current_string string
---@field AIS AI_simple[]
Undeth_setter = {}
function Undeth_setter:Load() end
function Undeth_setter:OnEnable() end
---@return IEnumerator
function Undeth_setter:DelayLoad() end
function Undeth_setter:Save() end

---@class Useable_Item : MonoBehaviour
---@field Player GameObject
---@field ITEM_NAME string
---@field SPR Sprite
---@field Count number
---@field type number
---@field slot number
---@field desc string
---@field effect string
---@field EFF GameObject
---@field CON CONTROL
---@field ITM_CAST string
Useable_Item = {}
function Useable_Item:TakeOne() end
function Useable_Item:Use() end

---@class Vector2IntParameter : ParameterOverride_Vector2Int_
Vector2IntParameter = {}

---@class VeilPuzzle : MonoBehaviour
---@field progress number
---@field Puzzle string
---@field ACTS GameObject[]
VeilPuzzle = {}
---@param which string
function VeilPuzzle:GO(which) end
function VeilPuzzle:Win() end

---@class VertBill_Once : MonoBehaviour
VertBill_Once = {}
function VertBill_Once:Start() end

---@class VignetteModeParameter : ParameterOverride_VignetteShape_
VignetteModeParameter = {}

---@class VignetteShape
---@field circle VignetteShape
---@field roundedCorners VignetteShape
VignetteShape = {}

---@class VirtualKeyboard
---@field _onScreenKeyboardProcess Process
VirtualKeyboard = {}
---@param sClassName string
---@param sAppName string
---@return IntPtr
function VirtualKeyboard.FindWindow(sClassName, sAppName) end
---@param hWnd IntPtr
---@param Msg number
---@param wParam number
---@param lParam number
---@return boolean
function VirtualKeyboard.PostMessage(hWnd, Msg, wParam, lParam) end
function VirtualKeyboard:ShowTouchKeyboard() end
function VirtualKeyboard:HideTouchKeyboard() end
function VirtualKeyboard:ShowOnScreenKeyboard() end
function VirtualKeyboard:HideOnScreenKeyboard() end
---@param rect Rect
function VirtualKeyboard:RepositionOnScreenKeyboard(rect) end
---@param filename string
---@param arguments string
---@param hideWindow boolean
---@return Process
function VirtualKeyboard.ExternalCall(filename, arguments, hideWindow) end

---@class WaitAMonth : MonoBehaviour
---@field Setter boolean
WaitAMonth = {}
function WaitAMonth:Start() end

---@class WalkAI : MonoBehaviour
---@field POS Transform[]
---@field current number
---@field speedy number
---@field dist number
---@field AI NavMeshAgent
WalkAI = {}
function WalkAI:Start() end
function WalkAI:Update() end
function WalkAI:TravelToPoint() end
---@param spd number
function WalkAI:SetSpeed(spd) end

---@class Wam_scr : MonoBehaviour
---@field lookin number
---@field need number
---@field wait number
---@field reel_wait number
---@field ACT GameObject
---@field CON CONTROL
---@field Name string
Wam_scr = {}
function Wam_scr:OnEnable() end
function Wam_scr:FixedUpdate() end

---@class WandColor : MonoBehaviour
---@field DT Damage_Trigger
---@field COLS Color[]
---@field PS ParticleSystem
---@field PS2 ParticleSystem
---@field PS3 ParticleSystem
---@field LIGHT Light
WandColor = {}
function WandColor:Start() end
---@return IEnumerator
function WandColor:LOADY() end

---@class Warp_Load : MonoBehaviour
---@field BUTTONS Button[]
---@field CON CONTROL
---@field MAP_IMG Image[]
---@field STATIC_IMG Image[]
---@field COL Color[]
---@field DLC boolean
Warp_Load = {}
function Warp_Load:OnEnable() end

---@class WarpMode
---@field SimpleWarp WarpMode
---@field CubicDistortion WarpMode
WarpMode = {}

---@class WarpModeParameter : ParameterOverride_WarpMode_
WarpModeParameter = {}

---@class WarpSpell : MonoBehaviour
WarpSpell = {}
function WarpSpell:OnEnable() end

---@class Water_RPL : MonoBehaviour
---@field SYS ParticleSystem
---@field delay number
---@field CAN boolean
---@field splash_time number
Water_RPL = {}
---@param COL Collider
---@return IEnumerator
function Water_RPL:RPL(COL) end
---@param COL Collider
function Water_RPL:OnTriggerStay(COL) end
---@param COL Collider
function Water_RPL:OnTriggerEnter(COL) end

---@class Weapon_scr : MonoBehaviour
---@field Player GameObject
---@field Glove GameObject
---@field Attack_Anims AnimationClip[]
---@field Block_Anims AnimationClip[]
---@field Idle AnimationClip
---@field Idle_Speed number
---@field Ready_anim AnimationClip
---@field Swing_snds AudioClip[]
---@field Block_snds AudioClip[]
---@field snd_pitch number[]
---@field Hand_Anim Animation
---@field time_blocked number
---@field menu boolean
---@field block_state number
---@field combo number
---@field wep_state number
---@field Trail ParticleSystem
---@field imp_tag string
---@field desc string
---@field Mask LayerMask
---@field WEP_COOLDOWN number
---@field WEP_DAMAGE number
---@field USED_WEP_DAMAGE number
---@field WEP_REACH number
---@field WEP_GUARD number
---@field WEP_WEIGHT number
---@field WEP_BACKSTEP number
---@field WEP_ELEMENT number
---@field WEP_XP number
---@field WEP_GROWTH number
---@field UPGRADE string
---@field type number
---@field special number
---@field cooling number
---@field cooling2 number
---@field combo_cooling number
---@field CHARGE_SPEED number
---@field anim_speed_adjust number
---@field wait_action Coroutine
---@field animing boolean
---@field can_crit boolean
Weapon_scr = {}
function Weapon_scr:OnEnable() end
---@return IEnumerator
function Weapon_scr:DeathCome() end
---@param OBJ OBJ_HEALTH
---@param element number
---@param damage number
---@param hit RaycastHit
function Weapon_scr:CheckCrit(OBJ, element, damage, hit) end
---@return IEnumerator
function Weapon_scr:ExtraSwing() end
function Weapon_scr:Attack() end
---@param reset_cool boolean
function Weapon_scr:Reset(reset_cool) end
---@param del number
---@param st number
---@return IEnumerator
function Weapon_scr:Delay_Click_Fix(del, st) end
---@param state number
function Weapon_scr:OnFire(state) end
function Weapon_scr:Update() end
---@param stage number
function Weapon_scr:Block(stage) end
---@param stage number
function Weapon_scr:Fire(stage) end

---@class WeaponCheck : MonoBehaviour
---@field CON CONTROL
---@field Name string
---@field Alt_Name string
WeaponCheck = {}
function WeaponCheck:Start() end

---@class WeaponIdleANIM : MonoBehaviour
WeaponIdleANIM = {}
function WeaponIdleANIM:Start() end
function WeaponIdleANIM:Update() end

---@class WEP_BALANCER : MonoBehaviour
---@field FLS number[]
---@field POWS number[]
---@field INPUTS TMP_InputField[]
---@field SPRS Sprite[]
---@field ELM_SPR Image
---@field TIERS string[]
WEP_BALANCER = {}
function WEP_BALANCER:Start() end
function WEP_BALANCER:FIX() end
---@param which number
function WEP_BALANCER:Click(which) end
---@param which number
function WEP_BALANCER:SetVal(which) end

---@class Wheel_scr : MonoBehaviour
---@field AXI Vector3
---@field dist number
---@field LAST Vector3
Wheel_scr = {}
function Wheel_scr:Start() end
function Wheel_scr:Update() end

---@class Wiggle_scr : MonoBehaviour
---@field speed number
---@field Bounds Vector3
---@field start_pos Vector3
Wiggle_scr = {}
function Wiggle_scr:Start() end
function Wiggle_scr:Update() end

---@class World_Force : MonoBehaviour
---@field power number
World_Force = {}
---@param other Collider
function World_Force:OnTriggerStay(other) end

---@class Worm_Body_scr : MonoBehaviour
---@field power number
---@field wave_size number
Worm_Body_scr = {}
function Worm_Body_scr:Start() end
function Worm_Body_scr:Update() end

---@class ZPlayerPrefs
---@field useSecure boolean
---@field Iterations number
---@field strPassword string
---@field strSalt string
---@field hasSetPassword boolean
ZPlayerPrefs = {}
function ZPlayerPrefs.DeleteAll() end
---@param key string
function ZPlayerPrefs.DeleteKey(key) end
---@param key string
---@return number
function ZPlayerPrefs.GetFloat(key) end
---@param key string
---@param defaultValue number
---@param isDecrypt boolean
---@return number
function ZPlayerPrefs.GetFloat(key, defaultValue, isDecrypt) end
---@param key string
---@return number
function ZPlayerPrefs.GetInt(key) end
---@param key string
---@param defaultValue number
---@param isDecrypt boolean
---@return number
function ZPlayerPrefs.GetInt(key, defaultValue, isDecrypt) end
---@param key string
---@return string
function ZPlayerPrefs.GetString(key) end
---@param key string
---@return string
function ZPlayerPrefs.GetRowString(key) end
---@param key string
---@param defaultValue string
---@return string
function ZPlayerPrefs.GetString(key, defaultValue) end
---@param key string
---@param defaultValue string
---@return string
function ZPlayerPrefs.GetRowString(key, defaultValue) end
---@param key string
---@return boolean
function ZPlayerPrefs.HasKey(key) end
function ZPlayerPrefs.Save() end
---@param key string
---@param value number
function ZPlayerPrefs.SetFloat(key, value) end
---@param key string
---@param value number
function ZPlayerPrefs.SetInt(key, value) end
---@param key string
---@param value string
function ZPlayerPrefs.SetString(key, value) end
---@param newPassword string
---@param newSalt string
function ZPlayerPrefs.Initialize(newPassword, newSalt) end
function ZPlayerPrefs.CheckPasswordSet() end
---@return number[]
function ZPlayerPrefs.GetIV() end
---@param strPlain string
---@param password string
---@return string
function ZPlayerPrefs.Encrypt(strPlain, password) end
---@param strEncript string
---@param password string
---@return string
function ZPlayerPrefs.Decrypt(strEncript, password) end
