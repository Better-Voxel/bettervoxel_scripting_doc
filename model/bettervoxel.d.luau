-- bettervoxel.d.luau — the BetterVoxel scripting API, generated from the live
-- engine's pinned model. Do not edit: regenerate with
--   cargo test -p bv_engine_core --features docgen --test api_surface
-- model_stamp: 3ec5a46b3e6838f6
-- model_stamp names this generation of the three generated files —
-- this one, api-dump.json, bettervoxel-docs.json — and moves with
-- what they say and nothing else.
-- The syntax is Luau's current definition-file grammar (extern types),
-- validated in CI with luau-lsp analyze against a smoke script.
-- Vector3 is declared as the reference's class, its surface the one the
-- engine serves on Luau's native vector. The VM has ONE type for both
-- dialects (typeof says "vector"); the checker has two: a
-- vector.create value is its builtin vector and does not mix with an
-- engine API's Vector3 — a recorded divergence.
-- A signal is the generic alias BVScriptSignal<T...>, its pack the
-- arguments the signal fires — a table type, since an extern type
-- takes no type parameters — and the bare name its default, ...any.
-- Its retired connect and wait ride a trailing comment, as a
-- deprecated property does. RBXScriptSignal, the reference's name,
-- names the same type; at run time typeof says BVScriptSignal.
-- Each enum's items are a type of their own, Enum<Name>, an EnumItem,
-- and the enum Enum<Name>_INTERNAL, as luau-lsp's Roblox definitions
-- name them; its Roblox platform reads both as Enum.<Name>.

declare extern type Vector3 with
    function Abs(self): Vector3
    function Angle(self, other: Vector3, axis: Vector3?): number
    function Ceil(self): Vector3
    function Cross(self, other: Vector3): Vector3
    function Dot(self, other: Vector3): number
    function Floor(self): Vector3
    function FuzzyEq(self, other: Vector3, epsilon: number?): boolean
    function Lerp(self, goal: Vector3, alpha: number): Vector3
    Magnitude: number
    function Max(self, ...: Vector3): Vector3
    function Min(self, ...: Vector3): Vector3
    function Sign(self): Vector3
    Unit: Vector3
    X: number
    Y: number
    Z: number
    @deprecated
    function lerp(self, goal: Vector3, alpha: number): Vector3
    magnitude: number -- deprecated
    unit: Vector3 -- deprecated
    x: number
    y: number
    z: number
    function __add(self, other: Vector3): Vector3
    function __sub(self, other: Vector3): Vector3
    function __mul(self, other: Vector3): Vector3
    function __mul(self, other: number): Vector3
    function __div(self, other: Vector3): Vector3
    function __div(self, other: number): Vector3
    function __idiv(self, other: Vector3): Vector3
    function __idiv(self, other: number): Vector3
    function __unm(self): Vector3
end

declare extern type BVScriptConnection with
    Connected: boolean
    function Disconnect(self): ()
    connected: boolean -- deprecated
    @deprecated
    function disconnect(self): ()
end

export type BVScriptSignal<T... = ...any> = {
    Connect: (self: BVScriptSignal<T...>, callback: (T...) -> ()) -> BVScriptConnection,
    Once: (self: BVScriptSignal<T...>, callback: (T...) -> ()) -> BVScriptConnection,
    Wait: (self: BVScriptSignal<T...>) -> T...,
    connect: (self: BVScriptSignal<T...>, callback: (T...) -> ()) -> BVScriptConnection, -- deprecated
    wait: (self: BVScriptSignal<T...>) -> T..., -- deprecated
}

export type RBXScriptSignal<T... = ...any> = BVScriptSignal<T...>

declare extern type EnumItem with
    EnumType: string
    Name: string
    Value: number
end

declare extern type Enum with
    function FromName(self, name: string): EnumItem?
    function FromValue(self, value: number): EnumItem?
    function GetEnumItems(self): {EnumItem}
end

declare extern type EnumActuatorRelativeTo extends EnumItem with
end

declare extern type EnumActuatorRelativeTo_INTERNAL extends Enum with
    Attachment0: EnumActuatorRelativeTo
    Attachment1: EnumActuatorRelativeTo
    World: EnumActuatorRelativeTo
    function FromName(self, name: string): EnumActuatorRelativeTo?
    function FromValue(self, value: number): EnumActuatorRelativeTo?
    function GetEnumItems(self): {EnumActuatorRelativeTo}
end

declare extern type EnumActuatorType extends EnumItem with
end

declare extern type EnumActuatorType_INTERNAL extends Enum with
    Motor: EnumActuatorType
    None: EnumActuatorType
    Servo: EnumActuatorType
    function FromName(self, name: string): EnumActuatorType?
    function FromValue(self, value: number): EnumActuatorType?
    function GetEnumItems(self): {EnumActuatorType}
end

declare extern type EnumAlignType extends EnumItem with
end

declare extern type EnumAlignType_INTERNAL extends Enum with
    AllAxes: EnumAlignType
    Parallel: EnumAlignType
    Perpendicular: EnumAlignType
    PrimaryAxisLookAt: EnumAlignType
    PrimaryAxisParallel: EnumAlignType
    PrimaryAxisPerpendicular: EnumAlignType
    function FromName(self, name: string): EnumAlignType?
    function FromValue(self, value: number): EnumAlignType?
    function GetEnumItems(self): {EnumAlignType}
end

declare extern type EnumAlphaMode extends EnumItem with
end

declare extern type EnumAlphaMode_INTERNAL extends Enum with
    Opaque: EnumAlphaMode
    Overlay: EnumAlphaMode
    TintMask: EnumAlphaMode
    Transparency: EnumAlphaMode
    function FromName(self, name: string): EnumAlphaMode?
    function FromValue(self, value: number): EnumAlphaMode?
    function GetEnumItems(self): {EnumAlphaMode}
end

declare extern type EnumApplyStrokeMode extends EnumItem with
end

declare extern type EnumApplyStrokeMode_INTERNAL extends Enum with
    Border: EnumApplyStrokeMode
    Contextual: EnumApplyStrokeMode
    function FromName(self, name: string): EnumApplyStrokeMode?
    function FromValue(self, value: number): EnumApplyStrokeMode?
    function GetEnumItems(self): {EnumApplyStrokeMode}
end

declare extern type EnumAssetType extends EnumItem with
end

declare extern type EnumAssetType_INTERNAL extends Enum with
    AnimatedImage: EnumAssetType
    Animation: EnumAssetType
    Audio: EnumAssetType
    AvatarBackground: EnumAssetType
    BackAccessory: EnumAssetType
    Badge: EnumAssetType
    ClimbAnimation: EnumAssetType
    ComputeFunction: EnumAssetType
    DeathAnimation: EnumAssetType
    Decal: EnumAssetType
    DressSkirtAccessory: EnumAssetType
    DynamicHead: EnumAssetType
    EarAccessory: EnumAssetType
    EmoteAnimation: EnumAssetType
    EyeAccessory: EnumAssetType
    EyeMakeup: EnumAssetType
    EyebrowAccessory: EnumAssetType
    EyelashAccessory: EnumAssetType
    Face: EnumAssetType
    FaceAccessory: EnumAssetType
    FaceMakeup: EnumAssetType
    FallAnimation: EnumAssetType
    FontFamily: EnumAssetType
    FrontAccessory: EnumAssetType
    GamePass: EnumAssetType
    Gear: EnumAssetType
    HairAccessory: EnumAssetType
    Hat: EnumAssetType
    Head: EnumAssetType
    IdleAnimation: EnumAssetType
    Image: EnumAssetType
    JacketAccessory: EnumAssetType
    JumpAnimation: EnumAssetType
    LeftArm: EnumAssetType
    LeftLeg: EnumAssetType
    LeftShoeAccessory: EnumAssetType
    LipMakeup: EnumAssetType
    Lua: EnumAssetType
    Mesh: EnumAssetType
    MeshPart: EnumAssetType
    Model: EnumAssetType
    MoodAnimation: EnumAssetType
    NeckAccessory: EnumAssetType
    Package: EnumAssetType
    Pants: EnumAssetType
    PantsAccessory: EnumAssetType
    Place: EnumAssetType
    Plugin: EnumAssetType
    PoseAnimation: EnumAssetType
    RightArm: EnumAssetType
    RightLeg: EnumAssetType
    RightShoeAccessory: EnumAssetType
    RunAnimation: EnumAssetType
    Shirt: EnumAssetType
    ShirtAccessory: EnumAssetType
    ShortsAccessory: EnumAssetType
    ShoulderAccessory: EnumAssetType
    SpawnEffect: EnumAssetType
    SweaterAccessory: EnumAssetType
    SwimAnimation: EnumAssetType
    TShirt: EnumAssetType
    TShirtAccessory: EnumAssetType
    TextDocument: EnumAssetType
    Torso: EnumAssetType
    Video: EnumAssetType
    WaistAccessory: EnumAssetType
    WalkAnimation: EnumAssetType
    function FromName(self, name: string): EnumAssetType?
    function FromValue(self, value: number): EnumAssetType?
    function GetEnumItems(self): {EnumAssetType}
end

declare extern type EnumAudioSimulationFidelity extends EnumItem with
end

declare extern type EnumAudioSimulationFidelity_INTERNAL extends Enum with
    Automatic: EnumAudioSimulationFidelity
    None: EnumAudioSimulationFidelity
    function FromName(self, name: string): EnumAudioSimulationFidelity?
    function FromValue(self, value: number): EnumAudioSimulationFidelity?
    function GetEnumItems(self): {EnumAudioSimulationFidelity}
end

declare extern type EnumAuthorityMode extends EnumItem with
end

declare extern type EnumAuthorityMode_INTERNAL extends Enum with
    Automatic: EnumAuthorityMode
    Server: EnumAuthorityMode
    function FromName(self, name: string): EnumAuthorityMode?
    function FromValue(self, value: number): EnumAuthorityMode?
    function GetEnumItems(self): {EnumAuthorityMode}
end

declare extern type EnumBorderMode extends EnumItem with
end

declare extern type EnumBorderMode_INTERNAL extends Enum with
    Inset: EnumBorderMode
    Middle: EnumBorderMode
    Outline: EnumBorderMode
    function FromName(self, name: string): EnumBorderMode?
    function FromValue(self, value: number): EnumBorderMode?
    function GetEnumItems(self): {EnumBorderMode}
end

declare extern type EnumCameraType extends EnumItem with
end

declare extern type EnumCameraType_INTERNAL extends Enum with
    Attach: EnumCameraType
    Custom: EnumCameraType
    Fixed: EnumCameraType
    Follow: EnumCameraType
    Orbital: EnumCameraType
    Scriptable: EnumCameraType
    Track: EnumCameraType
    Watch: EnumCameraType
    function FromName(self, name: string): EnumCameraType?
    function FromValue(self, value: number): EnumCameraType?
    function GetEnumItems(self): {EnumCameraType}
end

declare extern type EnumCloseReason extends EnumItem with
end

declare extern type EnumCloseReason_INTERNAL extends Enum with
    DeveloperShutdown: EnumCloseReason
    DeveloperUpdate: EnumCloseReason
    Moderation: EnumCloseReason
    OutOfMemory: EnumCloseReason
    RobloxMaintenance: EnumCloseReason
    ServerEmpty: EnumCloseReason
    Unknown: EnumCloseReason
    function FromName(self, name: string): EnumCloseReason?
    function FromValue(self, value: number): EnumCloseReason?
    function GetEnumItems(self): {EnumCloseReason}
end

declare extern type EnumCollisionFidelity extends EnumItem with
end

declare extern type EnumCollisionFidelity_INTERNAL extends Enum with
    Box: EnumCollisionFidelity
    Default: EnumCollisionFidelity
    Hull: EnumCollisionFidelity
    PreciseConvexDecomposition: EnumCollisionFidelity
    function FromName(self, name: string): EnumCollisionFidelity?
    function FromValue(self, value: number): EnumCollisionFidelity?
    function GetEnumItems(self): {EnumCollisionFidelity}
end

declare extern type EnumCoreGuiType extends EnumItem with
end

declare extern type EnumCoreGuiType_INTERNAL extends Enum with
    All: EnumCoreGuiType
    AvatarSwitcher: EnumCoreGuiType
    Backpack: EnumCoreGuiType
    Captures: EnumCoreGuiType
    Chat: EnumCoreGuiType
    EmotesMenu: EnumCoreGuiType
    ExperienceShop: EnumCoreGuiType
    Health: EnumCoreGuiType
    PlayerList: EnumCoreGuiType
    SelfView: EnumCoreGuiType
    function FromName(self, name: string): EnumCoreGuiType?
    function FromValue(self, value: number): EnumCoreGuiType?
    function GetEnumItems(self): {EnumCoreGuiType}
end

declare extern type EnumCreatorType extends EnumItem with
end

declare extern type EnumCreatorType_INTERNAL extends Enum with
    Group: EnumCreatorType
    User: EnumCreatorType
    function FromName(self, name: string): EnumCreatorType?
    function FromValue(self, value: number): EnumCreatorType?
    function GetEnumItems(self): {EnumCreatorType}
end

declare extern type EnumDataStoreRequestType extends EnumItem with
end

declare extern type EnumDataStoreRequestType_INTERNAL extends Enum with
    GetAsync: EnumDataStoreRequestType
    GetSortedAsync: EnumDataStoreRequestType
    GetVersionAsync: EnumDataStoreRequestType
    ListAsync: EnumDataStoreRequestType
    OnUpdate: EnumDataStoreRequestType
    OrderedList: EnumDataStoreRequestType
    OrderedRead: EnumDataStoreRequestType
    OrderedRemove: EnumDataStoreRequestType
    OrderedWrite: EnumDataStoreRequestType
    RemoveVersionAsync: EnumDataStoreRequestType
    SetIncrementAsync: EnumDataStoreRequestType
    SetIncrementSortedAsync: EnumDataStoreRequestType
    StandardList: EnumDataStoreRequestType
    StandardRead: EnumDataStoreRequestType
    StandardRemove: EnumDataStoreRequestType
    StandardWrite: EnumDataStoreRequestType
    UpdateAsync: EnumDataStoreRequestType
    function FromName(self, name: string): EnumDataStoreRequestType?
    function FromValue(self, value: number): EnumDataStoreRequestType?
    function GetEnumItems(self): {EnumDataStoreRequestType}
end

declare extern type EnumDistanceAttenuationMode extends EnumItem with
end

declare extern type EnumDistanceAttenuationMode_INTERNAL extends Enum with
    Custom: EnumDistanceAttenuationMode
    Inverse: EnumDistanceAttenuationMode
    InverseTapered: EnumDistanceAttenuationMode
    Linear: EnumDistanceAttenuationMode
    LinearSquared: EnumDistanceAttenuationMode
    function FromName(self, name: string): EnumDistanceAttenuationMode?
    function FromValue(self, value: number): EnumDistanceAttenuationMode?
    function GetEnumItems(self): {EnumDistanceAttenuationMode}
end

declare extern type EnumEasingDirection extends EnumItem with
end

declare extern type EnumEasingDirection_INTERNAL extends Enum with
    In: EnumEasingDirection
    InOut: EnumEasingDirection
    Out: EnumEasingDirection
    function FromName(self, name: string): EnumEasingDirection?
    function FromValue(self, value: number): EnumEasingDirection?
    function GetEnumItems(self): {EnumEasingDirection}
end

declare extern type EnumEasingStyle extends EnumItem with
end

declare extern type EnumEasingStyle_INTERNAL extends Enum with
    Back: EnumEasingStyle
    Bounce: EnumEasingStyle
    Circular: EnumEasingStyle
    Cubic: EnumEasingStyle
    Elastic: EnumEasingStyle
    Exponential: EnumEasingStyle
    Linear: EnumEasingStyle
    Quad: EnumEasingStyle
    Quart: EnumEasingStyle
    Quint: EnumEasingStyle
    Sine: EnumEasingStyle
    function FromName(self, name: string): EnumEasingStyle?
    function FromValue(self, value: number): EnumEasingStyle?
    function GetEnumItems(self): {EnumEasingStyle}
end

declare extern type EnumEmitterPositionType extends EnumItem with
end

declare extern type EnumEmitterPositionType_INTERNAL extends Enum with
    Instance: EnumEmitterPositionType
    Parent: EnumEmitterPositionType
    function FromName(self, name: string): EnumEmitterPositionType?
    function FromValue(self, value: number): EnumEmitterPositionType?
    function GetEnumItems(self): {EnumEmitterPositionType}
end

declare extern type EnumFieldOfViewMode extends EnumItem with
end

declare extern type EnumFieldOfViewMode_INTERNAL extends Enum with
    Diagonal: EnumFieldOfViewMode
    MaxAxis: EnumFieldOfViewMode
    Vertical: EnumFieldOfViewMode
    function FromName(self, name: string): EnumFieldOfViewMode?
    function FromValue(self, value: number): EnumFieldOfViewMode?
    function GetEnumItems(self): {EnumFieldOfViewMode}
end

declare extern type EnumFillDirection extends EnumItem with
end

declare extern type EnumFillDirection_INTERNAL extends Enum with
    Horizontal: EnumFillDirection
    Vertical: EnumFillDirection
    function FromName(self, name: string): EnumFillDirection?
    function FromValue(self, value: number): EnumFillDirection?
    function GetEnumItems(self): {EnumFillDirection}
end

declare extern type EnumFont extends EnumItem with
end

declare extern type EnumFont_INTERNAL extends Enum with
    AmaticSC: EnumFont
    Antique: EnumFont
    Arcade: EnumFont
    Arial: EnumFont
    ArialBold: EnumFont
    Arimo: EnumFont
    ArimoBold: EnumFont
    Bangers: EnumFont
    Bodoni: EnumFont
    BuilderSans: EnumFont
    BuilderSansBold: EnumFont
    BuilderSansExtraBold: EnumFont
    BuilderSansMedium: EnumFont
    Cartoon: EnumFont
    Code: EnumFont
    Creepster: EnumFont
    DenkOne: EnumFont
    Fantasy: EnumFont
    Fondamento: EnumFont
    FredokaOne: EnumFont
    Garamond: EnumFont
    Gotham: EnumFont
    GothamBlack: EnumFont
    GothamBold: EnumFont
    GothamMedium: EnumFont
    GrenzeGotisch: EnumFont
    Highway: EnumFont
    IndieFlower: EnumFont
    JosefinSans: EnumFont
    Jura: EnumFont
    Kalam: EnumFont
    Legacy: EnumFont
    LuckiestGuy: EnumFont
    Merriweather: EnumFont
    Michroma: EnumFont
    Nunito: EnumFont
    Oswald: EnumFont
    PatrickHand: EnumFont
    PermanentMarker: EnumFont
    Roboto: EnumFont
    RobotoCondensed: EnumFont
    RobotoMono: EnumFont
    Sarpanch: EnumFont
    SciFi: EnumFont
    SourceSans: EnumFont
    SourceSansBold: EnumFont
    SourceSansItalic: EnumFont
    SourceSansLight: EnumFont
    SourceSansSemibold: EnumFont
    SpecialElite: EnumFont
    TitilliumWeb: EnumFont
    Ubuntu: EnumFont
    Unknown: EnumFont
    function FromName(self, name: string): EnumFont?
    function FromValue(self, value: number): EnumFont?
    function GetEnumItems(self): {EnumFont}
end

declare extern type EnumFontStyle extends EnumItem with
end

declare extern type EnumFontStyle_INTERNAL extends Enum with
    Italic: EnumFontStyle
    Normal: EnumFontStyle
    function FromName(self, name: string): EnumFontStyle?
    function FromValue(self, value: number): EnumFontStyle?
    function GetEnumItems(self): {EnumFontStyle}
end

declare extern type EnumFontWeight extends EnumItem with
end

declare extern type EnumFontWeight_INTERNAL extends Enum with
    Bold: EnumFontWeight
    ExtraBold: EnumFontWeight
    ExtraLight: EnumFontWeight
    Heavy: EnumFontWeight
    Light: EnumFontWeight
    Medium: EnumFontWeight
    Regular: EnumFontWeight
    SemiBold: EnumFontWeight
    Thin: EnumFontWeight
    function FromName(self, name: string): EnumFontWeight?
    function FromValue(self, value: number): EnumFontWeight?
    function GetEnumItems(self): {EnumFontWeight}
end

declare extern type EnumForceLimitMode extends EnumItem with
end

declare extern type EnumForceLimitMode_INTERNAL extends Enum with
    Magnitude: EnumForceLimitMode
    PerAxis: EnumForceLimitMode
    function FromName(self, name: string): EnumForceLimitMode?
    function FromValue(self, value: number): EnumForceLimitMode?
    function GetEnumItems(self): {EnumForceLimitMode}
end

declare extern type EnumHorizontalAlignment extends EnumItem with
end

declare extern type EnumHorizontalAlignment_INTERNAL extends Enum with
    Center: EnumHorizontalAlignment
    Left: EnumHorizontalAlignment
    Right: EnumHorizontalAlignment
    function FromName(self, name: string): EnumHorizontalAlignment?
    function FromValue(self, value: number): EnumHorizontalAlignment?
    function GetEnumItems(self): {EnumHorizontalAlignment}
end

declare extern type EnumHumanoidStateType extends EnumItem with
end

declare extern type EnumHumanoidStateType_INTERNAL extends Enum with
    Climbing: EnumHumanoidStateType
    Dead: EnumHumanoidStateType
    FallingDown: EnumHumanoidStateType
    Flying: EnumHumanoidStateType
    Freefall: EnumHumanoidStateType
    GettingUp: EnumHumanoidStateType
    Jumping: EnumHumanoidStateType
    Landed: EnumHumanoidStateType
    None: EnumHumanoidStateType
    Physics: EnumHumanoidStateType
    PlatformStanding: EnumHumanoidStateType
    Ragdoll: EnumHumanoidStateType
    Running: EnumHumanoidStateType
    RunningNoPhysics: EnumHumanoidStateType
    Seated: EnumHumanoidStateType
    StrafingNoPhysics: EnumHumanoidStateType
    Swimming: EnumHumanoidStateType
    function FromName(self, name: string): EnumHumanoidStateType?
    function FromValue(self, value: number): EnumHumanoidStateType?
    function GetEnumItems(self): {EnumHumanoidStateType}
end

declare extern type EnumInfoType extends EnumItem with
end

declare extern type EnumInfoType_INTERNAL extends Enum with
    Asset: EnumInfoType
    Bundle: EnumInfoType
    GamePass: EnumInfoType
    Product: EnumInfoType
    Subscription: EnumInfoType
    function FromName(self, name: string): EnumInfoType?
    function FromValue(self, value: number): EnumInfoType?
    function GetEnumItems(self): {EnumInfoType}
end

declare extern type EnumInputActionType extends EnumItem with
end

declare extern type EnumInputActionType_INTERNAL extends Enum with
    Bool: EnumInputActionType
    Direction1D: EnumInputActionType
    Direction2D: EnumInputActionType
    Direction3D: EnumInputActionType
    function FromName(self, name: string): EnumInputActionType?
    function FromValue(self, value: number): EnumInputActionType?
    function GetEnumItems(self): {EnumInputActionType}
end

declare extern type EnumKeyCode extends EnumItem with
end

declare extern type EnumKeyCode_INTERNAL extends Enum with
    A: EnumKeyCode
    B: EnumKeyCode
    BackSlash: EnumKeyCode
    Backquote: EnumKeyCode
    Backspace: EnumKeyCode
    C: EnumKeyCode
    CapsLock: EnumKeyCode
    Comma: EnumKeyCode
    D: EnumKeyCode
    Delete: EnumKeyCode
    Down: EnumKeyCode
    E: EnumKeyCode
    Eight: EnumKeyCode
    End: EnumKeyCode
    Equals: EnumKeyCode
    Escape: EnumKeyCode
    F: EnumKeyCode
    F1: EnumKeyCode
    F10: EnumKeyCode
    F11: EnumKeyCode
    F12: EnumKeyCode
    F2: EnumKeyCode
    F3: EnumKeyCode
    F4: EnumKeyCode
    F5: EnumKeyCode
    F6: EnumKeyCode
    F7: EnumKeyCode
    F8: EnumKeyCode
    F9: EnumKeyCode
    Five: EnumKeyCode
    Four: EnumKeyCode
    G: EnumKeyCode
    H: EnumKeyCode
    Home: EnumKeyCode
    I: EnumKeyCode
    Insert: EnumKeyCode
    J: EnumKeyCode
    K: EnumKeyCode
    L: EnumKeyCode
    Left: EnumKeyCode
    LeftAlt: EnumKeyCode
    LeftBracket: EnumKeyCode
    LeftControl: EnumKeyCode
    LeftShift: EnumKeyCode
    M: EnumKeyCode
    Minus: EnumKeyCode
    N: EnumKeyCode
    Nine: EnumKeyCode
    None: EnumKeyCode
    O: EnumKeyCode
    One: EnumKeyCode
    P: EnumKeyCode
    PageDown: EnumKeyCode
    PageUp: EnumKeyCode
    Period: EnumKeyCode
    Q: EnumKeyCode
    Quote: EnumKeyCode
    R: EnumKeyCode
    Return: EnumKeyCode
    Right: EnumKeyCode
    RightAlt: EnumKeyCode
    RightBracket: EnumKeyCode
    RightControl: EnumKeyCode
    RightShift: EnumKeyCode
    S: EnumKeyCode
    Semicolon: EnumKeyCode
    Seven: EnumKeyCode
    Six: EnumKeyCode
    Slash: EnumKeyCode
    Space: EnumKeyCode
    T: EnumKeyCode
    Tab: EnumKeyCode
    Three: EnumKeyCode
    Two: EnumKeyCode
    U: EnumKeyCode
    Unknown: EnumKeyCode
    Up: EnumKeyCode
    V: EnumKeyCode
    W: EnumKeyCode
    X: EnumKeyCode
    Y: EnumKeyCode
    Z: EnumKeyCode
    Zero: EnumKeyCode
    function FromName(self, name: string): EnumKeyCode?
    function FromValue(self, value: number): EnumKeyCode?
    function GetEnumItems(self): {EnumKeyCode}
end

declare extern type EnumListenerPositionType extends EnumItem with
end

declare extern type EnumListenerPositionType_INTERNAL extends Enum with
    Instance: EnumListenerPositionType
    Parent: EnumListenerPositionType
    function FromName(self, name: string): EnumListenerPositionType?
    function FromValue(self, value: number): EnumListenerPositionType?
    function GetEnumItems(self): {EnumListenerPositionType}
end

declare extern type EnumMaterial extends EnumItem with
end

declare extern type EnumMaterial_INTERNAL extends Enum with
    Brick: EnumMaterial
    Concrete: EnumMaterial
    Glass: EnumMaterial
    Grass: EnumMaterial
    Metal: EnumMaterial
    Neon: EnumMaterial
    Plastic: EnumMaterial
    Slate: EnumMaterial
    SmoothPlastic: EnumMaterial
    Wood: EnumMaterial
    function FromName(self, name: string): EnumMaterial?
    function FromValue(self, value: number): EnumMaterial?
    function GetEnumItems(self): {EnumMaterial}
end

declare extern type EnumMouseBehavior extends EnumItem with
end

declare extern type EnumMouseBehavior_INTERNAL extends Enum with
    Default: EnumMouseBehavior
    LockCenter: EnumMouseBehavior
    LockCurrentPosition: EnumMouseBehavior
    function FromName(self, name: string): EnumMouseBehavior?
    function FromValue(self, value: number): EnumMouseBehavior?
    function GetEnumItems(self): {EnumMouseBehavior}
end

declare extern type EnumNormalId extends EnumItem with
end

declare extern type EnumNormalId_INTERNAL extends Enum with
    Back: EnumNormalId
    Bottom: EnumNormalId
    Front: EnumNormalId
    Left: EnumNormalId
    Right: EnumNormalId
    Top: EnumNormalId
    function FromName(self, name: string): EnumNormalId?
    function FromValue(self, value: number): EnumNormalId?
    function GetEnumItems(self): {EnumNormalId}
end

declare extern type EnumOrientationAlignmentMode extends EnumItem with
end

declare extern type EnumOrientationAlignmentMode_INTERNAL extends Enum with
    OneAttachment: EnumOrientationAlignmentMode
    TwoAttachment: EnumOrientationAlignmentMode
    function FromName(self, name: string): EnumOrientationAlignmentMode?
    function FromValue(self, value: number): EnumOrientationAlignmentMode?
    function GetEnumItems(self): {EnumOrientationAlignmentMode}
end

declare extern type EnumPartType extends EnumItem with
end

declare extern type EnumPartType_INTERNAL extends Enum with
    Ball: EnumPartType
    Block: EnumPartType
    CornerWedge: EnumPartType
    Cylinder: EnumPartType
    Wedge: EnumPartType
    function FromName(self, name: string): EnumPartType?
    function FromValue(self, value: number): EnumPartType?
    function GetEnumItems(self): {EnumPartType}
end

declare extern type EnumParticleEmitterShape extends EnumItem with
end

declare extern type EnumParticleEmitterShape_INTERNAL extends Enum with
    Box: EnumParticleEmitterShape
    Cylinder: EnumParticleEmitterShape
    Disc: EnumParticleEmitterShape
    Sphere: EnumParticleEmitterShape
    function FromName(self, name: string): EnumParticleEmitterShape?
    function FromValue(self, value: number): EnumParticleEmitterShape?
    function GetEnumItems(self): {EnumParticleEmitterShape}
end

declare extern type EnumParticleEmitterShapeInOut extends EnumItem with
end

declare extern type EnumParticleEmitterShapeInOut_INTERNAL extends Enum with
    InAndOut: EnumParticleEmitterShapeInOut
    Inward: EnumParticleEmitterShapeInOut
    Outward: EnumParticleEmitterShapeInOut
    function FromName(self, name: string): EnumParticleEmitterShapeInOut?
    function FromValue(self, value: number): EnumParticleEmitterShapeInOut?
    function GetEnumItems(self): {EnumParticleEmitterShapeInOut}
end

declare extern type EnumParticleEmitterShapeStyle extends EnumItem with
end

declare extern type EnumParticleEmitterShapeStyle_INTERNAL extends Enum with
    Surface: EnumParticleEmitterShapeStyle
    Volume: EnumParticleEmitterShapeStyle
    function FromName(self, name: string): EnumParticleEmitterShapeStyle?
    function FromValue(self, value: number): EnumParticleEmitterShapeStyle?
    function GetEnumItems(self): {EnumParticleEmitterShapeStyle}
end

declare extern type EnumParticleFlipbookLayout extends EnumItem with
end

declare extern type EnumParticleFlipbookLayout_INTERNAL extends Enum with
    Custom: EnumParticleFlipbookLayout
    Grid2x2: EnumParticleFlipbookLayout
    Grid4x4: EnumParticleFlipbookLayout
    Grid8x8: EnumParticleFlipbookLayout
    None: EnumParticleFlipbookLayout
    function FromName(self, name: string): EnumParticleFlipbookLayout?
    function FromValue(self, value: number): EnumParticleFlipbookLayout?
    function GetEnumItems(self): {EnumParticleFlipbookLayout}
end

declare extern type EnumParticleFlipbookMode extends EnumItem with
end

declare extern type EnumParticleFlipbookMode_INTERNAL extends Enum with
    Loop: EnumParticleFlipbookMode
    OneShot: EnumParticleFlipbookMode
    PingPong: EnumParticleFlipbookMode
    Random: EnumParticleFlipbookMode
    function FromName(self, name: string): EnumParticleFlipbookMode?
    function FromValue(self, value: number): EnumParticleFlipbookMode?
    function GetEnumItems(self): {EnumParticleFlipbookMode}
end

declare extern type EnumParticleOrientation extends EnumItem with
end

declare extern type EnumParticleOrientation_INTERNAL extends Enum with
    FacingCamera: EnumParticleOrientation
    FacingCameraWorldUp: EnumParticleOrientation
    VelocityParallel: EnumParticleOrientation
    VelocityPerpendicular: EnumParticleOrientation
    function FromName(self, name: string): EnumParticleOrientation?
    function FromValue(self, value: number): EnumParticleOrientation?
    function GetEnumItems(self): {EnumParticleOrientation}
end

declare extern type EnumPlaybackState extends EnumItem with
end

declare extern type EnumPlaybackState_INTERNAL extends Enum with
    Begin: EnumPlaybackState
    Cancelled: EnumPlaybackState
    Completed: EnumPlaybackState
    Delayed: EnumPlaybackState
    Paused: EnumPlaybackState
    Playing: EnumPlaybackState
    function FromName(self, name: string): EnumPlaybackState?
    function FromValue(self, value: number): EnumPlaybackState?
    function GetEnumItems(self): {EnumPlaybackState}
end

declare extern type EnumPositionAlignmentMode extends EnumItem with
end

declare extern type EnumPositionAlignmentMode_INTERNAL extends Enum with
    OneAttachment: EnumPositionAlignmentMode
    TwoAttachment: EnumPositionAlignmentMode
    function FromName(self, name: string): EnumPositionAlignmentMode?
    function FromValue(self, value: number): EnumPositionAlignmentMode?
    function GetEnumItems(self): {EnumPositionAlignmentMode}
end

declare extern type EnumPredictionMode extends EnumItem with
end

declare extern type EnumPredictionMode_INTERNAL extends Enum with
    Automatic: EnumPredictionMode
    Off: EnumPredictionMode
    On: EnumPredictionMode
    function FromName(self, name: string): EnumPredictionMode?
    function FromValue(self, value: number): EnumPredictionMode?
    function GetEnumItems(self): {EnumPredictionMode}
end

declare extern type EnumPredictionStatus extends EnumItem with
end

declare extern type EnumPredictionStatus_INTERNAL extends Enum with
    Authoritative: EnumPredictionStatus
    None: EnumPredictionStatus
    Predicted: EnumPredictionStatus
    function FromName(self, name: string): EnumPredictionStatus?
    function FromValue(self, value: number): EnumPredictionStatus?
    function GetEnumItems(self): {EnumPredictionStatus}
end

declare extern type EnumRaycastFilterType extends EnumItem with
end

declare extern type EnumRaycastFilterType_INTERNAL extends Enum with
    Blacklist: EnumRaycastFilterType
    Exclude: EnumRaycastFilterType
    Include: EnumRaycastFilterType
    Whitelist: EnumRaycastFilterType
    function FromName(self, name: string): EnumRaycastFilterType?
    function FromValue(self, value: number): EnumRaycastFilterType?
    function GetEnumItems(self): {EnumRaycastFilterType}
end

declare extern type EnumRenderPriority extends EnumItem with
end

declare extern type EnumRenderPriority_INTERNAL extends Enum with
    Camera: EnumRenderPriority
    Character: EnumRenderPriority
    First: EnumRenderPriority
    Input: EnumRenderPriority
    Last: EnumRenderPriority
    function FromName(self, name: string): EnumRenderPriority?
    function FromValue(self, value: number): EnumRenderPriority?
    function GetEnumItems(self): {EnumRenderPriority}
end

declare extern type EnumRollOffMode extends EnumItem with
end

declare extern type EnumRollOffMode_INTERNAL extends Enum with
    Inverse: EnumRollOffMode
    InverseTapered: EnumRollOffMode
    Linear: EnumRollOffMode
    LinearSquare: EnumRollOffMode
    function FromName(self, name: string): EnumRollOffMode?
    function FromValue(self, value: number): EnumRollOffMode?
    function GetEnumItems(self): {EnumRollOffMode}
end

declare extern type EnumRotationOrder extends EnumItem with
end

declare extern type EnumRotationOrder_INTERNAL extends Enum with
    XYZ: EnumRotationOrder
    XZY: EnumRotationOrder
    YXZ: EnumRotationOrder
    YZX: EnumRotationOrder
    ZXY: EnumRotationOrder
    ZYX: EnumRotationOrder
    function FromName(self, name: string): EnumRotationOrder?
    function FromValue(self, value: number): EnumRotationOrder?
    function GetEnumItems(self): {EnumRotationOrder}
end

declare extern type EnumRunContext extends EnumItem with
end

declare extern type EnumRunContext_INTERNAL extends Enum with
    Client: EnumRunContext
    Legacy: EnumRunContext
    Server: EnumRunContext
    function FromName(self, name: string): EnumRunContext?
    function FromValue(self, value: number): EnumRunContext?
    function GetEnumItems(self): {EnumRunContext}
end

declare extern type EnumSortDirection extends EnumItem with
end

declare extern type EnumSortDirection_INTERNAL extends Enum with
    Ascending: EnumSortDirection
    Descending: EnumSortDirection
    function FromName(self, name: string): EnumSortDirection?
    function FromValue(self, value: number): EnumSortDirection?
    function GetEnumItems(self): {EnumSortDirection}
end

declare extern type EnumSortOrder extends EnumItem with
end

declare extern type EnumSortOrder_INTERNAL extends Enum with
    Custom: EnumSortOrder
    LayoutOrder: EnumSortOrder
    Name: EnumSortOrder
    function FromName(self, name: string): EnumSortOrder?
    function FromValue(self, value: number): EnumSortOrder?
    function GetEnumItems(self): {EnumSortOrder}
end

declare extern type EnumStepFrequency extends EnumItem with
end

declare extern type EnumStepFrequency_INTERNAL extends Enum with
    Hz1: EnumStepFrequency
    Hz10: EnumStepFrequency
    Hz15: EnumStepFrequency
    Hz30: EnumStepFrequency
    Hz5: EnumStepFrequency
    Hz60: EnumStepFrequency
    function FromName(self, name: string): EnumStepFrequency?
    function FromValue(self, value: number): EnumStepFrequency?
    function GetEnumItems(self): {EnumStepFrequency}
end

declare extern type EnumTextXAlignment extends EnumItem with
end

declare extern type EnumTextXAlignment_INTERNAL extends Enum with
    Center: EnumTextXAlignment
    Left: EnumTextXAlignment
    Right: EnumTextXAlignment
    function FromName(self, name: string): EnumTextXAlignment?
    function FromValue(self, value: number): EnumTextXAlignment?
    function GetEnumItems(self): {EnumTextXAlignment}
end

declare extern type EnumTextYAlignment extends EnumItem with
end

declare extern type EnumTextYAlignment_INTERNAL extends Enum with
    Bottom: EnumTextYAlignment
    Center: EnumTextYAlignment
    Top: EnumTextYAlignment
    function FromName(self, name: string): EnumTextYAlignment?
    function FromValue(self, value: number): EnumTextYAlignment?
    function GetEnumItems(self): {EnumTextYAlignment}
end

declare extern type EnumTonemapperPreset extends EnumItem with
end

declare extern type EnumTonemapperPreset_INTERNAL extends Enum with
    Default: EnumTonemapperPreset
    Retro: EnumTonemapperPreset
    function FromName(self, name: string): EnumTonemapperPreset?
    function FromValue(self, value: number): EnumTonemapperPreset?
    function GetEnumItems(self): {EnumTonemapperPreset}
end

declare extern type EnumUserInputType extends EnumItem with
end

declare extern type EnumUserInputType_INTERNAL extends Enum with
    Keyboard: EnumUserInputType
    MouseButton1: EnumUserInputType
    MouseButton2: EnumUserInputType
    MouseButton3: EnumUserInputType
    function FromName(self, name: string): EnumUserInputType?
    function FromValue(self, value: number): EnumUserInputType?
    function GetEnumItems(self): {EnumUserInputType}
end

declare extern type EnumVelocityConstraintMode extends EnumItem with
end

declare extern type EnumVelocityConstraintMode_INTERNAL extends Enum with
    Line: EnumVelocityConstraintMode
    Plane: EnumVelocityConstraintMode
    Vector: EnumVelocityConstraintMode
    function FromName(self, name: string): EnumVelocityConstraintMode?
    function FromValue(self, value: number): EnumVelocityConstraintMode?
    function GetEnumItems(self): {EnumVelocityConstraintMode}
end

declare extern type EnumVerticalAlignment extends EnumItem with
end

declare extern type EnumVerticalAlignment_INTERNAL extends Enum with
    Bottom: EnumVerticalAlignment
    Center: EnumVerticalAlignment
    Top: EnumVerticalAlignment
    function FromName(self, name: string): EnumVerticalAlignment?
    function FromValue(self, value: number): EnumVerticalAlignment?
    function GetEnumItems(self): {EnumVerticalAlignment}
end

declare extern type EnumZIndexBehavior extends EnumItem with
end

declare extern type EnumZIndexBehavior_INTERNAL extends Enum with
    Global: EnumZIndexBehavior
    Sibling: EnumZIndexBehavior
    function FromName(self, name: string): EnumZIndexBehavior?
    function FromValue(self, value: number): EnumZIndexBehavior?
    function GetEnumItems(self): {EnumZIndexBehavior}
end

declare extern type TweenInfo with
    DelayTime: number
    EasingDirection: EnumEasingDirection
    EasingStyle: EnumEasingStyle
    RepeatCount: number
    Reverses: boolean
    Time: number
end

declare extern type Random with
    function Clone(self): Random
    function NextInteger(self, min: number, max: number): number
    function NextNumber(self, min: number?, max: number?): number
    function NextUnitVector(self): Vector3
    function Shuffle(self, t: {any}): ()
end

declare extern type RaycastParams with
    function AddToFilter(self, instances: Instance | {Instance}): ()
    BruteForceAllSlow: boolean
    CollisionGroup: string
    ExcludeInstances: {Instance}?
    FilterDescendantsInstances: {Instance}
    FilterType: EnumRaycastFilterType
    IgnoreWater: boolean
    IncludeInstances: {Instance}?
    RespectCanCollide: boolean
    ServerTime: number?
end

declare extern type CFrame with
    function AngleBetween(self, other: CFrame): number
    function FuzzyEq(self, other: CFrame, eps: number?): boolean
    function GetComponents(self): (number, number, number, number, number, number, number, number, number, number, number, number)
    function Inverse(self): CFrame
    function Lerp(self, goal: CFrame, alpha: number): CFrame
    LookVector: Vector3
    function Orthonormalize(self): CFrame
    function PointToObjectSpace(self, ...: Vector3): ...Vector3
    function PointToWorldSpace(self, ...: Vector3): ...Vector3
    Position: Vector3
    RightVector: Vector3
    Rotation: CFrame
    function ToAxisAngle(self): (Vector3, number)
    function ToEulerAngles(self, order: EnumRotationOrder?): (number, number, number)
    function ToEulerAnglesXYZ(self): (number, number, number)
    function ToEulerAnglesYXZ(self): (number, number, number)
    function ToObjectSpace(self, ...: CFrame): ...CFrame
    function ToOrientation(self): (number, number, number)
    function ToWorldSpace(self, ...: CFrame): ...CFrame
    UpVector: Vector3
    function VectorToObjectSpace(self, ...: Vector3): ...Vector3
    function VectorToWorldSpace(self, ...: Vector3): ...Vector3
    X: number
    XVector: Vector3
    Y: number
    YVector: Vector3
    Z: number
    ZVector: Vector3
    @deprecated
    function components(self): (number, number, number, number, number, number, number, number, number, number, number, number)
    @deprecated
    function inverse(self): CFrame
    @deprecated
    function lerp(self, goal: CFrame, alpha: number): CFrame
    lookVector: Vector3 -- deprecated
    p: Vector3 -- deprecated
    @deprecated
    function pointToObjectSpace(self, ...: Vector3): ...Vector3
    @deprecated
    function pointToWorldSpace(self, ...: Vector3): ...Vector3
    rightVector: Vector3 -- deprecated
    @deprecated
    function toAxisAngle(self): (Vector3, number)
    @deprecated
    function toEulerAnglesXYZ(self): (number, number, number)
    @deprecated
    function toEulerAnglesYXZ(self): (number, number, number)
    @deprecated
    function toObjectSpace(self, ...: CFrame): ...CFrame
    @deprecated
    function toOrientation(self): (number, number, number)
    @deprecated
    function toWorldSpace(self, ...: CFrame): ...CFrame
    upVector: Vector3 -- deprecated
    @deprecated
    function vectorToObjectSpace(self, ...: Vector3): ...Vector3
    @deprecated
    function vectorToWorldSpace(self, ...: Vector3): ...Vector3
    x: number -- deprecated
    y: number -- deprecated
    z: number -- deprecated
    function __mul(self, other: CFrame): CFrame
    function __mul(self, other: Vector3): Vector3
    function __add(self, other: Vector3): CFrame
    function __sub(self, other: Vector3): CFrame
end

declare extern type Color3 with
    B: number
    G: number
    function Lerp(self, goal: Color3, alpha: number): Color3
    R: number
    function ToHSV(self): (number, number, number)
    function ToHex(self): string
    @deprecated
    function lerp(self, goal: Color3, alpha: number): Color3
end

declare extern type BrickColor with
    Color: Color3
    Name: string
    Number: number
    b: number
    g: number
    r: number
end

declare extern type UDim2 with
    Height: UDim
    function Lerp(self, goal: UDim2, alpha: number): UDim2
    Width: UDim
    X: UDim
    Y: UDim
    @deprecated
    function lerp(self, goal: UDim2, alpha: number): UDim2
    function __add(self, other: UDim2): UDim2
    function __sub(self, other: UDim2): UDim2
    function __unm(self): UDim2
end

declare extern type UDim with
    Offset: number
    Scale: number
    function __add(self, other: UDim): UDim
    function __sub(self, other: UDim): UDim
    function __unm(self): UDim
end

declare extern type Font with
    Bold: boolean
    Family: string
    Style: EnumFontStyle
    Weight: EnumFontWeight
end

declare extern type Ray with
    function ClosestPoint(self, point: Vector3): Vector3
    Direction: Vector3
    function Distance(self, point: Vector3): number
    Origin: Vector3
    Unit: Ray
end

declare extern type Vector2 with
    function Abs(self): Vector2
    function Angle(self, other: Vector2, isSigned: boolean?): number
    function Ceil(self): Vector2
    function Cross(self, other: Vector2): number
    function Dot(self, other: Vector2): number
    function Floor(self): Vector2
    function FuzzyEq(self, other: Vector2, epsilon: number?): boolean
    function Lerp(self, goal: Vector2, alpha: number): Vector2
    Magnitude: number
    function Max(self, other: Vector2): Vector2
    function Min(self, other: Vector2): Vector2
    function Sign(self): Vector2
    Unit: Vector2
    X: number
    Y: number
    @deprecated
    function lerp(self, goal: Vector2, alpha: number): Vector2
    magnitude: number -- deprecated
    unit: Vector2 -- deprecated
    x: number -- deprecated
    y: number -- deprecated
    function __add(self, other: Vector2): Vector2
    function __sub(self, other: Vector2): Vector2
    function __mul(self, other: Vector2): Vector2
    function __mul(self, other: number): Vector2
    function __div(self, other: Vector2): Vector2
    function __div(self, other: number): Vector2
    function __idiv(self, other: Vector2): Vector2
    function __idiv(self, other: number): Vector2
    function __unm(self): Vector2
end

declare extern type NumberRange with
    Max: number
    Min: number
end

declare extern type NumberSequenceKeypoint with
    Envelope: number
    Time: number
    Value: number
end

declare extern type NumberSequence with
    Keypoints: {NumberSequenceKeypoint}
end

declare extern type ColorSequenceKeypoint with
    Time: number
    Value: Color3
end

declare extern type ColorSequence with
    Keypoints: {ColorSequenceKeypoint}
end

declare extern type Instance with
    AncestryChanged: BVScriptSignal<Instance, Instance?>
    Archivable: boolean
    AttributeChanged: BVScriptSignal<string>
    Changed: BVScriptSignal<string>
    ChildAdded: BVScriptSignal<Instance>
    ChildRemoved: BVScriptSignal<Instance>
    ClassName: string
    function ClearAllChildren(self): ()
    function Clone(self): Instance
    DescendantAdded: BVScriptSignal<Instance>
    function Destroy(self): ()
    Destroying: BVScriptSignal<()>
    function FindFirstAncestor(self, name: string): Instance?
    function FindFirstAncestorOfClass(self, className: string): Instance?
    function FindFirstAncestorWhichIsA(self, className: string): Instance?
    function FindFirstChild(self, name: string, recursive: boolean?): Instance?
    function FindFirstChildOfClass(self, className: string): Instance?
    function FindFirstChildWhichIsA(self, className: string, recursive: boolean?): Instance?
    function GetAttribute(self, name: string, field: string?): any
    function GetAttributeChangedSignal(self, attribute: string): BVScriptSignal<()>
    function GetAttributes(self): {[string]: any}
    function GetChildren(self): {Instance}
    function GetDescendants(self): {Instance}
    function GetFullName(self): string
    function GetPropertyChangedSignal(self, property: string): BVScriptSignal<()>
    function IsA(self, className: string): boolean
    function IsAncestorOf(self, descendant: Instance?): boolean
    function IsDescendantOf(self, ancestor: Instance?): boolean
    Name: string
    Parent: Instance?
    PredictionMode: EnumPredictionMode
    @deprecated
    function Remove(self): ()
    function SetAttribute(self, name: string, value: boolean | number | string | Vector3 | Color3 | CFrame | {[string]: any} | nil): ()
    function WaitForChild(self, name: string, timeout: number?): Instance?
    changed: BVScriptSignal<string> -- deprecated
    @deprecated
    function clone(self): Instance
    @deprecated
    function destroy(self): ()
    @deprecated
    function findFirstChild(self, name: string, recursive: boolean?): Instance?
    @deprecated
    function remove(self): ()
end

declare extern type Atmosphere extends Instance with
    Color: Color3
    Decay: Color3
    Density: number
    Glare: number
    Haze: number
    Offset: number
end

declare extern type Attachment extends Instance with
    CFrame: CFrame
    Orientation: Vector3
    Position: Vector3
    Visible: boolean
    WorldCFrame: CFrame
    WorldPosition: Vector3
end

declare extern type AudioDeviceOutput extends Instance with
    function GetConnectedWires(self, pin: string): {Wire}
    function GetInputPins(self): {string}
    function GetOutputPins(self): {string}
    WiringChanged: BVScriptSignal<boolean, string, Instance, Instance>
end

declare extern type AudioEmitter extends Instance with
    AcousticSimulationEnabled: boolean
    AudioInteractionGroup: string
    DistanceAttenuationBounds: NumberRange
    DistanceAttenuationMode: EnumDistanceAttenuationMode
    function GetAngleAttenuation(self): {[number]: number}
    function GetAudibilityFor(self, listener: AudioListener?): number
    function GetConnectedWires(self, pin: string): {Wire}
    function GetDistanceAttenuation(self): {[number]: number}
    function GetInputPins(self): {string}
    function GetInteractingListeners(self): {AudioListener}
    function GetOutputPins(self): {string}
    PositionInstance: Instance?
    PositionType: EnumEmitterPositionType
    function SetAngleAttenuation(self, curve: {[number]: number}?): ()
    function SetDistanceAttenuation(self, curve: {[number]: number}?): ()
    SimulationFidelity: EnumAudioSimulationFidelity -- deprecated
    WiringChanged: BVScriptSignal<boolean, string, Instance, Instance>
end

declare extern type AudioListener extends Instance with
    AcousticSimulationEnabled: boolean
    AudioInteractionGroup: string
    function GetAngleAttenuation(self): {[number]: number}
    function GetAudibilityFor(self, emitter: AudioEmitter?): number
    function GetConnectedWires(self, pin: string): {Wire}
    function GetDistanceAttenuation(self): {[number]: number}
    function GetInputPins(self): {string}
    function GetInteractingEmitters(self): {AudioEmitter}
    function GetOutputPins(self): {string}
    PositionInstance: Instance?
    PositionType: EnumListenerPositionType
    function SetAngleAttenuation(self, curve: {[number]: number}?): ()
    function SetDistanceAttenuation(self, curve: {[number]: number}?): ()
    SimulationFidelity: EnumAudioSimulationFidelity -- deprecated
    WiringChanged: BVScriptSignal<boolean, string, Instance, Instance>
end

declare extern type AudioPlayer extends Instance with
    Asset: string
    AssetId: string -- deprecated
    AutoLoad: boolean
    AutoPlay: boolean
    Ended: BVScriptSignal<()>
    function GetConnectedWires(self, pin: string): {Wire}
    function GetInputPins(self): {string}
    function GetOutputPins(self): {string}
    IsPlaying: boolean
    IsReady: boolean
    LoopRegion: NumberRange
    Looped: BVScriptSignal<()>
    Looping: boolean
    function Play(self, atTime: number?): number?
    PlaybackRegion: NumberRange
    PlaybackSpeed: number
    function Stop(self, atTime: number?): number?
    TimeLength: number
    TimePosition: number
    Volume: number
    WiringChanged: BVScriptSignal<boolean, string, Instance, Instance>
end

declare extern type BasePlayerGui extends Instance with
end

declare extern type BaseRemoteEvent extends Instance with
end

declare extern type BindableEvent extends Instance with
    Event: BVScriptSignal<...any>
    function Fire(self, ...: any): ()
end

declare extern type BindableFunction extends Instance with
    function Invoke(self, ...: any): ...any
    OnInvoke: ((...any) -> ...any)?
end

declare extern type Character extends Instance with
    AssemblyAngularVelocity: Vector3
    AssemblyCenterOfMass: Vector3
    AssemblyLinearVelocity: Vector3
    AssemblyMass: number
    CFrame: CFrame
    CenterOfMass: Vector3
    Mass: number
    Position: Vector3
    RotVelocity: Vector3 -- deprecated
    Rotation: Vector3
    Touched: BVScriptSignal<Instance>
    Velocity: Vector3 -- deprecated
end

declare extern type ClickDetector extends Instance with
    MaxActivationDistance: number
    MouseClick: BVScriptSignal<Player>
end

declare extern type Configuration extends Instance with
end

declare extern type Constraint extends Instance with
    Attachment0: Attachment?
    Attachment1: Attachment?
    Enabled: boolean
end

declare extern type DataStoreGetOptions extends Instance with
    UseCache: boolean
end

declare extern type DataStoreIncrementOptions extends Instance with
    function GetMetadata(self): {[string]: any}
    function SetMetadata(self, attributes: {[string]: any}): ()
end

declare extern type DataStoreOptions extends Instance with
    AllScopes: boolean
    function SetExperimentalFeatures(self, experimentalFeatures: {[string]: boolean}): ()
end

declare extern type DataStoreSetOptions extends Instance with
    function GetMetadata(self): {[string]: any}
    function SetMetadata(self, attributes: {[string]: any}): ()
end

declare extern type Folder extends Instance with
end

declare extern type GuiBase extends Instance with
end

declare extern type Humanoid extends Instance with
    Died: BVScriptSignal<()>
    DisplayName: string
    FreeFalling: BVScriptSignal<boolean>
    function GetMoveVelocity(self): Vector3
    function GetState(self): EnumHumanoidStateType
    function GetStateEnabled(self, state: EnumHumanoidStateType): boolean
    Health: number
    HealthChanged: BVScriptSignal<number>
    Jump: boolean
    JumpHeight: number
    JumpPower: number
    Jumping: BVScriptSignal<boolean>
    MaxHealth: number
    MaxSlopeAngle: number
    function Move(self, direction: Vector3, relativeToCamera: boolean?): ()
    MoveDirection: Vector3
    function MoveTo(self, target: Vector3, part: Instance?): ()
    MoveToFinished: BVScriptSignal<boolean>
    PlatformStand: boolean
    RootPart: Instance?
    Running: BVScriptSignal<number>
    SeatPart: Instance?
    Seated: BVScriptSignal<boolean, Instance?>
    function SetStateEnabled(self, state: EnumHumanoidStateType, enabled: boolean): ()
    Sit: boolean
    StateChanged: BVScriptSignal<EnumHumanoidStateType, EnumHumanoidStateType>
    function TakeDamage(self, amount: number): ()
    Touched: BVScriptSignal<Instance, Instance>
    UseJumpPower: boolean
    WalkSpeed: number
    WalkToPart: Instance?
    WalkToPoint: Vector3
end

declare extern type InputAction extends Instance with
    Enabled: boolean
    function Fire(self, state: any): ()
    function GetState(self): any
    Pressed: BVScriptSignal<boolean>
    Released: BVScriptSignal<boolean>
    StateChanged: BVScriptSignal<any>
    Type: EnumInputActionType
end

declare extern type InputBinding extends Instance with
    Backward: EnumKeyCode
    ClampMagnitudeToOne: boolean
    Down: EnumKeyCode
    Forward: EnumKeyCode
    KeyCode: EnumKeyCode
    Left: EnumKeyCode
    PrimaryModifier: EnumKeyCode
    Right: EnumKeyCode
    Scale: number
    SecondaryModifier: EnumKeyCode
    Up: EnumKeyCode
    Vector2Scale: Vector2
    Vector3Scale: Vector3
end

declare extern type InputContext extends Instance with
    Enabled: boolean
    Priority: number
    Sink: boolean
end

declare extern type JointInstance extends Instance with
    Active: boolean
    C0: CFrame
    C1: CFrame
    Enabled: boolean
    Part0: BasePart?
    Part1: BasePart?
end

declare extern type Light extends Instance with
    Brightness: number
    Color: Color3
    Enabled: boolean
    Range: number
    Shadows: boolean
end

declare extern type Lighting extends Instance with
    Ambient: Color3
    Brightness: number
    ClockTime: number
    EnvironmentDiffuseScale: number
    EnvironmentSpecularScale: number
    ExposureCompensation: number
    FogColor: Color3
    FogEnd: number
    FogStart: number
    GeographicLatitude: number
    function GetSunDirection(self): Vector3
    GlobalShadows: boolean
end

declare extern type LuaSourceContainer extends Instance with
end

declare extern type PVInstance extends Instance with
    function GetPivot(self): CFrame
    function PivotTo(self, target: CFrame | Vector3): ()
end

declare extern type ParticleEmitter extends Instance with
    Acceleration: Vector3
    Brightness: number
    function Clear(self): ()
    Color: ColorSequence
    Drag: number
    EmissionDirection: EnumNormalId
    function Emit(self, particleCount: number?): ()
    Enabled: boolean
    function FastForward(self, seconds: number): ()
    FlipbookFramerate: NumberRange
    FlipbookLayout: EnumParticleFlipbookLayout
    FlipbookMode: EnumParticleFlipbookMode
    FlipbookStartRandom: boolean
    Lifetime: NumberRange
    LightEmission: number
    LightInfluence: number
    LockedToPart: boolean
    Orientation: EnumParticleOrientation
    Rate: number
    RotSpeed: NumberRange
    Rotation: NumberRange
    Shape: EnumParticleEmitterShape
    ShapeInOut: EnumParticleEmitterShapeInOut
    ShapePartial: number
    ShapeStyle: EnumParticleEmitterShapeStyle
    Size: NumberSequence
    Speed: NumberRange
    SpreadAngle: Vector2
    Squash: NumberSequence
    Texture: string
    TimeScale: number
    Transparency: NumberSequence
    VelocityInheritance: number
    ZOffset: number
end

declare extern type Player extends Instance with
    Character: Instance?
    CharacterAdded: BVScriptSignal<Instance>
    CharacterRemoving: BVScriptSignal<Instance>
    DisplayName: string
    function GetCameraState(self): {CFrame: CFrame, FieldOfView: number, ViewportSize: Vector2}
    function GetMouse(self): PlayerMouse
    function GetNetworkPing(self): number
    function Kick(self, message: string?): ()
    @deprecated
    function LoadCharacter(self): ()
    function LoadCharacterAsync(self): ()
    PlayerGui: PlayerGui?
    RespawnTime: number
    UserId: number
end

declare extern type PlayerPrefab extends Instance with
    AssemblyAngularVelocity: Vector3
    AssemblyCenterOfMass: Vector3
    AssemblyLinearVelocity: Vector3
    AssemblyMass: number
    CFrame: CFrame
    CenterOfMass: Vector3
    Mass: number
    Position: Vector3
    RotVelocity: Vector3 -- deprecated
    Rotation: Vector3
    function SpawnCharacter(self, position: Vector3?): Instance
    Touched: BVScriptSignal<Instance>
    Velocity: Vector3 -- deprecated
end

declare extern type PostEffect extends Instance with
    Enabled: boolean
end

declare extern type RemoteFunction extends Instance with
    function InvokeClient(self, player: Instance, ...: any): ...any
    function InvokeServer(self, ...: any): ...any
    OnClientInvoke: ((...any) -> ...any)?
    OnServerInvoke: ((player: Instance, ...any) -> ...any)?
end

declare extern type Sky extends Instance with
    CelestialBodiesShown: boolean
    MoonAngularSize: number
    MoonTextureId: string
    SkyboxBk: string
    SkyboxDn: string
    SkyboxFt: string
    SkyboxLf: string
    SkyboxOrientation: Vector3
    SkyboxRt: string
    SkyboxUp: string
    StarCount: number
    SunAngularSize: number
    SunTextureId: string
end

declare extern type Sound extends Instance with
    DidLoop: BVScriptSignal<string, number>
    Ended: BVScriptSignal<string>
    IsPaused: boolean
    IsPlaying: boolean
    Loaded: BVScriptSignal<string>
    LoopRegion: NumberRange
    Looped: boolean
    function Pause(self): ()
    Paused: BVScriptSignal<string>
    function Play(self): ()
    PlaybackRegion: NumberRange
    PlaybackRegionsEnabled: boolean
    PlaybackSpeed: number
    Played: BVScriptSignal<string>
    function Resume(self): ()
    Resumed: BVScriptSignal<string>
    RollOffMaxDistance: number
    RollOffMinDistance: number
    RollOffMode: EnumRollOffMode
    SoundGroup: SoundGroup?
    SoundId: string
    function Stop(self): ()
    Stopped: BVScriptSignal<string>
    TimeLength: number
    TimePosition: number
    Volume: number
end

declare extern type SoundGroup extends Instance with
    Volume: number
end

declare extern type SoundService extends Instance with
    function PlayLocalSound(self, sound: Instance): ()
end

declare extern type SurfaceAppearance extends Instance with
    AlphaMode: EnumAlphaMode
    Color: Color3
    ColorMap: string
    EmissiveStrength: number
    EmissiveTint: Color3
    MetalnessMap: string
    NormalMap: string
    RoughnessMap: string
end

declare extern type UIBase extends Instance with
end

declare extern type ValueBase extends Instance with
end

declare extern type WeldConstraint extends Instance with
    Enabled: boolean
    Part0: BasePart?
    Part1: BasePart?
end

declare extern type Wire extends Instance with
    Connected: boolean
    SourceInstance: Instance?
    SourceName: string
    TargetInstance: Instance?
    TargetName: string
end

declare extern type AlignOrientation extends Constraint with
    Active: boolean
    AlignType: EnumAlignType
    CFrame: CFrame
    LookAtPosition: Vector3
    MaxAngularVelocity: number
    MaxTorque: number
    Mode: EnumOrientationAlignmentMode
    PrimaryAxis: Vector3
    PrimaryAxisOnly: boolean -- deprecated
    ReactionTorqueEnabled: boolean
    Responsiveness: number
    RigidityEnabled: boolean
    SecondaryAxis: Vector3
    Visible: boolean
end

declare extern type AlignPosition extends Constraint with
    Active: boolean
    ApplyAtCenterOfMass: boolean
    ForceLimitMode: EnumForceLimitMode
    ForceRelativeTo: EnumActuatorRelativeTo
    MaxAxesForce: Vector3
    MaxForce: number
    MaxVelocity: number
    Mode: EnumPositionAlignmentMode
    Position: Vector3
    ReactionForceEnabled: boolean
    Responsiveness: number
    RigidityEnabled: boolean
    Visible: boolean
end

declare extern type AngularVelocity extends Constraint with
    Active: boolean
    AngularVelocity: Vector3
    MaxTorque: number
    ReactionTorqueEnabled: boolean
    RelativeTo: EnumActuatorRelativeTo
    Visible: boolean
end

declare extern type BallSocketConstraint extends Constraint with
    Active: boolean
    LimitsEnabled: boolean
    MaxFrictionTorque: number
    Radius: number
    Restitution: number
    TwistLimitsEnabled: boolean
    TwistLowerAngle: number
    TwistUpperAngle: number
    UpperAngle: number
end

declare extern type BasePart extends PVInstance with
    Anchored: boolean
    function ApplyAngularImpulse(self, impulse: Vector3): ()
    function ApplyImpulse(self, impulse: Vector3): ()
    function ApplyImpulseAtPosition(self, impulse: Vector3, position: Vector3): ()
    AssemblyAngularVelocity: Vector3
    AssemblyCenterOfMass: Vector3
    AssemblyLinearVelocity: Vector3
    AssemblyMass: number
    AssemblyRootPart: BasePart?
    BrickColor: BrickColor
    CFrame: CFrame
    CanCollide: boolean
    CastShadow: boolean
    CenterOfMass: Vector3
    Color: Color3
    function GetMass(self): number
    function GetNetworkOwner(self): Instance?
    function GetNetworkOwnershipAuto(self): boolean
    function GetRenderCFrame(self): CFrame
    Locked: boolean
    Mass: number
    Material: EnumMaterial
    Position: Vector3
    RotVelocity: Vector3 -- deprecated
    Rotation: Vector3
    function SetNetworkOwner(self, player: Instance?): ()
    function SetNetworkOwnershipAuto(self): ()
    Size: Vector3
    Touched: BVScriptSignal<Instance>
    Transparency: number
    Velocity: Vector3 -- deprecated
end

declare extern type BaseScript extends LuaSourceContainer with
    Disabled: boolean
    Enabled: boolean
    RunContext: EnumRunContext
end

declare extern type BloomEffect extends PostEffect with
    Intensity: number
    Size: number
    Threshold: number
end

declare extern type BoolValue extends ValueBase with
    Changed: BVScriptSignal<boolean>
    Value: boolean
    changed: BVScriptSignal<boolean> -- deprecated
end

declare extern type Camera extends PVInstance with
    CFrame: CFrame
    CameraSubject: Instance?
    CameraType: EnumCameraType
    DiagonalFieldOfView: number
    FieldOfView: number
    FieldOfViewMode: EnumFieldOfViewMode
    Focus: CFrame
    function GetPartsObscuringTarget(self, castPoints: {Vector3}, ignoreList: {Instance}): {Instance}
    function GetRenderCFrame(self): CFrame
    HeadLocked: boolean
    HeadScale: number
    MaxAxisFieldOfView: number
    NearPlaneZ: number
    function ScreenPointToRay(self, x: number, y: number, depth: number?): Ray
    VRTiltAndRollEnabled: boolean
    function ViewportPointToRay(self, x: number, y: number, depth: number?): Ray
    ViewportSize: Vector2
    function WorldToScreenPoint(self, worldPoint: Vector3): (Vector3, boolean)
    function WorldToViewportPoint(self, worldPoint: Vector3): (Vector3, boolean)
    function ZoomToExtents(self, boundingBoxCFrame: CFrame, boundingBoxSize: Vector3): ()
end

declare extern type ColorCorrectionEffect extends PostEffect with
    Brightness: number
    Contrast: number
    Saturation: number
    TintColor: Color3
end

declare extern type ColorGradingEffect extends PostEffect with
    TonemapperPreset: EnumTonemapperPreset
end

declare extern type GuiBase2d extends GuiBase with
    AbsolutePosition: Vector2
    AbsoluteRotation: number
    AbsoluteSize: Vector2
end

declare extern type HingeConstraint extends Constraint with
    ActuatorType: EnumActuatorType
    AngularResponsiveness: number
    AngularSpeed: number
    AngularVelocity: number
    CurrentAngle: number
    LimitsEnabled: boolean
    LowerAngle: number
    MotorMaxAcceleration: number
    MotorMaxTorque: number
    Radius: number
    Restitution: number
    ServoMaxTorque: number
    SoftlockServoUponReachingTarget: boolean -- deprecated
    TargetAngle: number
    UpperAngle: number
end

declare extern type IntValue extends ValueBase with
    Changed: BVScriptSignal<number>
    Value: number
    changed: BVScriptSignal<number> -- deprecated
end

declare extern type LinearVelocity extends Constraint with
    Active: boolean
    ForceLimitMode: EnumForceLimitMode
    ForceLimitsEnabled: boolean
    LineDirection: Vector3
    LineVelocity: number
    MaxAxesForce: Vector3
    MaxForce: number
    MaxPlanarAxesForce: Vector2
    PlaneVelocity: Vector2
    PrimaryTangentAxis: Vector3
    ReactionForceEnabled: boolean
    RelativeTo: EnumActuatorRelativeTo
    SecondaryTangentAxis: Vector3
    VectorVelocity: Vector3
    VelocityConstraintMode: EnumVelocityConstraintMode
    Visible: boolean
end

declare extern type Model extends PVInstance with
    function GetBoundingBox(self): (CFrame, Vector3)
    @deprecated
    function GetPrimaryPartCFrame(self): CFrame
    PrimaryPart: BasePart?
    @deprecated
    function SetPrimaryPartCFrame(self, cframe: CFrame): ()
end

declare extern type ModuleScript extends LuaSourceContainer with
end

declare extern type NumberValue extends ValueBase with
    Changed: BVScriptSignal<number>
    Value: number
    changed: BVScriptSignal<number> -- deprecated
end

declare extern type ObjectValue extends ValueBase with
    Changed: BVScriptSignal<Instance?>
    Value: Instance?
    changed: BVScriptSignal<Instance?> -- deprecated
end

declare extern type PlayerGui extends BasePlayerGui with
end

declare extern type PointLight extends Light with
end

declare extern type RemoteEvent extends BaseRemoteEvent with
    function FireAllClients(self, ...: any): ()
    function FireClient(self, player: Instance, ...: any): ()
    function FireServer(self, ...: any): ()
    OnClientEvent: BVScriptSignal<...any>
    OnServerEvent: BVScriptSignal<(Player, ...any)>
end

declare extern type RodConstraint extends Constraint with
    Active: boolean
    CurrentDistance: number
    Length: number
    LimitAngle0: number
    LimitAngle1: number
    LimitsEnabled: boolean
    Thickness: number
end

declare extern type RopeConstraint extends Constraint with
    CurrentDistance: number
    Length: number
end

declare extern type SpotLight extends Light with
    Angle: number
end

declare extern type SpringConstraint extends Constraint with
    Active: boolean
    Coils: number
    CurrentLength: number
    Damping: number
    FreeLength: number
    LimitsEnabled: boolean
    MaxForce: number
    MaxLength: number
    MinLength: number
    Radius: number
    Stiffness: number
    Thickness: number
end

declare extern type StarterGui extends BasePlayerGui with
    function GetCoreGuiEnabled(self, coreGuiType: EnumCoreGuiType): boolean
    ResetPlayerGuiOnSpawn: boolean -- deprecated
    function SetCoreGuiEnabled(self, coreGuiType: EnumCoreGuiType, enabled: boolean): ()
    ShowDevelopmentGui: boolean
end

declare extern type StringValue extends ValueBase with
    Value: string
end

declare extern type Torque extends Constraint with
    Active: boolean
    RelativeTo: EnumActuatorRelativeTo
    Torque: Vector3
    Visible: boolean
end

declare extern type UIComponent extends UIBase with
end

declare extern type VectorForce extends Constraint with
    Active: boolean
    ApplyAtCenterOfMass: boolean
    Force: Vector3
    RelativeTo: EnumActuatorRelativeTo
    Visible: boolean
end

declare extern type Weld extends JointInstance with
end

declare extern type FormFactorPart extends BasePart with
end

declare extern type GuiObject extends GuiBase2d with
    Active: boolean
    AnchorPoint: Vector2
    BackgroundColor3: Color3
    BackgroundTransparency: number
    BorderColor3: Color3
    BorderMode: EnumBorderMode
    BorderSizePixel: number
    Interactable: boolean
    LayoutOrder: number
    MouseEnter: BVScriptSignal<number, number>
    MouseLeave: BVScriptSignal<number, number>
    MouseMoved: BVScriptSignal<number, number>
    Position: UDim2
    Rotation: number
    Size: UDim2
    Visible: boolean
    ZIndex: number
end

declare extern type LayerCollector extends GuiBase2d with
    ResetOnSpawn: boolean
    ZIndexBehavior: EnumZIndexBehavior
end

declare extern type Script extends BaseScript with
end

declare extern type TriangleMeshPart extends BasePart with
    CollisionFidelity: EnumCollisionFidelity
end

declare extern type UICorner extends UIComponent with
    CornerRadius: UDim
end

declare extern type UIGradient extends UIComponent with
    Color: ColorSequence
    Rotation: number
    Transparency: NumberSequence
end

declare extern type UILayout extends UIComponent with
end

declare extern type UIPadding extends UIComponent with
    PaddingBottom: UDim
    PaddingLeft: UDim
    PaddingRight: UDim
    PaddingTop: UDim
end

declare extern type UIStroke extends UIComponent with
    ApplyStrokeMode: EnumApplyStrokeMode
    Color: Color3
    Enabled: boolean
    Thickness: number
    Transparency: number
end

declare extern type WorldRoot extends Model with
end

declare extern type BillboardGui extends LayerCollector with
    Adornee: Instance?
    AnchorPoint: Vector2
    ExtentsOffset: Vector3
    ExtentsOffsetWorldSpace: Vector3
    MaxDistance: number
    Position: UDim2
    Size: UDim2
    SizeOffset: Vector2
    StudsOffset: Vector3
    StudsOffsetWorldSpace: Vector3
end

declare extern type Frame extends GuiObject with
end

declare extern type GuiButton extends GuiObject with
    Activated: BVScriptSignal<()>
    AutoButtonColor: boolean
    MouseButton1Click: BVScriptSignal<()>
    MouseButton1Down: BVScriptSignal<number, number>
    MouseButton1Up: BVScriptSignal<number, number>
end

declare extern type GuiLabel extends GuiObject with
end

declare extern type LocalScript extends Script with
end

declare extern type MeshPart extends TriangleMeshPart with
    DoubleSided: boolean
    MeshId: string
    MeshSize: Vector3
    TextureID: string
end

declare extern type Part extends FormFactorPart with
    Shape: EnumPartType
end

declare extern type ScreenGui extends LayerCollector with
    DisplayOrder: number
    Enabled: boolean
    IgnoreGuiInset: boolean
end

declare extern type TextBox extends GuiObject with
    function CaptureFocus(self): ()
    ClearTextOnFocus: boolean
    CursorPosition: number
    FocusLost: BVScriptSignal<boolean>
    Focused: BVScriptSignal<()>
    Font: EnumFont
    FontFace: Font
    function IsFocused(self): boolean
    MultiLine: boolean
    PlaceholderColor3: Color3
    PlaceholderText: string
    function ReleaseFocus(self, submitted: boolean?): ()
    RichText: boolean
    SelectionStart: number
    Text: string
    TextColor3: Color3
    TextEditable: boolean
    TextScaled: boolean
    TextSize: number
    TextStrokeColor3: Color3
    TextStrokeTransparency: number
    TextXAlignment: EnumTextXAlignment
    TextYAlignment: EnumTextYAlignment
end

declare extern type UIGridStyleLayout extends UILayout with
end

declare extern type Workspace extends WorldRoot with
    AuthorityMode: EnumAuthorityMode
    CurrentCamera: Camera
    DistributedGameTime: number
    function GetRealPhysicsFPS(self): number
    function GetRenderedServerTime(self, instance: Instance?): number
    function GetServerTimeNow(self): number
    Gravity: number
    function Raycast(self, origin: Vector3, direction: Vector3, raycastParams: (RaycastParams | {[string]: any})?): {[string]: any}?
end

declare extern type ImageLabel extends GuiLabel with
    Image: string
    ImageColor3: Color3
    ImageTransparency: number
end

declare extern type SpawnLocation extends Part with
end

declare extern type TextButton extends GuiButton with
    Font: EnumFont
    FontFace: Font
    RichText: boolean
    Text: string
    TextColor3: Color3
    TextScaled: boolean
    TextSize: number
    TextStrokeColor3: Color3
    TextStrokeTransparency: number
    TextXAlignment: EnumTextXAlignment
    TextYAlignment: EnumTextYAlignment
end

declare extern type TextLabel extends GuiLabel with
    Font: EnumFont
    FontFace: Font
    RichText: boolean
    Text: string
    TextColor3: Color3
    TextScaled: boolean
    TextSize: number
    TextStrokeColor3: Color3
    TextStrokeTransparency: number
    TextXAlignment: EnumTextXAlignment
    TextYAlignment: EnumTextYAlignment
end

declare extern type UIListLayout extends UIGridStyleLayout with
    FillDirection: EnumFillDirection
    HorizontalAlignment: EnumHorizontalAlignment
    Padding: UDim
    SortOrder: EnumSortOrder
    VerticalAlignment: EnumVerticalAlignment
end

declare extern type ReplicatedStorage extends Instance with
end

declare extern type ServerStorage extends Instance with
end

declare extern type ServerScriptService extends Instance with
end

declare extern type StarterPlayerScripts extends Instance with
end

declare extern type Tween with
    function Cancel(self): ()
    ClassName: string
    Completed: BVScriptSignal<EnumPlaybackState>
    function IsA(self, className: string): boolean
    Name: string
    function Pause(self): ()
    function Play(self): ()
end

declare extern type PlayerMouse with
    Button1Down: BVScriptSignal<()>
    Button1Up: BVScriptSignal<()>
    Button2Down: BVScriptSignal<()>
    Button2Up: BVScriptSignal<()>
    ClassName: string
    function Destroy(self): ()
    Hit: CFrame
    Icon: string
    Idle: BVScriptSignal<()>
    function IsA(self, className: string): boolean
    KeyDown: BVScriptSignal<()> -- deprecated
    KeyUp: BVScriptSignal<()> -- deprecated
    Move: BVScriptSignal<()>
    Name: string
    Origin: CFrame
    Target: BasePart?
    TargetFilter: Instance?
    TargetSurface: EnumNormalId
    UnitRay: Ray
    ViewSizeX: number
    ViewSizeY: number
    WheelBackward: BVScriptSignal<()>
    WheelForward: BVScriptSignal<()>
    X: number
    Y: number
end

declare extern type DataStoreKeyInfo with
    ClassName: string
    CreatedTime: number
    function GetFullName(self): string
    function GetMetadata(self): {[string]: any}
    function GetUserIds(self): {number}
    Name: string
    Parent: Instance?
    UpdatedTime: number
    Version: string
end

declare extern type DataStoreObjectVersionInfo with
    ClassName: string
    CreatedTime: number
    IsDeleted: boolean
    Version: string
end

declare extern type DataStoreKey with
    ClassName: string
    KeyName: string
end

declare extern type DataStoreInfo with
    ClassName: string
    CreatedTime: number
    DataStoreName: string
    UpdatedTime: number
end

declare extern type DataStoreVersionPages with
    function AdvanceToNextPageAsync(self): ()
    ClassName: string
    function GetCurrentPage(self): {DataStoreObjectVersionInfo}
    function IsA(self, className: string): boolean
    IsFinished: boolean
end

declare extern type DataStoreKeyPages with
    function AdvanceToNextPageAsync(self): ()
    ClassName: string
    Cursor: string
    function GetCurrentPage(self): {DataStoreKey}
    function IsA(self, className: string): boolean
    IsFinished: boolean
end

declare extern type DataStoreListingPages with
    function AdvanceToNextPageAsync(self): ()
    ClassName: string
    Cursor: string
    function GetCurrentPage(self): {DataStoreInfo}
    function IsA(self, className: string): boolean
    IsFinished: boolean
end

declare extern type DataStorePages with
    function AdvanceToNextPageAsync(self): ()
    ClassName: string
    function GetCurrentPage(self): {{key: string, value: number}}
    function IsA(self, className: string): boolean
    IsFinished: boolean
end

declare extern type DataStore with
    ClassName: string
    function GetAsync(self, key: string, options: DataStoreGetOptions?): (any, DataStoreKeyInfo)
    function GetVersionAsync(self, key: string, version: string): (any, DataStoreKeyInfo)
    function IncrementAsync(self, key: string, delta: number?, userIds: {number}?, options: DataStoreIncrementOptions?): (number, DataStoreKeyInfo)
    function IsA(self, className: string): boolean
    function ListKeysAsync(self, prefix: string?, pageSize: number?, cursor: string?, excludeDeleted: boolean?): DataStoreKeyPages
    function ListVersionsAsync(self, key: string, sortDirection: EnumSortDirection?, minDate: number?, maxDate: number?, pageSize: number?): DataStoreVersionPages
    Name: string
    Parent: Instance
    function RemoveAsync(self, key: string): (any, DataStoreKeyInfo)
    @deprecated
    function RemoveVersionAsync(self, key: string, version: string): ()
    function SetAsync(self, key: string, value: any, userIds: {number}?, options: DataStoreSetOptions?): string
    function UpdateAsync(self, key: string, transform: (value: any, keyInfo: DataStoreKeyInfo?) -> (any, {number}?, {[string]: any}?)): (any, DataStoreKeyInfo)
end

declare extern type OrderedDataStore with
    ClassName: string
    function GetAsync(self, key: string): number?
    function GetSortedAsync(self, ascending: boolean, pageSize: number?, minValue: number?, maxValue: number?): DataStorePages
    function IncrementAsync(self, key: string, delta: number?): number
    function IsA(self, className: string): boolean
    Name: string
    Parent: Instance
    function RemoveAsync(self, key: string): number?
    function SetAsync(self, key: string, value: number): ()
    function UpdateAsync(self, key: string, transform: (value: number?, keyInfo: nil) -> number?): number?
end

declare extern type RunService with
    function BindToRenderStep(self, name: string, priority: number, callback: (deltaTime: number) -> ()): ()
    function BindToSimulation(self, callback: (deltaTime: number) -> (), frequency: EnumStepFrequency?, priority: number?): BVScriptConnection
    ClassName: string
    function GetPredictionStatus(self, instance: Instance): EnumPredictionStatus
    function GetRenderedSessionTick(self, instance: Instance?): number
    function GetSessionTick(self): number
    Heartbeat: BVScriptSignal<number>
    function IsA(self, className: string): boolean
    function IsClient(self): boolean
    function IsEdit(self): boolean
    function IsResimulating(self): boolean
    function IsRunMode(self): boolean
    function IsRunning(self): boolean
    function IsServer(self): boolean
    function IsStudio(self): boolean
    Misprediction: BVScriptSignal<number, { { Instance: Instance, Properties: { [string]: { Predicted: any, Authoritative: any } }?, Attributes: { [string]: { Predicted: any, Authoritative: any } }? } }, { ResimulationTime: number }>
    Name: string
    PostSimulation: BVScriptSignal<number>
    PreAnimation: BVScriptSignal<number>
    PreRender: BVScriptSignal<number>
    PreSimulation: BVScriptSignal<number>
    RenderStepped: BVScriptSignal<number>
    Rollback: BVScriptSignal<number>
    function SetCorrectionSmoothing(self, instance: Instance, enabled: boolean): ()
    function SetPredictionMode(self, instance: Instance, mode: EnumPredictionMode): ()
    Stepped: BVScriptSignal<number, number>
    function UnbindFromRenderStep(self, name: string): ()
end

declare extern type Players with
    CharacterAutoLoads: boolean
    ClassName: string
    function GetPlayerByUserId(self, userId: number): Player?
    function GetPlayerFromCharacter(self, character: Instance): Player?
    function GetPlayers(self): {Player}
    function IsA(self, className: string): boolean
    LocalPlayer: Player
    MaxPlayers: number
    Name: string
    PlayerAdded: BVScriptSignal<Player>
    PlayerRemoving: BVScriptSignal<Player>
    RespawnTime: number
    @deprecated
    function playerFromCharacter(self, character: Instance): Player?
end

declare extern type UserInputService with
    ClassName: string
    function GetFocusedTextBox(self): TextBox?
    function GetMouseDelta(self): Vector2
    function GetMouseLocation(self): Vector2
    InputBegan: BVScriptSignal<{ KeyCode: EnumKeyCode, UserInputType: EnumUserInputType }, boolean>
    InputEnded: BVScriptSignal<{ KeyCode: EnumKeyCode, UserInputType: EnumUserInputType }, boolean>
    function IsA(self, className: string): boolean
    function IsKeyDown(self, key: EnumKeyCode): boolean
    MouseBehavior: EnumMouseBehavior
    MouseIconEnabled: boolean
    Name: string
end

declare extern type Debris with
    function AddItem(self, item: Instance, lifetime: number?): ()
    ClassName: string
    function IsA(self, className: string): boolean
    Name: string
end

declare extern type TweenService with
    ClassName: string
    function Create(self, instance: Instance, tweenInfo: TweenInfo?, properties: {[string]: any}): Tween
    function GetValue(self, alpha: number, easingStyle: EnumEasingStyle, easingDirection: EnumEasingDirection): number
    function IsA(self, className: string): boolean
    Name: string
end

declare extern type CollectionService with
    function AddTag(self, instance: Instance, tag: string): ()
    ClassName: string
    function GetInstanceAddedSignal(self, tag: string): BVScriptSignal<Instance>
    function GetInstanceRemovedSignal(self, tag: string): BVScriptSignal<Instance>
    function GetTagged(self, tag: string): {Instance}
    function GetTags(self, instance: Instance): {string}
    function HasTag(self, instance: Instance, tag: string): boolean
    function IsA(self, className: string): boolean
    Name: string
    function RemoveTag(self, instance: Instance, tag: string): ()
end

declare extern type HttpService with
    ClassName: string
    function GenerateGUID(self, wrapInCurlyBraces: boolean?): string
    function GetAsync(self, url: string, nocache: boolean?, headers: { [string]: string }?): string
    HttpEnabled: boolean
    function IsA(self, className: string): boolean
    function JSONDecode(self, input: string): any
    function JSONEncode(self, input: any): string
    Name: string
    function PostAsync(self, url: string, data: string, contentType: string?, compress: boolean?, headers: { [string]: string }?): string
    function RequestAsync(self, options: { Url: string, Method: string?, Headers: { [string]: string }?, Body: string? }): { Success: boolean, StatusCode: number, StatusMessage: string, Headers: { [string]: string }, Body: string }
end

declare extern type DataStoreService with
    ClassName: string
    function GetDataStore(self, name: string, scope: string?, options: DataStoreOptions?): DataStore
    function GetGlobalDataStore(self): DataStore
    function GetOrderedDataStore(self, name: string, scope: string?): OrderedDataStore
    function GetRequestBudgetForRequestType(self, requestType: EnumDataStoreRequestType): number
    function IsA(self, className: string): boolean
    function ListDataStoresAsync(self, prefix: string?, pageSize: number?, cursor: string?): DataStoreListingPages
    Name: string
end

declare extern type MessagingService with
    ClassName: string
    function IsA(self, className: string): boolean
    Name: string
    function PublishAsync(self, topic: string, message: any): ()
    function SubscribeAsync(self, topic: string, callback: (message: { Data: any, Sent: number }) -> ()): BVScriptConnection
end

declare extern type MarketplaceService with
    ClassName: string
    @deprecated
    function GetProductInfo(self, assetId: number, infoType: EnumInfoType?): { [string]: any }
    function GetProductInfoAsync(self, assetId: number, infoType: EnumInfoType?): { [string]: any }
    function IsA(self, className: string): boolean
    Name: string
end

declare extern type StarterPlayer with
    CharacterJumpHeight: number
    CharacterJumpPower: number
    CharacterMaxSlopeAngle: number
    CharacterUseJumpPower: boolean
    CharacterWalkSpeed: number
    ClassName: string
    function IsA(self, className: string): boolean
    Name: string
    StarterPlayerScripts: StarterPlayerScripts
end

declare extern type DataModel with
    GetService: ((self: DataModel, service: "Workspace") -> Workspace) & ((self: DataModel, service: "Lighting") -> Lighting) & ((self: DataModel, service: "StarterGui") -> StarterGui) & ((self: DataModel, service: "SoundService") -> SoundService) & ((self: DataModel, service: "RunService") -> RunService) & ((self: DataModel, service: "Players") -> Players) & ((self: DataModel, service: "UserInputService") -> UserInputService) & ((self: DataModel, service: "Debris") -> Debris) & ((self: DataModel, service: "TweenService") -> TweenService) & ((self: DataModel, service: "CollectionService") -> CollectionService) & ((self: DataModel, service: "HttpService") -> HttpService) & ((self: DataModel, service: "DataStoreService") -> DataStoreService) & ((self: DataModel, service: "MessagingService") -> MessagingService) & ((self: DataModel, service: "MarketplaceService") -> MarketplaceService) & ((self: DataModel, service: "StarterPlayer") -> StarterPlayer) & ((self: DataModel, service: "ReplicatedStorage") -> ReplicatedStorage) & ((self: DataModel, service: "ServerStorage") -> ServerStorage) & ((self: DataModel, service: "ServerScriptService") -> ServerScriptService) & ((self: DataModel, service: "StarterPlayerScripts") -> StarterPlayerScripts) & ((self: DataModel, service: string) -> Instance)
    function BindToClose(self, callback: (reason: EnumCloseReason) -> ()): ()
    ClassName: string
    CollectionService: CollectionService
    CreatorId: number
    CreatorType: EnumCreatorType
    DataStoreService: DataStoreService
    Debris: Debris
    GameId: number
    HttpService: HttpService
    function IsA(self, className: string): boolean
    JobId: string
    Lighting: Lighting
    MarketplaceService: MarketplaceService
    MessagingService: MessagingService
    Name: string
    PlaceId: number
    Players: Players
    ReplicatedStorage: ReplicatedStorage
    RunService: RunService
    ServerScriptService: ServerScriptService
    ServerStorage: ServerStorage
    SoundService: SoundService
    StarterGui: StarterGui
    StarterPlayer: StarterPlayer
    StarterPlayerScripts: StarterPlayerScripts
    TweenService: TweenService
    UserInputService: UserInputService
    Workspace: Workspace
    @deprecated
    function service(self, service: string): Instance
end

declare BrickColor: {
    Black: () -> BrickColor,
    Blue: () -> BrickColor,
    DarkGray: () -> BrickColor,
    Gray: () -> BrickColor,
    Green: () -> BrickColor,
    Random: () -> BrickColor,
    Red: () -> BrickColor,
    White: () -> BrickColor,
    Yellow: () -> BrickColor,
    new: (() -> BrickColor) & ((number: number) -> BrickColor) & ((name: string) -> BrickColor) & ((r: number, g: number, b: number) -> BrickColor) & ((color: Color3) -> BrickColor),
    palette: (index: number) -> BrickColor,
    random: () -> BrickColor,
}

declare CFrame: {
    Angles: (rx: number, ry: number, rz: number) -> CFrame,
    fromAxisAngle: (axis: Vector3, angle: number) -> CFrame,
    fromEulerAngles: (rx: number, ry: number, rz: number, order: EnumRotationOrder?) -> CFrame,
    fromEulerAnglesXYZ: (rx: number, ry: number, rz: number) -> CFrame,
    fromEulerAnglesYXZ: (rx: number, ry: number, rz: number) -> CFrame,
    fromMatrix: (pos: Vector3, vX: Vector3, vY: Vector3, vZ: Vector3?) -> CFrame,
    fromOrientation: (rx: number, ry: number, rz: number) -> CFrame,
    fromRotationBetweenVectors: (from: Vector3, to: Vector3) -> CFrame,
    identity: CFrame,
    lookAlong: (position: Vector3, direction: Vector3, up: Vector3?) -> CFrame,
    lookAt: (position: Vector3, target: Vector3, up: Vector3?) -> CFrame,
    new: (() -> CFrame) & ((position: Vector3) -> CFrame) & ((position: Vector3, lookAt: Vector3) -> CFrame) & ((x: number, y: number, z: number) -> CFrame) & ((x: number, y: number, z: number, qX: number, qY: number, qZ: number, qW: number) -> CFrame) & ((x: number, y: number, z: number, R00: number, R01: number, R02: number, R10: number, R11: number, R12: number, R20: number, R21: number, R22: number) -> CFrame),
}

declare Color3: {
    fromHSV: (h: number, s: number, v: number) -> Color3,
    fromHex: (hex: string) -> Color3,
    fromRGB: (r: number, g: number, b: number) -> Color3,
    new: (r: number?, g: number?, b: number?) -> Color3,
    toHSV: (color: Color3) -> (number, number, number), -- deprecated
}

declare ColorSequence: {
    new: ((color: Color3) -> ColorSequence) & ((color0: Color3, color1: Color3) -> ColorSequence) & ((keypoints: {ColorSequenceKeypoint}) -> ColorSequence),
}

declare ColorSequenceKeypoint: {
    new: (time: number, color: Color3) -> ColorSequenceKeypoint,
}

declare Font: {
    fromEnum: (font: EnumFont) -> Font,
    new: (family: string, weight: EnumFontWeight?, style: EnumFontStyle?) -> Font,
}

declare Instance: {
    new: ((className: "AlignOrientation") -> AlignOrientation) & ((className: "AlignPosition") -> AlignPosition) & ((className: "AngularVelocity") -> AngularVelocity) & ((className: "Atmosphere") -> Atmosphere) & ((className: "Attachment") -> Attachment) & ((className: "AudioDeviceOutput") -> AudioDeviceOutput) & ((className: "AudioEmitter") -> AudioEmitter) & ((className: "AudioListener") -> AudioListener) & ((className: "AudioPlayer") -> AudioPlayer) & ((className: "BallSocketConstraint") -> BallSocketConstraint) & ((className: "BillboardGui") -> BillboardGui) & ((className: "BindableEvent") -> BindableEvent) & ((className: "BindableFunction") -> BindableFunction) & ((className: "BloomEffect") -> BloomEffect) & ((className: "BoolValue") -> BoolValue) & ((className: "Camera") -> Camera) & ((className: "ClickDetector") -> ClickDetector) & ((className: "ColorCorrectionEffect") -> ColorCorrectionEffect) & ((className: "ColorGradingEffect") -> ColorGradingEffect) & ((className: "Configuration") -> Configuration) & ((className: "DataStoreGetOptions") -> DataStoreGetOptions) & ((className: "DataStoreIncrementOptions") -> DataStoreIncrementOptions) & ((className: "DataStoreOptions") -> DataStoreOptions) & ((className: "DataStoreSetOptions") -> DataStoreSetOptions) & ((className: "Folder") -> Folder) & ((className: "Frame") -> Frame) & ((className: "HingeConstraint") -> HingeConstraint) & ((className: "Humanoid") -> Humanoid) & ((className: "ImageLabel") -> ImageLabel) & ((className: "InputAction") -> InputAction) & ((className: "InputBinding") -> InputBinding) & ((className: "InputContext") -> InputContext) & ((className: "IntValue") -> IntValue) & ((className: "LinearVelocity") -> LinearVelocity) & ((className: "MeshPart") -> MeshPart) & ((className: "Model") -> Model) & ((className: "NumberValue") -> NumberValue) & ((className: "ObjectValue") -> ObjectValue) & ((className: "Part") -> Part) & ((className: "ParticleEmitter") -> ParticleEmitter) & ((className: "PointLight") -> PointLight) & ((className: "RemoteEvent") -> RemoteEvent) & ((className: "RemoteFunction") -> RemoteFunction) & ((className: "RodConstraint") -> RodConstraint) & ((className: "RopeConstraint") -> RopeConstraint) & ((className: "ScreenGui") -> ScreenGui) & ((className: "Sky") -> Sky) & ((className: "Sound") -> Sound) & ((className: "SoundGroup") -> SoundGroup) & ((className: "SpotLight") -> SpotLight) & ((className: "SpringConstraint") -> SpringConstraint) & ((className: "StringValue") -> StringValue) & ((className: "SurfaceAppearance") -> SurfaceAppearance) & ((className: "TextBox") -> TextBox) & ((className: "TextButton") -> TextButton) & ((className: "TextLabel") -> TextLabel) & ((className: "Torque") -> Torque) & ((className: "UICorner") -> UICorner) & ((className: "UIGradient") -> UIGradient) & ((className: "UIListLayout") -> UIListLayout) & ((className: "UIPadding") -> UIPadding) & ((className: "UIStroke") -> UIStroke) & ((className: "VectorForce") -> VectorForce) & ((className: "Weld") -> Weld) & ((className: "WeldConstraint") -> WeldConstraint) & ((className: "Wire") -> Wire) & ((className: string) -> Instance),
}

declare NumberRange: {
    new: ((value: number) -> NumberRange) & ((min: number, max: number) -> NumberRange),
}

declare NumberSequence: {
    new: ((value: number) -> NumberSequence) & ((value0: number, value1: number) -> NumberSequence) & ((keypoints: {NumberSequenceKeypoint}) -> NumberSequence),
}

declare NumberSequenceKeypoint: {
    new: (time: number, value: number, envelope: number?) -> NumberSequenceKeypoint,
}

declare Random: {
    new: (seed: number?) -> Random,
}

declare Ray: {
    new: (origin: Vector3, direction: Vector3) -> Ray,
}

declare RaycastParams: {
    new: () -> RaycastParams,
}

declare TweenInfo: {
    new: (time: number?, easingStyle: EnumEasingStyle?, easingDirection: EnumEasingDirection?, repeatCount: number?, reverses: boolean?, delayTime: number?) -> TweenInfo,
}

declare UDim: {
    new: (scale: number?, offset: number?) -> UDim,
}

declare UDim2: {
    fromOffset: (x: number, y: number) -> UDim2,
    fromScale: (x: number, y: number) -> UDim2,
    new: (xScale: number, xOffset: number, yScale: number, yOffset: number) -> UDim2,
}

declare Vector2: {
    new: (x: number?, y: number?) -> Vector2,
    one: Vector2,
    xAxis: Vector2,
    yAxis: Vector2,
    zero: Vector2,
}

declare Vector3: {
    new: (x: number?, y: number?, z: number?) -> Vector3,
    one: Vector3,
    xAxis: Vector3,
    yAxis: Vector3,
    zAxis: Vector3,
    zero: Vector3,
}

declare Enum: {
    GetEnums: (self: any) -> {Enum},
    ActuatorRelativeTo: EnumActuatorRelativeTo_INTERNAL,
    ActuatorType: EnumActuatorType_INTERNAL,
    AlignType: EnumAlignType_INTERNAL,
    AlphaMode: EnumAlphaMode_INTERNAL,
    ApplyStrokeMode: EnumApplyStrokeMode_INTERNAL,
    AssetType: EnumAssetType_INTERNAL,
    AudioSimulationFidelity: EnumAudioSimulationFidelity_INTERNAL,
    AuthorityMode: EnumAuthorityMode_INTERNAL,
    BorderMode: EnumBorderMode_INTERNAL,
    CameraType: EnumCameraType_INTERNAL,
    CloseReason: EnumCloseReason_INTERNAL,
    CollisionFidelity: EnumCollisionFidelity_INTERNAL,
    CoreGuiType: EnumCoreGuiType_INTERNAL,
    CreatorType: EnumCreatorType_INTERNAL,
    DataStoreRequestType: EnumDataStoreRequestType_INTERNAL,
    DistanceAttenuationMode: EnumDistanceAttenuationMode_INTERNAL,
    EasingDirection: EnumEasingDirection_INTERNAL,
    EasingStyle: EnumEasingStyle_INTERNAL,
    EmitterPositionType: EnumEmitterPositionType_INTERNAL,
    FieldOfViewMode: EnumFieldOfViewMode_INTERNAL,
    FillDirection: EnumFillDirection_INTERNAL,
    Font: EnumFont_INTERNAL,
    FontStyle: EnumFontStyle_INTERNAL,
    FontWeight: EnumFontWeight_INTERNAL,
    ForceLimitMode: EnumForceLimitMode_INTERNAL,
    HorizontalAlignment: EnumHorizontalAlignment_INTERNAL,
    HumanoidStateType: EnumHumanoidStateType_INTERNAL,
    InfoType: EnumInfoType_INTERNAL,
    InputActionType: EnumInputActionType_INTERNAL,
    KeyCode: EnumKeyCode_INTERNAL,
    ListenerPositionType: EnumListenerPositionType_INTERNAL,
    Material: EnumMaterial_INTERNAL,
    MouseBehavior: EnumMouseBehavior_INTERNAL,
    NormalId: EnumNormalId_INTERNAL,
    OrientationAlignmentMode: EnumOrientationAlignmentMode_INTERNAL,
    PartType: EnumPartType_INTERNAL,
    ParticleEmitterShape: EnumParticleEmitterShape_INTERNAL,
    ParticleEmitterShapeInOut: EnumParticleEmitterShapeInOut_INTERNAL,
    ParticleEmitterShapeStyle: EnumParticleEmitterShapeStyle_INTERNAL,
    ParticleFlipbookLayout: EnumParticleFlipbookLayout_INTERNAL,
    ParticleFlipbookMode: EnumParticleFlipbookMode_INTERNAL,
    ParticleOrientation: EnumParticleOrientation_INTERNAL,
    PlaybackState: EnumPlaybackState_INTERNAL,
    PositionAlignmentMode: EnumPositionAlignmentMode_INTERNAL,
    PredictionMode: EnumPredictionMode_INTERNAL,
    PredictionStatus: EnumPredictionStatus_INTERNAL,
    RaycastFilterType: EnumRaycastFilterType_INTERNAL,
    RenderPriority: EnumRenderPriority_INTERNAL,
    RollOffMode: EnumRollOffMode_INTERNAL,
    RotationOrder: EnumRotationOrder_INTERNAL,
    RunContext: EnumRunContext_INTERNAL,
    SortDirection: EnumSortDirection_INTERNAL,
    SortOrder: EnumSortOrder_INTERNAL,
    StepFrequency: EnumStepFrequency_INTERNAL,
    TextXAlignment: EnumTextXAlignment_INTERNAL,
    TextYAlignment: EnumTextYAlignment_INTERNAL,
    TonemapperPreset: EnumTonemapperPreset_INTERNAL,
    UserInputType: EnumUserInputType_INTERNAL,
    VelocityConstraintMode: EnumVelocityConstraintMode_INTERNAL,
    VerticalAlignment: EnumVerticalAlignment_INTERNAL,
    ZIndexBehavior: EnumZIndexBehavior_INTERNAL,
}

declare function warn(...: any): ()
declare function collectgarbage(mode: "count"): number

declare debug: {
    info: ((thread: thread, level: number, options: string) -> ...any) & ((level: number, options: string) -> ...any) & ((fun: (...any) -> ...any, options: string) -> ...any),
    traceback: ((message: string?, level: number?) -> string) & ((thread: thread, message: string?, level: number?) -> string),
    profilebegin: (label: string) -> (),
    profileend: () -> (),
    dumpcodesize: () -> (),
    setmemorycategory: (tag: string) -> string,
    resetmemorycategory: () -> (),
    getmemorycategory: () -> string,
}

declare task: {
    wait: (duration: number?) -> number,
    spawn: <A...>(f: ((A...) -> ()) | thread, A...) -> thread,
    defer: <A...>(f: ((A...) -> ()) | thread, A...) -> thread,
    delay: <A...>(duration: number, f: ((A...) -> ()) | thread, A...) -> thread,
    cancel: (thread: thread) -> (),
    synchronize: () -> (),
    desynchronize: () -> (),
}

declare Signals: {
    Get: (name: string) -> BVScriptSignal<...any>,
    Fire: (name: string, ...any) -> (),
}

declare Keybinds: { [string]: BVScriptSignal<{ pressed: boolean, state: string }> }

declare function wait(seconds: number?): (number, number)
declare function spawn(callback: (number, number) -> ()): ()
declare function delay(delayTime: number?, callback: (number, number) -> ()): ()
declare function tick(): number
declare function time(): number
declare function elapsedTime(): number

declare workspace: Workspace
declare script: LuaSourceContainer
declare game: DataModel
