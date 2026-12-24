---@meta
-- Made from the game. Only for autocomplete, nothing here runs.

---@class AddComponentMenu : Attribute
---@field componentMenu string
---@field componentOrder number
AddComponentMenu = {}

---@class Allocator
---@field Invalid Allocator
---@field None Allocator
---@field Temp Allocator
---@field TempJob Allocator
---@field Persistent Allocator
---@field AudioKernel Allocator
Allocator = {}

---@class AmbientMode
---@field Skybox AmbientMode
---@field Trilight AmbientMode
---@field Flat AmbientMode
---@field Custom AmbientMode
AmbientMode = {}

---@class AnimationCurve
---@field keys Keyframe[]
---@field length number
---@field preWrapMode WrapMode
---@field postWrapMode WrapMode
AnimationCurve = {}
---@param time number
---@return number
function AnimationCurve:Evaluate(time) end
---@param time number
---@param value number
---@return number
function AnimationCurve:AddKey(time, value) end
---@param key Keyframe
---@return number
function AnimationCurve:AddKey(key) end
---@param index number
---@param key Keyframe
---@return number
function AnimationCurve:MoveKey(index, key) end
---@param index number
function AnimationCurve:RemoveKey(index) end
---@param index number
---@param weight number
function AnimationCurve:SmoothTangents(index, weight) end
---@param timeStart number
---@param timeEnd number
---@param value number
---@return AnimationCurve
function AnimationCurve.Constant(timeStart, timeEnd, value) end
---@param timeStart number
---@param valueStart number
---@param timeEnd number
---@param valueEnd number
---@return AnimationCurve
function AnimationCurve.Linear(timeStart, valueStart, timeEnd, valueEnd) end
---@param timeStart number
---@param valueStart number
---@param timeEnd number
---@param valueEnd number
---@return AnimationCurve
function AnimationCurve.EaseInOut(timeStart, valueStart, timeEnd, valueEnd) end
---@param o any
---@return boolean
function AnimationCurve:Equals(o) end
---@param other AnimationCurve
---@return boolean
function AnimationCurve:Equals(other) end
---@return number
function AnimationCurve:GetHashCode() end

---@class AnisotropicFiltering
---@field Disable AnisotropicFiltering
---@field Enable AnisotropicFiltering
---@field ForceEnable AnisotropicFiltering
AnisotropicFiltering = {}

---@class Application
---@field isLoadingLevel boolean
---@field streamedBytes number
---@field webSecurityEnabled boolean
---@field isPlaying boolean
---@field isFocused boolean
---@field buildGUID string
---@field runInBackground boolean
---@field isBatchMode boolean
---@field dataPath string
---@field streamingAssetsPath string
---@field persistentDataPath string
---@field temporaryCachePath string
---@field absoluteURL string
---@field unityVersion string
---@field version string
---@field installerName string
---@field identifier string
---@field installMode ApplicationInstallMode
---@field sandboxType ApplicationSandboxType
---@field productName string
---@field companyName string
---@field cloudProjectId string
---@field targetFrameRate number
---@field stackTraceLogType StackTraceLogType
---@field consoleLogPath string
---@field backgroundLoadingPriority ThreadPriority
---@field genuine boolean
---@field genuineCheckAvailable boolean
---@field isShowingSplashScreen boolean
---@field platform RuntimePlatform
---@field isMobilePlatform boolean
---@field isConsolePlatform boolean
---@field systemLanguage SystemLanguage
---@field internetReachability NetworkReachability
---@field isPlayer boolean
---@field levelCount number
---@field loadedLevel number
---@field loadedLevelName string
---@field isEditor boolean
Application = {}
---@param exitCode number
function Application.Quit(exitCode) end
function Application.Quit() end
function Application.CancelQuit() end
function Application.Unload() end
---@param levelIndex number
---@return number
function Application.GetStreamProgressForLevel(levelIndex) end
---@param levelName string
---@return number
function Application.GetStreamProgressForLevel(levelName) end
---@param levelIndex number
---@return boolean
function Application.CanStreamedLevelBeLoaded(levelIndex) end
---@param levelName string
---@return boolean
function Application.CanStreamedLevelBeLoaded(levelName) end
---@param obj Object
---@return boolean
function Application.IsPlaying(obj) end
---@return string[]
function Application.GetBuildTags() end
---@param buildTags string[]
function Application.SetBuildTags(buildTags) end
---@return boolean
function Application.HasProLicense() end
---@param script string
function Application.ExternalEval(script) end
---@param delegateMethod Application.AdvertisingIdentifierCallback
---@return boolean
function Application.RequestAdvertisingIdentifierAsync(delegateMethod) end
---@param url string
function Application.OpenURL(url) end
---@param mode number
function Application.ForceCrash(mode) end
---@param logType LogType
---@return StackTraceLogType
function Application.GetStackTraceLogType(logType) end
---@param logType LogType
---@param stackTraceType StackTraceLogType
function Application.SetStackTraceLogType(logType, stackTraceType) end
---@param mode UserAuthorization
---@return AsyncOperation
function Application.RequestUserAuthorization(mode) end
---@param mode UserAuthorization
---@return boolean
function Application.HasUserAuthorization(mode) end
---@param functionName string
---@param args any[]
function Application.ExternalCall(functionName, args) end
---@param o Object
function Application.DontDestroyOnLoad(o) end
---@param filename string
---@param superSize number
function Application.CaptureScreenshot(filename, superSize) end
---@param filename string
function Application.CaptureScreenshot(filename) end
---@param handler Application.LogCallback
function Application.RegisterLogCallback(handler) end
---@param handler Application.LogCallback
function Application.RegisterLogCallbackThreaded(handler) end
---@param index number
function Application.LoadLevel(index) end
---@param name string
function Application.LoadLevel(name) end
---@param index number
function Application.LoadLevelAdditive(index) end
---@param name string
function Application.LoadLevelAdditive(name) end
---@param index number
---@return AsyncOperation
function Application.LoadLevelAsync(index) end
---@param levelName string
---@return AsyncOperation
function Application.LoadLevelAsync(levelName) end
---@param index number
---@return AsyncOperation
function Application.LoadLevelAdditiveAsync(index) end
---@param levelName string
---@return AsyncOperation
function Application.LoadLevelAdditiveAsync(levelName) end
---@param index number
---@return boolean
function Application.UnloadLevel(index) end
---@param scenePath string
---@return boolean
function Application.UnloadLevel(scenePath) end

---@class Application.AdvertisingIdentifierCallback : MulticastDelegate
Application.AdvertisingIdentifierCallback = {}
---@param advertisingId string
---@param trackingEnabled boolean
---@param errorMsg string
function Application.AdvertisingIdentifierCallback:Invoke(advertisingId, trackingEnabled, errorMsg) end
---@param advertisingId string
---@param trackingEnabled boolean
---@param errorMsg string
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function Application.AdvertisingIdentifierCallback:BeginInvoke(advertisingId, trackingEnabled, errorMsg, callback, object) end
---@param result IAsyncResult
function Application.AdvertisingIdentifierCallback:EndInvoke(result) end

---@class Application.LowMemoryCallback : MulticastDelegate
Application.LowMemoryCallback = {}
function Application.LowMemoryCallback:Invoke() end
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function Application.LowMemoryCallback:BeginInvoke(callback, object) end
---@param result IAsyncResult
function Application.LowMemoryCallback:EndInvoke(result) end

---@class Application.LogCallback : MulticastDelegate
Application.LogCallback = {}
---@param condition string
---@param stackTrace string
---@param type LogType
function Application.LogCallback:Invoke(condition, stackTrace, type) end
---@param condition string
---@param stackTrace string
---@param type LogType
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function Application.LogCallback:BeginInvoke(condition, stackTrace, type, callback, object) end
---@param result IAsyncResult
function Application.LogCallback:EndInvoke(result) end

---@class ApplicationInstallMode
---@field Unknown ApplicationInstallMode
---@field Store ApplicationInstallMode
---@field DeveloperBuild ApplicationInstallMode
---@field Adhoc ApplicationInstallMode
---@field Enterprise ApplicationInstallMode
---@field Editor ApplicationInstallMode
ApplicationInstallMode = {}

---@class ApplicationSandboxType
---@field Unknown ApplicationSandboxType
---@field NotSandboxed ApplicationSandboxType
---@field Sandboxed ApplicationSandboxType
---@field SandboxBroken ApplicationSandboxType
ApplicationSandboxType = {}

---@class AssemblyIsEditorAssembly : Attribute
AssemblyIsEditorAssembly = {}

---@class Assert
---@field raiseExceptions boolean
Assert = {}
---@param obj1 any
---@param obj2 any
---@return boolean
function Assert.Equals(obj1, obj2) end
---@param obj1 any
---@param obj2 any
---@return boolean
function Assert.ReferenceEquals(obj1, obj2) end
---@param condition boolean
function Assert.IsTrue(condition) end
---@param condition boolean
---@param message string
function Assert.IsTrue(condition, message) end
---@param condition boolean
function Assert.IsFalse(condition) end
---@param condition boolean
---@param message string
function Assert.IsFalse(condition, message) end
---@param expected number
---@param actual number
function Assert.AreApproximatelyEqual(expected, actual) end
---@param expected number
---@param actual number
---@param message string
function Assert.AreApproximatelyEqual(expected, actual, message) end
---@param expected number
---@param actual number
---@param tolerance number
function Assert.AreApproximatelyEqual(expected, actual, tolerance) end
---@param expected number
---@param actual number
---@param tolerance number
---@param message string
function Assert.AreApproximatelyEqual(expected, actual, tolerance, message) end
---@param expected number
---@param actual number
function Assert.AreNotApproximatelyEqual(expected, actual) end
---@param expected number
---@param actual number
---@param message string
function Assert.AreNotApproximatelyEqual(expected, actual, message) end
---@param expected number
---@param actual number
---@param tolerance number
function Assert.AreNotApproximatelyEqual(expected, actual, tolerance) end
---@param expected number
---@param actual number
---@param tolerance number
---@param message string
function Assert.AreNotApproximatelyEqual(expected, actual, tolerance, message) end
---@param expected T
---@param actual T
function Assert.AreEqual(expected, actual) end
---@param expected T
---@param actual T
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected T
---@param actual T
---@param message string
---@param comparer IEqualityComparer_T_
function Assert.AreEqual(expected, actual, message, comparer) end
---@param expected Object
---@param actual Object
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected T
---@param actual T
function Assert.AreNotEqual(expected, actual) end
---@param expected T
---@param actual T
---@param message string
function Assert.AreNotEqual(expected, actual, message) end
---@param expected T
---@param actual T
---@param message string
---@param comparer IEqualityComparer_T_
function Assert.AreNotEqual(expected, actual, message, comparer) end
---@param expected Object
---@param actual Object
---@param message string
function Assert.AreNotEqual(expected, actual, message) end
---@param value T
function Assert.IsNull(value) end
---@param value T
---@param message string
function Assert.IsNull(value, message) end
---@param value Object
---@param message string
function Assert.IsNull(value, message) end
---@param value T
function Assert.IsNotNull(value) end
---@param value T
---@param message string
function Assert.IsNotNull(value, message) end
---@param value Object
---@param message string
function Assert.IsNotNull(value, message) end
---@param expected SByte
---@param actual SByte
function Assert.AreEqual(expected, actual) end
---@param expected SByte
---@param actual SByte
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected SByte
---@param actual SByte
function Assert.AreNotEqual(expected, actual) end
---@param expected SByte
---@param actual SByte
---@param message string
function Assert.AreNotEqual(expected, actual, message) end
---@param expected number
---@param actual number
function Assert.AreEqual(expected, actual) end
---@param expected number
---@param actual number
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected number
---@param actual number
function Assert.AreNotEqual(expected, actual) end
---@param expected number
---@param actual number
---@param message string
function Assert.AreNotEqual(expected, actual, message) end
---@param expected Char
---@param actual Char
function Assert.AreEqual(expected, actual) end
---@param expected Char
---@param actual Char
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected Char
---@param actual Char
function Assert.AreNotEqual(expected, actual) end
---@param expected Char
---@param actual Char
---@param message string
function Assert.AreNotEqual(expected, actual, message) end
---@param expected UInt16
---@param actual UInt16
function Assert.AreEqual(expected, actual) end
---@param expected UInt16
---@param actual UInt16
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected UInt16
---@param actual UInt16
function Assert.AreNotEqual(expected, actual) end
---@param expected UInt16
---@param actual UInt16
---@param message string
function Assert.AreNotEqual(expected, actual, message) end
---@param expected UInt64
---@param actual UInt64
function Assert.AreEqual(expected, actual) end
---@param expected UInt64
---@param actual UInt64
---@param message string
function Assert.AreEqual(expected, actual, message) end
---@param expected UInt64
---@param actual UInt64
function Assert.AreNotEqual(expected, actual) end
---@param expected UInt64
---@param actual UInt64
---@param message string
function Assert.AreNotEqual(expected, actual, message) end

---@class AssertionConditionType
---@field IS_TRUE AssertionConditionType
---@field IS_FALSE AssertionConditionType
---@field IS_NULL AssertionConditionType
---@field IS_NOT_NULL AssertionConditionType
AssertionConditionType = {}

---@class AssertionException : Exception
---@field Message string
AssertionException = {}

---@class AssetLoadingSubsystem
---@field Other AssetLoadingSubsystem
---@field Texture AssetLoadingSubsystem
---@field VirtualTexture AssetLoadingSubsystem
---@field Mesh AssetLoadingSubsystem
---@field Audio AssetLoadingSubsystem
---@field Scripts AssetLoadingSubsystem
---@field EntitiesScene AssetLoadingSubsystem
---@field EntitiesStreamBinaryReader AssetLoadingSubsystem
AssetLoadingSubsystem = {}

---@class AsyncGPUReadback
AsyncGPUReadback = {}
function AsyncGPUReadback.WaitAllRequests() end
---@param src ComputeBuffer
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, callback) end
---@param src ComputeBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, size, offset, callback) end
---@param src GraphicsBuffer
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, callback) end
---@param src GraphicsBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, size, offset, callback) end
---@param src Texture
---@param mipIndex number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, mipIndex, callback) end
---@param src Texture
---@param mipIndex number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, mipIndex, dstFormat, callback) end
---@param src Texture
---@param mipIndex number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, mipIndex, dstFormat, callback) end
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, mipIndex, x, width, y, height, z, depth, callback) end
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.Request(src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeArray_T_
---@param src ComputeBuffer
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, callback) end
---@param output NativeArray_T_
---@param src ComputeBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, size, offset, callback) end
---@param output NativeArray_T_
---@param src GraphicsBuffer
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, callback) end
---@param output NativeArray_T_
---@param src GraphicsBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, size, offset, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, mipIndex, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, mipIndex, dstFormat, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, mipIndex, dstFormat, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeArray(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src ComputeBuffer
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, callback) end
---@param output NativeSlice_T_
---@param src ComputeBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, size, offset, callback) end
---@param output NativeSlice_T_
---@param src GraphicsBuffer
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, callback) end
---@param output NativeSlice_T_
---@param src GraphicsBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, size, offset, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, mipIndex, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, mipIndex, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, mipIndex, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
---@return AsyncGPUReadbackRequest
function AsyncGPUReadback.RequestIntoNativeSlice(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end

---@class AsyncGPUReadbackRequest
---@field done boolean
---@field hasError boolean
---@field layerCount number
---@field layerDataSize number
---@field width number
---@field height number
---@field depth number
AsyncGPUReadbackRequest = {}
function AsyncGPUReadbackRequest:Update() end
function AsyncGPUReadbackRequest:WaitForCompletion() end
---@param layer number
---@return NativeArray_T_
function AsyncGPUReadbackRequest:GetData(layer) end

---@class AsyncOperation : YieldInstruction
---@field isDone boolean
---@field progress number
---@field priority number
---@field allowSceneActivation boolean
AsyncOperation = {}

---@class AsyncReadManager
AsyncReadManager = {}
---@param filename string
---@param readCmds ReadCommand_
---@param readCmdCount number
---@param assetName string
---@param typeID UInt64
---@param subsystem AssetLoadingSubsystem
---@return ReadHandle
function AsyncReadManager.Read(filename, readCmds, readCmdCount, assetName, typeID, subsystem) end

---@class AsyncReadManagerMetrics
AsyncReadManagerMetrics = {}
---@return boolean
function AsyncReadManagerMetrics.IsEnabled() end
function AsyncReadManagerMetrics.ClearCompletedMetrics() end
---@param filters AsyncReadManagerMetricsFilters
---@param flags AsyncReadManagerMetrics.Flags
---@return AsyncReadManagerRequestMetric[]
function AsyncReadManagerMetrics.GetMetrics(filters, flags) end
---@param outMetrics List_AsyncReadManagerRequestMetric_
---@param filters AsyncReadManagerMetricsFilters
---@param flags AsyncReadManagerMetrics.Flags
function AsyncReadManagerMetrics.GetMetrics(outMetrics, filters, flags) end
---@param flags AsyncReadManagerMetrics.Flags
---@return AsyncReadManagerRequestMetric[]
function AsyncReadManagerMetrics.GetMetrics(flags) end
---@param outMetrics List_AsyncReadManagerRequestMetric_
---@param flags AsyncReadManagerMetrics.Flags
function AsyncReadManagerMetrics.GetMetrics(outMetrics, flags) end
function AsyncReadManagerMetrics.StartCollectingMetrics() end
function AsyncReadManagerMetrics.StopCollectingMetrics() end
---@param flags AsyncReadManagerMetrics.Flags
---@return AsyncReadManagerSummaryMetrics
function AsyncReadManagerMetrics.GetCurrentSummaryMetrics(flags) end
---@param metricsFilters AsyncReadManagerMetricsFilters
---@param flags AsyncReadManagerMetrics.Flags
---@return AsyncReadManagerSummaryMetrics
function AsyncReadManagerMetrics.GetCurrentSummaryMetrics(metricsFilters, flags) end
---@param metrics AsyncReadManagerRequestMetric[]
---@return AsyncReadManagerSummaryMetrics
function AsyncReadManagerMetrics.GetSummaryOfMetrics(metrics) end
---@param metrics List_AsyncReadManagerRequestMetric_
---@return AsyncReadManagerSummaryMetrics
function AsyncReadManagerMetrics.GetSummaryOfMetrics(metrics) end
---@param metrics AsyncReadManagerRequestMetric[]
---@param metricsFilters AsyncReadManagerMetricsFilters
---@return AsyncReadManagerSummaryMetrics
function AsyncReadManagerMetrics.GetSummaryOfMetrics(metrics, metricsFilters) end
---@param metrics List_AsyncReadManagerRequestMetric_
---@param metricsFilters AsyncReadManagerMetricsFilters
---@return AsyncReadManagerSummaryMetrics
function AsyncReadManagerMetrics.GetSummaryOfMetrics(metrics, metricsFilters) end
---@param emptyAfterRead boolean
---@return UInt64
function AsyncReadManagerMetrics.GetTotalSizeOfNonASRMReadsBytes(emptyAfterRead) end

---@class AsyncReadManagerMetrics.Flags
---@field None AsyncReadManagerMetrics.Flags
---@field ClearOnRead AsyncReadManagerMetrics.Flags
AsyncReadManagerMetrics.Flags = {}

---@class AsyncReadManagerMetricsFilters
AsyncReadManagerMetricsFilters = {}
---@param _typeIDs UInt64[]
function AsyncReadManagerMetricsFilters:SetTypeIDFilter(_typeIDs) end
---@param _states ProcessingState[]
function AsyncReadManagerMetricsFilters:SetStateFilter(_states) end
---@param _readTypes FileReadType[]
function AsyncReadManagerMetricsFilters:SetReadTypeFilter(_readTypes) end
---@param _priorityLevels Priority[]
function AsyncReadManagerMetricsFilters:SetPriorityFilter(_priorityLevels) end
---@param _subsystems AssetLoadingSubsystem[]
function AsyncReadManagerMetricsFilters:SetSubsystemFilter(_subsystems) end
---@param _typeID UInt64
function AsyncReadManagerMetricsFilters:SetTypeIDFilter(_typeID) end
---@param _state ProcessingState
function AsyncReadManagerMetricsFilters:SetStateFilter(_state) end
---@param _readType FileReadType
function AsyncReadManagerMetricsFilters:SetReadTypeFilter(_readType) end
---@param _priorityLevel Priority
function AsyncReadManagerMetricsFilters:SetPriorityFilter(_priorityLevel) end
---@param _subsystem AssetLoadingSubsystem
function AsyncReadManagerMetricsFilters:SetSubsystemFilter(_subsystem) end
function AsyncReadManagerMetricsFilters:RemoveTypeIDFilter() end
function AsyncReadManagerMetricsFilters:RemoveStateFilter() end
function AsyncReadManagerMetricsFilters:RemoveReadTypeFilter() end
function AsyncReadManagerMetricsFilters:RemovePriorityFilter() end
function AsyncReadManagerMetricsFilters:RemoveSubsystemFilter() end
function AsyncReadManagerMetricsFilters:ClearFilters() end

---@class AsyncReadManagerRequestMetric
---@field AssetName string
---@field FileName string
---@field OffsetBytes UInt64
---@field SizeBytes UInt64
---@field AssetTypeId UInt64
---@field CurrentBytesRead UInt64
---@field BatchReadCount number
---@field IsBatchRead boolean
---@field State ProcessingState
---@field ReadType FileReadType
---@field PriorityLevel Priority
---@field Subsystem AssetLoadingSubsystem
---@field RequestTimeMicroseconds number
---@field TimeInQueueMicroseconds number
---@field TotalTimeMicroseconds number
AsyncReadManagerRequestMetric = {}

---@class AsyncReadManagerSummaryMetrics
---@field TotalBytesRead UInt64
---@field AverageBandwidthMBPerSecond number
---@field AverageReadSizeInBytes number
---@field AverageWaitTimeMicroseconds number
---@field AverageReadTimeMicroseconds number
---@field AverageTotalRequestTimeMicroseconds number
---@field AverageThroughputMBPerSecond number
---@field LongestWaitTimeMicroseconds number
---@field LongestReadTimeMicroseconds number
---@field LongestReadAssetType UInt64
---@field LongestWaitAssetType UInt64
---@field LongestReadSubsystem AssetLoadingSubsystem
---@field LongestWaitSubsystem AssetLoadingSubsystem
---@field NumberOfInProgressRequests number
---@field NumberOfCompletedRequests number
---@field NumberOfFailedRequests number
---@field NumberOfWaitingRequests number
---@field NumberOfCanceledRequests number
---@field TotalNumberOfRequests number
---@field NumberOfCachedReads number
---@field NumberOfAsyncReads number
---@field NumberOfSyncReads number
AsyncReadManagerSummaryMetrics = {}

---@class AttachmentDescriptor
---@field loadAction RenderBufferLoadAction
---@field storeAction RenderBufferStoreAction
---@field graphicsFormat GraphicsFormat
---@field format RenderTextureFormat
---@field loadStoreTarget RenderTargetIdentifier
---@field resolveTarget RenderTargetIdentifier
---@field clearColor Color
---@field clearDepth number
---@field clearStencil number
AttachmentDescriptor = {}
---@param target RenderTargetIdentifier
---@param loadExistingContents boolean
---@param storeResults boolean
function AttachmentDescriptor:ConfigureTarget(target, loadExistingContents, storeResults) end
---@param target RenderTargetIdentifier
function AttachmentDescriptor:ConfigureResolveTarget(target) end
---@param clearColor Color
---@param clearDepth number
---@param clearStencil number
function AttachmentDescriptor:ConfigureClear(clearColor, clearDepth, clearStencil) end
---@param other AttachmentDescriptor
---@return boolean
function AttachmentDescriptor:Equals(other) end
---@param obj any
---@return boolean
function AttachmentDescriptor:Equals(obj) end
---@return number
function AttachmentDescriptor:GetHashCode() end

---@class AudioType
---@field UNKNOWN AudioType
---@field ACC AudioType
---@field AIFF AudioType
---@field IT AudioType
---@field MOD AudioType
---@field MPEG AudioType
---@field OGGVORBIS AudioType
---@field S3M AudioType
---@field WAV AudioType
---@field XM AudioType
---@field XMA AudioType
---@field VAG AudioType
---@field AUDIOQUEUE AudioType
AudioType = {}

---@class BatchCullingContext
---@field cullingPlanes NativeArray_Plane_
---@field batchVisibility NativeArray_BatchVisibility_
---@field visibleIndices NativeArray_number_
---@field visibleIndicesY NativeArray_number_
---@field lodParameters LODParameters
---@field cullingMatrix Matrix4x4
---@field nearPlane number
BatchCullingContext = {}

---@class BatchRendererGroup
BatchRendererGroup = {}
function BatchRendererGroup:Dispose() end
---@param mesh Mesh
---@param subMeshIndex number
---@param material Material
---@param layer number
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param invertCulling boolean
---@param bounds Bounds
---@param instanceCount number
---@param customProps MaterialPropertyBlock
---@param associatedSceneObject GameObject
---@return number
function BatchRendererGroup:AddBatch(mesh, subMeshIndex, material, layer, castShadows, receiveShadows, invertCulling, bounds, instanceCount, customProps, associatedSceneObject) end
---@param mesh Mesh
---@param subMeshIndex number
---@param material Material
---@param layer number
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param invertCulling boolean
---@param bounds Bounds
---@param instanceCount number
---@param customProps MaterialPropertyBlock
---@param associatedSceneObject GameObject
---@param sceneCullingMask UInt64
---@return number
function BatchRendererGroup:AddBatch(mesh, subMeshIndex, material, layer, castShadows, receiveShadows, invertCulling, bounds, instanceCount, customProps, associatedSceneObject, sceneCullingMask) end
---@param mesh Mesh
---@param subMeshIndex number
---@param material Material
---@param layer number
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param invertCulling boolean
---@param bounds Bounds
---@param instanceCount number
---@param customProps MaterialPropertyBlock
---@param associatedSceneObject GameObject
---@param sceneCullingMask UInt64
---@param renderingLayerMask number
---@return number
function BatchRendererGroup:AddBatch(mesh, subMeshIndex, material, layer, castShadows, receiveShadows, invertCulling, bounds, instanceCount, customProps, associatedSceneObject, sceneCullingMask, renderingLayerMask) end
---@param batchIndex number
---@param flags UInt64
function BatchRendererGroup:SetBatchFlags(batchIndex, flags) end
---@param batchIndex number
---@param cbufferLengths NativeArray_number_
---@param cbufferMetadata NativeArray_number_
function BatchRendererGroup:SetBatchPropertyMetadata(batchIndex, cbufferLengths, cbufferMetadata) end
---@param batchIndex number
---@param instanceCount number
---@param customProps MaterialPropertyBlock
function BatchRendererGroup:SetInstancingData(batchIndex, instanceCount, customProps) end
---@param batchIndex number
---@return NativeArray_Matrix4x4_
function BatchRendererGroup:GetBatchMatrices(batchIndex) end
---@param batchIndex number
---@param propertyName string
---@return NativeArray_number_
function BatchRendererGroup:GetBatchScalarArrayInt(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName string
---@return NativeArray_number_
function BatchRendererGroup:GetBatchScalarArray(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName string
---@return NativeArray_number_
function BatchRendererGroup:GetBatchVectorArrayInt(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName string
---@return NativeArray_Vector4_
function BatchRendererGroup:GetBatchVectorArray(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName string
---@return NativeArray_Matrix4x4_
function BatchRendererGroup:GetBatchMatrixArray(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName number
---@return NativeArray_number_
function BatchRendererGroup:GetBatchScalarArrayInt(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName number
---@return NativeArray_number_
function BatchRendererGroup:GetBatchScalarArray(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName number
---@return NativeArray_number_
function BatchRendererGroup:GetBatchVectorArrayInt(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName number
---@return NativeArray_Vector4_
function BatchRendererGroup:GetBatchVectorArray(batchIndex, propertyName) end
---@param batchIndex number
---@param propertyName number
---@return NativeArray_Matrix4x4_
function BatchRendererGroup:GetBatchMatrixArray(batchIndex, propertyName) end
---@param batchIndex number
---@param bounds Bounds
function BatchRendererGroup:SetBatchBounds(batchIndex, bounds) end
---@return number
function BatchRendererGroup:GetNumBatches() end
---@param index number
function BatchRendererGroup:RemoveBatch(index) end
---@param enabled boolean
function BatchRendererGroup:EnableVisibleIndicesYArray(enabled) end

---@class BatchRendererGroup.OnPerformCulling : MulticastDelegate
BatchRendererGroup.OnPerformCulling = {}
---@param rendererGroup BatchRendererGroup
---@param cullingContext BatchCullingContext
---@return JobHandle
function BatchRendererGroup.OnPerformCulling:Invoke(rendererGroup, cullingContext) end
---@param rendererGroup BatchRendererGroup
---@param cullingContext BatchCullingContext
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function BatchRendererGroup.OnPerformCulling:BeginInvoke(rendererGroup, cullingContext, callback, object) end
---@param result IAsyncResult
---@return JobHandle
function BatchRendererGroup.OnPerformCulling:EndInvoke(result) end

---@class BatchVisibility
---@field offset number
---@field instancesCount number
---@field visibleCount number
BatchVisibility = {}

---@class BatteryStatus
---@field Unknown BatteryStatus
---@field Charging BatteryStatus
---@field Discharging BatteryStatus
---@field NotCharging BatteryStatus
---@field Full BatteryStatus
BatteryStatus = {}

---@class Behaviour : Component
---@field enabled boolean
---@field isActiveAndEnabled boolean
Behaviour = {}

---@class BillboardAsset : Object
---@field width number
---@field height number
---@field bottom number
---@field imageCount number
---@field vertexCount number
---@field indexCount number
---@field material Material
BillboardAsset = {}
---@param imageTexCoords List_Vector4_
function BillboardAsset:GetImageTexCoords(imageTexCoords) end
---@return Vector4[]
function BillboardAsset:GetImageTexCoords() end
---@param imageTexCoords List_Vector4_
function BillboardAsset:SetImageTexCoords(imageTexCoords) end
---@param imageTexCoords Vector4[]
function BillboardAsset:SetImageTexCoords(imageTexCoords) end
---@param vertices List_Vector2_
function BillboardAsset:GetVertices(vertices) end
---@return Vector2[]
function BillboardAsset:GetVertices() end
---@param vertices List_Vector2_
function BillboardAsset:SetVertices(vertices) end
---@param vertices Vector2[]
function BillboardAsset:SetVertices(vertices) end
---@param indices List_UInt16_
function BillboardAsset:GetIndices(indices) end
---@return UInt16[]
function BillboardAsset:GetIndices() end
---@param indices List_UInt16_
function BillboardAsset:SetIndices(indices) end
---@param indices UInt16[]
function BillboardAsset:SetIndices(indices) end

---@class BillboardRenderer : Renderer
---@field billboard BillboardAsset
BillboardRenderer = {}

---@class BlendMode
---@field Zero BlendMode
---@field One BlendMode
---@field DstColor BlendMode
---@field SrcColor BlendMode
---@field OneMinusDstColor BlendMode
---@field SrcAlpha BlendMode
---@field OneMinusSrcColor BlendMode
---@field DstAlpha BlendMode
---@field OneMinusDstAlpha BlendMode
---@field SrcAlphaSaturate BlendMode
---@field OneMinusSrcAlpha BlendMode
BlendMode = {}

---@class BlendOp
---@field Add BlendOp
---@field Subtract BlendOp
---@field ReverseSubtract BlendOp
---@field Min BlendOp
---@field Max BlendOp
---@field LogicalClear BlendOp
---@field LogicalSet BlendOp
---@field LogicalCopy BlendOp
---@field LogicalCopyInverted BlendOp
---@field LogicalNoop BlendOp
---@field LogicalInvert BlendOp
---@field LogicalAnd BlendOp
---@field LogicalNand BlendOp
---@field LogicalOr BlendOp
---@field LogicalNor BlendOp
---@field LogicalXor BlendOp
---@field LogicalEquivalence BlendOp
---@field LogicalAndReverse BlendOp
---@field LogicalAndInverted BlendOp
---@field LogicalOrReverse BlendOp
---@field LogicalOrInverted BlendOp
---@field Multiply BlendOp
---@field Screen BlendOp
---@field Overlay BlendOp
---@field Darken BlendOp
---@field Lighten BlendOp
---@field ColorDodge BlendOp
---@field ColorBurn BlendOp
---@field HardLight BlendOp
---@field SoftLight BlendOp
---@field Difference BlendOp
---@field Exclusion BlendOp
---@field HSLHue BlendOp
---@field HSLSaturation BlendOp
---@field HSLColor BlendOp
---@field HSLLuminosity BlendOp
BlendOp = {}

---@class BlendState
---@field defaultValue BlendState
---@field separateMRTBlendStates boolean
---@field alphaToMask boolean
---@field blendState0 RenderTargetBlendState
---@field blendState1 RenderTargetBlendState
---@field blendState2 RenderTargetBlendState
---@field blendState3 RenderTargetBlendState
---@field blendState4 RenderTargetBlendState
---@field blendState5 RenderTargetBlendState
---@field blendState6 RenderTargetBlendState
---@field blendState7 RenderTargetBlendState
BlendState = {}
---@param other BlendState
---@return boolean
function BlendState:Equals(other) end
---@param obj any
---@return boolean
function BlendState:Equals(obj) end
---@return number
function BlendState:GetHashCode() end

---@class BlendWeights
---@field OneBone BlendWeights
---@field TwoBones BlendWeights
---@field FourBones BlendWeights
BlendWeights = {}

---@class BoneWeight
---@field weight0 number
---@field weight1 number
---@field weight2 number
---@field weight3 number
---@field boneIndex0 number
---@field boneIndex1 number
---@field boneIndex2 number
---@field boneIndex3 number
BoneWeight = {}
---@return number
function BoneWeight:GetHashCode() end
---@param other any
---@return boolean
function BoneWeight:Equals(other) end
---@param other BoneWeight
---@return boolean
function BoneWeight:Equals(other) end

---@class BoneWeight1
---@field weight number
---@field boneIndex number
BoneWeight1 = {}
---@param other any
---@return boolean
function BoneWeight1:Equals(other) end
---@param other BoneWeight1
---@return boolean
function BoneWeight1:Equals(other) end
---@return number
function BoneWeight1:GetHashCode() end

---@class BoundingSphere
---@field position Vector3
---@field radius number
BoundingSphere = {}

---@class Bounds
---@field center Vector3
---@field size Vector3
---@field extents Vector3
---@field min Vector3
---@field max Vector3
Bounds = {}
---@return number
function Bounds:GetHashCode() end
---@param other any
---@return boolean
function Bounds:Equals(other) end
---@param other Bounds
---@return boolean
function Bounds:Equals(other) end
---@param min Vector3
---@param max Vector3
function Bounds:SetMinMax(min, max) end
---@param point Vector3
function Bounds:Encapsulate(point) end
---@param bounds Bounds
function Bounds:Encapsulate(bounds) end
---@param amount number
function Bounds:Expand(amount) end
---@param amount Vector3
function Bounds:Expand(amount) end
---@param bounds Bounds
---@return boolean
function Bounds:Intersects(bounds) end
---@param ray Ray
---@return boolean
function Bounds:IntersectRay(ray) end
---@param ray Ray
---@return boolean, number
function Bounds:IntersectRay(ray) end
---@return string
function Bounds:ToString() end
---@param format string
---@return string
function Bounds:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Bounds:ToString(format, formatProvider) end
---@param point Vector3
---@return boolean
function Bounds:Contains(point) end
---@param point Vector3
---@return number
function Bounds:SqrDistance(point) end
---@param point Vector3
---@return Vector3
function Bounds:ClosestPoint(point) end

---@class BoundsInt
---@field x number
---@field y number
---@field z number
---@field center Vector3
---@field min Vector3Int
---@field max Vector3Int
---@field xMin number
---@field yMin number
---@field zMin number
---@field xMax number
---@field yMax number
---@field zMax number
---@field position Vector3Int
---@field size Vector3Int
---@field allPositionsWithin BoundsInt.PositionEnumerator
BoundsInt = {}
---@param minPosition Vector3Int
---@param maxPosition Vector3Int
function BoundsInt:SetMinMax(minPosition, maxPosition) end
---@param bounds BoundsInt
function BoundsInt:ClampToBounds(bounds) end
---@param position Vector3Int
---@return boolean
function BoundsInt:Contains(position) end
---@return string
function BoundsInt:ToString() end
---@param format string
---@return string
function BoundsInt:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function BoundsInt:ToString(format, formatProvider) end
---@param other any
---@return boolean
function BoundsInt:Equals(other) end
---@param other BoundsInt
---@return boolean
function BoundsInt:Equals(other) end
---@return number
function BoundsInt:GetHashCode() end

---@class BoundsInt.PositionEnumerator
---@field Current Vector3Int
BoundsInt.PositionEnumerator = {}
---@return BoundsInt.PositionEnumerator
function BoundsInt.PositionEnumerator:GetEnumerator() end
---@return boolean
function BoundsInt.PositionEnumerator:MoveNext() end
function BoundsInt.PositionEnumerator:Reset() end

---@class BuiltinRenderTextureType
---@field PropertyName BuiltinRenderTextureType
---@field BufferPtr BuiltinRenderTextureType
---@field RenderTexture BuiltinRenderTextureType
---@field BindableTexture BuiltinRenderTextureType
---@field None BuiltinRenderTextureType
---@field CurrentActive BuiltinRenderTextureType
---@field CameraTarget BuiltinRenderTextureType
---@field Depth BuiltinRenderTextureType
---@field DepthNormals BuiltinRenderTextureType
---@field ResolvedDepth BuiltinRenderTextureType
---@field PrepassNormalsSpec BuiltinRenderTextureType
---@field PrepassLight BuiltinRenderTextureType
---@field PrepassLightSpec BuiltinRenderTextureType
---@field GBuffer0 BuiltinRenderTextureType
---@field GBuffer1 BuiltinRenderTextureType
---@field GBuffer2 BuiltinRenderTextureType
---@field GBuffer3 BuiltinRenderTextureType
---@field Reflections BuiltinRenderTextureType
---@field MotionVectors BuiltinRenderTextureType
---@field GBuffer4 BuiltinRenderTextureType
---@field GBuffer5 BuiltinRenderTextureType
---@field GBuffer6 BuiltinRenderTextureType
---@field GBuffer7 BuiltinRenderTextureType
BuiltinRenderTextureType = {}

---@class BuiltinShaderDefine
---@field UNITY_NO_DXT5nm BuiltinShaderDefine
---@field UNITY_NO_RGBM BuiltinShaderDefine
---@field UNITY_USE_NATIVE_HDR BuiltinShaderDefine
---@field UNITY_ENABLE_REFLECTION_BUFFERS BuiltinShaderDefine
---@field UNITY_FRAMEBUFFER_FETCH_AVAILABLE BuiltinShaderDefine
---@field UNITY_ENABLE_NATIVE_SHADOW_LOOKUPS BuiltinShaderDefine
---@field UNITY_METAL_SHADOWS_USE_POINT_FILTERING BuiltinShaderDefine
---@field UNITY_NO_CUBEMAP_ARRAY BuiltinShaderDefine
---@field UNITY_NO_SCREENSPACE_SHADOWS BuiltinShaderDefine
---@field UNITY_USE_DITHER_MASK_FOR_ALPHABLENDED_SHADOWS BuiltinShaderDefine
---@field UNITY_PBS_USE_BRDF1 BuiltinShaderDefine
---@field UNITY_PBS_USE_BRDF2 BuiltinShaderDefine
---@field UNITY_PBS_USE_BRDF3 BuiltinShaderDefine
---@field UNITY_NO_FULL_STANDARD_SHADER BuiltinShaderDefine
---@field UNITY_SPECCUBE_BOX_PROJECTION BuiltinShaderDefine
---@field UNITY_SPECCUBE_BLENDING BuiltinShaderDefine
---@field UNITY_ENABLE_DETAIL_NORMALMAP BuiltinShaderDefine
---@field SHADER_API_MOBILE BuiltinShaderDefine
---@field SHADER_API_DESKTOP BuiltinShaderDefine
---@field UNITY_HARDWARE_TIER1 BuiltinShaderDefine
---@field UNITY_HARDWARE_TIER2 BuiltinShaderDefine
---@field UNITY_HARDWARE_TIER3 BuiltinShaderDefine
---@field UNITY_COLORSPACE_GAMMA BuiltinShaderDefine
---@field UNITY_LIGHT_PROBE_PROXY_VOLUME BuiltinShaderDefine
---@field UNITY_HALF_PRECISION_FRAGMENT_SHADER_REGISTERS BuiltinShaderDefine
---@field UNITY_LIGHTMAP_DLDR_ENCODING BuiltinShaderDefine
---@field UNITY_LIGHTMAP_RGBM_ENCODING BuiltinShaderDefine
---@field UNITY_LIGHTMAP_FULL_HDR BuiltinShaderDefine
---@field UNITY_VIRTUAL_TEXTURING BuiltinShaderDefine
---@field UNITY_PRETRANSFORM_TO_DISPLAY_ORIENTATION BuiltinShaderDefine
---@field UNITY_ASTC_NORMALMAP_ENCODING BuiltinShaderDefine
---@field SHADER_API_GLES30 BuiltinShaderDefine
---@field UNITY_UNIFIED_SHADER_PRECISION_MODEL BuiltinShaderDefine
BuiltinShaderDefine = {}

---@class BuiltinShaderMode
---@field Disabled BuiltinShaderMode
---@field UseBuiltin BuiltinShaderMode
---@field UseCustom BuiltinShaderMode
BuiltinShaderMode = {}

---@class BuiltinShaderType
---@field DeferredShading BuiltinShaderType
---@field DeferredReflections BuiltinShaderType
---@field LegacyDeferredLighting BuiltinShaderType
---@field ScreenSpaceShadows BuiltinShaderType
---@field DepthNormals BuiltinShaderType
---@field MotionVectors BuiltinShaderType
---@field LightHalo BuiltinShaderType
---@field LensFlare BuiltinShaderType
BuiltinShaderType = {}

---@class Cache
---@field valid boolean
---@field ready boolean
---@field readOnly boolean
---@field path string
---@field index number
---@field spaceFree number
---@field maximumAvailableStorageSpace number
---@field spaceOccupied number
---@field expirationDelay number
Cache = {}
---@return number
function Cache:GetHashCode() end
---@param other any
---@return boolean
function Cache:Equals(other) end
---@param other Cache
---@return boolean
function Cache:Equals(other) end
---@return boolean
function Cache:ClearCache() end
---@param expiration number
---@return boolean
function Cache:ClearCache(expiration) end

---@class CachedAssetBundle
---@field name string
---@field hash Hash128
CachedAssetBundle = {}

---@class CacheIndex
---@field name string
---@field bytesUsed number
---@field expires number
CacheIndex = {}

---@class Caching
---@field compressionEnabled boolean
---@field ready boolean
---@field spaceUsed number
---@field spaceOccupied number
---@field spaceAvailable number
---@field spaceFree number
---@field maximumAvailableDiskSpace number
---@field expirationDelay number
---@field cacheCount number
---@field defaultCache Cache
---@field currentCacheForWriting Cache
Caching = {}
---@return boolean
function Caching.ClearCache() end
---@param expiration number
---@return boolean
function Caching.ClearCache(expiration) end
---@param assetBundleName string
---@param hash Hash128
---@return boolean
function Caching.ClearCachedVersion(assetBundleName, hash) end
---@param assetBundleName string
---@param hash Hash128
---@return boolean
function Caching.ClearOtherCachedVersions(assetBundleName, hash) end
---@param assetBundleName string
---@return boolean
function Caching.ClearAllCachedVersions(assetBundleName) end
---@param assetBundleName string
---@param outCachedVersions List_Hash128_
function Caching.GetCachedVersions(assetBundleName, outCachedVersions) end
---@param url string
---@param version number
---@return boolean
function Caching.IsVersionCached(url, version) end
---@param url string
---@param hash Hash128
---@return boolean
function Caching.IsVersionCached(url, hash) end
---@param cachedBundle CachedAssetBundle
---@return boolean
function Caching.IsVersionCached(cachedBundle) end
---@param url string
---@param version number
---@return boolean
function Caching.MarkAsUsed(url, version) end
---@param url string
---@param hash Hash128
---@return boolean
function Caching.MarkAsUsed(url, hash) end
---@param cachedBundle CachedAssetBundle
---@return boolean
function Caching.MarkAsUsed(cachedBundle) end
---@param url string
---@return number
function Caching.GetVersionFromCache(url) end
---@param cachePath string
---@return Cache
function Caching.AddCache(cachePath) end
---@param cacheIndex number
---@return Cache
function Caching.GetCacheAt(cacheIndex) end
---@param cachePath string
---@return Cache
function Caching.GetCacheByPath(cachePath) end
---@param cachePaths List_string_
function Caching.GetAllCachePaths(cachePaths) end
---@param cache Cache
---@return boolean
function Caching.RemoveCache(cache) end
---@param src Cache
---@param dst Cache
function Caching.MoveCacheBefore(src, dst) end
---@param src Cache
---@param dst Cache
function Caching.MoveCacheAfter(src, dst) end
---@return boolean
function Caching.CleanCache() end

---@class Camera : Behaviour
---@field onPreCull Camera.CameraCallback
---@field onPreRender Camera.CameraCallback
---@field onPostRender Camera.CameraCallback
---@field nearClipPlane number
---@field farClipPlane number
---@field fieldOfView number
---@field renderingPath RenderingPath
---@field actualRenderingPath RenderingPath
---@field allowHDR boolean
---@field allowMSAA boolean
---@field allowDynamicResolution boolean
---@field forceIntoRenderTexture boolean
---@field orthographicSize number
---@field orthographic boolean
---@field opaqueSortMode OpaqueSortMode
---@field transparencySortMode TransparencySortMode
---@field transparencySortAxis Vector3
---@field depth number
---@field aspect number
---@field velocity Vector3
---@field cullingMask number
---@field eventMask number
---@field layerCullSpherical boolean
---@field cameraType CameraType
---@field overrideSceneCullingMask UInt64
---@field layerCullDistances number[]
---@field useOcclusionCulling boolean
---@field cullingMatrix Matrix4x4
---@field backgroundColor Color
---@field clearFlags CameraClearFlags
---@field depthTextureMode DepthTextureMode
---@field clearStencilAfterLightingPass boolean
---@field usePhysicalProperties boolean
---@field sensorSize Vector2
---@field lensShift Vector2
---@field focalLength number
---@field gateFit Camera.GateFitMode
---@field rect Rect
---@field pixelRect Rect
---@field pixelWidth number
---@field pixelHeight number
---@field scaledPixelWidth number
---@field scaledPixelHeight number
---@field targetTexture RenderTexture
---@field activeTexture RenderTexture
---@field targetDisplay number
---@field cameraToWorldMatrix Matrix4x4
---@field worldToCameraMatrix Matrix4x4
---@field projectionMatrix Matrix4x4
---@field nonJitteredProjectionMatrix Matrix4x4
---@field useJitteredProjectionMatrixForTransparentRendering boolean
---@field previousViewProjectionMatrix Matrix4x4
---@field main Camera
---@field current Camera
---@field scene Scene
---@field stereoEnabled boolean
---@field stereoSeparation number
---@field stereoConvergence number
---@field areVRStereoViewMatricesWithinSingleCullTolerance boolean
---@field stereoTargetEye StereoTargetEyeMask
---@field stereoActiveEye Camera.MonoOrStereoscopicEye
---@field allCamerasCount number
---@field allCameras Camera[]
---@field commandBufferCount number
Camera = {}
function Camera:Reset() end
function Camera:ResetTransparencySortSettings() end
function Camera:ResetAspect() end
function Camera:ResetCullingMatrix() end
---@param shader Shader
---@param replacementTag string
function Camera:SetReplacementShader(shader, replacementTag) end
function Camera:ResetReplacementShader() end
---@return number
function Camera:GetGateFittedFieldOfView() end
---@return Vector2
function Camera:GetGateFittedLensShift() end
---@param colorBuffer RenderBuffer
---@param depthBuffer RenderBuffer
function Camera:SetTargetBuffers(colorBuffer, depthBuffer) end
---@param colorBuffer RenderBuffer[]
---@param depthBuffer RenderBuffer
function Camera:SetTargetBuffers(colorBuffer, depthBuffer) end
function Camera:ResetWorldToCameraMatrix() end
function Camera:ResetProjectionMatrix() end
---@param clipPlane Vector4
---@return Matrix4x4
function Camera:CalculateObliqueMatrix(clipPlane) end
---@param position Vector3
---@param eye Camera.MonoOrStereoscopicEye
---@return Vector3
function Camera:WorldToScreenPoint(position, eye) end
---@param position Vector3
---@param eye Camera.MonoOrStereoscopicEye
---@return Vector3
function Camera:WorldToViewportPoint(position, eye) end
---@param position Vector3
---@param eye Camera.MonoOrStereoscopicEye
---@return Vector3
function Camera:ViewportToWorldPoint(position, eye) end
---@param position Vector3
---@param eye Camera.MonoOrStereoscopicEye
---@return Vector3
function Camera:ScreenToWorldPoint(position, eye) end
---@param position Vector3
---@return Vector3
function Camera:WorldToScreenPoint(position) end
---@param position Vector3
---@return Vector3
function Camera:WorldToViewportPoint(position) end
---@param position Vector3
---@return Vector3
function Camera:ViewportToWorldPoint(position) end
---@param position Vector3
---@return Vector3
function Camera:ScreenToWorldPoint(position) end
---@param position Vector3
---@return Vector3
function Camera:ScreenToViewportPoint(position) end
---@param position Vector3
---@return Vector3
function Camera:ViewportToScreenPoint(position) end
---@param pos Vector3
---@param eye Camera.MonoOrStereoscopicEye
---@return Ray
function Camera:ViewportPointToRay(pos, eye) end
---@param pos Vector3
---@return Ray
function Camera:ViewportPointToRay(pos) end
---@param pos Vector3
---@param eye Camera.MonoOrStereoscopicEye
---@return Ray
function Camera:ScreenPointToRay(pos, eye) end
---@param pos Vector3
---@return Ray
function Camera:ScreenPointToRay(pos) end
---@param viewport Rect
---@param z number
---@param eye Camera.MonoOrStereoscopicEye
---@param outCorners Vector3[]
function Camera:CalculateFrustumCorners(viewport, z, eye, outCorners) end
---@param focalLength number
---@param sensorSize Vector2
---@param lensShift Vector2
---@param nearClip number
---@param farClip number
---@param gateFitParameters Camera.GateFitParameters
---@return Matrix4x4
function Camera.CalculateProjectionMatrixFromPhysicalProperties(focalLength, sensorSize, lensShift, nearClip, farClip, gateFitParameters) end
---@param focalLength number
---@param sensorSize number
---@return number
function Camera.FocalLengthToFieldOfView(focalLength, sensorSize) end
---@param fieldOfView number
---@param sensorSize number
---@return number
function Camera.FieldOfViewToFocalLength(fieldOfView, sensorSize) end
---@param horizontalFieldOfView number
---@param aspectRatio number
---@return number
function Camera.HorizontalToVerticalFieldOfView(horizontalFieldOfView, aspectRatio) end
---@param verticalFieldOfView number
---@param aspectRatio number
---@return number
function Camera.VerticalToHorizontalFieldOfView(verticalFieldOfView, aspectRatio) end
---@param eye Camera.StereoscopicEye
---@return Matrix4x4
function Camera:GetStereoNonJitteredProjectionMatrix(eye) end
---@param eye Camera.StereoscopicEye
---@return Matrix4x4
function Camera:GetStereoViewMatrix(eye) end
---@param eye Camera.StereoscopicEye
function Camera:CopyStereoDeviceProjectionMatrixToNonJittered(eye) end
---@param eye Camera.StereoscopicEye
---@return Matrix4x4
function Camera:GetStereoProjectionMatrix(eye) end
---@param eye Camera.StereoscopicEye
---@param matrix Matrix4x4
function Camera:SetStereoProjectionMatrix(eye, matrix) end
function Camera:ResetStereoProjectionMatrices() end
---@param eye Camera.StereoscopicEye
---@param matrix Matrix4x4
function Camera:SetStereoViewMatrix(eye, matrix) end
function Camera:ResetStereoViewMatrices() end
---@param cameras Camera[]
---@return number
function Camera.GetAllCameras(cameras) end
---@param cubemap Cubemap
---@param faceMask number
---@return boolean
function Camera:RenderToCubemap(cubemap, faceMask) end
---@param cubemap Cubemap
---@return boolean
function Camera:RenderToCubemap(cubemap) end
---@param cubemap RenderTexture
---@param faceMask number
---@return boolean
function Camera:RenderToCubemap(cubemap, faceMask) end
---@param cubemap RenderTexture
---@return boolean
function Camera:RenderToCubemap(cubemap) end
---@param cubemap RenderTexture
---@param faceMask number
---@param stereoEye Camera.MonoOrStereoscopicEye
---@return boolean
function Camera:RenderToCubemap(cubemap, faceMask, stereoEye) end
function Camera:Render() end
---@param shader Shader
---@param replacementTag string
function Camera:RenderWithShader(shader, replacementTag) end
function Camera:RenderDontRestore() end
---@param renderRequests List_Camera.RenderRequest_
function Camera:SubmitRenderRequests(renderRequests) end
---@param cur Camera
function Camera.SetupCurrent(cur) end
---@param other Camera
function Camera:CopyFrom(other) end
---@param evt CameraEvent
function Camera:RemoveCommandBuffers(evt) end
function Camera:RemoveAllCommandBuffers() end
---@param evt CameraEvent
---@param buffer CommandBuffer
function Camera:AddCommandBuffer(evt, buffer) end
---@param evt CameraEvent
---@param buffer CommandBuffer
---@param queueType ComputeQueueType
function Camera:AddCommandBufferAsync(evt, buffer, queueType) end
---@param evt CameraEvent
---@param buffer CommandBuffer
function Camera:RemoveCommandBuffer(evt, buffer) end
---@param evt CameraEvent
---@return CommandBuffer[]
function Camera:GetCommandBuffers(evt) end
---@return boolean, ScriptableCullingParameters
function Camera:TryGetCullingParameters() end
---@param stereoAware boolean
---@return boolean, ScriptableCullingParameters
function Camera:TryGetCullingParameters(stereoAware) end

---@class Camera.GateFitMode
---@field Vertical Camera.GateFitMode
---@field Horizontal Camera.GateFitMode
---@field Fill Camera.GateFitMode
---@field Overscan Camera.GateFitMode
---@field None Camera.GateFitMode
Camera.GateFitMode = {}

---@class Camera.FieldOfViewAxis
---@field Vertical Camera.FieldOfViewAxis
---@field Horizontal Camera.FieldOfViewAxis
Camera.FieldOfViewAxis = {}

---@class Camera.GateFitParameters
---@field mode Camera.GateFitMode
---@field aspect number
Camera.GateFitParameters = {}

---@class Camera.StereoscopicEye
---@field Left Camera.StereoscopicEye
---@field Right Camera.StereoscopicEye
Camera.StereoscopicEye = {}

---@class Camera.MonoOrStereoscopicEye
---@field Left Camera.MonoOrStereoscopicEye
---@field Right Camera.MonoOrStereoscopicEye
---@field Mono Camera.MonoOrStereoscopicEye
Camera.MonoOrStereoscopicEye = {}

---@class Camera.RenderRequestMode
---@field None Camera.RenderRequestMode
---@field ObjectId Camera.RenderRequestMode
---@field Depth Camera.RenderRequestMode
---@field VertexNormal Camera.RenderRequestMode
---@field WorldPosition Camera.RenderRequestMode
---@field EntityId Camera.RenderRequestMode
---@field BaseColor Camera.RenderRequestMode
---@field SpecularColor Camera.RenderRequestMode
---@field Metallic Camera.RenderRequestMode
---@field Emission Camera.RenderRequestMode
---@field Normal Camera.RenderRequestMode
---@field Smoothness Camera.RenderRequestMode
---@field Occlusion Camera.RenderRequestMode
---@field DiffuseColor Camera.RenderRequestMode
Camera.RenderRequestMode = {}

---@class Camera.RenderRequestOutputSpace
---@field ScreenSpace Camera.RenderRequestOutputSpace
---@field UV0 Camera.RenderRequestOutputSpace
---@field UV1 Camera.RenderRequestOutputSpace
---@field UV2 Camera.RenderRequestOutputSpace
---@field UV3 Camera.RenderRequestOutputSpace
---@field UV4 Camera.RenderRequestOutputSpace
---@field UV5 Camera.RenderRequestOutputSpace
---@field UV6 Camera.RenderRequestOutputSpace
---@field UV7 Camera.RenderRequestOutputSpace
---@field UV8 Camera.RenderRequestOutputSpace
Camera.RenderRequestOutputSpace = {}

---@class Camera.RenderRequest
---@field isValid boolean
---@field mode Camera.RenderRequestMode
---@field result RenderTexture
---@field outputSpace Camera.RenderRequestOutputSpace
Camera.RenderRequest = {}

---@class Camera.CameraCallback : MulticastDelegate
Camera.CameraCallback = {}
---@param cam Camera
function Camera.CameraCallback:Invoke(cam) end
---@param cam Camera
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function Camera.CameraCallback:BeginInvoke(cam, callback, object) end
---@param result IAsyncResult
function Camera.CameraCallback:EndInvoke(result) end

---@class CameraClearFlags
---@field Skybox CameraClearFlags
---@field Color CameraClearFlags
---@field SolidColor CameraClearFlags
---@field Depth CameraClearFlags
---@field Nothing CameraClearFlags
CameraClearFlags = {}

---@class CameraEvent
---@field BeforeDepthTexture CameraEvent
---@field AfterDepthTexture CameraEvent
---@field BeforeDepthNormalsTexture CameraEvent
---@field AfterDepthNormalsTexture CameraEvent
---@field BeforeGBuffer CameraEvent
---@field AfterGBuffer CameraEvent
---@field BeforeLighting CameraEvent
---@field AfterLighting CameraEvent
---@field BeforeFinalPass CameraEvent
---@field AfterFinalPass CameraEvent
---@field BeforeForwardOpaque CameraEvent
---@field AfterForwardOpaque CameraEvent
---@field BeforeImageEffectsOpaque CameraEvent
---@field AfterImageEffectsOpaque CameraEvent
---@field BeforeSkybox CameraEvent
---@field AfterSkybox CameraEvent
---@field BeforeForwardAlpha CameraEvent
---@field AfterForwardAlpha CameraEvent
---@field BeforeImageEffects CameraEvent
---@field AfterImageEffects CameraEvent
---@field AfterEverything CameraEvent
---@field BeforeReflections CameraEvent
---@field AfterReflections CameraEvent
---@field BeforeHaloAndLensFlares CameraEvent
---@field AfterHaloAndLensFlares CameraEvent
CameraEvent = {}

---@class CameraHDRMode
---@field FP16 CameraHDRMode
---@field R11G11B10 CameraHDRMode
CameraHDRMode = {}

---@class CameraParameters
---@field hologramOpacity number
---@field frameRate number
---@field cameraResolutionWidth number
---@field cameraResolutionHeight number
---@field pixelFormat CapturePixelFormat
CameraParameters = {}

---@class CameraProperties
CameraProperties = {}
---@param index number
---@return Plane
function CameraProperties:GetShadowCullingPlane(index) end
---@param index number
---@param plane Plane
function CameraProperties:SetShadowCullingPlane(index, plane) end
---@param index number
---@return Plane
function CameraProperties:GetCameraCullingPlane(index) end
---@param index number
---@param plane Plane
function CameraProperties:SetCameraCullingPlane(index, plane) end
---@param other CameraProperties
---@return boolean
function CameraProperties:Equals(other) end
---@param obj any
---@return boolean
function CameraProperties:Equals(obj) end
---@return number
function CameraProperties:GetHashCode() end

---@class CameraType
---@field Game CameraType
---@field SceneView CameraType
---@field Preview CameraType
---@field VR CameraType
---@field Reflection CameraType
CameraType = {}

---@class CapturePixelFormat
---@field BGRA32 CapturePixelFormat
---@field NV12 CapturePixelFormat
---@field JPEG CapturePixelFormat
---@field PNG CapturePixelFormat
CapturePixelFormat = {}

---@class CollectionAccessType
---@field None CollectionAccessType
---@field Read CollectionAccessType
---@field ModifyExistingContent CollectionAccessType
---@field UpdatedContent CollectionAccessType
CollectionAccessType = {}

---@class Color
---@field r number
---@field g number
---@field b number
---@field a number
---@field red Color
---@field green Color
---@field blue Color
---@field white Color
---@field black Color
---@field yellow Color
---@field cyan Color
---@field magenta Color
---@field gray Color
---@field grey Color
---@field clear Color
---@field grayscale number
---@field linear Color
---@field gamma Color
---@field maxColorComponent number
Color = {}
---@return string
function Color:ToString() end
---@param format string
---@return string
function Color:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Color:ToString(format, formatProvider) end
---@return number
function Color:GetHashCode() end
---@param other any
---@return boolean
function Color:Equals(other) end
---@param other Color
---@return boolean
function Color:Equals(other) end
---@param a Color
---@param b Color
---@param t number
---@return Color
function Color.Lerp(a, b, t) end
---@param a Color
---@param b Color
---@param t number
---@return Color
function Color.LerpUnclamped(a, b, t) end
---@param rgbColor Color
---@return number, number, number
function Color.RGBToHSV(rgbColor) end
---@param H number
---@param S number
---@param V number
---@return Color
function Color.HSVToRGB(H, S, V) end
---@param H number
---@param S number
---@param V number
---@param hdr boolean
---@return Color
function Color.HSVToRGB(H, S, V, hdr) end

---@class Color32
---@field r number
---@field g number
---@field b number
---@field a number
Color32 = {}
---@param a Color32
---@param b Color32
---@param t number
---@return Color32
function Color32.Lerp(a, b, t) end
---@param a Color32
---@param b Color32
---@param t number
---@return Color32
function Color32.LerpUnclamped(a, b, t) end
---@return string
function Color32:ToString() end
---@param format string
---@return string
function Color32:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Color32:ToString(format, formatProvider) end

---@class ColorGamut
---@field sRGB ColorGamut
---@field Rec709 ColorGamut
---@field Rec2020 ColorGamut
---@field DisplayP3 ColorGamut
---@field HDR10 ColorGamut
---@field DolbyHDR ColorGamut
ColorGamut = {}

---@class ColorSpace
---@field Uninitialized ColorSpace
---@field Gamma ColorSpace
---@field Linear ColorSpace
ColorSpace = {}

---@class ColorUtility
ColorUtility = {}
---@param htmlString string
---@return boolean, Color
function ColorUtility.TryParseHtmlString(htmlString) end
---@param color Color
---@return string
function ColorUtility.ToHtmlStringRGB(color) end
---@param color Color
---@return string
function ColorUtility.ToHtmlStringRGBA(color) end

---@class ColorWriteMask
---@field Alpha ColorWriteMask
---@field Blue ColorWriteMask
---@field Green ColorWriteMask
---@field Red ColorWriteMask
---@field All ColorWriteMask
ColorWriteMask = {}

---@class CombineInstance
---@field mesh Mesh
---@field subMeshIndex number
---@field transform Matrix4x4
---@field lightmapScaleOffset Vector4
---@field realtimeLightmapScaleOffset Vector4
CombineInstance = {}

---@class CommandBuffer
---@field name string
---@field sizeInBytes number
CommandBuffer = {}
---@param src RenderTargetIdentifier
---@param dst RenderTargetIdentifier
function CommandBuffer:ConvertTexture(src, dst) end
---@param src RenderTargetIdentifier
---@param srcElement number
---@param dst RenderTargetIdentifier
---@param dstElement number
function CommandBuffer:ConvertTexture(src, srcElement, dst, dstElement) end
function CommandBuffer:WaitAllAsyncReadbackRequests() end
---@param src ComputeBuffer
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, callback) end
---@param src GraphicsBuffer
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, callback) end
---@param src ComputeBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, size, offset, callback) end
---@param src GraphicsBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, size, offset, callback) end
---@param src Texture
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, callback) end
---@param src Texture
---@param mipIndex number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, mipIndex, callback) end
---@param src Texture
---@param mipIndex number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, mipIndex, dstFormat, callback) end
---@param src Texture
---@param mipIndex number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, mipIndex, dstFormat, callback) end
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, mipIndex, x, width, y, height, z, depth, callback) end
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadback(src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeArray_T_
---@param src ComputeBuffer
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, callback) end
---@param output NativeArray_T_
---@param src ComputeBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, size, offset, callback) end
---@param output NativeArray_T_
---@param src GraphicsBuffer
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, callback) end
---@param output NativeArray_T_
---@param src GraphicsBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, size, offset, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, mipIndex, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, mipIndex, dstFormat, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, mipIndex, dstFormat, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, mipIndex, x, width, y, height, z, depth, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeArray_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeArray(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src ComputeBuffer
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, callback) end
---@param output NativeSlice_T_
---@param src ComputeBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, size, offset, callback) end
---@param output NativeSlice_T_
---@param src GraphicsBuffer
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, callback) end
---@param output NativeSlice_T_
---@param src GraphicsBuffer
---@param size number
---@param offset number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, size, offset, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, mipIndex, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, mipIndex, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, mipIndex, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, mipIndex, x, width, y, height, z, depth, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat TextureFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param output NativeSlice_T_
---@param src Texture
---@param mipIndex number
---@param x number
---@param width number
---@param y number
---@param height number
---@param z number
---@param depth number
---@param dstFormat GraphicsFormat
---@param callback Action_AsyncGPUReadbackRequest_
function CommandBuffer:RequestAsyncReadbackIntoNativeSlice(output, src, mipIndex, x, width, y, height, z, depth, dstFormat, callback) end
---@param invertCulling boolean
function CommandBuffer:SetInvertCulling(invertCulling) end
---@param computeShader ComputeShader
---@param nameID number
---@param val number
function CommandBuffer:SetComputeFloatParam(computeShader, nameID, val) end
---@param computeShader ComputeShader
---@param nameID number
---@param val number
function CommandBuffer:SetComputeIntParam(computeShader, nameID, val) end
---@param computeShader ComputeShader
---@param nameID number
---@param val Vector4
function CommandBuffer:SetComputeVectorParam(computeShader, nameID, val) end
---@param computeShader ComputeShader
---@param nameID number
---@param values Vector4[]
function CommandBuffer:SetComputeVectorArrayParam(computeShader, nameID, values) end
---@param computeShader ComputeShader
---@param nameID number
---@param val Matrix4x4
function CommandBuffer:SetComputeMatrixParam(computeShader, nameID, val) end
---@param computeShader ComputeShader
---@param nameID number
---@param values Matrix4x4[]
function CommandBuffer:SetComputeMatrixArrayParam(computeShader, nameID, values) end
---@param rayTracingShader RayTracingShader
---@param passName string
function CommandBuffer:SetRayTracingShaderPass(rayTracingShader, passName) end
function CommandBuffer:Clear() end
function CommandBuffer:ClearRandomWriteTargets() end
---@param pixelRect Rect
function CommandBuffer:SetViewport(pixelRect) end
---@param scissor Rect
function CommandBuffer:EnableScissorRect(scissor) end
function CommandBuffer:DisableScissorRect() end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
---@param enableRandomWrite boolean
---@param memorylessMode RenderTextureMemoryless
---@param useDynamicScale boolean
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, antiAliasing, enableRandomWrite, memorylessMode, useDynamicScale) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
---@param enableRandomWrite boolean
---@param memorylessMode RenderTextureMemoryless
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, antiAliasing, enableRandomWrite, memorylessMode) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
---@param enableRandomWrite boolean
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, antiAliasing, enableRandomWrite) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, antiAliasing) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param enableRandomWrite boolean
---@param memorylessMode RenderTextureMemoryless
---@param useDynamicScale boolean
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, readWrite, antiAliasing, enableRandomWrite, memorylessMode, useDynamicScale) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param enableRandomWrite boolean
---@param memorylessMode RenderTextureMemoryless
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, readWrite, antiAliasing, enableRandomWrite, memorylessMode) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param enableRandomWrite boolean
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, readWrite, antiAliasing, enableRandomWrite) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, readWrite, antiAliasing) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format, readWrite) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter, format) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
---@param filter FilterMode
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer, filter) end
---@param nameID number
---@param width number
---@param height number
---@param depthBuffer number
function CommandBuffer:GetTemporaryRT(nameID, width, height, depthBuffer) end
---@param nameID number
---@param width number
---@param height number
function CommandBuffer:GetTemporaryRT(nameID, width, height) end
---@param nameID number
---@param desc RenderTextureDescriptor
---@param filter FilterMode
function CommandBuffer:GetTemporaryRT(nameID, desc, filter) end
---@param nameID number
---@param desc RenderTextureDescriptor
function CommandBuffer:GetTemporaryRT(nameID, desc) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
---@param enableRandomWrite boolean
---@param useDynamicScale boolean
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format, antiAliasing, enableRandomWrite, useDynamicScale) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
---@param enableRandomWrite boolean
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format, antiAliasing, enableRandomWrite) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
---@param antiAliasing number
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format, antiAliasing) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format GraphicsFormat
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param enableRandomWrite boolean
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format, readWrite, antiAliasing, enableRandomWrite) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format, readWrite, antiAliasing) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format, readWrite) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
---@param format RenderTextureFormat
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter, format) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
---@param filter FilterMode
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer, filter) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
---@param depthBuffer number
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices, depthBuffer) end
---@param nameID number
---@param width number
---@param height number
---@param slices number
function CommandBuffer:GetTemporaryRTArray(nameID, width, height, slices) end
---@param nameID number
function CommandBuffer:ReleaseTemporaryRT(nameID) end
---@param clearDepth boolean
---@param clearColor boolean
---@param backgroundColor Color
---@param depth number
function CommandBuffer:ClearRenderTarget(clearDepth, clearColor, backgroundColor, depth) end
---@param clearDepth boolean
---@param clearColor boolean
---@param backgroundColor Color
function CommandBuffer:ClearRenderTarget(clearDepth, clearColor, backgroundColor) end
---@param nameID number
---@param value number
function CommandBuffer:SetGlobalFloat(nameID, value) end
---@param nameID number
---@param value number
function CommandBuffer:SetGlobalInt(nameID, value) end
---@param nameID number
---@param value Vector4
function CommandBuffer:SetGlobalVector(nameID, value) end
---@param nameID number
---@param value Color
function CommandBuffer:SetGlobalColor(nameID, value) end
---@param nameID number
---@param value Matrix4x4
function CommandBuffer:SetGlobalMatrix(nameID, value) end
---@param keyword string
function CommandBuffer:EnableShaderKeyword(keyword) end
---@param keyword string
function CommandBuffer:DisableShaderKeyword(keyword) end
---@param view Matrix4x4
function CommandBuffer:SetViewMatrix(view) end
---@param proj Matrix4x4
function CommandBuffer:SetProjectionMatrix(proj) end
---@param view Matrix4x4
---@param proj Matrix4x4
function CommandBuffer:SetViewProjectionMatrices(view, proj) end
---@param bias number
---@param slopeBias number
function CommandBuffer:SetGlobalDepthBias(bias, slopeBias) end
---@param flags CommandBufferExecutionFlags
function CommandBuffer:SetExecutionFlags(flags) end
---@param nameID number
---@param values number[]
function CommandBuffer:SetGlobalFloatArray(nameID, values) end
---@param nameID number
---@param values Vector4[]
function CommandBuffer:SetGlobalVectorArray(nameID, values) end
---@param nameID number
---@param values Matrix4x4[]
function CommandBuffer:SetGlobalMatrixArray(nameID, values) end
---@param name string
function CommandBuffer:BeginSample(name) end
---@param name string
function CommandBuffer:EndSample(name) end
---@param sampler CustomSampler
function CommandBuffer:BeginSample(sampler) end
---@param sampler CustomSampler
function CommandBuffer:EndSample(sampler) end
---@param dest RenderTargetIdentifier
function CommandBuffer:IncrementUpdateCount(dest) end
---@param multiplier number
function CommandBuffer:SetInstanceMultiplier(multiplier) end
---@param rt RenderTargetIdentifier
function CommandBuffer:SetRenderTarget(rt) end
---@param rt RenderTargetIdentifier
---@param loadAction RenderBufferLoadAction
---@param storeAction RenderBufferStoreAction
function CommandBuffer:SetRenderTarget(rt, loadAction, storeAction) end
---@param rt RenderTargetIdentifier
---@param colorLoadAction RenderBufferLoadAction
---@param colorStoreAction RenderBufferStoreAction
---@param depthLoadAction RenderBufferLoadAction
---@param depthStoreAction RenderBufferStoreAction
function CommandBuffer:SetRenderTarget(rt, colorLoadAction, colorStoreAction, depthLoadAction, depthStoreAction) end
---@param rt RenderTargetIdentifier
---@param mipLevel number
function CommandBuffer:SetRenderTarget(rt, mipLevel) end
---@param rt RenderTargetIdentifier
---@param mipLevel number
---@param cubemapFace CubemapFace
function CommandBuffer:SetRenderTarget(rt, mipLevel, cubemapFace) end
---@param rt RenderTargetIdentifier
---@param mipLevel number
---@param cubemapFace CubemapFace
---@param depthSlice number
function CommandBuffer:SetRenderTarget(rt, mipLevel, cubemapFace, depthSlice) end
---@param color RenderTargetIdentifier
---@param depth RenderTargetIdentifier
function CommandBuffer:SetRenderTarget(color, depth) end
---@param color RenderTargetIdentifier
---@param depth RenderTargetIdentifier
---@param mipLevel number
function CommandBuffer:SetRenderTarget(color, depth, mipLevel) end
---@param color RenderTargetIdentifier
---@param depth RenderTargetIdentifier
---@param mipLevel number
---@param cubemapFace CubemapFace
function CommandBuffer:SetRenderTarget(color, depth, mipLevel, cubemapFace) end
---@param color RenderTargetIdentifier
---@param depth RenderTargetIdentifier
---@param mipLevel number
---@param cubemapFace CubemapFace
---@param depthSlice number
function CommandBuffer:SetRenderTarget(color, depth, mipLevel, cubemapFace, depthSlice) end
---@param color RenderTargetIdentifier
---@param colorLoadAction RenderBufferLoadAction
---@param colorStoreAction RenderBufferStoreAction
---@param depth RenderTargetIdentifier
---@param depthLoadAction RenderBufferLoadAction
---@param depthStoreAction RenderBufferStoreAction
function CommandBuffer:SetRenderTarget(color, colorLoadAction, colorStoreAction, depth, depthLoadAction, depthStoreAction) end
---@param colors RenderTargetIdentifier[]
---@param depth RenderTargetIdentifier
function CommandBuffer:SetRenderTarget(colors, depth) end
---@param colors RenderTargetIdentifier[]
---@param depth RenderTargetIdentifier
---@param mipLevel number
---@param cubemapFace CubemapFace
---@param depthSlice number
function CommandBuffer:SetRenderTarget(colors, depth, mipLevel, cubemapFace, depthSlice) end
---@param binding RenderTargetBinding
---@param mipLevel number
---@param cubemapFace CubemapFace
---@param depthSlice number
function CommandBuffer:SetRenderTarget(binding, mipLevel, cubemapFace, depthSlice) end
---@param binding RenderTargetBinding
function CommandBuffer:SetRenderTarget(binding) end
---@param buffer ComputeBuffer
---@param data Array
function CommandBuffer:SetComputeBufferData(buffer, data) end
---@param buffer ComputeBuffer
---@param data List_T_
function CommandBuffer:SetComputeBufferData(buffer, data) end
---@param buffer ComputeBuffer
---@param data NativeArray_T_
function CommandBuffer:SetComputeBufferData(buffer, data) end
---@param buffer ComputeBuffer
---@param data Array
---@param managedBufferStartIndex number
---@param graphicsBufferStartIndex number
---@param count number
function CommandBuffer:SetComputeBufferData(buffer, data, managedBufferStartIndex, graphicsBufferStartIndex, count) end
---@param buffer ComputeBuffer
---@param data List_T_
---@param managedBufferStartIndex number
---@param graphicsBufferStartIndex number
---@param count number
function CommandBuffer:SetComputeBufferData(buffer, data, managedBufferStartIndex, graphicsBufferStartIndex, count) end
---@param buffer ComputeBuffer
---@param data NativeArray_T_
---@param nativeBufferStartIndex number
---@param graphicsBufferStartIndex number
---@param count number
function CommandBuffer:SetComputeBufferData(buffer, data, nativeBufferStartIndex, graphicsBufferStartIndex, count) end
---@param buffer ComputeBuffer
---@param counterValue number
function CommandBuffer:SetComputeBufferCounterValue(buffer, counterValue) end
function CommandBuffer:Dispose() end
function CommandBuffer:Release() end
---@return GraphicsFence
function CommandBuffer:CreateAsyncGraphicsFence() end
---@param stage SynchronisationStage
---@return GraphicsFence
function CommandBuffer:CreateAsyncGraphicsFence(stage) end
---@param fenceType GraphicsFenceType
---@param stage SynchronisationStageFlags
---@return GraphicsFence
function CommandBuffer:CreateGraphicsFence(fenceType, stage) end
---@param fence GraphicsFence
function CommandBuffer:WaitOnAsyncGraphicsFence(fence) end
---@param fence GraphicsFence
---@param stage SynchronisationStage
function CommandBuffer:WaitOnAsyncGraphicsFence(fence, stage) end
---@param fence GraphicsFence
---@param stage SynchronisationStageFlags
function CommandBuffer:WaitOnAsyncGraphicsFence(fence, stage) end
---@param computeShader ComputeShader
---@param name string
---@param val number
function CommandBuffer:SetComputeFloatParam(computeShader, name, val) end
---@param computeShader ComputeShader
---@param name string
---@param val number
function CommandBuffer:SetComputeIntParam(computeShader, name, val) end
---@param computeShader ComputeShader
---@param name string
---@param val Vector4
function CommandBuffer:SetComputeVectorParam(computeShader, name, val) end
---@param computeShader ComputeShader
---@param name string
---@param values Vector4[]
function CommandBuffer:SetComputeVectorArrayParam(computeShader, name, values) end
---@param computeShader ComputeShader
---@param name string
---@param val Matrix4x4
function CommandBuffer:SetComputeMatrixParam(computeShader, name, val) end
---@param computeShader ComputeShader
---@param name string
---@param values Matrix4x4[]
function CommandBuffer:SetComputeMatrixArrayParam(computeShader, name, values) end
---@param computeShader ComputeShader
---@param name string
---@param values number[]
function CommandBuffer:SetComputeFloatParams(computeShader, name, values) end
---@param computeShader ComputeShader
---@param nameID number
---@param values number[]
function CommandBuffer:SetComputeFloatParams(computeShader, nameID, values) end
---@param computeShader ComputeShader
---@param name string
---@param values number[]
function CommandBuffer:SetComputeIntParams(computeShader, name, values) end
---@param computeShader ComputeShader
---@param nameID number
---@param values number[]
function CommandBuffer:SetComputeIntParams(computeShader, nameID, values) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param name string
---@param rt RenderTargetIdentifier
function CommandBuffer:SetComputeTextureParam(computeShader, kernelIndex, name, rt) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param nameID number
---@param rt RenderTargetIdentifier
function CommandBuffer:SetComputeTextureParam(computeShader, kernelIndex, nameID, rt) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param name string
---@param rt RenderTargetIdentifier
---@param mipLevel number
function CommandBuffer:SetComputeTextureParam(computeShader, kernelIndex, name, rt, mipLevel) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param nameID number
---@param rt RenderTargetIdentifier
---@param mipLevel number
function CommandBuffer:SetComputeTextureParam(computeShader, kernelIndex, nameID, rt, mipLevel) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param name string
---@param rt RenderTargetIdentifier
---@param mipLevel number
---@param element RenderTextureSubElement
function CommandBuffer:SetComputeTextureParam(computeShader, kernelIndex, name, rt, mipLevel, element) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param nameID number
---@param rt RenderTargetIdentifier
---@param mipLevel number
---@param element RenderTextureSubElement
function CommandBuffer:SetComputeTextureParam(computeShader, kernelIndex, nameID, rt, mipLevel, element) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param nameID number
---@param buffer ComputeBuffer
function CommandBuffer:SetComputeBufferParam(computeShader, kernelIndex, nameID, buffer) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param name string
---@param buffer ComputeBuffer
function CommandBuffer:SetComputeBufferParam(computeShader, kernelIndex, name, buffer) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param nameID number
---@param buffer GraphicsBuffer
function CommandBuffer:SetComputeBufferParam(computeShader, kernelIndex, nameID, buffer) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param name string
---@param buffer GraphicsBuffer
function CommandBuffer:SetComputeBufferParam(computeShader, kernelIndex, name, buffer) end
---@param computeShader ComputeShader
---@param nameID number
---@param buffer ComputeBuffer
---@param offset number
---@param size number
function CommandBuffer:SetComputeConstantBufferParam(computeShader, nameID, buffer, offset, size) end
---@param computeShader ComputeShader
---@param name string
---@param buffer ComputeBuffer
---@param offset number
---@param size number
function CommandBuffer:SetComputeConstantBufferParam(computeShader, name, buffer, offset, size) end
---@param computeShader ComputeShader
---@param nameID number
---@param buffer GraphicsBuffer
---@param offset number
---@param size number
function CommandBuffer:SetComputeConstantBufferParam(computeShader, nameID, buffer, offset, size) end
---@param computeShader ComputeShader
---@param name string
---@param buffer GraphicsBuffer
---@param offset number
---@param size number
function CommandBuffer:SetComputeConstantBufferParam(computeShader, name, buffer, offset, size) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param threadGroupsX number
---@param threadGroupsY number
---@param threadGroupsZ number
function CommandBuffer:DispatchCompute(computeShader, kernelIndex, threadGroupsX, threadGroupsY, threadGroupsZ) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param indirectBuffer ComputeBuffer
---@param argsOffset number
function CommandBuffer:DispatchCompute(computeShader, kernelIndex, indirectBuffer, argsOffset) end
---@param computeShader ComputeShader
---@param kernelIndex number
---@param indirectBuffer GraphicsBuffer
---@param argsOffset number
function CommandBuffer:DispatchCompute(computeShader, kernelIndex, indirectBuffer, argsOffset) end
---@param accelerationStructure RayTracingAccelerationStructure
function CommandBuffer:BuildRayTracingAccelerationStructure(accelerationStructure) end
---@param accelerationStructure RayTracingAccelerationStructure
---@param relativeOrigin Vector3
function CommandBuffer:BuildRayTracingAccelerationStructure(accelerationStructure, relativeOrigin) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param rayTracingAccelerationStructure RayTracingAccelerationStructure
function CommandBuffer:SetRayTracingAccelerationStructure(rayTracingShader, name, rayTracingAccelerationStructure) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param rayTracingAccelerationStructure RayTracingAccelerationStructure
function CommandBuffer:SetRayTracingAccelerationStructure(rayTracingShader, nameID, rayTracingAccelerationStructure) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param buffer ComputeBuffer
function CommandBuffer:SetRayTracingBufferParam(rayTracingShader, name, buffer) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param buffer ComputeBuffer
function CommandBuffer:SetRayTracingBufferParam(rayTracingShader, nameID, buffer) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param buffer ComputeBuffer
---@param offset number
---@param size number
function CommandBuffer:SetRayTracingConstantBufferParam(rayTracingShader, nameID, buffer, offset, size) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param buffer ComputeBuffer
---@param offset number
---@param size number
function CommandBuffer:SetRayTracingConstantBufferParam(rayTracingShader, name, buffer, offset, size) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param buffer GraphicsBuffer
---@param offset number
---@param size number
function CommandBuffer:SetRayTracingConstantBufferParam(rayTracingShader, nameID, buffer, offset, size) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param buffer GraphicsBuffer
---@param offset number
---@param size number
function CommandBuffer:SetRayTracingConstantBufferParam(rayTracingShader, name, buffer, offset, size) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param rt RenderTargetIdentifier
function CommandBuffer:SetRayTracingTextureParam(rayTracingShader, name, rt) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param rt RenderTargetIdentifier
function CommandBuffer:SetRayTracingTextureParam(rayTracingShader, nameID, rt) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param val number
function CommandBuffer:SetRayTracingFloatParam(rayTracingShader, name, val) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param val number
function CommandBuffer:SetRayTracingFloatParam(rayTracingShader, nameID, val) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param values number[]
function CommandBuffer:SetRayTracingFloatParams(rayTracingShader, name, values) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param values number[]
function CommandBuffer:SetRayTracingFloatParams(rayTracingShader, nameID, values) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param val number
function CommandBuffer:SetRayTracingIntParam(rayTracingShader, name, val) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param val number
function CommandBuffer:SetRayTracingIntParam(rayTracingShader, nameID, val) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param values number[]
function CommandBuffer:SetRayTracingIntParams(rayTracingShader, name, values) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param values number[]
function CommandBuffer:SetRayTracingIntParams(rayTracingShader, nameID, values) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param val Vector4
function CommandBuffer:SetRayTracingVectorParam(rayTracingShader, name, val) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param val Vector4
function CommandBuffer:SetRayTracingVectorParam(rayTracingShader, nameID, val) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param values Vector4[]
function CommandBuffer:SetRayTracingVectorArrayParam(rayTracingShader, name, values) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param values Vector4[]
function CommandBuffer:SetRayTracingVectorArrayParam(rayTracingShader, nameID, values) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param val Matrix4x4
function CommandBuffer:SetRayTracingMatrixParam(rayTracingShader, name, val) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param val Matrix4x4
function CommandBuffer:SetRayTracingMatrixParam(rayTracingShader, nameID, val) end
---@param rayTracingShader RayTracingShader
---@param name string
---@param values Matrix4x4[]
function CommandBuffer:SetRayTracingMatrixArrayParam(rayTracingShader, name, values) end
---@param rayTracingShader RayTracingShader
---@param nameID number
---@param values Matrix4x4[]
function CommandBuffer:SetRayTracingMatrixArrayParam(rayTracingShader, nameID, values) end
---@param rayTracingShader RayTracingShader
---@param rayGenName string
---@param width number
---@param height number
---@param depth number
---@param camera Camera
function CommandBuffer:DispatchRays(rayTracingShader, rayGenName, width, height, depth, camera) end
---@param rt RenderTargetIdentifier
function CommandBuffer:GenerateMips(rt) end
---@param rt RenderTexture
function CommandBuffer:GenerateMips(rt) end
---@param rt RenderTexture
---@param target RenderTexture
function CommandBuffer:ResolveAntiAliasedSurface(rt, target) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param submeshIndex number
---@param shaderPass number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawMesh(mesh, matrix, material, submeshIndex, shaderPass, properties) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param submeshIndex number
---@param shaderPass number
function CommandBuffer:DrawMesh(mesh, matrix, material, submeshIndex, shaderPass) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param submeshIndex number
function CommandBuffer:DrawMesh(mesh, matrix, material, submeshIndex) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
function CommandBuffer:DrawMesh(mesh, matrix, material) end
---@param renderer Renderer
---@param material Material
---@param submeshIndex number
---@param shaderPass number
function CommandBuffer:DrawRenderer(renderer, material, submeshIndex, shaderPass) end
---@param renderer Renderer
---@param material Material
---@param submeshIndex number
function CommandBuffer:DrawRenderer(renderer, material, submeshIndex) end
---@param renderer Renderer
---@param material Material
function CommandBuffer:DrawRenderer(renderer, material) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param vertexCount number
---@param instanceCount number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawProcedural(matrix, material, shaderPass, topology, vertexCount, instanceCount, properties) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param vertexCount number
---@param instanceCount number
function CommandBuffer:DrawProcedural(matrix, material, shaderPass, topology, vertexCount, instanceCount) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param vertexCount number
function CommandBuffer:DrawProcedural(matrix, material, shaderPass, topology, vertexCount) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param indexCount number
---@param instanceCount number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawProcedural(indexBuffer, matrix, material, shaderPass, topology, indexCount, instanceCount, properties) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param indexCount number
---@param instanceCount number
function CommandBuffer:DrawProcedural(indexBuffer, matrix, material, shaderPass, topology, indexCount, instanceCount) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param indexCount number
function CommandBuffer:DrawProcedural(indexBuffer, matrix, material, shaderPass, topology, indexCount) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawProceduralIndirect(matrix, material, shaderPass, topology, bufferWithArgs, argsOffset, properties) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
function CommandBuffer:DrawProceduralIndirect(matrix, material, shaderPass, topology, bufferWithArgs, argsOffset) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
function CommandBuffer:DrawProceduralIndirect(matrix, material, shaderPass, topology, bufferWithArgs) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawProceduralIndirect(indexBuffer, matrix, material, shaderPass, topology, bufferWithArgs, argsOffset, properties) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
function CommandBuffer:DrawProceduralIndirect(indexBuffer, matrix, material, shaderPass, topology, bufferWithArgs, argsOffset) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
function CommandBuffer:DrawProceduralIndirect(indexBuffer, matrix, material, shaderPass, topology, bufferWithArgs) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawProceduralIndirect(matrix, material, shaderPass, topology, bufferWithArgs, argsOffset, properties) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
function CommandBuffer:DrawProceduralIndirect(matrix, material, shaderPass, topology, bufferWithArgs, argsOffset) end
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
function CommandBuffer:DrawProceduralIndirect(matrix, material, shaderPass, topology, bufferWithArgs) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawProceduralIndirect(indexBuffer, matrix, material, shaderPass, topology, bufferWithArgs, argsOffset, properties) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
function CommandBuffer:DrawProceduralIndirect(indexBuffer, matrix, material, shaderPass, topology, bufferWithArgs, argsOffset) end
---@param indexBuffer GraphicsBuffer
---@param matrix Matrix4x4
---@param material Material
---@param shaderPass number
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
function CommandBuffer:DrawProceduralIndirect(indexBuffer, matrix, material, shaderPass, topology, bufferWithArgs) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawMeshInstanced(mesh, submeshIndex, material, shaderPass, matrices, count, properties) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param matrices Matrix4x4[]
---@param count number
function CommandBuffer:DrawMeshInstanced(mesh, submeshIndex, material, shaderPass, matrices, count) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param matrices Matrix4x4[]
function CommandBuffer:DrawMeshInstanced(mesh, submeshIndex, material, shaderPass, matrices) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param count number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawMeshInstancedProcedural(mesh, submeshIndex, material, shaderPass, count, properties) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawMeshInstancedIndirect(mesh, submeshIndex, material, shaderPass, bufferWithArgs, argsOffset, properties) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
function CommandBuffer:DrawMeshInstancedIndirect(mesh, submeshIndex, material, shaderPass, bufferWithArgs, argsOffset) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param bufferWithArgs ComputeBuffer
function CommandBuffer:DrawMeshInstancedIndirect(mesh, submeshIndex, material, shaderPass, bufferWithArgs) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
function CommandBuffer:DrawMeshInstancedIndirect(mesh, submeshIndex, material, shaderPass, bufferWithArgs, argsOffset, properties) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
function CommandBuffer:DrawMeshInstancedIndirect(mesh, submeshIndex, material, shaderPass, bufferWithArgs, argsOffset) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param shaderPass number
---@param bufferWithArgs GraphicsBuffer
function CommandBuffer:DrawMeshInstancedIndirect(mesh, submeshIndex, material, shaderPass, bufferWithArgs) end
---@param normalizedCamViewport RectInt
function CommandBuffer:DrawOcclusionMesh(normalizedCamViewport) end
---@param index number
---@param rt RenderTargetIdentifier
function CommandBuffer:SetRandomWriteTarget(index, rt) end
---@param index number
---@param buffer ComputeBuffer
---@param preserveCounterValue boolean
function CommandBuffer:SetRandomWriteTarget(index, buffer, preserveCounterValue) end
---@param index number
---@param buffer ComputeBuffer
function CommandBuffer:SetRandomWriteTarget(index, buffer) end
---@param index number
---@param buffer GraphicsBuffer
---@param preserveCounterValue boolean
function CommandBuffer:SetRandomWriteTarget(index, buffer, preserveCounterValue) end
---@param index number
---@param buffer GraphicsBuffer
function CommandBuffer:SetRandomWriteTarget(index, buffer) end
---@param src ComputeBuffer
---@param dst ComputeBuffer
---@param dstOffsetBytes number
function CommandBuffer:CopyCounterValue(src, dst, dstOffsetBytes) end
---@param src GraphicsBuffer
---@param dst ComputeBuffer
---@param dstOffsetBytes number
function CommandBuffer:CopyCounterValue(src, dst, dstOffsetBytes) end
---@param src ComputeBuffer
---@param dst GraphicsBuffer
---@param dstOffsetBytes number
function CommandBuffer:CopyCounterValue(src, dst, dstOffsetBytes) end
---@param src GraphicsBuffer
---@param dst GraphicsBuffer
---@param dstOffsetBytes number
function CommandBuffer:CopyCounterValue(src, dst, dstOffsetBytes) end
---@param src RenderTargetIdentifier
---@param dst RenderTargetIdentifier
function CommandBuffer:CopyTexture(src, dst) end
---@param src RenderTargetIdentifier
---@param srcElement number
---@param dst RenderTargetIdentifier
---@param dstElement number
function CommandBuffer:CopyTexture(src, srcElement, dst, dstElement) end
---@param src RenderTargetIdentifier
---@param srcElement number
---@param srcMip number
---@param dst RenderTargetIdentifier
---@param dstElement number
---@param dstMip number
function CommandBuffer:CopyTexture(src, srcElement, srcMip, dst, dstElement, dstMip) end
---@param src RenderTargetIdentifier
---@param srcElement number
---@param srcMip number
---@param srcX number
---@param srcY number
---@param srcWidth number
---@param srcHeight number
---@param dst RenderTargetIdentifier
---@param dstElement number
---@param dstMip number
---@param dstX number
---@param dstY number
function CommandBuffer:CopyTexture(src, srcElement, srcMip, srcX, srcY, srcWidth, srcHeight, dst, dstElement, dstMip, dstX, dstY) end
---@param source Texture
---@param dest RenderTargetIdentifier
function CommandBuffer:Blit(source, dest) end
---@param source Texture
---@param dest RenderTargetIdentifier
---@param scale Vector2
---@param offset Vector2
function CommandBuffer:Blit(source, dest, scale, offset) end
---@param source Texture
---@param dest RenderTargetIdentifier
---@param mat Material
function CommandBuffer:Blit(source, dest, mat) end
---@param source Texture
---@param dest RenderTargetIdentifier
---@param mat Material
---@param pass number
function CommandBuffer:Blit(source, dest, mat, pass) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
function CommandBuffer:Blit(source, dest) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param scale Vector2
---@param offset Vector2
function CommandBuffer:Blit(source, dest, scale, offset) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param mat Material
function CommandBuffer:Blit(source, dest, mat) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param mat Material
---@param pass number
function CommandBuffer:Blit(source, dest, mat, pass) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param sourceDepthSlice number
---@param destDepthSlice number
function CommandBuffer:Blit(source, dest, sourceDepthSlice, destDepthSlice) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param scale Vector2
---@param offset Vector2
---@param sourceDepthSlice number
---@param destDepthSlice number
function CommandBuffer:Blit(source, dest, scale, offset, sourceDepthSlice, destDepthSlice) end
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param mat Material
---@param pass number
---@param destDepthSlice number
function CommandBuffer:Blit(source, dest, mat, pass, destDepthSlice) end
---@param name string
---@param value number
function CommandBuffer:SetGlobalFloat(name, value) end
---@param name string
---@param value number
function CommandBuffer:SetGlobalInt(name, value) end
---@param name string
---@param value Vector4
function CommandBuffer:SetGlobalVector(name, value) end
---@param name string
---@param value Color
function CommandBuffer:SetGlobalColor(name, value) end
---@param name string
---@param value Matrix4x4
function CommandBuffer:SetGlobalMatrix(name, value) end
---@param propertyName string
---@param values List_number_
function CommandBuffer:SetGlobalFloatArray(propertyName, values) end
---@param nameID number
---@param values List_number_
function CommandBuffer:SetGlobalFloatArray(nameID, values) end
---@param propertyName string
---@param values number[]
function CommandBuffer:SetGlobalFloatArray(propertyName, values) end
---@param propertyName string
---@param values List_Vector4_
function CommandBuffer:SetGlobalVectorArray(propertyName, values) end
---@param nameID number
---@param values List_Vector4_
function CommandBuffer:SetGlobalVectorArray(nameID, values) end
---@param propertyName string
---@param values Vector4[]
function CommandBuffer:SetGlobalVectorArray(propertyName, values) end
---@param propertyName string
---@param values List_Matrix4x4_
function CommandBuffer:SetGlobalMatrixArray(propertyName, values) end
---@param nameID number
---@param values List_Matrix4x4_
function CommandBuffer:SetGlobalMatrixArray(nameID, values) end
---@param propertyName string
---@param values Matrix4x4[]
function CommandBuffer:SetGlobalMatrixArray(propertyName, values) end
---@param name string
---@param value RenderTargetIdentifier
function CommandBuffer:SetGlobalTexture(name, value) end
---@param nameID number
---@param value RenderTargetIdentifier
function CommandBuffer:SetGlobalTexture(nameID, value) end
---@param name string
---@param value RenderTargetIdentifier
---@param element RenderTextureSubElement
function CommandBuffer:SetGlobalTexture(name, value, element) end
---@param nameID number
---@param value RenderTargetIdentifier
---@param element RenderTextureSubElement
function CommandBuffer:SetGlobalTexture(nameID, value, element) end
---@param name string
---@param value ComputeBuffer
function CommandBuffer:SetGlobalBuffer(name, value) end
---@param nameID number
---@param value ComputeBuffer
function CommandBuffer:SetGlobalBuffer(nameID, value) end
---@param name string
---@param value GraphicsBuffer
function CommandBuffer:SetGlobalBuffer(name, value) end
---@param nameID number
---@param value GraphicsBuffer
function CommandBuffer:SetGlobalBuffer(nameID, value) end
---@param buffer ComputeBuffer
---@param nameID number
---@param offset number
---@param size number
function CommandBuffer:SetGlobalConstantBuffer(buffer, nameID, offset, size) end
---@param buffer ComputeBuffer
---@param name string
---@param offset number
---@param size number
function CommandBuffer:SetGlobalConstantBuffer(buffer, name, offset, size) end
---@param buffer GraphicsBuffer
---@param nameID number
---@param offset number
---@param size number
function CommandBuffer:SetGlobalConstantBuffer(buffer, nameID, offset, size) end
---@param buffer GraphicsBuffer
---@param name string
---@param offset number
---@param size number
function CommandBuffer:SetGlobalConstantBuffer(buffer, name, offset, size) end
---@param shadowmap RenderTargetIdentifier
---@param mode ShadowSamplingMode
function CommandBuffer:SetShadowSamplingMode(shadowmap, mode) end
---@param mode SinglePassStereoMode
function CommandBuffer:SetSinglePassStereo(mode) end
---@param callback IntPtr
---@param eventID number
function CommandBuffer:IssuePluginEvent(callback, eventID) end
---@param callback IntPtr
---@param eventID number
---@param data IntPtr
function CommandBuffer:IssuePluginEventAndData(callback, eventID, data) end
---@param callback IntPtr
---@param command number
---@param source RenderTargetIdentifier
---@param dest RenderTargetIdentifier
---@param commandParam number
---@param commandFlags number
function CommandBuffer:IssuePluginCustomBlit(callback, command, source, dest, commandParam, commandFlags) end
---@param callback IntPtr
---@param targetTexture Texture
---@param userData number
function CommandBuffer:IssuePluginCustomTextureUpdate(callback, targetTexture, userData) end
---@param callback IntPtr
---@param targetTexture Texture
---@param userData number
function CommandBuffer:IssuePluginCustomTextureUpdateV1(callback, targetTexture, userData) end
---@param callback IntPtr
---@param targetTexture Texture
---@param userData number
function CommandBuffer:IssuePluginCustomTextureUpdateV2(callback, targetTexture, userData) end
---@param rt RenderTargetIdentifier
---@param resolver IntPtr
---@param slice number
---@param x number
---@param width number
---@param y number
---@param height number
---@param mip number
function CommandBuffer:ProcessVTFeedback(rt, resolver, slice, x, width, y, height, mip) end
---@param stage SynchronisationStage
---@return GPUFence
function CommandBuffer:CreateGPUFence(stage) end
---@return GPUFence
function CommandBuffer:CreateGPUFence() end
---@param fence GPUFence
---@param stage SynchronisationStage
function CommandBuffer:WaitOnGPUFence(fence, stage) end
---@param fence GPUFence
function CommandBuffer:WaitOnGPUFence(fence) end

---@class CommandBufferExecutionFlags
---@field None CommandBufferExecutionFlags
---@field AsyncCompute CommandBufferExecutionFlags
CommandBufferExecutionFlags = {}

---@class CommandBufferExtensions
CommandBufferExtensions = {}
---@param cmd CommandBuffer
---@param rid RenderTargetIdentifier
---@param fastMemoryFlags FastMemoryFlags
---@param residency number
---@param copyContents boolean
function CommandBufferExtensions.SwitchIntoFastMemory(cmd, rid, fastMemoryFlags, residency, copyContents) end
---@param cmd CommandBuffer
---@param rid RenderTargetIdentifier
---@param copyContents boolean
function CommandBufferExtensions.SwitchOutOfFastMemory(cmd, rid, copyContents) end

---@class CompareFunction
---@field Disabled CompareFunction
---@field Never CompareFunction
---@field Less CompareFunction
---@field Equal CompareFunction
---@field LessEqual CompareFunction
---@field Greater CompareFunction
---@field NotEqual CompareFunction
---@field GreaterEqual CompareFunction
---@field Always CompareFunction
CompareFunction = {}

---@class Component : Object
---@field transform Transform
---@field gameObject GameObject
---@field tag string
Component = {}
---@param type Type
---@return Component
function Component:GetComponent(type) end
---@return T
function Component:GetComponent() end
---@param type Type
---@return boolean, Component
function Component:TryGetComponent(type) end
---@return boolean, T
function Component:TryGetComponent() end
---@param type string
---@return Component
function Component:GetComponent(type) end
---@param t Type
---@param includeInactive boolean
---@return Component
function Component:GetComponentInChildren(t, includeInactive) end
---@param t Type
---@return Component
function Component:GetComponentInChildren(t) end
---@param includeInactive boolean
---@return T
function Component:GetComponentInChildren(includeInactive) end
---@return T
function Component:GetComponentInChildren() end
---@param t Type
---@param includeInactive boolean
---@return Component[]
function Component:GetComponentsInChildren(t, includeInactive) end
---@param t Type
---@return Component[]
function Component:GetComponentsInChildren(t) end
---@param includeInactive boolean
---@return T[]
function Component:GetComponentsInChildren(includeInactive) end
---@param includeInactive boolean
---@param result List_T_
function Component:GetComponentsInChildren(includeInactive, result) end
---@return T[]
function Component:GetComponentsInChildren() end
---@param results List_T_
function Component:GetComponentsInChildren(results) end
---@param t Type
---@return Component
function Component:GetComponentInParent(t) end
---@return T
function Component:GetComponentInParent() end
---@param t Type
---@param includeInactive boolean
---@return Component[]
function Component:GetComponentsInParent(t, includeInactive) end
---@param t Type
---@return Component[]
function Component:GetComponentsInParent(t) end
---@param includeInactive boolean
---@return T[]
function Component:GetComponentsInParent(includeInactive) end
---@param includeInactive boolean
---@param results List_T_
function Component:GetComponentsInParent(includeInactive, results) end
---@return T[]
function Component:GetComponentsInParent() end
---@param type Type
---@return Component[]
function Component:GetComponents(type) end
---@param type Type
---@param results List_Component_
function Component:GetComponents(type, results) end
---@param results List_T_
function Component:GetComponents(results) end
---@return T[]
function Component:GetComponents() end
---@param tag string
---@return boolean
function Component:CompareTag(tag) end
---@param methodName string
---@param value any
---@param options SendMessageOptions
function Component:SendMessageUpwards(methodName, value, options) end
---@param methodName string
---@param value any
function Component:SendMessageUpwards(methodName, value) end
---@param methodName string
function Component:SendMessageUpwards(methodName) end
---@param methodName string
---@param options SendMessageOptions
function Component:SendMessageUpwards(methodName, options) end
---@param methodName string
---@param value any
function Component:SendMessage(methodName, value) end
---@param methodName string
function Component:SendMessage(methodName) end
---@param methodName string
---@param value any
---@param options SendMessageOptions
function Component:SendMessage(methodName, value, options) end
---@param methodName string
---@param options SendMessageOptions
function Component:SendMessage(methodName, options) end
---@param methodName string
---@param parameter any
---@param options SendMessageOptions
function Component:BroadcastMessage(methodName, parameter, options) end
---@param methodName string
---@param parameter any
function Component:BroadcastMessage(methodName, parameter) end
---@param methodName string
function Component:BroadcastMessage(methodName) end
---@param methodName string
---@param options SendMessageOptions
function Component:BroadcastMessage(methodName, options) end

---@class ComputeBuffer
---@field count number
---@field stride number
---@field name string
ComputeBuffer = {}
function ComputeBuffer:Dispose() end
function ComputeBuffer:Release() end
---@return boolean
function ComputeBuffer:IsValid() end
---@param data Array
function ComputeBuffer:SetData(data) end
---@param data List_T_
function ComputeBuffer:SetData(data) end
---@param data NativeArray_T_
function ComputeBuffer:SetData(data) end
---@param data Array
---@param managedBufferStartIndex number
---@param computeBufferStartIndex number
---@param count number
function ComputeBuffer:SetData(data, managedBufferStartIndex, computeBufferStartIndex, count) end
---@param data List_T_
---@param managedBufferStartIndex number
---@param computeBufferStartIndex number
---@param count number
function ComputeBuffer:SetData(data, managedBufferStartIndex, computeBufferStartIndex, count) end
---@param data NativeArray_T_
---@param nativeBufferStartIndex number
---@param computeBufferStartIndex number
---@param count number
function ComputeBuffer:SetData(data, nativeBufferStartIndex, computeBufferStartIndex, count) end
---@param data Array
function ComputeBuffer:GetData(data) end
---@param data Array
---@param managedBufferStartIndex number
---@param computeBufferStartIndex number
---@param count number
function ComputeBuffer:GetData(data, managedBufferStartIndex, computeBufferStartIndex, count) end
---@param computeBufferStartIndex number
---@param count number
---@return NativeArray_T_
function ComputeBuffer:BeginWrite(computeBufferStartIndex, count) end
---@param countWritten number
function ComputeBuffer:EndWrite(countWritten) end
---@param counterValue number
function ComputeBuffer:SetCounterValue(counterValue) end
---@param src ComputeBuffer
---@param dst ComputeBuffer
---@param dstOffsetBytes number
function ComputeBuffer.CopyCount(src, dst, dstOffsetBytes) end
---@return IntPtr
function ComputeBuffer:GetNativeBufferPtr() end

---@class ComputeBufferMode
---@field Immutable ComputeBufferMode
---@field Dynamic ComputeBufferMode
---@field Circular ComputeBufferMode
---@field StreamOut ComputeBufferMode
---@field SubUpdates ComputeBufferMode
ComputeBufferMode = {}

---@class ComputeBufferType
---@field Default ComputeBufferType
---@field Raw ComputeBufferType
---@field Append ComputeBufferType
---@field Counter ComputeBufferType
---@field Constant ComputeBufferType
---@field Structured ComputeBufferType
---@field DrawIndirect ComputeBufferType
---@field IndirectArguments ComputeBufferType
---@field GPUMemory ComputeBufferType
ComputeBufferType = {}

---@class ComputeQueueType
---@field Default ComputeQueueType
---@field Background ComputeQueueType
---@field Urgent ComputeQueueType
ComputeQueueType = {}

---@class ComputeShader : Object
---@field shaderKeywords string[]
ComputeShader = {}
---@param name string
---@return number
function ComputeShader:FindKernel(name) end
---@param name string
---@return boolean
function ComputeShader:HasKernel(name) end
---@param nameID number
---@param val number
function ComputeShader:SetFloat(nameID, val) end
---@param nameID number
---@param val number
function ComputeShader:SetInt(nameID, val) end
---@param nameID number
---@param val Vector4
function ComputeShader:SetVector(nameID, val) end
---@param nameID number
---@param val Matrix4x4
function ComputeShader:SetMatrix(nameID, val) end
---@param nameID number
---@param values Vector4[]
function ComputeShader:SetVectorArray(nameID, values) end
---@param nameID number
---@param values Matrix4x4[]
function ComputeShader:SetMatrixArray(nameID, values) end
---@param kernelIndex number
---@param nameID number
---@param texture Texture
---@param mipLevel number
function ComputeShader:SetTexture(kernelIndex, nameID, texture, mipLevel) end
---@param kernelIndex number
---@param nameID number
---@param globalTextureNameID number
function ComputeShader:SetTextureFromGlobal(kernelIndex, nameID, globalTextureNameID) end
---@param kernelIndex number
---@param nameID number
---@param buffer ComputeBuffer
function ComputeShader:SetBuffer(kernelIndex, nameID, buffer) end
---@param kernelIndex number
---@param nameID number
---@param buffer GraphicsBuffer
function ComputeShader:SetBuffer(kernelIndex, nameID, buffer) end
---@param kernelIndex number
---@return number, number, number
function ComputeShader:GetKernelThreadGroupSizes(kernelIndex) end
---@param kernelIndex number
---@param threadGroupsX number
---@param threadGroupsY number
---@param threadGroupsZ number
function ComputeShader:Dispatch(kernelIndex, threadGroupsX, threadGroupsY, threadGroupsZ) end
---@param keyword string
function ComputeShader:EnableKeyword(keyword) end
---@param keyword string
function ComputeShader:DisableKeyword(keyword) end
---@param keyword string
---@return boolean
function ComputeShader:IsKeywordEnabled(keyword) end
---@param name string
---@param val number
function ComputeShader:SetFloat(name, val) end
---@param name string
---@param val number
function ComputeShader:SetInt(name, val) end
---@param name string
---@param val Vector4
function ComputeShader:SetVector(name, val) end
---@param name string
---@param val Matrix4x4
function ComputeShader:SetMatrix(name, val) end
---@param name string
---@param values Vector4[]
function ComputeShader:SetVectorArray(name, values) end
---@param name string
---@param values Matrix4x4[]
function ComputeShader:SetMatrixArray(name, values) end
---@param name string
---@param values number[]
function ComputeShader:SetFloats(name, values) end
---@param nameID number
---@param values number[]
function ComputeShader:SetFloats(nameID, values) end
---@param name string
---@param values number[]
function ComputeShader:SetInts(name, values) end
---@param nameID number
---@param values number[]
function ComputeShader:SetInts(nameID, values) end
---@param name string
---@param val boolean
function ComputeShader:SetBool(name, val) end
---@param nameID number
---@param val boolean
function ComputeShader:SetBool(nameID, val) end
---@param kernelIndex number
---@param nameID number
---@param texture Texture
function ComputeShader:SetTexture(kernelIndex, nameID, texture) end
---@param kernelIndex number
---@param name string
---@param texture Texture
function ComputeShader:SetTexture(kernelIndex, name, texture) end
---@param kernelIndex number
---@param name string
---@param texture Texture
---@param mipLevel number
function ComputeShader:SetTexture(kernelIndex, name, texture, mipLevel) end
---@param kernelIndex number
---@param nameID number
---@param texture RenderTexture
---@param mipLevel number
---@param element RenderTextureSubElement
function ComputeShader:SetTexture(kernelIndex, nameID, texture, mipLevel, element) end
---@param kernelIndex number
---@param name string
---@param texture RenderTexture
---@param mipLevel number
---@param element RenderTextureSubElement
function ComputeShader:SetTexture(kernelIndex, name, texture, mipLevel, element) end
---@param kernelIndex number
---@param name string
---@param globalTextureName string
function ComputeShader:SetTextureFromGlobal(kernelIndex, name, globalTextureName) end
---@param kernelIndex number
---@param name string
---@param buffer ComputeBuffer
function ComputeShader:SetBuffer(kernelIndex, name, buffer) end
---@param kernelIndex number
---@param name string
---@param buffer GraphicsBuffer
function ComputeShader:SetBuffer(kernelIndex, name, buffer) end
---@param nameID number
---@param buffer ComputeBuffer
---@param offset number
---@param size number
function ComputeShader:SetConstantBuffer(nameID, buffer, offset, size) end
---@param name string
---@param buffer ComputeBuffer
---@param offset number
---@param size number
function ComputeShader:SetConstantBuffer(name, buffer, offset, size) end
---@param nameID number
---@param buffer GraphicsBuffer
---@param offset number
---@param size number
function ComputeShader:SetConstantBuffer(nameID, buffer, offset, size) end
---@param name string
---@param buffer GraphicsBuffer
---@param offset number
---@param size number
function ComputeShader:SetConstantBuffer(name, buffer, offset, size) end
---@param kernelIndex number
---@param argsBuffer ComputeBuffer
---@param argsOffset number
function ComputeShader:DispatchIndirect(kernelIndex, argsBuffer, argsOffset) end
---@param kernelIndex number
---@param argsBuffer ComputeBuffer
function ComputeShader:DispatchIndirect(kernelIndex, argsBuffer) end
---@param kernelIndex number
---@param argsBuffer GraphicsBuffer
---@param argsOffset number
function ComputeShader:DispatchIndirect(kernelIndex, argsBuffer, argsOffset) end
---@param kernelIndex number
---@param argsBuffer GraphicsBuffer
function ComputeShader:DispatchIndirect(kernelIndex, argsBuffer) end

---@class ConfidenceLevel
---@field High ConfidenceLevel
---@field Medium ConfidenceLevel
---@field Low ConfidenceLevel
---@field Rejected ConfidenceLevel
ConfidenceLevel = {}

---@class ConnectionTarget
---@field None ConnectionTarget
---@field Player ConnectionTarget
---@field Editor ConnectionTarget
ConnectionTarget = {}

---@class ContextMenu : Attribute
---@field menuItem string
---@field validate boolean
---@field priority number
ContextMenu = {}

---@class CopyTextureSupport
---@field None CopyTextureSupport
---@field Basic CopyTextureSupport
---@field Copy3D CopyTextureSupport
---@field DifferentTypes CopyTextureSupport
---@field TextureToRT CopyTextureSupport
---@field RTToTexture CopyTextureSupport
CopyTextureSupport = {}

---@class Coroutine : YieldInstruction
Coroutine = {}

---@class Coverage
---@field enabled boolean
Coverage = {}
---@param method MethodBase
---@return CoveredSequencePoint[]
function Coverage.GetSequencePointsFor(method) end
---@param method MethodBase
---@return CoveredMethodStats
function Coverage.GetStatsFor(method) end
---@param methods MethodBase[]
---@return CoveredMethodStats[]
function Coverage.GetStatsFor(methods) end
---@param type Type
---@return CoveredMethodStats[]
function Coverage.GetStatsFor(type) end
---@return CoveredMethodStats[]
function Coverage.GetStatsForAllCoveredMethods() end
---@param method MethodBase
function Coverage.ResetFor(method) end
function Coverage.ResetAll() end

---@class CoveredMethodStats
---@field method MethodBase
---@field totalSequencePoints number
---@field uncoveredSequencePoints number
CoveredMethodStats = {}
---@return string
function CoveredMethodStats:ToString() end

---@class CoveredSequencePoint
---@field method MethodBase
---@field ilOffset number
---@field hitCount number
---@field filename string
---@field line number
---@field column number
CoveredSequencePoint = {}

---@class CrashReport
---@field time DateTime
---@field text string
---@field reports CrashReport[]
---@field lastReport CrashReport
CrashReport = {}
function CrashReport.RemoveAll() end
function CrashReport:Remove() end

---@class CrashReporting
---@field crashReportFolder string
CrashReporting = {}

---@class CreateSceneParameters
---@field localPhysicsMode LocalPhysicsMode
CreateSceneParameters = {}

---@class Cubemap : Texture
---@field format TextureFormat
---@field isReadable boolean
---@field streamingMipmaps boolean
---@field streamingMipmapsPriority number
---@field requestedMipmapLevel number
---@field desiredMipmapLevel number
---@field loadingMipmapLevel number
---@field loadedMipmapLevel number
Cubemap = {}
---@param nativeTexture IntPtr
function Cubemap:UpdateExternalTexture(nativeTexture) end
---@param smoothRegionWidthInPixels number
function Cubemap:SmoothEdges(smoothRegionWidthInPixels) end
function Cubemap:SmoothEdges() end
---@param face CubemapFace
---@param miplevel number
---@return Color[]
function Cubemap:GetPixels(face, miplevel) end
---@param face CubemapFace
---@return Color[]
function Cubemap:GetPixels(face) end
---@param colors Color[]
---@param face CubemapFace
---@param miplevel number
function Cubemap:SetPixels(colors, face, miplevel) end
---@param colors Color[]
---@param face CubemapFace
function Cubemap:SetPixels(colors, face) end
function Cubemap:ClearRequestedMipmapLevel() end
---@return boolean
function Cubemap:IsRequestedMipmapLevelLoaded() end
---@param width number
---@param format TextureFormat
---@param mipmap boolean
---@param nativeTex IntPtr
---@return Cubemap
function Cubemap.CreateExternalTexture(width, format, mipmap, nativeTex) end
---@param data T[]
---@param mipLevel number
---@param face CubemapFace
---@param sourceDataStartIndex number
function Cubemap:SetPixelData(data, mipLevel, face, sourceDataStartIndex) end
---@param data NativeArray_T_
---@param mipLevel number
---@param face CubemapFace
---@param sourceDataStartIndex number
function Cubemap:SetPixelData(data, mipLevel, face, sourceDataStartIndex) end
---@param mipLevel number
---@param face CubemapFace
---@return NativeArray_T_
function Cubemap:GetPixelData(mipLevel, face) end
---@param face CubemapFace
---@param x number
---@param y number
---@param color Color
function Cubemap:SetPixel(face, x, y, color) end
---@param face CubemapFace
---@param x number
---@param y number
---@return Color
function Cubemap:GetPixel(face, x, y) end
---@param updateMipmaps boolean
---@param makeNoLongerReadable boolean
function Cubemap:Apply(updateMipmaps, makeNoLongerReadable) end
---@param updateMipmaps boolean
function Cubemap:Apply(updateMipmaps) end
function Cubemap:Apply() end

---@class CubemapArray : Texture
---@field cubemapCount number
---@field format TextureFormat
---@field isReadable boolean
CubemapArray = {}
---@param face CubemapFace
---@param arrayElement number
---@param miplevel number
---@return Color[]
function CubemapArray:GetPixels(face, arrayElement, miplevel) end
---@param face CubemapFace
---@param arrayElement number
---@return Color[]
function CubemapArray:GetPixels(face, arrayElement) end
---@param face CubemapFace
---@param arrayElement number
---@param miplevel number
---@return Color32[]
function CubemapArray:GetPixels32(face, arrayElement, miplevel) end
---@param face CubemapFace
---@param arrayElement number
---@return Color32[]
function CubemapArray:GetPixels32(face, arrayElement) end
---@param colors Color[]
---@param face CubemapFace
---@param arrayElement number
---@param miplevel number
function CubemapArray:SetPixels(colors, face, arrayElement, miplevel) end
---@param colors Color[]
---@param face CubemapFace
---@param arrayElement number
function CubemapArray:SetPixels(colors, face, arrayElement) end
---@param colors Color32[]
---@param face CubemapFace
---@param arrayElement number
---@param miplevel number
function CubemapArray:SetPixels32(colors, face, arrayElement, miplevel) end
---@param colors Color32[]
---@param face CubemapFace
---@param arrayElement number
function CubemapArray:SetPixels32(colors, face, arrayElement) end
---@param updateMipmaps boolean
---@param makeNoLongerReadable boolean
function CubemapArray:Apply(updateMipmaps, makeNoLongerReadable) end
---@param updateMipmaps boolean
function CubemapArray:Apply(updateMipmaps) end
function CubemapArray:Apply() end
---@param data T[]
---@param mipLevel number
---@param face CubemapFace
---@param element number
---@param sourceDataStartIndex number
function CubemapArray:SetPixelData(data, mipLevel, face, element, sourceDataStartIndex) end
---@param data NativeArray_T_
---@param mipLevel number
---@param face CubemapFace
---@param element number
---@param sourceDataStartIndex number
function CubemapArray:SetPixelData(data, mipLevel, face, element, sourceDataStartIndex) end
---@param mipLevel number
---@param face CubemapFace
---@param element number
---@return NativeArray_T_
function CubemapArray:GetPixelData(mipLevel, face, element) end

---@class CubemapFace
---@field Unknown CubemapFace
---@field PositiveX CubemapFace
---@field NegativeX CubemapFace
---@field PositiveY CubemapFace
---@field NegativeY CubemapFace
---@field PositiveZ CubemapFace
---@field NegativeZ CubemapFace
CubemapFace = {}

---@class CullingGroup
---@field onStateChanged CullingGroup.StateChanged
---@field enabled boolean
---@field targetCamera Camera
CullingGroup = {}
function CullingGroup:Dispose() end
---@param array BoundingSphere[]
function CullingGroup:SetBoundingSpheres(array) end
---@param count number
function CullingGroup:SetBoundingSphereCount(count) end
---@param index number
function CullingGroup:EraseSwapBack(index) end
---@param index number
---@param myArray T[]
---@param size number
function CullingGroup.EraseSwapBack(index, myArray, size) end
---@param visible boolean
---@param result number[]
---@param firstIndex number
---@return number
function CullingGroup:QueryIndices(visible, result, firstIndex) end
---@param distanceIndex number
---@param result number[]
---@param firstIndex number
---@return number
function CullingGroup:QueryIndices(distanceIndex, result, firstIndex) end
---@param visible boolean
---@param distanceIndex number
---@param result number[]
---@param firstIndex number
---@return number
function CullingGroup:QueryIndices(visible, distanceIndex, result, firstIndex) end
---@param index number
---@return boolean
function CullingGroup:IsVisible(index) end
---@param index number
---@return number
function CullingGroup:GetDistance(index) end
---@param distances number[]
function CullingGroup:SetBoundingDistances(distances) end
---@param point Vector3
function CullingGroup:SetDistanceReferencePoint(point) end
---@param transform Transform
function CullingGroup:SetDistanceReferencePoint(transform) end

---@class CullingGroup.StateChanged : MulticastDelegate
CullingGroup.StateChanged = {}
---@param sphere CullingGroupEvent
function CullingGroup.StateChanged:Invoke(sphere) end
---@param sphere CullingGroupEvent
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function CullingGroup.StateChanged:BeginInvoke(sphere, callback, object) end
---@param result IAsyncResult
function CullingGroup.StateChanged:EndInvoke(result) end

---@class CullingGroupEvent
---@field index number
---@field isVisible boolean
---@field wasVisible boolean
---@field hasBecomeVisible boolean
---@field hasBecomeInvisible boolean
---@field currentDistance number
---@field previousDistance number
CullingGroupEvent = {}

---@class CullingOptions
---@field None CullingOptions
---@field ForceEvenIfCameraIsNotActive CullingOptions
---@field OcclusionCull CullingOptions
---@field NeedsLighting CullingOptions
---@field NeedsReflectionProbes CullingOptions
---@field Stereo CullingOptions
---@field DisablePerObjectCulling CullingOptions
---@field ShadowCasters CullingOptions
CullingOptions = {}

---@class CullingResults
---@field visibleLights NativeArray_VisibleLight_
---@field visibleOffscreenVertexLights NativeArray_VisibleLight_
---@field visibleReflectionProbes NativeArray_VisibleReflectionProbe_
---@field lightIndexCount number
---@field reflectionProbeIndexCount number
---@field lightAndReflectionProbeIndexCount number
CullingResults = {}
---@param computeBuffer ComputeBuffer
function CullingResults:FillLightAndReflectionProbeIndices(computeBuffer) end
---@param buffer GraphicsBuffer
function CullingResults:FillLightAndReflectionProbeIndices(buffer) end
---@param allocator Allocator
---@return NativeArray_number_
function CullingResults:GetLightIndexMap(allocator) end
---@param lightIndexMap NativeArray_number_
function CullingResults:SetLightIndexMap(lightIndexMap) end
---@param allocator Allocator
---@return NativeArray_number_
function CullingResults:GetReflectionProbeIndexMap(allocator) end
---@param lightIndexMap NativeArray_number_
function CullingResults:SetReflectionProbeIndexMap(lightIndexMap) end
---@param lightIndex number
---@return boolean, Bounds
function CullingResults:GetShadowCasterBounds(lightIndex) end
---@param activeLightIndex number
---@return boolean, Matrix4x4, Matrix4x4, ShadowSplitData
function CullingResults:ComputeSpotShadowMatricesAndCullingPrimitives(activeLightIndex) end
---@param activeLightIndex number
---@param cubemapFace CubemapFace
---@param fovBias number
---@return boolean, Matrix4x4, Matrix4x4, ShadowSplitData
function CullingResults:ComputePointShadowMatricesAndCullingPrimitives(activeLightIndex, cubemapFace, fovBias) end
---@param activeLightIndex number
---@param splitIndex number
---@param splitCount number
---@param splitRatio Vector3
---@param shadowResolution number
---@param shadowNearPlaneOffset number
---@return boolean, Matrix4x4, Matrix4x4, ShadowSplitData
function CullingResults:ComputeDirectionalShadowMatricesAndCullingPrimitives(activeLightIndex, splitIndex, splitCount, splitRatio, shadowResolution, shadowNearPlaneOffset) end
---@param other CullingResults
---@return boolean
function CullingResults:Equals(other) end
---@param obj any
---@return boolean
function CullingResults:Equals(obj) end
---@return number
function CullingResults:GetHashCode() end

---@class CullMode
---@field Off CullMode
---@field Front CullMode
---@field Back CullMode
CullMode = {}

---@class Cursor
---@field visible boolean
---@field lockState CursorLockMode
Cursor = {}
---@param texture Texture2D
---@param hotspot Vector2
---@param cursorMode CursorMode
function Cursor.SetCursor(texture, hotspot, cursorMode) end

---@class CursorLockMode
---@field None CursorLockMode
---@field Locked CursorLockMode
---@field Confined CursorLockMode
CursorLockMode = {}

---@class CursorMode
---@field Auto CursorMode
---@field ForceSoftware CursorMode
CursorMode = {}

---@class CustomRenderTexture : RenderTexture
---@field material Material
---@field initializationMaterial Material
---@field initializationTexture Texture
---@field initializationSource CustomRenderTextureInitializationSource
---@field initializationColor Color
---@field updateMode CustomRenderTextureUpdateMode
---@field initializationMode CustomRenderTextureUpdateMode
---@field updateZoneSpace CustomRenderTextureUpdateZoneSpace
---@field shaderPass number
---@field cubemapFaceMask number
---@field doubleBuffered boolean
---@field wrapUpdateZones boolean
---@field updatePeriod number
CustomRenderTexture = {}
---@param count number
function CustomRenderTexture:Update(count) end
function CustomRenderTexture:Update() end
function CustomRenderTexture:Initialize() end
function CustomRenderTexture:ClearUpdateZones() end
---@param updateZones List_CustomRenderTextureUpdateZone_
function CustomRenderTexture:GetUpdateZones(updateZones) end
---@return RenderTexture
function CustomRenderTexture:GetDoubleBufferRenderTexture() end
function CustomRenderTexture:EnsureDoubleBufferConsistency() end
---@param updateZones CustomRenderTextureUpdateZone[]
function CustomRenderTexture:SetUpdateZones(updateZones) end

---@class CustomRenderTextureInitializationSource
---@field TextureAndColor CustomRenderTextureInitializationSource
---@field Material CustomRenderTextureInitializationSource
CustomRenderTextureInitializationSource = {}

---@class CustomRenderTextureManager
CustomRenderTextureManager = {}
---@param currentCustomRenderTextures List_CustomRenderTexture_
function CustomRenderTextureManager.GetAllCustomRenderTextures(currentCustomRenderTextures) end

---@class CustomRenderTextureUpdateMode
---@field OnLoad CustomRenderTextureUpdateMode
---@field Realtime CustomRenderTextureUpdateMode
---@field OnDemand CustomRenderTextureUpdateMode
CustomRenderTextureUpdateMode = {}

---@class CustomRenderTextureUpdateZone
---@field updateZoneCenter Vector3
---@field updateZoneSize Vector3
---@field rotation number
---@field passIndex number
---@field needSwap boolean
CustomRenderTextureUpdateZone = {}

---@class CustomRenderTextureUpdateZoneSpace
---@field Normalized CustomRenderTextureUpdateZoneSpace
---@field Pixel CustomRenderTextureUpdateZoneSpace
CustomRenderTextureUpdateZoneSpace = {}

---@class CustomYieldInstruction
---@field keepWaiting boolean
---@field Current any
CustomYieldInstruction = {}
---@return boolean
function CustomYieldInstruction:MoveNext() end
function CustomYieldInstruction:Reset() end

---@class D3DHDRDisplayBitDepth
---@field D3DHDRDisplayBitDepth10 D3DHDRDisplayBitDepth
---@field D3DHDRDisplayBitDepth16 D3DHDRDisplayBitDepth
D3DHDRDisplayBitDepth = {}

---@class DataStreamType
---@field Animation DataStreamType
---@field Audio DataStreamType
---@field Texture DataStreamType
---@field None DataStreamType
DataStreamType = {}

---@class DataUtility
DataUtility = {}
---@param sprite Sprite
---@return Vector4
function DataUtility.GetInnerUV(sprite) end
---@param sprite Sprite
---@return Vector4
function DataUtility.GetOuterUV(sprite) end
---@param sprite Sprite
---@return Vector4
function DataUtility.GetPadding(sprite) end
---@param sprite Sprite
---@return Vector2
function DataUtility.GetMinSize(sprite) end

---@class Debug
---@field unityLogger ILogger
---@field developerConsoleVisible boolean
---@field isDebugBuild boolean
---@field logger ILogger
Debug = {}
---@param start Vector3
---@param end_ Vector3
---@param color Color
---@param duration number
function Debug.DrawLine(start, end_, color, duration) end
---@param start Vector3
---@param end_ Vector3
---@param color Color
function Debug.DrawLine(start, end_, color) end
---@param start Vector3
---@param end_ Vector3
function Debug.DrawLine(start, end_) end
---@param start Vector3
---@param end_ Vector3
---@param color Color
---@param duration number
---@param depthTest boolean
function Debug.DrawLine(start, end_, color, duration, depthTest) end
---@param start Vector3
---@param dir Vector3
---@param color Color
---@param duration number
function Debug.DrawRay(start, dir, color, duration) end
---@param start Vector3
---@param dir Vector3
---@param color Color
function Debug.DrawRay(start, dir, color) end
---@param start Vector3
---@param dir Vector3
function Debug.DrawRay(start, dir) end
---@param start Vector3
---@param dir Vector3
---@param color Color
---@param duration number
---@param depthTest boolean
function Debug.DrawRay(start, dir, color, duration, depthTest) end
function Debug.Break() end
function Debug.DebugBreak() end
---@param buffer Byte_
---@param bufferMax number
---@param projectFolder string
---@return number
function Debug.ExtractStackTraceNoAlloc(buffer, bufferMax, projectFolder) end
---@param message any
function Debug.Log(message) end
---@param message any
---@param context Object
function Debug.Log(message, context) end
---@param format string
---@param args any[]
function Debug.LogFormat(format, args) end
---@param context Object
---@param format string
---@param args any[]
function Debug.LogFormat(context, format, args) end
---@param logType LogType
---@param logOptions LogOption
---@param context Object
---@param format string
---@param args any[]
function Debug.LogFormat(logType, logOptions, context, format, args) end
---@param message any
function Debug.LogError(message) end
---@param message any
---@param context Object
function Debug.LogError(message, context) end
---@param format string
---@param args any[]
function Debug.LogErrorFormat(format, args) end
---@param context Object
---@param format string
---@param args any[]
function Debug.LogErrorFormat(context, format, args) end
function Debug.ClearDeveloperConsole() end
---@param exception Exception
function Debug.LogException(exception) end
---@param exception Exception
---@param context Object
function Debug.LogException(exception, context) end
---@param message any
function Debug.LogWarning(message) end
---@param message any
---@param context Object
function Debug.LogWarning(message, context) end
---@param format string
---@param args any[]
function Debug.LogWarningFormat(format, args) end
---@param context Object
---@param format string
---@param args any[]
function Debug.LogWarningFormat(context, format, args) end
---@param condition boolean
function Debug.Assert(condition) end
---@param condition boolean
---@param context Object
function Debug.Assert(condition, context) end
---@param condition boolean
---@param message any
function Debug.Assert(condition, message) end
---@param condition boolean
---@param message string
function Debug.Assert(condition, message) end
---@param condition boolean
---@param message any
---@param context Object
function Debug.Assert(condition, message, context) end
---@param condition boolean
---@param message string
---@param context Object
function Debug.Assert(condition, message, context) end
---@param condition boolean
---@param format string
---@param args any[]
function Debug.AssertFormat(condition, format, args) end
---@param condition boolean
---@param context Object
---@param format string
---@param args any[]
function Debug.AssertFormat(condition, context, format, args) end
---@param message any
function Debug.LogAssertion(message) end
---@param message any
---@param context Object
function Debug.LogAssertion(message, context) end
---@param format string
---@param args any[]
function Debug.LogAssertionFormat(format, args) end
---@param context Object
---@param format string
---@param args any[]
function Debug.LogAssertionFormat(context, format, args) end
---@param condition boolean
---@param format string
---@param args any[]
function Debug.Assert(condition, format, args) end

---@class DefaultExecutionOrder : Attribute
---@field order number
DefaultExecutionOrder = {}

---@class DefaultReflectionMode
---@field Skybox DefaultReflectionMode
---@field Custom DefaultReflectionMode
DefaultReflectionMode = {}

---@class DepthState
---@field defaultValue DepthState
---@field writeEnabled boolean
---@field compareFunction CompareFunction
DepthState = {}
---@param other DepthState
---@return boolean
function DepthState:Equals(other) end
---@param obj any
---@return boolean
function DepthState:Equals(obj) end
---@return number
function DepthState:GetHashCode() end

---@class DepthTextureMode
---@field None DepthTextureMode
---@field Depth DepthTextureMode
---@field DepthNormals DepthTextureMode
---@field MotionVectors DepthTextureMode
DepthTextureMode = {}

---@class DeviceType
---@field Unknown DeviceType
---@field Handheld DeviceType
---@field Console DeviceType
---@field Desktop DeviceType
DeviceType = {}

---@class DictationCompletionCause
---@field Complete DictationCompletionCause
---@field AudioQualityFailure DictationCompletionCause
---@field Canceled DictationCompletionCause
---@field TimeoutExceeded DictationCompletionCause
---@field PauseLimitExceeded DictationCompletionCause
---@field NetworkFailure DictationCompletionCause
---@field MicrophoneUnavailable DictationCompletionCause
---@field UnknownError DictationCompletionCause
DictationCompletionCause = {}

---@class DictationRecognizer
---@field Status SpeechSystemStatus
---@field AutoSilenceTimeoutSeconds number
---@field InitialSilenceTimeoutSeconds number
DictationRecognizer = {}
function DictationRecognizer:Start() end
function DictationRecognizer:Stop() end
function DictationRecognizer:Dispose() end

---@class DictationRecognizer.DictationHypothesisDelegate : MulticastDelegate
DictationRecognizer.DictationHypothesisDelegate = {}
---@param text string
function DictationRecognizer.DictationHypothesisDelegate:Invoke(text) end
---@param text string
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function DictationRecognizer.DictationHypothesisDelegate:BeginInvoke(text, callback, object) end
---@param result IAsyncResult
function DictationRecognizer.DictationHypothesisDelegate:EndInvoke(result) end

---@class DictationRecognizer.DictationResultDelegate : MulticastDelegate
DictationRecognizer.DictationResultDelegate = {}
---@param text string
---@param confidence ConfidenceLevel
function DictationRecognizer.DictationResultDelegate:Invoke(text, confidence) end
---@param text string
---@param confidence ConfidenceLevel
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function DictationRecognizer.DictationResultDelegate:BeginInvoke(text, confidence, callback, object) end
---@param result IAsyncResult
function DictationRecognizer.DictationResultDelegate:EndInvoke(result) end

---@class DictationRecognizer.DictationCompletedDelegate : MulticastDelegate
DictationRecognizer.DictationCompletedDelegate = {}
---@param cause DictationCompletionCause
function DictationRecognizer.DictationCompletedDelegate:Invoke(cause) end
---@param cause DictationCompletionCause
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function DictationRecognizer.DictationCompletedDelegate:BeginInvoke(cause, callback, object) end
---@param result IAsyncResult
function DictationRecognizer.DictationCompletedDelegate:EndInvoke(result) end

---@class DictationRecognizer.DictationErrorHandler : MulticastDelegate
DictationRecognizer.DictationErrorHandler = {}
---@param error string
---@param hresult number
function DictationRecognizer.DictationErrorHandler:Invoke(error, hresult) end
---@param error string
---@param hresult number
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function DictationRecognizer.DictationErrorHandler:BeginInvoke(error, hresult, callback, object) end
---@param result IAsyncResult
function DictationRecognizer.DictationErrorHandler:EndInvoke(result) end

---@class DictationTopicConstraint
---@field WebSearch DictationTopicConstraint
---@field Form DictationTopicConstraint
---@field Dictation DictationTopicConstraint
DictationTopicConstraint = {}

---@class DirectorUpdateMode
---@field DSPClock DirectorUpdateMode
---@field GameTime DirectorUpdateMode
---@field UnscaledGameTime DirectorUpdateMode
---@field Manual DirectorUpdateMode
DirectorUpdateMode = {}

---@class DirectorWrapMode
---@field Hold DirectorWrapMode
---@field Loop DirectorWrapMode
---@field None DirectorWrapMode
DirectorWrapMode = {}

---@class DisallowMultipleComponent : Attribute
DisallowMultipleComponent = {}

---@class Display
---@field displays Display[]
---@field renderingWidth number
---@field renderingHeight number
---@field systemWidth number
---@field systemHeight number
---@field colorBuffer RenderBuffer
---@field depthBuffer RenderBuffer
---@field active boolean
---@field requiresBlitToBackbuffer boolean
---@field requiresSrgbBlitToBackbuffer boolean
---@field main Display
Display = {}
function Display:Activate() end
---@param width number
---@param height number
---@param refreshRate number
function Display:Activate(width, height, refreshRate) end
---@param width number
---@param height number
---@param x number
---@param y number
function Display:SetParams(width, height, x, y) end
---@param w number
---@param h number
function Display:SetRenderingResolution(w, h) end
---@return boolean
function Display.MultiDisplayLicense() end
---@param inputMouseCoordinates Vector3
---@return Vector3
function Display.RelativeMouseAt(inputMouseCoordinates) end

---@class Display.DisplaysUpdatedDelegate : MulticastDelegate
Display.DisplaysUpdatedDelegate = {}
function Display.DisplaysUpdatedDelegate:Invoke() end
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function Display.DisplaysUpdatedDelegate:BeginInvoke(callback, object) end
---@param result IAsyncResult
function Display.DisplaysUpdatedDelegate:EndInvoke(result) end

---@class DistanceMetric
---@field Perspective DistanceMetric
---@field Orthographic DistanceMetric
---@field CustomAxis DistanceMetric
DistanceMetric = {}

---@class DOTSInstancingCbuffer
---@field NameID number
---@field CbufferIndex number
---@field SizeBytes number
DOTSInstancingCbuffer = {}

---@class DOTSInstancingProperty
---@field MetadataNameID number
---@field ConstantNameID number
---@field CbufferIndex number
---@field MetadataOffset number
---@field SizeBytes number
---@field ConstantType DOTSInstancingPropertyType
---@field Cols number
---@field Rows number
DOTSInstancingProperty = {}

---@class DOTSInstancingPropertyType
---@field Unknown DOTSInstancingPropertyType
---@field Float DOTSInstancingPropertyType
---@field Half DOTSInstancingPropertyType
---@field Int DOTSInstancingPropertyType
---@field Short DOTSInstancingPropertyType
---@field Uint DOTSInstancingPropertyType
---@field Bool DOTSInstancingPropertyType
---@field Struct DOTSInstancingPropertyType
DOTSInstancingPropertyType = {}

---@class DrawingSettings
---@field maxShaderPasses number
---@field sortingSettings SortingSettings
---@field perObjectData PerObjectData
---@field enableDynamicBatching boolean
---@field enableInstancing boolean
---@field overrideMaterial Material
---@field overrideMaterialPassIndex number
---@field mainLightIndex number
DrawingSettings = {}
---@param index number
---@return ShaderTagId
function DrawingSettings:GetShaderPassName(index) end
---@param index number
---@param shaderPassName ShaderTagId
function DrawingSettings:SetShaderPassName(index, shaderPassName) end
---@param other DrawingSettings
---@return boolean
function DrawingSettings:Equals(other) end
---@param obj any
---@return boolean
function DrawingSettings:Equals(obj) end
---@return number
function DrawingSettings:GetHashCode() end

---@class DrivenRectTransformTracker
DrivenRectTransformTracker = {}
---@param driver Object
---@param rectTransform RectTransform
---@param drivenProperties DrivenTransformProperties
function DrivenRectTransformTracker:Add(driver, rectTransform, drivenProperties) end
---@param revertValues boolean
function DrivenRectTransformTracker:Clear(revertValues) end
function DrivenRectTransformTracker:Clear() end

---@class DrivenTransformProperties
---@field None DrivenTransformProperties
---@field All DrivenTransformProperties
---@field AnchoredPositionX DrivenTransformProperties
---@field AnchoredPositionY DrivenTransformProperties
---@field AnchoredPositionZ DrivenTransformProperties
---@field Rotation DrivenTransformProperties
---@field ScaleX DrivenTransformProperties
---@field ScaleY DrivenTransformProperties
---@field ScaleZ DrivenTransformProperties
---@field AnchorMinX DrivenTransformProperties
---@field AnchorMinY DrivenTransformProperties
---@field AnchorMaxX DrivenTransformProperties
---@field AnchorMaxY DrivenTransformProperties
---@field SizeDeltaX DrivenTransformProperties
---@field SizeDeltaY DrivenTransformProperties
---@field PivotX DrivenTransformProperties
---@field PivotY DrivenTransformProperties
---@field AnchoredPosition DrivenTransformProperties
---@field AnchoredPosition3D DrivenTransformProperties
---@field Scale DrivenTransformProperties
---@field AnchorMin DrivenTransformProperties
---@field AnchorMax DrivenTransformProperties
---@field Anchors DrivenTransformProperties
---@field SizeDelta DrivenTransformProperties
---@field Pivot DrivenTransformProperties
DrivenTransformProperties = {}

---@class DynamicGI
---@field indirectScale number
---@field updateThreshold number
---@field materialUpdateTimeSlice number
---@field synchronousMode boolean
---@field isConverged boolean
DynamicGI = {}
---@param renderer Renderer
---@param color Color
function DynamicGI.SetEmissive(renderer, color) end
---@param input number[]
function DynamicGI.SetEnvironmentData(input) end
function DynamicGI.UpdateEnvironment() end
---@param renderer Renderer
function DynamicGI.UpdateMaterials(renderer) end
---@param renderer Object
function DynamicGI.UpdateMaterials(renderer) end
---@param renderer Object
---@param x number
---@param y number
---@param width number
---@param height number
function DynamicGI.UpdateMaterials(renderer, x, y, width, height) end

---@class EarlyUpdate
EarlyUpdate = {}

---@class EarlyUpdate.PollPlayerConnection
EarlyUpdate.PollPlayerConnection = {}

---@class EarlyUpdate.ProfilerStartFrame
EarlyUpdate.ProfilerStartFrame = {}

---@class EarlyUpdate.PollHtcsPlayerConnection
EarlyUpdate.PollHtcsPlayerConnection = {}

---@class EarlyUpdate.GpuTimestamp
EarlyUpdate.GpuTimestamp = {}

---@class EarlyUpdate.AnalyticsCoreStatsUpdate
EarlyUpdate.AnalyticsCoreStatsUpdate = {}

---@class EarlyUpdate.UnityWebRequestUpdate
EarlyUpdate.UnityWebRequestUpdate = {}

---@class EarlyUpdate.UpdateStreamingManager
EarlyUpdate.UpdateStreamingManager = {}

---@class EarlyUpdate.ExecuteMainThreadJobs
EarlyUpdate.ExecuteMainThreadJobs = {}

---@class EarlyUpdate.ProcessMouseInWindow
EarlyUpdate.ProcessMouseInWindow = {}

---@class EarlyUpdate.ClearIntermediateRenderers
EarlyUpdate.ClearIntermediateRenderers = {}

---@class EarlyUpdate.ClearLines
EarlyUpdate.ClearLines = {}

---@class EarlyUpdate.PresentBeforeUpdate
EarlyUpdate.PresentBeforeUpdate = {}

---@class EarlyUpdate.ResetFrameStatsAfterPresent
EarlyUpdate.ResetFrameStatsAfterPresent = {}

---@class EarlyUpdate.UpdateAsyncReadbackManager
EarlyUpdate.UpdateAsyncReadbackManager = {}

---@class EarlyUpdate.UpdateTextureStreamingManager
EarlyUpdate.UpdateTextureStreamingManager = {}

---@class EarlyUpdate.UpdatePreloading
EarlyUpdate.UpdatePreloading = {}

---@class EarlyUpdate.RendererNotifyInvisible
EarlyUpdate.RendererNotifyInvisible = {}

---@class EarlyUpdate.PlayerCleanupCachedData
EarlyUpdate.PlayerCleanupCachedData = {}

---@class EarlyUpdate.UpdateMainGameViewRect
EarlyUpdate.UpdateMainGameViewRect = {}

---@class EarlyUpdate.UpdateCanvasRectTransform
EarlyUpdate.UpdateCanvasRectTransform = {}

---@class EarlyUpdate.UpdateInputManager
EarlyUpdate.UpdateInputManager = {}

---@class EarlyUpdate.ProcessRemoteInput
EarlyUpdate.ProcessRemoteInput = {}

---@class EarlyUpdate.XRUpdate
EarlyUpdate.XRUpdate = {}

---@class EarlyUpdate.ScriptRunDelayedStartupFrame
EarlyUpdate.ScriptRunDelayedStartupFrame = {}

---@class EarlyUpdate.UpdateKinect
EarlyUpdate.UpdateKinect = {}

---@class EarlyUpdate.DeliverIosPlatformEvents
EarlyUpdate.DeliverIosPlatformEvents = {}

---@class EarlyUpdate.DispatchEventQueueEvents
EarlyUpdate.DispatchEventQueueEvents = {}

---@class EarlyUpdate.PhysicsResetInterpolatedTransformPosition
EarlyUpdate.PhysicsResetInterpolatedTransformPosition = {}

---@class EarlyUpdate.SpriteAtlasManagerUpdate
EarlyUpdate.SpriteAtlasManagerUpdate = {}

---@class EarlyUpdate.TangoUpdate
EarlyUpdate.TangoUpdate = {}

---@class EarlyUpdate.ARCoreUpdate
EarlyUpdate.ARCoreUpdate = {}

---@class EarlyUpdate.PerformanceAnalyticsUpdate
EarlyUpdate.PerformanceAnalyticsUpdate = {}

---@class ExecuteAlways : Attribute
ExecuteAlways = {}

---@class ExecuteInEditMode : Attribute
ExecuteInEditMode = {}

---@class ExposedPropertyResolver
ExposedPropertyResolver = {}

---@class FastMemoryFlags
---@field None FastMemoryFlags
---@field SpillTop FastMemoryFlags
---@field SpillBottom FastMemoryFlags
FastMemoryFlags = {}

---@class FileReadType
---@field Sync FileReadType
---@field Async FileReadType
FileReadType = {}

---@class FilteringSettings
---@field defaultValue FilteringSettings
---@field renderQueueRange RenderQueueRange
---@field layerMask number
---@field renderingLayerMask number
---@field excludeMotionVectorObjects boolean
---@field sortingLayerRange SortingLayerRange
FilteringSettings = {}
---@param other FilteringSettings
---@return boolean
function FilteringSettings:Equals(other) end
---@param obj any
---@return boolean
function FilteringSettings:Equals(obj) end
---@return number
function FilteringSettings:GetHashCode() end

---@class FilterMode
---@field Point FilterMode
---@field Bilinear FilterMode
---@field Trilinear FilterMode
FilterMode = {}

---@class FixedUpdate
FixedUpdate = {}

---@class FixedUpdate.ClearLines
FixedUpdate.ClearLines = {}

---@class FixedUpdate.DirectorFixedSampleTime
FixedUpdate.DirectorFixedSampleTime = {}

---@class FixedUpdate.AudioFixedUpdate
FixedUpdate.AudioFixedUpdate = {}

---@class FixedUpdate.ScriptRunBehaviourFixedUpdate
FixedUpdate.ScriptRunBehaviourFixedUpdate = {}

---@class FixedUpdate.DirectorFixedUpdate
FixedUpdate.DirectorFixedUpdate = {}

---@class FixedUpdate.LegacyFixedAnimationUpdate
FixedUpdate.LegacyFixedAnimationUpdate = {}

---@class FixedUpdate.XRFixedUpdate
FixedUpdate.XRFixedUpdate = {}

---@class FixedUpdate.PhysicsFixedUpdate
FixedUpdate.PhysicsFixedUpdate = {}

---@class FixedUpdate.Physics2DFixedUpdate
FixedUpdate.Physics2DFixedUpdate = {}

---@class FixedUpdate.DirectorFixedUpdatePostPhysics
FixedUpdate.DirectorFixedUpdatePostPhysics = {}

---@class FixedUpdate.ScriptRunDelayedFixedFrameRate
FixedUpdate.ScriptRunDelayedFixedFrameRate = {}

---@class FixedUpdate.NewInputFixedUpdate
FixedUpdate.NewInputFixedUpdate = {}

---@class Flare : Object
Flare = {}

---@class FlareLayer : Behaviour
FlareLayer = {}

---@class FloatComparer
---@field s_ComparerWithDefaultTolerance FloatComparer
---@field kEpsilon number
FloatComparer = {}
---@param a number
---@param b number
---@return boolean
function FloatComparer:Equals(a, b) end
---@param obj number
---@return number
function FloatComparer:GetHashCode(obj) end
---@param expected number
---@param actual number
---@param error number
---@return boolean
function FloatComparer.AreEqual(expected, actual, error) end
---@param expected number
---@param actual number
---@param error number
---@return boolean
function FloatComparer.AreEqualRelative(expected, actual, error) end

---@class FogMode
---@field Linear FogMode
---@field Exponential FogMode
---@field ExponentialSquared FogMode
FogMode = {}

---@class ForcedCrashCategory
---@field AccessViolation ForcedCrashCategory
---@field FatalError ForcedCrashCategory
---@field Abort ForcedCrashCategory
---@field PureVirtualFunction ForcedCrashCategory
---@field MonoAbort ForcedCrashCategory
ForcedCrashCategory = {}

---@class FormatSwizzle
---@field FormatSwizzleR FormatSwizzle
---@field FormatSwizzleG FormatSwizzle
---@field FormatSwizzleB FormatSwizzle
---@field FormatSwizzleA FormatSwizzle
---@field FormatSwizzle0 FormatSwizzle
---@field FormatSwizzle1 FormatSwizzle
FormatSwizzle = {}

---@class FrameCapture
FrameCapture = {}
---@param dest FrameCaptureDestination
---@return boolean
function FrameCapture.IsDestinationSupported(dest) end
function FrameCapture.BeginCaptureToXcode() end
---@param path string
function FrameCapture.BeginCaptureToFile(path) end
function FrameCapture.EndCapture() end
function FrameCapture.CaptureNextFrameToXcode() end
---@param path string
function FrameCapture.CaptureNextFrameToFile(path) end

---@class FrameCaptureDestination
---@field DevTools FrameCaptureDestination
---@field GPUTraceDocument FrameCaptureDestination
FrameCaptureDestination = {}

---@class FrameData
---@field frameId UInt64
---@field deltaTime number
---@field weight number
---@field effectiveWeight number
---@field effectiveParentDelay number
---@field effectiveParentSpeed number
---@field effectiveSpeed number
---@field evaluationType FrameData.EvaluationType
---@field seekOccurred boolean
---@field timeLooped boolean
---@field timeHeld boolean
---@field output PlayableOutput
---@field effectivePlayState PlayState
FrameData = {}

---@class FrameData.EvaluationType
---@field Evaluate FrameData.EvaluationType
---@field Playback FrameData.EvaluationType
FrameData.EvaluationType = {}

---@class FrameTiming
---@field cpuTimePresentCalled UInt64
---@field cpuFrameTime number
---@field cpuTimeFrameComplete UInt64
---@field gpuFrameTime number
---@field heightScale number
---@field widthScale number
---@field syncInterval number
FrameTiming = {}

---@class FrameTimingManager
FrameTimingManager = {}
function FrameTimingManager.CaptureFrameTimings() end
---@param numFrames number
---@param timings FrameTiming[]
---@return number
function FrameTimingManager.GetLatestTimings(numFrames, timings) end
---@return number
function FrameTimingManager.GetVSyncsPerSecond() end
---@return UInt64
function FrameTimingManager.GetGpuTimerFrequency() end
---@return UInt64
function FrameTimingManager.GetCpuTimerFrequency() end

---@class FrustumPlanes
---@field left number
---@field right number
---@field bottom number
---@field top number
---@field zNear number
---@field zFar number
FrustumPlanes = {}

---@class FullScreenMode
---@field ExclusiveFullScreen FullScreenMode
---@field FullScreenWindow FullScreenMode
---@field MaximizedWindow FullScreenMode
---@field Windowed FullScreenMode
FullScreenMode = {}

---@class GameObject : Object
---@field transform Transform
---@field layer number
---@field active boolean
---@field activeSelf boolean
---@field activeInHierarchy boolean
---@field isStatic boolean
---@field tag string
---@field scene Scene
---@field sceneCullingMask UInt64
---@field gameObject GameObject
GameObject = {}
---@param type PrimitiveType
---@return GameObject
function GameObject.CreatePrimitive(type) end
---@return T
function GameObject:GetComponent() end
---@param type Type
---@return Component
function GameObject:GetComponent(type) end
---@param type string
---@return Component
function GameObject:GetComponent(type) end
---@param type Type
---@param includeInactive boolean
---@return Component
function GameObject:GetComponentInChildren(type, includeInactive) end
---@param type Type
---@return Component
function GameObject:GetComponentInChildren(type) end
---@return T
function GameObject:GetComponentInChildren() end
---@param includeInactive boolean
---@return T
function GameObject:GetComponentInChildren(includeInactive) end
---@param type Type
---@param includeInactive boolean
---@return Component
function GameObject:GetComponentInParent(type, includeInactive) end
---@param type Type
---@return Component
function GameObject:GetComponentInParent(type) end
---@return T
function GameObject:GetComponentInParent() end
---@param includeInactive boolean
---@return T
function GameObject:GetComponentInParent(includeInactive) end
---@param type Type
---@return Component[]
function GameObject:GetComponents(type) end
---@return T[]
function GameObject:GetComponents() end
---@param type Type
---@param results List_Component_
function GameObject:GetComponents(type, results) end
---@param results List_T_
function GameObject:GetComponents(results) end
---@param type Type
---@return Component[]
function GameObject:GetComponentsInChildren(type) end
---@param type Type
---@param includeInactive boolean
---@return Component[]
function GameObject:GetComponentsInChildren(type, includeInactive) end
---@param includeInactive boolean
---@return T[]
function GameObject:GetComponentsInChildren(includeInactive) end
---@param includeInactive boolean
---@param results List_T_
function GameObject:GetComponentsInChildren(includeInactive, results) end
---@return T[]
function GameObject:GetComponentsInChildren() end
---@param results List_T_
function GameObject:GetComponentsInChildren(results) end
---@param type Type
---@return Component[]
function GameObject:GetComponentsInParent(type) end
---@param type Type
---@param includeInactive boolean
---@return Component[]
function GameObject:GetComponentsInParent(type, includeInactive) end
---@param includeInactive boolean
---@param results List_T_
function GameObject:GetComponentsInParent(includeInactive, results) end
---@param includeInactive boolean
---@return T[]
function GameObject:GetComponentsInParent(includeInactive) end
---@return T[]
function GameObject:GetComponentsInParent() end
---@return boolean, T
function GameObject:TryGetComponent() end
---@param type Type
---@return boolean, Component
function GameObject:TryGetComponent(type) end
---@param tag string
---@return GameObject
function GameObject.FindWithTag(tag) end
---@param methodName string
---@param options SendMessageOptions
function GameObject:SendMessageUpwards(methodName, options) end
---@param methodName string
---@param options SendMessageOptions
function GameObject:SendMessage(methodName, options) end
---@param methodName string
---@param options SendMessageOptions
function GameObject:BroadcastMessage(methodName, options) end
---@param componentType Type
---@return Component
function GameObject:AddComponent(componentType) end
---@return T
function GameObject:AddComponent() end
---@param value boolean
function GameObject:SetActive(value) end
---@param state boolean
function GameObject:SetActiveRecursively(state) end
---@param tag string
---@return boolean
function GameObject:CompareTag(tag) end
---@param tag string
---@return GameObject
function GameObject.FindGameObjectWithTag(tag) end
---@param tag string
---@return GameObject[]
function GameObject.FindGameObjectsWithTag(tag) end
---@param methodName string
---@param value any
---@param options SendMessageOptions
function GameObject:SendMessageUpwards(methodName, value, options) end
---@param methodName string
---@param value any
function GameObject:SendMessageUpwards(methodName, value) end
---@param methodName string
function GameObject:SendMessageUpwards(methodName) end
---@param methodName string
---@param value any
---@param options SendMessageOptions
function GameObject:SendMessage(methodName, value, options) end
---@param methodName string
---@param value any
function GameObject:SendMessage(methodName, value) end
---@param methodName string
function GameObject:SendMessage(methodName) end
---@param methodName string
---@param parameter any
---@param options SendMessageOptions
function GameObject:BroadcastMessage(methodName, parameter, options) end
---@param methodName string
---@param parameter any
function GameObject:BroadcastMessage(methodName, parameter) end
---@param methodName string
function GameObject:BroadcastMessage(methodName) end
---@param name string
---@return GameObject
function GameObject.Find(name) end

---@class GeometryUtility
GeometryUtility = {}
---@param camera Camera
---@return Plane[]
function GeometryUtility.CalculateFrustumPlanes(camera) end
---@param worldToProjectionMatrix Matrix4x4
---@return Plane[]
function GeometryUtility.CalculateFrustumPlanes(worldToProjectionMatrix) end
---@param camera Camera
---@param planes Plane[]
function GeometryUtility.CalculateFrustumPlanes(camera, planes) end
---@param worldToProjectionMatrix Matrix4x4
---@param planes Plane[]
function GeometryUtility.CalculateFrustumPlanes(worldToProjectionMatrix, planes) end
---@param positions Vector3[]
---@param transform Matrix4x4
---@return Bounds
function GeometryUtility.CalculateBounds(positions, transform) end
---@param vertices Vector3[]
---@return boolean, Plane
function GeometryUtility.TryCreatePlaneFromPolygon(vertices) end
---@param planes Plane[]
---@param bounds Bounds
---@return boolean
function GeometryUtility.TestPlanesAABB(planes, bounds) end

---@class Gizmos
---@field color Color
---@field matrix Matrix4x4
---@field exposure Texture
---@field probeSize number
Gizmos = {}
---@param from Vector3
---@param to Vector3
function Gizmos.DrawLine(from, to) end
---@param center Vector3
---@param radius number
function Gizmos.DrawWireSphere(center, radius) end
---@param center Vector3
---@param radius number
function Gizmos.DrawSphere(center, radius) end
---@param center Vector3
---@param size Vector3
function Gizmos.DrawWireCube(center, size) end
---@param center Vector3
---@param size Vector3
function Gizmos.DrawCube(center, size) end
---@param mesh Mesh
---@param submeshIndex number
---@param position Vector3
---@param rotation Quaternion
---@param scale Vector3
function Gizmos.DrawMesh(mesh, submeshIndex, position, rotation, scale) end
---@param mesh Mesh
---@param submeshIndex number
---@param position Vector3
---@param rotation Quaternion
---@param scale Vector3
function Gizmos.DrawWireMesh(mesh, submeshIndex, position, rotation, scale) end
---@param center Vector3
---@param name string
---@param allowScaling boolean
function Gizmos.DrawIcon(center, name, allowScaling) end
---@param center Vector3
---@param name string
---@param allowScaling boolean
---@param tint Color
function Gizmos.DrawIcon(center, name, allowScaling, tint) end
---@param screenRect Rect
---@param texture Texture
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param mat Material
function Gizmos.DrawGUITexture(screenRect, texture, leftBorder, rightBorder, topBorder, bottomBorder, mat) end
---@param center Vector3
---@param fov number
---@param maxRange number
---@param minRange number
---@param aspect number
function Gizmos.DrawFrustum(center, fov, maxRange, minRange, aspect) end
---@param r Ray
function Gizmos.DrawRay(r) end
---@param from Vector3
---@param direction Vector3
function Gizmos.DrawRay(from, direction) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
function Gizmos.DrawMesh(mesh, position, rotation) end
---@param mesh Mesh
---@param position Vector3
function Gizmos.DrawMesh(mesh, position) end
---@param mesh Mesh
function Gizmos.DrawMesh(mesh) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param scale Vector3
function Gizmos.DrawMesh(mesh, position, rotation, scale) end
---@param mesh Mesh
---@param submeshIndex number
---@param position Vector3
---@param rotation Quaternion
function Gizmos.DrawMesh(mesh, submeshIndex, position, rotation) end
---@param mesh Mesh
---@param submeshIndex number
---@param position Vector3
function Gizmos.DrawMesh(mesh, submeshIndex, position) end
---@param mesh Mesh
---@param submeshIndex number
function Gizmos.DrawMesh(mesh, submeshIndex) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
function Gizmos.DrawWireMesh(mesh, position, rotation) end
---@param mesh Mesh
---@param position Vector3
function Gizmos.DrawWireMesh(mesh, position) end
---@param mesh Mesh
function Gizmos.DrawWireMesh(mesh) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param scale Vector3
function Gizmos.DrawWireMesh(mesh, position, rotation, scale) end
---@param mesh Mesh
---@param submeshIndex number
---@param position Vector3
---@param rotation Quaternion
function Gizmos.DrawWireMesh(mesh, submeshIndex, position, rotation) end
---@param mesh Mesh
---@param submeshIndex number
---@param position Vector3
function Gizmos.DrawWireMesh(mesh, submeshIndex, position) end
---@param mesh Mesh
---@param submeshIndex number
function Gizmos.DrawWireMesh(mesh, submeshIndex) end
---@param center Vector3
---@param name string
function Gizmos.DrawIcon(center, name) end
---@param screenRect Rect
---@param texture Texture
function Gizmos.DrawGUITexture(screenRect, texture) end
---@param screenRect Rect
---@param texture Texture
---@param mat Material
function Gizmos.DrawGUITexture(screenRect, texture, mat) end
---@param screenRect Rect
---@param texture Texture
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
function Gizmos.DrawGUITexture(screenRect, texture, leftBorder, rightBorder, topBorder, bottomBorder) end

---@class GizmoSubset
---@field PreImageEffects GizmoSubset
---@field PostImageEffects GizmoSubset
GizmoSubset = {}

---@class GL
---@field TRIANGLES number
---@field TRIANGLE_STRIP number
---@field QUADS number
---@field LINES number
---@field LINE_STRIP number
---@field wireframe boolean
---@field sRGBWrite boolean
---@field invertCulling boolean
---@field modelview Matrix4x4
GL = {}
---@param x number
---@param y number
---@param z number
function GL.Vertex3(x, y, z) end
---@param v Vector3
function GL.Vertex(v) end
---@param x number
---@param y number
---@param z number
function GL.TexCoord3(x, y, z) end
---@param v Vector3
function GL.TexCoord(v) end
---@param x number
---@param y number
function GL.TexCoord2(x, y) end
---@param unit number
---@param x number
---@param y number
---@param z number
function GL.MultiTexCoord3(unit, x, y, z) end
---@param unit number
---@param v Vector3
function GL.MultiTexCoord(unit, v) end
---@param unit number
---@param x number
---@param y number
function GL.MultiTexCoord2(unit, x, y) end
---@param c Color
function GL.Color(c) end
function GL.Flush() end
function GL.RenderTargetBarrier() end
---@param m Matrix4x4
function GL.MultMatrix(m) end
---@param eventID number
function GL.IssuePluginEvent(eventID) end
---@param revertBackFaces boolean
function GL.SetRevertBackfacing(revertBackFaces) end
function GL.PushMatrix() end
function GL.PopMatrix() end
function GL.LoadIdentity() end
function GL.LoadOrtho() end
function GL.LoadPixelMatrix() end
---@param mat Matrix4x4
function GL.LoadProjectionMatrix(mat) end
function GL.InvalidateState() end
---@param proj Matrix4x4
---@param renderIntoTexture boolean
---@return Matrix4x4
function GL.GetGPUProjectionMatrix(proj, renderIntoTexture) end
---@param left number
---@param right number
---@param bottom number
---@param top number
function GL.LoadPixelMatrix(left, right, bottom, top) end
---@param callback IntPtr
---@param eventID number
function GL.IssuePluginEvent(callback, eventID) end
---@param mode number
function GL.Begin(mode) end
function GL.End() end
---@param clearDepth boolean
---@param clearColor boolean
---@param backgroundColor Color
---@param depth number
function GL.Clear(clearDepth, clearColor, backgroundColor, depth) end
---@param clearDepth boolean
---@param clearColor boolean
---@param backgroundColor Color
function GL.Clear(clearDepth, clearColor, backgroundColor) end
---@param pixelRect Rect
function GL.Viewport(pixelRect) end
---@param clearDepth boolean
---@param camera Camera
function GL.ClearWithSkybox(clearDepth, camera) end

---@class GPUFence
---@field passed boolean
GPUFence = {}

---@class Gradient
---@field colorKeys GradientColorKey[]
---@field alphaKeys GradientAlphaKey[]
---@field mode GradientMode
Gradient = {}
---@param time number
---@return Color
function Gradient:Evaluate(time) end
---@param colorKeys GradientColorKey[]
---@param alphaKeys GradientAlphaKey[]
function Gradient:SetKeys(colorKeys, alphaKeys) end
---@param o any
---@return boolean
function Gradient:Equals(o) end
---@param other Gradient
---@return boolean
function Gradient:Equals(other) end
---@return number
function Gradient:GetHashCode() end

---@class GradientAlphaKey
---@field alpha number
---@field time number
GradientAlphaKey = {}

---@class GradientColorKey
---@field color Color
---@field time number
GradientColorKey = {}

---@class GradientMode
---@field Blend GradientMode
---@field Fixed GradientMode
GradientMode = {}

---@class GrammarRecognizer : PhraseRecognizer
---@field GrammarFilePath string
GrammarRecognizer = {}

---@class Graphics
---@field activeColorGamut ColorGamut
---@field activeTier GraphicsTier
---@field preserveFramebufferAlpha boolean
---@field minOpenGLESVersion OpenGLESVersion
---@field activeColorBuffer RenderBuffer
---@field activeDepthBuffer RenderBuffer
Graphics = {}
function Graphics.ClearRandomWriteTargets() end
---@param buffer CommandBuffer
function Graphics.ExecuteCommandBuffer(buffer) end
---@param buffer CommandBuffer
---@param queueType ComputeQueueType
function Graphics.ExecuteCommandBufferAsync(buffer, queueType) end
---@param rt RenderTexture
---@param mipLevel number
---@param face CubemapFace
---@param depthSlice number
function Graphics.SetRenderTarget(rt, mipLevel, face, depthSlice) end
---@param colorBuffer RenderBuffer
---@param depthBuffer RenderBuffer
---@param mipLevel number
---@param face CubemapFace
---@param depthSlice number
function Graphics.SetRenderTarget(colorBuffer, depthBuffer, mipLevel, face, depthSlice) end
---@param colorBuffers RenderBuffer[]
---@param depthBuffer RenderBuffer
function Graphics.SetRenderTarget(colorBuffers, depthBuffer) end
---@param setup RenderTargetSetup
function Graphics.SetRenderTarget(setup) end
---@param index number
---@param uav RenderTexture
function Graphics.SetRandomWriteTarget(index, uav) end
---@param index number
---@param uav ComputeBuffer
---@param preserveCounterValue boolean
function Graphics.SetRandomWriteTarget(index, uav, preserveCounterValue) end
---@param index number
---@param uav GraphicsBuffer
---@param preserveCounterValue boolean
function Graphics.SetRandomWriteTarget(index, uav, preserveCounterValue) end
---@param src Texture
---@param dst Texture
function Graphics.CopyTexture(src, dst) end
---@param src Texture
---@param srcElement number
---@param dst Texture
---@param dstElement number
function Graphics.CopyTexture(src, srcElement, dst, dstElement) end
---@param src Texture
---@param srcElement number
---@param srcMip number
---@param dst Texture
---@param dstElement number
---@param dstMip number
function Graphics.CopyTexture(src, srcElement, srcMip, dst, dstElement, dstMip) end
---@param src Texture
---@param srcElement number
---@param srcMip number
---@param srcX number
---@param srcY number
---@param srcWidth number
---@param srcHeight number
---@param dst Texture
---@param dstElement number
---@param dstMip number
---@param dstX number
---@param dstY number
function Graphics.CopyTexture(src, srcElement, srcMip, srcX, srcY, srcWidth, srcHeight, dst, dstElement, dstMip, dstX, dstY) end
---@param src Texture
---@param dst Texture
---@return boolean
function Graphics.ConvertTexture(src, dst) end
---@param src Texture
---@param srcElement number
---@param dst Texture
---@param dstElement number
---@return boolean
function Graphics.ConvertTexture(src, srcElement, dst, dstElement) end
---@param stage SynchronisationStage
---@return GraphicsFence
function Graphics.CreateAsyncGraphicsFence(stage) end
---@return GraphicsFence
function Graphics.CreateAsyncGraphicsFence() end
---@param fenceType GraphicsFenceType
---@param stage SynchronisationStageFlags
---@return GraphicsFence
function Graphics.CreateGraphicsFence(fenceType, stage) end
---@param fence GraphicsFence
function Graphics.WaitOnAsyncGraphicsFence(fence) end
---@param fence GraphicsFence
---@param stage SynchronisationStage
function Graphics.WaitOnAsyncGraphicsFence(fence, stage) end
---@param screenRect Rect
---@param texture Texture
---@param sourceRect Rect
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param color Color
---@param mat Material
---@param pass number
function Graphics.DrawTexture(screenRect, texture, sourceRect, leftBorder, rightBorder, topBorder, bottomBorder, color, mat, pass) end
---@param screenRect Rect
---@param texture Texture
---@param sourceRect Rect
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param mat Material
---@param pass number
function Graphics.DrawTexture(screenRect, texture, sourceRect, leftBorder, rightBorder, topBorder, bottomBorder, mat, pass) end
---@param screenRect Rect
---@param texture Texture
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param mat Material
---@param pass number
function Graphics.DrawTexture(screenRect, texture, leftBorder, rightBorder, topBorder, bottomBorder, mat, pass) end
---@param screenRect Rect
---@param texture Texture
---@param mat Material
---@param pass number
function Graphics.DrawTexture(screenRect, texture, mat, pass) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param materialIndex number
function Graphics.DrawMeshNow(mesh, position, rotation, materialIndex) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param materialIndex number
function Graphics.DrawMeshNow(mesh, matrix, materialIndex) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
function Graphics.DrawMeshNow(mesh, position, rotation) end
---@param mesh Mesh
---@param matrix Matrix4x4
function Graphics.DrawMeshNow(mesh, matrix) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows boolean
---@param receiveShadows boolean
---@param useLightProbes boolean
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, useLightProbes) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param probeAnchor Transform
---@param useLightProbes boolean
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, probeAnchor, useLightProbes) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows boolean
---@param receiveShadows boolean
---@param useLightProbes boolean
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, useLightProbes) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param probeAnchor Transform
---@param lightProbeUsage LightProbeUsage
---@param lightProbeProxyVolume LightProbeProxyVolume
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, probeAnchor, lightProbeUsage, lightProbeProxyVolume) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
---@param lightProbeProxyVolume LightProbeProxyVolume
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage, lightProbeProxyVolume) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
---@param lightProbeProxyVolume LightProbeProxyVolume
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage, lightProbeProxyVolume) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param bounds Bounds
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
---@param lightProbeProxyVolume LightProbeProxyVolume
function Graphics.DrawMeshInstancedProcedural(mesh, submeshIndex, material, bounds, count, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage, lightProbeProxyVolume) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param bounds Bounds
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
---@param lightProbeProxyVolume LightProbeProxyVolume
function Graphics.DrawMeshInstancedIndirect(mesh, submeshIndex, material, bounds, bufferWithArgs, argsOffset, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage, lightProbeProxyVolume) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param bounds Bounds
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
---@param lightProbeProxyVolume LightProbeProxyVolume
function Graphics.DrawMeshInstancedIndirect(mesh, submeshIndex, material, bounds, bufferWithArgs, argsOffset, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage, lightProbeProxyVolume) end
---@param topology MeshTopology
---@param vertexCount number
---@param instanceCount number
function Graphics.DrawProceduralNow(topology, vertexCount, instanceCount) end
---@param topology MeshTopology
---@param indexBuffer GraphicsBuffer
---@param indexCount number
---@param instanceCount number
function Graphics.DrawProceduralNow(topology, indexBuffer, indexCount, instanceCount) end
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
function Graphics.DrawProceduralIndirectNow(topology, bufferWithArgs, argsOffset) end
---@param topology MeshTopology
---@param indexBuffer GraphicsBuffer
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
function Graphics.DrawProceduralIndirectNow(topology, indexBuffer, bufferWithArgs, argsOffset) end
---@param topology MeshTopology
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
function Graphics.DrawProceduralIndirectNow(topology, bufferWithArgs, argsOffset) end
---@param topology MeshTopology
---@param indexBuffer GraphicsBuffer
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
function Graphics.DrawProceduralIndirectNow(topology, indexBuffer, bufferWithArgs, argsOffset) end
---@param material Material
---@param bounds Bounds
---@param topology MeshTopology
---@param vertexCount number
---@param instanceCount number
---@param camera Camera
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
function Graphics.DrawProcedural(material, bounds, topology, vertexCount, instanceCount, camera, properties, castShadows, receiveShadows, layer) end
---@param material Material
---@param bounds Bounds
---@param topology MeshTopology
---@param indexBuffer GraphicsBuffer
---@param indexCount number
---@param instanceCount number
---@param camera Camera
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
function Graphics.DrawProcedural(material, bounds, topology, indexBuffer, indexCount, instanceCount, camera, properties, castShadows, receiveShadows, layer) end
---@param material Material
---@param bounds Bounds
---@param topology MeshTopology
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param camera Camera
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
function Graphics.DrawProceduralIndirect(material, bounds, topology, bufferWithArgs, argsOffset, camera, properties, castShadows, receiveShadows, layer) end
---@param material Material
---@param bounds Bounds
---@param topology MeshTopology
---@param indexBuffer GraphicsBuffer
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param camera Camera
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
function Graphics.DrawProceduralIndirect(material, bounds, topology, indexBuffer, bufferWithArgs, argsOffset, camera, properties, castShadows, receiveShadows, layer) end
---@param source Texture
---@param dest RenderTexture
function Graphics.Blit(source, dest) end
---@param source Texture
---@param dest RenderTexture
---@param sourceDepthSlice number
---@param destDepthSlice number
function Graphics.Blit(source, dest, sourceDepthSlice, destDepthSlice) end
---@param source Texture
---@param dest RenderTexture
---@param scale Vector2
---@param offset Vector2
function Graphics.Blit(source, dest, scale, offset) end
---@param source Texture
---@param dest RenderTexture
---@param scale Vector2
---@param offset Vector2
---@param sourceDepthSlice number
---@param destDepthSlice number
function Graphics.Blit(source, dest, scale, offset, sourceDepthSlice, destDepthSlice) end
---@param source Texture
---@param dest RenderTexture
---@param mat Material
---@param pass number
function Graphics.Blit(source, dest, mat, pass) end
---@param source Texture
---@param dest RenderTexture
---@param mat Material
---@param pass number
---@param destDepthSlice number
function Graphics.Blit(source, dest, mat, pass, destDepthSlice) end
---@param source Texture
---@param dest RenderTexture
---@param mat Material
function Graphics.Blit(source, dest, mat) end
---@param source Texture
---@param mat Material
---@param pass number
function Graphics.Blit(source, mat, pass) end
---@param source Texture
---@param mat Material
---@param pass number
---@param destDepthSlice number
function Graphics.Blit(source, mat, pass, destDepthSlice) end
---@param source Texture
---@param mat Material
function Graphics.Blit(source, mat) end
---@param source Texture
---@param dest RenderTexture
---@param mat Material
---@param offsets Vector2[]
function Graphics.BlitMultiTap(source, dest, mat, offsets) end
---@param source Texture
---@param dest RenderTexture
---@param mat Material
---@param destDepthSlice number
---@param offsets Vector2[]
function Graphics.BlitMultiTap(source, dest, mat, destDepthSlice, offsets) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
function Graphics.DrawMesh(mesh, position, rotation, material, layer) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows boolean
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows boolean
---@param receiveShadows boolean
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows) end
---@param mesh Mesh
---@param position Vector3
---@param rotation Quaternion
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param probeAnchor Transform
function Graphics.DrawMesh(mesh, position, rotation, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, probeAnchor) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
function Graphics.DrawMesh(mesh, matrix, material, layer) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
function Graphics.DrawMesh(mesh, matrix, material, layer, camera) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows boolean
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows boolean
---@param receiveShadows boolean
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param probeAnchor Transform
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, probeAnchor) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param probeAnchor Transform
---@param useLightProbes boolean
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, probeAnchor, useLightProbes) end
---@param mesh Mesh
---@param matrix Matrix4x4
---@param material Material
---@param layer number
---@param camera Camera
---@param submeshIndex number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param probeAnchor Transform
---@param lightProbeUsage LightProbeUsage
function Graphics.DrawMesh(mesh, matrix, material, layer, camera, submeshIndex, properties, castShadows, receiveShadows, probeAnchor, lightProbeUsage) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties, castShadows) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties, castShadows, receiveShadows) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties, castShadows, receiveShadows, layer) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties, castShadows, receiveShadows, layer, camera) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices Matrix4x4[]
---@param count number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, count, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties, castShadows) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties, castShadows, receiveShadows) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties, castShadows, receiveShadows, layer) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties, castShadows, receiveShadows, layer, camera) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param matrices List_Matrix4x4_
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
function Graphics.DrawMeshInstanced(mesh, submeshIndex, material, matrices, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param bounds Bounds
---@param bufferWithArgs ComputeBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
function Graphics.DrawMeshInstancedIndirect(mesh, submeshIndex, material, bounds, bufferWithArgs, argsOffset, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage) end
---@param mesh Mesh
---@param submeshIndex number
---@param material Material
---@param bounds Bounds
---@param bufferWithArgs GraphicsBuffer
---@param argsOffset number
---@param properties MaterialPropertyBlock
---@param castShadows ShadowCastingMode
---@param receiveShadows boolean
---@param layer number
---@param camera Camera
---@param lightProbeUsage LightProbeUsage
function Graphics.DrawMeshInstancedIndirect(mesh, submeshIndex, material, bounds, bufferWithArgs, argsOffset, properties, castShadows, receiveShadows, layer, camera, lightProbeUsage) end
---@param screenRect Rect
---@param texture Texture
---@param sourceRect Rect
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param color Color
---@param mat Material
function Graphics.DrawTexture(screenRect, texture, sourceRect, leftBorder, rightBorder, topBorder, bottomBorder, color, mat) end
---@param screenRect Rect
---@param texture Texture
---@param sourceRect Rect
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param color Color
function Graphics.DrawTexture(screenRect, texture, sourceRect, leftBorder, rightBorder, topBorder, bottomBorder, color) end
---@param screenRect Rect
---@param texture Texture
---@param sourceRect Rect
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param mat Material
function Graphics.DrawTexture(screenRect, texture, sourceRect, leftBorder, rightBorder, topBorder, bottomBorder, mat) end
---@param screenRect Rect
---@param texture Texture
---@param sourceRect Rect
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
function Graphics.DrawTexture(screenRect, texture, sourceRect, leftBorder, rightBorder, topBorder, bottomBorder) end
---@param screenRect Rect
---@param texture Texture
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
---@param mat Material
function Graphics.DrawTexture(screenRect, texture, leftBorder, rightBorder, topBorder, bottomBorder, mat) end
---@param screenRect Rect
---@param texture Texture
---@param leftBorder number
---@param rightBorder number
---@param topBorder number
---@param bottomBorder number
function Graphics.DrawTexture(screenRect, texture, leftBorder, rightBorder, topBorder, bottomBorder) end
---@param screenRect Rect
---@param texture Texture
---@param mat Material
function Graphics.DrawTexture(screenRect, texture, mat) end
---@param screenRect Rect
---@param texture Texture
function Graphics.DrawTexture(screenRect, texture) end
---@param rt RenderTexture
function Graphics.SetRenderTarget(rt) end
---@param rt RenderTexture
---@param mipLevel number
function Graphics.SetRenderTarget(rt, mipLevel) end
---@param rt RenderTexture
---@param mipLevel number
---@param face CubemapFace
function Graphics.SetRenderTarget(rt, mipLevel, face) end
---@param colorBuffer RenderBuffer
---@param depthBuffer RenderBuffer
function Graphics.SetRenderTarget(colorBuffer, depthBuffer) end
---@param colorBuffer RenderBuffer
---@param depthBuffer RenderBuffer
---@param mipLevel number
function Graphics.SetRenderTarget(colorBuffer, depthBuffer, mipLevel) end
---@param colorBuffer RenderBuffer
---@param depthBuffer RenderBuffer
---@param mipLevel number
---@param face CubemapFace
function Graphics.SetRenderTarget(colorBuffer, depthBuffer, mipLevel, face) end
---@param index number
---@param uav ComputeBuffer
function Graphics.SetRandomWriteTarget(index, uav) end
---@param index number
---@param uav GraphicsBuffer
function Graphics.SetRandomWriteTarget(index, uav) end

---@class GraphicsBuffer
---@field count number
---@field stride number
GraphicsBuffer = {}
function GraphicsBuffer:Dispose() end
function GraphicsBuffer:Release() end
---@return boolean
function GraphicsBuffer:IsValid() end
---@param data Array
function GraphicsBuffer:SetData(data) end
---@param data List_T_
function GraphicsBuffer:SetData(data) end
---@param data NativeArray_T_
function GraphicsBuffer:SetData(data) end
---@param data Array
---@param managedBufferStartIndex number
---@param graphicsBufferStartIndex number
---@param count number
function GraphicsBuffer:SetData(data, managedBufferStartIndex, graphicsBufferStartIndex, count) end
---@param data List_T_
---@param managedBufferStartIndex number
---@param graphicsBufferStartIndex number
---@param count number
function GraphicsBuffer:SetData(data, managedBufferStartIndex, graphicsBufferStartIndex, count) end
---@param data NativeArray_T_
---@param nativeBufferStartIndex number
---@param graphicsBufferStartIndex number
---@param count number
function GraphicsBuffer:SetData(data, nativeBufferStartIndex, graphicsBufferStartIndex, count) end
---@param data Array
function GraphicsBuffer:GetData(data) end
---@param data Array
---@param managedBufferStartIndex number
---@param computeBufferStartIndex number
---@param count number
function GraphicsBuffer:GetData(data, managedBufferStartIndex, computeBufferStartIndex, count) end
---@return IntPtr
function GraphicsBuffer:GetNativeBufferPtr() end
---@param counterValue number
function GraphicsBuffer:SetCounterValue(counterValue) end
---@param src ComputeBuffer
---@param dst ComputeBuffer
---@param dstOffsetBytes number
function GraphicsBuffer.CopyCount(src, dst, dstOffsetBytes) end
---@param src GraphicsBuffer
---@param dst ComputeBuffer
---@param dstOffsetBytes number
function GraphicsBuffer.CopyCount(src, dst, dstOffsetBytes) end
---@param src ComputeBuffer
---@param dst GraphicsBuffer
---@param dstOffsetBytes number
function GraphicsBuffer.CopyCount(src, dst, dstOffsetBytes) end
---@param src GraphicsBuffer
---@param dst GraphicsBuffer
---@param dstOffsetBytes number
function GraphicsBuffer.CopyCount(src, dst, dstOffsetBytes) end

---@class GraphicsBuffer.Target
---@field Vertex GraphicsBuffer.Target
---@field Index GraphicsBuffer.Target
---@field Structured GraphicsBuffer.Target
---@field Raw GraphicsBuffer.Target
---@field Append GraphicsBuffer.Target
---@field Counter GraphicsBuffer.Target
---@field IndirectArguments GraphicsBuffer.Target
---@field Constant GraphicsBuffer.Target
GraphicsBuffer.Target = {}

---@class GraphicsDeviceType
---@field OpenGL2 GraphicsDeviceType
---@field Direct3D9 GraphicsDeviceType
---@field Direct3D11 GraphicsDeviceType
---@field PlayStation3 GraphicsDeviceType
---@field Null GraphicsDeviceType
---@field Xbox360 GraphicsDeviceType
---@field OpenGLES2 GraphicsDeviceType
---@field OpenGLES3 GraphicsDeviceType
---@field PlayStationVita GraphicsDeviceType
---@field PlayStation4 GraphicsDeviceType
---@field XboxOne GraphicsDeviceType
---@field PlayStationMobile GraphicsDeviceType
---@field Metal GraphicsDeviceType
---@field OpenGLCore GraphicsDeviceType
---@field Direct3D12 GraphicsDeviceType
---@field N3DS GraphicsDeviceType
---@field Vulkan GraphicsDeviceType
---@field Switch GraphicsDeviceType
---@field XboxOneD3D12 GraphicsDeviceType
---@field GameCoreXboxOne GraphicsDeviceType
---@field GameCoreScarlett GraphicsDeviceType
---@field GameCoreXboxSeries GraphicsDeviceType
---@field PlayStation5 GraphicsDeviceType
---@field PlayStation5NGGC GraphicsDeviceType
GraphicsDeviceType = {}

---@class GraphicsFence
---@field passed boolean
GraphicsFence = {}

---@class GraphicsFenceType
---@field AsyncQueueSynchronisation GraphicsFenceType
---@field CPUSynchronisation GraphicsFenceType
GraphicsFenceType = {}

---@class GraphicsSettings : Object
---@field transparencySortMode TransparencySortMode
---@field transparencySortAxis Vector3
---@field realtimeDirectRectangularAreaLights boolean
---@field lightsUseLinearIntensity boolean
---@field lightsUseColorTemperature boolean
---@field defaultRenderingLayerMask number
---@field useScriptableRenderPipelineBatching boolean
---@field logWhenShaderIsCompiled boolean
---@field disableBuiltinCustomRenderTextureUpdate boolean
---@field videoShadersIncludeMode VideoShadersIncludeMode
---@field currentRenderPipeline RenderPipelineAsset
---@field renderPipelineAsset RenderPipelineAsset
---@field defaultRenderPipeline RenderPipelineAsset
---@field allConfiguredRenderPipelines RenderPipelineAsset[]
GraphicsSettings = {}
---@param tier GraphicsTier
---@param defineHash BuiltinShaderDefine
---@return boolean
function GraphicsSettings.HasShaderDefine(tier, defineHash) end
---@param defineHash BuiltinShaderDefine
---@return boolean
function GraphicsSettings.HasShaderDefine(defineHash) end
---@return Object
function GraphicsSettings.GetGraphicsSettings() end
---@param type BuiltinShaderType
---@param mode BuiltinShaderMode
function GraphicsSettings.SetShaderMode(type, mode) end
---@param type BuiltinShaderType
---@return BuiltinShaderMode
function GraphicsSettings.GetShaderMode(type) end
---@param type BuiltinShaderType
---@param shader Shader
function GraphicsSettings.SetCustomShader(type, shader) end
---@param type BuiltinShaderType
---@return Shader
function GraphicsSettings.GetCustomShader(type) end

---@class GraphicsTier
---@field Tier1 GraphicsTier
---@field Tier2 GraphicsTier
---@field Tier3 GraphicsTier
GraphicsTier = {}

---@class Hash128
---@field isValid boolean
Hash128 = {}
---@param rhs Hash128
---@return number
function Hash128:CompareTo(rhs) end
---@return string
function Hash128:ToString() end
---@param hashString string
---@return Hash128
function Hash128.Parse(hashString) end
---@param data string
---@return Hash128
function Hash128.Compute(data) end
---@param data NativeArray_T_
---@return Hash128
function Hash128.Compute(data) end
---@param data NativeArray_T_
---@param start number
---@param count number
---@return Hash128
function Hash128.Compute(data, start, count) end
---@param data T[]
---@return Hash128
function Hash128.Compute(data) end
---@param data T[]
---@param start number
---@param count number
---@return Hash128
function Hash128.Compute(data, start, count) end
---@param data List_T_
---@return Hash128
function Hash128.Compute(data) end
---@param data List_T_
---@param start number
---@param count number
---@return Hash128
function Hash128.Compute(data, start, count) end
---@param val T
---@return Hash128
function Hash128.Compute(val) end
---@param val number
---@return Hash128
function Hash128.Compute(val) end
---@param data Void_
---@param size UInt64
---@return Hash128
function Hash128.Compute(data, size) end
---@param data string
function Hash128:Append(data) end
---@param data NativeArray_T_
function Hash128:Append(data) end
---@param data NativeArray_T_
---@param start number
---@param count number
function Hash128:Append(data, start, count) end
---@param data T[]
function Hash128:Append(data) end
---@param data T[]
---@param start number
---@param count number
function Hash128:Append(data, start, count) end
---@param data List_T_
function Hash128:Append(data) end
---@param data List_T_
---@param start number
---@param count number
function Hash128:Append(data, start, count) end
---@param val T
function Hash128:Append(val) end
---@param val number
function Hash128:Append(val) end
---@param data Void_
---@param size UInt64
function Hash128:Append(data, size) end
---@param obj any
---@return boolean
function Hash128:Equals(obj) end
---@param obj Hash128
---@return boolean
function Hash128:Equals(obj) end
---@return number
function Hash128:GetHashCode() end
---@param obj any
---@return number
function Hash128:CompareTo(obj) end

---@class HashUnsafeUtilities
HashUnsafeUtilities = {}
---@param data Void_
---@param dataSize UInt64
---@param hash1 UInt64_
---@param hash2 UInt64_
function HashUnsafeUtilities.ComputeHash128(data, dataSize, hash1, hash2) end
---@param data Void_
---@param dataSize UInt64
---@param hash Hash128_
function HashUnsafeUtilities.ComputeHash128(data, dataSize, hash) end

---@class HashUtilities
HashUtilities = {}
---@param inHash Hash128
---@param outHash Hash128
function HashUtilities.AppendHash(inHash, outHash) end
---@param value Matrix4x4
---@param hash Hash128
function HashUtilities.QuantisedMatrixHash(value, hash) end
---@param value Vector3
---@param hash Hash128
function HashUtilities.QuantisedVectorHash(value, hash) end
---@param value T
---@param hash Hash128
function HashUtilities.ComputeHash128(value, hash) end
---@param value number[]
---@param hash Hash128
function HashUtilities.ComputeHash128(value, hash) end

---@class HDRDisplaySupportFlags
---@field None HDRDisplaySupportFlags
---@field Supported HDRDisplaySupportFlags
---@field RuntimeSwitchable HDRDisplaySupportFlags
---@field AutomaticTonemapping HDRDisplaySupportFlags
HDRDisplaySupportFlags = {}

---@class HDROutputSettings
---@field displays HDROutputSettings[]
---@field main HDROutputSettings
---@field active boolean
---@field available boolean
---@field automaticHDRTonemapping boolean
---@field displayColorGamut ColorGamut
---@field format RenderTextureFormat
---@field graphicsFormat GraphicsFormat
---@field paperWhiteNits number
---@field maxFullFrameToneMapLuminance number
---@field maxToneMapLuminance number
---@field minToneMapLuminance number
---@field HDRModeChangeRequested boolean
HDROutputSettings = {}
---@param enabled boolean
function HDROutputSettings:RequestHDRModeChange(enabled) end
---@param paperWhite number
function HDROutputSettings.SetPaperWhiteInNits(paperWhite) end

---@class HideFlags
---@field None HideFlags
---@field HideInHierarchy HideFlags
---@field HideInInspector HideFlags
---@field DontSaveInEditor HideFlags
---@field NotEditable HideFlags
---@field DontSaveInBuild HideFlags
---@field DontUnloadUnusedAsset HideFlags
---@field DontSave HideFlags
---@field HideAndDontSave HideFlags
HideFlags = {}

---@class HideInInspector : Attribute
HideInInspector = {}

---@class HybridV2ShaderReflection
HybridV2ShaderReflection = {}
---@return number
function HybridV2ShaderReflection.GetDOTSReflectionVersionNumber() end
---@param shader Shader
---@return NativeArray_DOTSInstancingCbuffer_
function HybridV2ShaderReflection.GetDOTSInstancingCbuffers(shader) end
---@param shader Shader
---@return NativeArray_DOTSInstancingProperty_
function HybridV2ShaderReflection.GetDOTSInstancingProperties(shader) end

---@class IConnectionState
---@field connectedToTarget ConnectionTarget
---@field connectionName string
IConnectionState = {}

---@class IEditorPlayerConnection
IEditorPlayerConnection = {}
---@param messageId Guid
---@param callback UnityAction_MessageEventArgs_
function IEditorPlayerConnection:Register(messageId, callback) end
---@param messageId Guid
---@param callback UnityAction_MessageEventArgs_
function IEditorPlayerConnection:Unregister(messageId, callback) end
function IEditorPlayerConnection:DisconnectAll() end
---@param callback UnityAction_number_
function IEditorPlayerConnection:RegisterConnection(callback) end
---@param callback UnityAction_number_
function IEditorPlayerConnection:RegisterDisconnection(callback) end
---@param callback UnityAction_number_
function IEditorPlayerConnection:UnregisterConnection(callback) end
---@param callback UnityAction_number_
function IEditorPlayerConnection:UnregisterDisconnection(callback) end
---@param messageId Guid
---@param data number[]
function IEditorPlayerConnection:Send(messageId, data) end
---@param messageId Guid
---@param data number[]
---@return boolean
function IEditorPlayerConnection:TrySend(messageId, data) end

---@class IExposedPropertyTable
IExposedPropertyTable = {}
---@param id PropertyName
---@param value Object
function IExposedPropertyTable:SetReferenceValue(id, value) end
---@param id PropertyName
---@return Object, boolean
function IExposedPropertyTable:GetReferenceValue(id) end
---@param id PropertyName
function IExposedPropertyTable:ClearReferenceValue(id) end

---@class ILogger
---@field logHandler ILogHandler
---@field logEnabled boolean
---@field filterLogType LogType
ILogger = {}
---@param logType LogType
---@return boolean
function ILogger:IsLogTypeAllowed(logType) end
---@param logType LogType
---@param message any
function ILogger:Log(logType, message) end
---@param logType LogType
---@param message any
---@param context Object
function ILogger:Log(logType, message, context) end
---@param logType LogType
---@param tag string
---@param message any
function ILogger:Log(logType, tag, message) end
---@param logType LogType
---@param tag string
---@param message any
---@param context Object
function ILogger:Log(logType, tag, message, context) end
---@param message any
function ILogger:Log(message) end
---@param tag string
---@param message any
function ILogger:Log(tag, message) end
---@param tag string
---@param message any
---@param context Object
function ILogger:Log(tag, message, context) end
---@param tag string
---@param message any
function ILogger:LogWarning(tag, message) end
---@param tag string
---@param message any
---@param context Object
function ILogger:LogWarning(tag, message, context) end
---@param tag string
---@param message any
function ILogger:LogError(tag, message) end
---@param tag string
---@param message any
---@param context Object
function ILogger:LogError(tag, message, context) end
---@param logType LogType
---@param format string
---@param args any[]
function ILogger:LogFormat(logType, format, args) end
---@param exception Exception
function ILogger:LogException(exception) end

---@class ILogHandler
ILogHandler = {}
---@param logType LogType
---@param context Object
---@param format string
---@param args any[]
function ILogHandler:LogFormat(logType, context, format, args) end
---@param exception Exception
---@param context Object
function ILogHandler:LogException(exception, context) end

---@class ImageEffectAfterScale : Attribute
ImageEffectAfterScale = {}

---@class ImageEffectAllowedInSceneView : Attribute
ImageEffectAllowedInSceneView = {}

---@class ImageEffectOpaque : Attribute
ImageEffectOpaque = {}

---@class ImageEffectTransformsToLDR : Attribute
ImageEffectTransformsToLDR = {}

---@class ImageEffectUsesCommandBuffer : Attribute
ImageEffectUsesCommandBuffer = {}

---@class ImplicitUseKindFlags
---@field Default ImplicitUseKindFlags
---@field Access ImplicitUseKindFlags
---@field Assign ImplicitUseKindFlags
---@field InstantiatedWithFixedConstructorSignature ImplicitUseKindFlags
---@field InstantiatedNoFixedConstructorSignature ImplicitUseKindFlags
ImplicitUseKindFlags = {}

---@class ImplicitUseTargetFlags
---@field Default ImplicitUseTargetFlags
---@field Itself ImplicitUseTargetFlags
---@field Members ImplicitUseTargetFlags
---@field WithMembers ImplicitUseTargetFlags
ImplicitUseTargetFlags = {}

---@class IndexFormat
---@field UInt16 IndexFormat
---@field UInt32 IndexFormat
IndexFormat = {}

---@class Initialization
Initialization = {}

---@class Initialization.PlayerUpdateTime
Initialization.PlayerUpdateTime = {}

---@class Initialization.UpdateCameraMotionVectors
Initialization.UpdateCameraMotionVectors = {}

---@class Initialization.DirectorSampleTime
Initialization.DirectorSampleTime = {}

---@class Initialization.AsyncUploadTimeSlicedUpdate
Initialization.AsyncUploadTimeSlicedUpdate = {}

---@class Initialization.SynchronizeState
Initialization.SynchronizeState = {}

---@class Initialization.SynchronizeInputs
Initialization.SynchronizeInputs = {}

---@class Initialization.XREarlyUpdate
Initialization.XREarlyUpdate = {}

---@class INotification
---@field id PropertyName
INotification = {}

---@class INotificationReceiver
INotificationReceiver = {}
---@param origin Playable
---@param notification INotification
---@param context any
function INotificationReceiver:OnNotify(origin, notification, context) end

---@class IPlayable
IPlayable = {}
---@return PlayableHandle
function IPlayable:GetHandle() end

---@class IPlayableAsset
---@field duration number
---@field outputs IEnumerable_PlayableBinding_
IPlayableAsset = {}
---@param graph PlayableGraph
---@param owner GameObject
---@return Playable
function IPlayableAsset:CreatePlayable(graph, owner) end

---@class IPlayableBehaviour
IPlayableBehaviour = {}
---@param playable Playable
function IPlayableBehaviour:OnGraphStart(playable) end
---@param playable Playable
function IPlayableBehaviour:OnGraphStop(playable) end
---@param playable Playable
function IPlayableBehaviour:OnPlayableCreate(playable) end
---@param playable Playable
function IPlayableBehaviour:OnPlayableDestroy(playable) end
---@param playable Playable
---@param info FrameData
function IPlayableBehaviour:OnBehaviourPlay(playable, info) end
---@param playable Playable
---@param info FrameData
function IPlayableBehaviour:OnBehaviourPause(playable, info) end
---@param playable Playable
---@param info FrameData
function IPlayableBehaviour:PrepareFrame(playable, info) end
---@param playable Playable
---@param info FrameData
---@param playerData any
function IPlayableBehaviour:ProcessFrame(playable, info, playerData) end

---@class IPlayableOutput
IPlayableOutput = {}
---@return PlayableOutputHandle
function IPlayableOutput:GetHandle() end

---@class ISerializationCallbackReceiver
ISerializationCallbackReceiver = {}
function ISerializationCallbackReceiver:OnBeforeSerialize() end
function ISerializationCallbackReceiver:OnAfterDeserialize() end

---@class KeyCode
---@field None KeyCode
---@field Backspace KeyCode
---@field Delete KeyCode
---@field Tab KeyCode
---@field Clear KeyCode
---@field Return KeyCode
---@field Pause KeyCode
---@field Escape KeyCode
---@field Space KeyCode
---@field Keypad0 KeyCode
---@field Keypad1 KeyCode
---@field Keypad2 KeyCode
---@field Keypad3 KeyCode
---@field Keypad4 KeyCode
---@field Keypad5 KeyCode
---@field Keypad6 KeyCode
---@field Keypad7 KeyCode
---@field Keypad8 KeyCode
---@field Keypad9 KeyCode
---@field KeypadPeriod KeyCode
---@field KeypadDivide KeyCode
---@field KeypadMultiply KeyCode
---@field KeypadMinus KeyCode
---@field KeypadPlus KeyCode
---@field KeypadEnter KeyCode
---@field KeypadEquals KeyCode
---@field UpArrow KeyCode
---@field DownArrow KeyCode
---@field RightArrow KeyCode
---@field LeftArrow KeyCode
---@field Insert KeyCode
---@field Home KeyCode
---@field End KeyCode
---@field PageUp KeyCode
---@field PageDown KeyCode
---@field F1 KeyCode
---@field F2 KeyCode
---@field F3 KeyCode
---@field F4 KeyCode
---@field F5 KeyCode
---@field F6 KeyCode
---@field F7 KeyCode
---@field F8 KeyCode
---@field F9 KeyCode
---@field F10 KeyCode
---@field F11 KeyCode
---@field F12 KeyCode
---@field F13 KeyCode
---@field F14 KeyCode
---@field F15 KeyCode
---@field Alpha0 KeyCode
---@field Alpha1 KeyCode
---@field Alpha2 KeyCode
---@field Alpha3 KeyCode
---@field Alpha4 KeyCode
---@field Alpha5 KeyCode
---@field Alpha6 KeyCode
---@field Alpha7 KeyCode
---@field Alpha8 KeyCode
---@field Alpha9 KeyCode
---@field Exclaim KeyCode
---@field DoubleQuote KeyCode
---@field Hash KeyCode
---@field Dollar KeyCode
---@field Percent KeyCode
---@field Ampersand KeyCode
---@field Quote KeyCode
---@field LeftParen KeyCode
---@field RightParen KeyCode
---@field Asterisk KeyCode
---@field Plus KeyCode
---@field Comma KeyCode
---@field Minus KeyCode
---@field Period KeyCode
---@field Slash KeyCode
---@field Colon KeyCode
---@field Semicolon KeyCode
---@field Less KeyCode
---@field Equals KeyCode
---@field Greater KeyCode
---@field Question KeyCode
---@field At KeyCode
---@field LeftBracket KeyCode
---@field Backslash KeyCode
---@field RightBracket KeyCode
---@field Caret KeyCode
---@field Underscore KeyCode
---@field BackQuote KeyCode
---@field A KeyCode
---@field B KeyCode
---@field C KeyCode
---@field D KeyCode
---@field E KeyCode
---@field F KeyCode
---@field G KeyCode
---@field H KeyCode
---@field I KeyCode
---@field J KeyCode
---@field K KeyCode
---@field L KeyCode
---@field M KeyCode
---@field N KeyCode
---@field O KeyCode
---@field P KeyCode
---@field Q KeyCode
---@field R KeyCode
---@field S KeyCode
---@field T KeyCode
---@field U KeyCode
---@field V KeyCode
---@field W KeyCode
---@field X KeyCode
---@field Y KeyCode
---@field Z KeyCode
---@field LeftCurlyBracket KeyCode
---@field Pipe KeyCode
---@field RightCurlyBracket KeyCode
---@field Tilde KeyCode
---@field Numlock KeyCode
---@field CapsLock KeyCode
---@field ScrollLock KeyCode
---@field RightShift KeyCode
---@field LeftShift KeyCode
---@field RightControl KeyCode
---@field LeftControl KeyCode
---@field RightAlt KeyCode
---@field LeftAlt KeyCode
---@field LeftCommand KeyCode
---@field LeftApple KeyCode
---@field LeftWindows KeyCode
---@field RightCommand KeyCode
---@field RightApple KeyCode
---@field RightWindows KeyCode
---@field AltGr KeyCode
---@field Help KeyCode
---@field Print KeyCode
---@field SysReq KeyCode
---@field Break KeyCode
---@field Menu KeyCode
---@field Mouse0 KeyCode
---@field Mouse1 KeyCode
---@field Mouse2 KeyCode
---@field Mouse3 KeyCode
---@field Mouse4 KeyCode
---@field Mouse5 KeyCode
---@field Mouse6 KeyCode
---@field JoystickButton0 KeyCode
---@field JoystickButton1 KeyCode
---@field JoystickButton2 KeyCode
---@field JoystickButton3 KeyCode
---@field JoystickButton4 KeyCode
---@field JoystickButton5 KeyCode
---@field JoystickButton6 KeyCode
---@field JoystickButton7 KeyCode
---@field JoystickButton8 KeyCode
---@field JoystickButton9 KeyCode
---@field JoystickButton10 KeyCode
---@field JoystickButton11 KeyCode
---@field JoystickButton12 KeyCode
---@field JoystickButton13 KeyCode
---@field JoystickButton14 KeyCode
---@field JoystickButton15 KeyCode
---@field JoystickButton16 KeyCode
---@field JoystickButton17 KeyCode
---@field JoystickButton18 KeyCode
---@field JoystickButton19 KeyCode
---@field Joystick1Button0 KeyCode
---@field Joystick1Button1 KeyCode
---@field Joystick1Button2 KeyCode
---@field Joystick1Button3 KeyCode
---@field Joystick1Button4 KeyCode
---@field Joystick1Button5 KeyCode
---@field Joystick1Button6 KeyCode
---@field Joystick1Button7 KeyCode
---@field Joystick1Button8 KeyCode
---@field Joystick1Button9 KeyCode
---@field Joystick1Button10 KeyCode
---@field Joystick1Button11 KeyCode
---@field Joystick1Button12 KeyCode
---@field Joystick1Button13 KeyCode
---@field Joystick1Button14 KeyCode
---@field Joystick1Button15 KeyCode
---@field Joystick1Button16 KeyCode
---@field Joystick1Button17 KeyCode
---@field Joystick1Button18 KeyCode
---@field Joystick1Button19 KeyCode
---@field Joystick2Button0 KeyCode
---@field Joystick2Button1 KeyCode
---@field Joystick2Button2 KeyCode
---@field Joystick2Button3 KeyCode
---@field Joystick2Button4 KeyCode
---@field Joystick2Button5 KeyCode
---@field Joystick2Button6 KeyCode
---@field Joystick2Button7 KeyCode
---@field Joystick2Button8 KeyCode
---@field Joystick2Button9 KeyCode
---@field Joystick2Button10 KeyCode
---@field Joystick2Button11 KeyCode
---@field Joystick2Button12 KeyCode
---@field Joystick2Button13 KeyCode
---@field Joystick2Button14 KeyCode
---@field Joystick2Button15 KeyCode
---@field Joystick2Button16 KeyCode
---@field Joystick2Button17 KeyCode
---@field Joystick2Button18 KeyCode
---@field Joystick2Button19 KeyCode
---@field Joystick3Button0 KeyCode
---@field Joystick3Button1 KeyCode
---@field Joystick3Button2 KeyCode
---@field Joystick3Button3 KeyCode
---@field Joystick3Button4 KeyCode
---@field Joystick3Button5 KeyCode
---@field Joystick3Button6 KeyCode
---@field Joystick3Button7 KeyCode
---@field Joystick3Button8 KeyCode
---@field Joystick3Button9 KeyCode
---@field Joystick3Button10 KeyCode
---@field Joystick3Button11 KeyCode
---@field Joystick3Button12 KeyCode
---@field Joystick3Button13 KeyCode
---@field Joystick3Button14 KeyCode
---@field Joystick3Button15 KeyCode
---@field Joystick3Button16 KeyCode
---@field Joystick3Button17 KeyCode
---@field Joystick3Button18 KeyCode
---@field Joystick3Button19 KeyCode
---@field Joystick4Button0 KeyCode
---@field Joystick4Button1 KeyCode
---@field Joystick4Button2 KeyCode
---@field Joystick4Button3 KeyCode
---@field Joystick4Button4 KeyCode
---@field Joystick4Button5 KeyCode
---@field Joystick4Button6 KeyCode
---@field Joystick4Button7 KeyCode
---@field Joystick4Button8 KeyCode
---@field Joystick4Button9 KeyCode
---@field Joystick4Button10 KeyCode
---@field Joystick4Button11 KeyCode
---@field Joystick4Button12 KeyCode
---@field Joystick4Button13 KeyCode
---@field Joystick4Button14 KeyCode
---@field Joystick4Button15 KeyCode
---@field Joystick4Button16 KeyCode
---@field Joystick4Button17 KeyCode
---@field Joystick4Button18 KeyCode
---@field Joystick4Button19 KeyCode
---@field Joystick5Button0 KeyCode
---@field Joystick5Button1 KeyCode
---@field Joystick5Button2 KeyCode
---@field Joystick5Button3 KeyCode
---@field Joystick5Button4 KeyCode
---@field Joystick5Button5 KeyCode
---@field Joystick5Button6 KeyCode
---@field Joystick5Button7 KeyCode
---@field Joystick5Button8 KeyCode
---@field Joystick5Button9 KeyCode
---@field Joystick5Button10 KeyCode
---@field Joystick5Button11 KeyCode
---@field Joystick5Button12 KeyCode
---@field Joystick5Button13 KeyCode
---@field Joystick5Button14 KeyCode
---@field Joystick5Button15 KeyCode
---@field Joystick5Button16 KeyCode
---@field Joystick5Button17 KeyCode
---@field Joystick5Button18 KeyCode
---@field Joystick5Button19 KeyCode
---@field Joystick6Button0 KeyCode
---@field Joystick6Button1 KeyCode
---@field Joystick6Button2 KeyCode
---@field Joystick6Button3 KeyCode
---@field Joystick6Button4 KeyCode
---@field Joystick6Button5 KeyCode
---@field Joystick6Button6 KeyCode
---@field Joystick6Button7 KeyCode
---@field Joystick6Button8 KeyCode
---@field Joystick6Button9 KeyCode
---@field Joystick6Button10 KeyCode
---@field Joystick6Button11 KeyCode
---@field Joystick6Button12 KeyCode
---@field Joystick6Button13 KeyCode
---@field Joystick6Button14 KeyCode
---@field Joystick6Button15 KeyCode
---@field Joystick6Button16 KeyCode
---@field Joystick6Button17 KeyCode
---@field Joystick6Button18 KeyCode
---@field Joystick6Button19 KeyCode
---@field Joystick7Button0 KeyCode
---@field Joystick7Button1 KeyCode
---@field Joystick7Button2 KeyCode
---@field Joystick7Button3 KeyCode
---@field Joystick7Button4 KeyCode
---@field Joystick7Button5 KeyCode
---@field Joystick7Button6 KeyCode
---@field Joystick7Button7 KeyCode
---@field Joystick7Button8 KeyCode
---@field Joystick7Button9 KeyCode
---@field Joystick7Button10 KeyCode
---@field Joystick7Button11 KeyCode
---@field Joystick7Button12 KeyCode
---@field Joystick7Button13 KeyCode
---@field Joystick7Button14 KeyCode
---@field Joystick7Button15 KeyCode
---@field Joystick7Button16 KeyCode
---@field Joystick7Button17 KeyCode
---@field Joystick7Button18 KeyCode
---@field Joystick7Button19 KeyCode
---@field Joystick8Button0 KeyCode
---@field Joystick8Button1 KeyCode
---@field Joystick8Button2 KeyCode
---@field Joystick8Button3 KeyCode
---@field Joystick8Button4 KeyCode
---@field Joystick8Button5 KeyCode
---@field Joystick8Button6 KeyCode
---@field Joystick8Button7 KeyCode
---@field Joystick8Button8 KeyCode
---@field Joystick8Button9 KeyCode
---@field Joystick8Button10 KeyCode
---@field Joystick8Button11 KeyCode
---@field Joystick8Button12 KeyCode
---@field Joystick8Button13 KeyCode
---@field Joystick8Button14 KeyCode
---@field Joystick8Button15 KeyCode
---@field Joystick8Button16 KeyCode
---@field Joystick8Button17 KeyCode
---@field Joystick8Button18 KeyCode
---@field Joystick8Button19 KeyCode
KeyCode = {}

---@class Keyframe
---@field time number
---@field value number
---@field inTangent number
---@field outTangent number
---@field inWeight number
---@field outWeight number
---@field weightedMode WeightedMode
---@field tangentMode number
Keyframe = {}

---@class KeywordRecognizer : PhraseRecognizer
---@field Keywords IEnumerable_string_
KeywordRecognizer = {}

---@class LayerMask
---@field value number
LayerMask = {}
---@param layer number
---@return string
function LayerMask.LayerToName(layer) end
---@param layerName string
---@return number
function LayerMask.NameToLayer(layerName) end
---@param layerNames string[]
---@return number
function LayerMask.GetMask(layerNames) end

---@class LensFlare : Behaviour
---@field brightness number
---@field fadeSpeed number
---@field color Color
---@field flare Flare
LensFlare = {}

---@class Light : Behaviour
---@field type LightType
---@field shape LightShape
---@field spotAngle number
---@field innerSpotAngle number
---@field color Color
---@field colorTemperature number
---@field useColorTemperature boolean
---@field intensity number
---@field bounceIntensity number
---@field useBoundingSphereOverride boolean
---@field boundingSphereOverride Vector4
---@field useViewFrustumForShadowCasterCull boolean
---@field shadowCustomResolution number
---@field shadowBias number
---@field shadowNormalBias number
---@field shadowNearPlane number
---@field useShadowMatrixOverride boolean
---@field shadowMatrixOverride Matrix4x4
---@field range number
---@field flare Flare
---@field bakingOutput LightBakingOutput
---@field cullingMask number
---@field renderingLayerMask number
---@field lightShadowCasterMode LightShadowCasterMode
---@field shadows LightShadows
---@field shadowStrength number
---@field shadowResolution LightShadowResolution
---@field shadowSoftness number
---@field shadowSoftnessFade number
---@field layerShadowCullDistances number[]
---@field cookieSize number
---@field cookie Texture
---@field renderMode LightRenderMode
---@field bakedIndex number
---@field commandBufferCount number
---@field pixelLightCount number
---@field shadowConstantBias number
---@field shadowObjectSizeBias number
---@field attenuate boolean
Light = {}
function Light:Reset() end
---@param evt LightEvent
---@param buffer CommandBuffer
function Light:AddCommandBuffer(evt, buffer) end
---@param evt LightEvent
---@param buffer CommandBuffer
---@param shadowPassMask ShadowMapPass
function Light:AddCommandBuffer(evt, buffer, shadowPassMask) end
---@param evt LightEvent
---@param buffer CommandBuffer
---@param queueType ComputeQueueType
function Light:AddCommandBufferAsync(evt, buffer, queueType) end
---@param evt LightEvent
---@param buffer CommandBuffer
---@param shadowPassMask ShadowMapPass
---@param queueType ComputeQueueType
function Light:AddCommandBufferAsync(evt, buffer, shadowPassMask, queueType) end
---@param evt LightEvent
---@param buffer CommandBuffer
function Light:RemoveCommandBuffer(evt, buffer) end
---@param evt LightEvent
function Light:RemoveCommandBuffers(evt) end
function Light:RemoveAllCommandBuffers() end
---@param evt LightEvent
---@return CommandBuffer[]
function Light:GetCommandBuffers(evt) end
---@param type LightType
---@param layer number
---@return Light[]
function Light.GetLights(type, layer) end

---@class LightBakingOutput
---@field probeOcclusionLightIndex number
---@field occlusionMaskChannel number
---@field lightmapBakeType LightmapBakeType
---@field mixedLightingMode MixedLightingMode
---@field isBaked boolean
LightBakingOutput = {}

---@class LightEvent
---@field BeforeShadowMap LightEvent
---@field AfterShadowMap LightEvent
---@field BeforeScreenspaceMask LightEvent
---@field AfterScreenspaceMask LightEvent
---@field BeforeShadowMapPass LightEvent
---@field AfterShadowMapPass LightEvent
LightEvent = {}

---@class LightingSettings : Object
---@field bakedGI boolean
---@field realtimeGI boolean
---@field realtimeEnvironmentLighting boolean
LightingSettings = {}

---@class LightmapBakeType
---@field Realtime LightmapBakeType
---@field Baked LightmapBakeType
---@field Mixed LightmapBakeType
LightmapBakeType = {}

---@class LightmapData
---@field lightmapLight Texture2D
---@field lightmapColor Texture2D
---@field lightmapDir Texture2D
---@field shadowMask Texture2D
LightmapData = {}

---@class LightmapSettings : Object
---@field lightmaps LightmapData[]
---@field lightmapsMode LightmapsMode
---@field lightProbes LightProbes
---@field lightmapsModeLegacy LightmapsModeLegacy
---@field bakedColorSpace ColorSpace
LightmapSettings = {}

---@class LightmapsMode
---@field NonDirectional LightmapsMode
---@field CombinedDirectional LightmapsMode
LightmapsMode = {}

---@class LightmapsModeLegacy
---@field Single LightmapsModeLegacy
---@field Dual LightmapsModeLegacy
---@field Directional LightmapsModeLegacy
LightmapsModeLegacy = {}

---@class LightProbeGroup : Behaviour
---@field probePositions Vector3[]
LightProbeGroup = {}

---@class LightProbeProxyVolume : Behaviour
---@field isFeatureSupported boolean
---@field boundsGlobal Bounds
---@field sizeCustom Vector3
---@field originCustom Vector3
---@field probeDensity number
---@field gridResolutionX number
---@field gridResolutionY number
---@field gridResolutionZ number
---@field boundingBoxMode LightProbeProxyVolume.BoundingBoxMode
---@field resolutionMode LightProbeProxyVolume.ResolutionMode
---@field probePositionMode LightProbeProxyVolume.ProbePositionMode
---@field refreshMode LightProbeProxyVolume.RefreshMode
---@field qualityMode LightProbeProxyVolume.QualityMode
---@field dataFormat LightProbeProxyVolume.DataFormat
LightProbeProxyVolume = {}
function LightProbeProxyVolume:Update() end

---@class LightProbeProxyVolume.ResolutionMode
---@field Automatic LightProbeProxyVolume.ResolutionMode
---@field Custom LightProbeProxyVolume.ResolutionMode
LightProbeProxyVolume.ResolutionMode = {}

---@class LightProbeProxyVolume.BoundingBoxMode
---@field AutomaticLocal LightProbeProxyVolume.BoundingBoxMode
---@field AutomaticWorld LightProbeProxyVolume.BoundingBoxMode
---@field Custom LightProbeProxyVolume.BoundingBoxMode
LightProbeProxyVolume.BoundingBoxMode = {}

---@class LightProbeProxyVolume.ProbePositionMode
---@field CellCorner LightProbeProxyVolume.ProbePositionMode
---@field CellCenter LightProbeProxyVolume.ProbePositionMode
LightProbeProxyVolume.ProbePositionMode = {}

---@class LightProbeProxyVolume.RefreshMode
---@field Automatic LightProbeProxyVolume.RefreshMode
---@field EveryFrame LightProbeProxyVolume.RefreshMode
---@field ViaScripting LightProbeProxyVolume.RefreshMode
LightProbeProxyVolume.RefreshMode = {}

---@class LightProbeProxyVolume.QualityMode
---@field Low LightProbeProxyVolume.QualityMode
---@field Normal LightProbeProxyVolume.QualityMode
LightProbeProxyVolume.QualityMode = {}

---@class LightProbeProxyVolume.DataFormat
---@field HalfFloat LightProbeProxyVolume.DataFormat
---@field Float LightProbeProxyVolume.DataFormat
LightProbeProxyVolume.DataFormat = {}

---@class LightProbes : Object
---@field positions Vector3[]
---@field bakedProbes SphericalHarmonicsL2[]
---@field count number
---@field cellCount number
---@field coefficients number[]
LightProbes = {}
function LightProbes.Tetrahedralize() end
function LightProbes.TetrahedralizeAsync() end
---@param position Vector3
---@param renderer Renderer
---@return SphericalHarmonicsL2
function LightProbes.GetInterpolatedProbe(position, renderer) end
---@param positions Vector3[]
---@param lightProbes SphericalHarmonicsL2[]
---@param occlusionProbes Vector4[]
function LightProbes.CalculateInterpolatedLightAndOcclusionProbes(positions, lightProbes, occlusionProbes) end
---@param positions List_Vector3_
---@param lightProbes List_SphericalHarmonicsL2_
---@param occlusionProbes List_Vector4_
function LightProbes.CalculateInterpolatedLightAndOcclusionProbes(positions, lightProbes, occlusionProbes) end
---@param position Vector3
---@param renderer Renderer
---@param coefficients number[]
function LightProbes:GetInterpolatedLightProbe(position, renderer, coefficients) end

---@class LightProbeUsage
---@field Off LightProbeUsage
---@field BlendProbes LightProbeUsage
---@field UseProxyVolume LightProbeUsage
---@field CustomProvided LightProbeUsage
LightProbeUsage = {}

---@class LightRenderMode
---@field Auto LightRenderMode
---@field ForcePixel LightRenderMode
---@field ForceVertex LightRenderMode
LightRenderMode = {}

---@class LightShadowCasterMode
---@field Default LightShadowCasterMode
---@field NonLightmappedOnly LightShadowCasterMode
---@field Everything LightShadowCasterMode
LightShadowCasterMode = {}

---@class LightShadowResolution
---@field FromQualitySettings LightShadowResolution
---@field Low LightShadowResolution
---@field Medium LightShadowResolution
---@field High LightShadowResolution
---@field VeryHigh LightShadowResolution
LightShadowResolution = {}

---@class LightShadows
---@field None LightShadows
---@field Hard LightShadows
---@field Soft LightShadows
LightShadows = {}

---@class LightShape
---@field Cone LightShape
---@field Pyramid LightShape
---@field Box LightShape
LightShape = {}

---@class LightType
---@field Spot LightType
---@field Directional LightType
---@field Point LightType
---@field Area LightType
---@field Rectangle LightType
---@field Disc LightType
LightType = {}

---@class LineAlignment
---@field View LineAlignment
---@field Local LineAlignment
---@field TransformZ LineAlignment
LineAlignment = {}

---@class LineRenderer : Renderer
---@field numPositions number
---@field startWidth number
---@field endWidth number
---@field widthMultiplier number
---@field numCornerVertices number
---@field numCapVertices number
---@field useWorldSpace boolean
---@field loop boolean
---@field startColor Color
---@field endColor Color
---@field positionCount number
---@field shadowBias number
---@field generateLightingData boolean
---@field textureMode LineTextureMode
---@field alignment LineAlignment
---@field widthCurve AnimationCurve
---@field colorGradient Gradient
LineRenderer = {}
---@param start number
---@param end_ number
function LineRenderer:SetWidth(start, end_) end
---@param start Color
---@param end_ Color
function LineRenderer:SetColors(start, end_) end
---@param count number
function LineRenderer:SetVertexCount(count) end
---@param index number
---@param position Vector3
function LineRenderer:SetPosition(index, position) end
---@param index number
---@return Vector3
function LineRenderer:GetPosition(index) end
---@param tolerance number
function LineRenderer:Simplify(tolerance) end
---@param mesh Mesh
---@param useTransform boolean
function LineRenderer:BakeMesh(mesh, useTransform) end
---@param mesh Mesh
---@param camera Camera
---@param useTransform boolean
function LineRenderer:BakeMesh(mesh, camera, useTransform) end
---@return number, Vector3[]
function LineRenderer:GetPositions() end
---@param positions Vector3[]
function LineRenderer:SetPositions(positions) end
---@param positions NativeArray_Vector3_
function LineRenderer:SetPositions(positions) end
---@param positions NativeSlice_Vector3_
function LineRenderer:SetPositions(positions) end
---@return number, NativeArray_Vector3_
function LineRenderer:GetPositions() end
---@return number, NativeSlice_Vector3_
function LineRenderer:GetPositions() end

---@class LineTextureMode
---@field Stretch LineTextureMode
---@field Tile LineTextureMode
---@field DistributePerSegment LineTextureMode
---@field RepeatPerSegment LineTextureMode
LineTextureMode = {}

---@class LineUtility
LineUtility = {}
---@param points List_Vector3_
---@param tolerance number
---@param pointsToKeep List_number_
function LineUtility.Simplify(points, tolerance, pointsToKeep) end
---@param points List_Vector3_
---@param tolerance number
---@param simplifiedPoints List_Vector3_
function LineUtility.Simplify(points, tolerance, simplifiedPoints) end
---@param points List_Vector2_
---@param tolerance number
---@param pointsToKeep List_number_
function LineUtility.Simplify(points, tolerance, pointsToKeep) end
---@param points List_Vector2_
---@param tolerance number
---@param simplifiedPoints List_Vector2_
function LineUtility.Simplify(points, tolerance, simplifiedPoints) end

---@class LoadSceneMode
---@field Single LoadSceneMode
---@field Additive LoadSceneMode
LoadSceneMode = {}

---@class LoadSceneParameters
---@field loadSceneMode LoadSceneMode
---@field localPhysicsMode LocalPhysicsMode
LoadSceneParameters = {}

---@class LocalPhysicsMode
---@field None LocalPhysicsMode
---@field Physics2D LocalPhysicsMode
---@field Physics3D LocalPhysicsMode
LocalPhysicsMode = {}

---@class LOD
---@field screenRelativeTransitionHeight number
---@field fadeTransitionWidth number
---@field renderers Renderer[]
LOD = {}

---@class LODFadeMode
---@field None LODFadeMode
---@field CrossFade LODFadeMode
---@field SpeedTree LODFadeMode
LODFadeMode = {}

---@class LODGroup : Component
---@field localReferencePoint Vector3
---@field size number
---@field lodCount number
---@field fadeMode LODFadeMode
---@field animateCrossFading boolean
---@field enabled boolean
---@field crossFadeAnimationDuration number
LODGroup = {}
function LODGroup:RecalculateBounds() end
---@return LOD[]
function LODGroup:GetLODs() end
---@param lods LOD[]
function LODGroup:SetLODS(lods) end
---@param lods LOD[]
function LODGroup:SetLODs(lods) end
---@param index number
function LODGroup:ForceLOD(index) end

---@class LODParameters
---@field isOrthographic boolean
---@field cameraPosition Vector3
---@field fieldOfView number
---@field orthoSize number
---@field cameraPixelHeight number
LODParameters = {}
---@param other LODParameters
---@return boolean
function LODParameters:Equals(other) end
---@param obj any
---@return boolean
function LODParameters:Equals(obj) end
---@return number
function LODParameters:GetHashCode() end

---@class Logger
---@field logHandler ILogHandler
---@field logEnabled boolean
---@field filterLogType LogType
Logger = {}
---@param logType LogType
---@return boolean
function Logger:IsLogTypeAllowed(logType) end
---@param logType LogType
---@param message any
function Logger:Log(logType, message) end
---@param logType LogType
---@param message any
---@param context Object
function Logger:Log(logType, message, context) end
---@param logType LogType
---@param tag string
---@param message any
function Logger:Log(logType, tag, message) end
---@param logType LogType
---@param tag string
---@param message any
---@param context Object
function Logger:Log(logType, tag, message, context) end
---@param message any
function Logger:Log(message) end
---@param tag string
---@param message any
function Logger:Log(tag, message) end
---@param tag string
---@param message any
---@param context Object
function Logger:Log(tag, message, context) end
---@param tag string
---@param message any
function Logger:LogWarning(tag, message) end
---@param tag string
---@param message any
---@param context Object
function Logger:LogWarning(tag, message, context) end
---@param tag string
---@param message any
function Logger:LogError(tag, message) end
---@param tag string
---@param message any
---@param context Object
function Logger:LogError(tag, message, context) end
---@param exception Exception
function Logger:LogException(exception) end
---@param exception Exception
---@param context Object
function Logger:LogException(exception, context) end
---@param logType LogType
---@param format string
---@param args any[]
function Logger:LogFormat(logType, format, args) end
---@param logType LogType
---@param context Object
---@param format string
---@param args any[]
function Logger:LogFormat(logType, context, format, args) end

---@class LogOption
---@field None LogOption
---@field NoStacktrace LogOption
LogOption = {}

---@class LogType
---@field Error LogType
---@field Assert LogType
---@field Warning LogType
---@field Log LogType
---@field Exception LogType
LogType = {}

---@class Material : Object
---@field shader Shader
---@field color Color
---@field mainTexture Texture
---@field mainTextureOffset Vector2
---@field mainTextureScale Vector2
---@field renderQueue number
---@field globalIlluminationFlags MaterialGlobalIlluminationFlags
---@field doubleSidedGI boolean
---@field enableInstancing boolean
---@field passCount number
---@field shaderKeywords string[]
Material = {}
---@param scriptContents string
---@return Material
function Material.Create(scriptContents) end
---@param nameID number
---@return boolean
function Material:HasProperty(nameID) end
---@param name string
---@return boolean
function Material:HasProperty(name) end
---@param keyword string
function Material:EnableKeyword(keyword) end
---@param keyword string
function Material:DisableKeyword(keyword) end
---@param keyword string
---@return boolean
function Material:IsKeywordEnabled(keyword) end
---@param passName string
---@param enabled boolean
function Material:SetShaderPassEnabled(passName, enabled) end
---@param passName string
---@return boolean
function Material:GetShaderPassEnabled(passName) end
---@param pass number
---@return string
function Material:GetPassName(pass) end
---@param passName string
---@return number
function Material:FindPass(passName) end
---@param tag string
---@param val string
function Material:SetOverrideTag(tag, val) end
---@param tag string
---@param searchFallbacks boolean
---@param defaultValue string
---@return string
function Material:GetTag(tag, searchFallbacks, defaultValue) end
---@param tag string
---@param searchFallbacks boolean
---@return string
function Material:GetTag(tag, searchFallbacks) end
---@param start Material
---@param end_ Material
---@param t number
function Material:Lerp(start, end_, t) end
---@param pass number
---@return boolean
function Material:SetPass(pass) end
---@param mat Material
function Material:CopyPropertiesFromMaterial(mat) end
---@return number
function Material:ComputeCRC() end
---@return string[]
function Material:GetTexturePropertyNames() end
---@return number[]
function Material:GetTexturePropertyNameIDs() end
---@param outNames List_string_
function Material:GetTexturePropertyNames(outNames) end
---@param outNames List_number_
function Material:GetTexturePropertyNameIDs(outNames) end
---@param name string
---@param value number
function Material:SetFloat(name, value) end
---@param nameID number
---@param value number
function Material:SetFloat(nameID, value) end
---@param name string
---@param value number
function Material:SetInt(name, value) end
---@param nameID number
---@param value number
function Material:SetInt(nameID, value) end
---@param name string
---@param value Color
function Material:SetColor(name, value) end
---@param nameID number
---@param value Color
function Material:SetColor(nameID, value) end
---@param name string
---@param value Vector4
function Material:SetVector(name, value) end
---@param nameID number
---@param value Vector4
function Material:SetVector(nameID, value) end
---@param name string
---@param value Matrix4x4
function Material:SetMatrix(name, value) end
---@param nameID number
---@param value Matrix4x4
function Material:SetMatrix(nameID, value) end
---@param name string
---@param value Texture
function Material:SetTexture(name, value) end
---@param nameID number
---@param value Texture
function Material:SetTexture(nameID, value) end
---@param name string
---@param value RenderTexture
---@param element RenderTextureSubElement
function Material:SetTexture(name, value, element) end
---@param nameID number
---@param value RenderTexture
---@param element RenderTextureSubElement
function Material:SetTexture(nameID, value, element) end
---@param name string
---@param value ComputeBuffer
function Material:SetBuffer(name, value) end
---@param nameID number
---@param value ComputeBuffer
function Material:SetBuffer(nameID, value) end
---@param name string
---@param value GraphicsBuffer
function Material:SetBuffer(name, value) end
---@param nameID number
---@param value GraphicsBuffer
function Material:SetBuffer(nameID, value) end
---@param name string
---@param value ComputeBuffer
---@param offset number
---@param size number
function Material:SetConstantBuffer(name, value, offset, size) end
---@param nameID number
---@param value ComputeBuffer
---@param offset number
---@param size number
function Material:SetConstantBuffer(nameID, value, offset, size) end
---@param name string
---@param value GraphicsBuffer
---@param offset number
---@param size number
function Material:SetConstantBuffer(name, value, offset, size) end
---@param nameID number
---@param value GraphicsBuffer
---@param offset number
---@param size number
function Material:SetConstantBuffer(nameID, value, offset, size) end
---@param name string
---@param values List_number_
function Material:SetFloatArray(name, values) end
---@param nameID number
---@param values List_number_
function Material:SetFloatArray(nameID, values) end
---@param name string
---@param values number[]
function Material:SetFloatArray(name, values) end
---@param nameID number
---@param values number[]
function Material:SetFloatArray(nameID, values) end
---@param name string
---@param values List_Color_
function Material:SetColorArray(name, values) end
---@param nameID number
---@param values List_Color_
function Material:SetColorArray(nameID, values) end
---@param name string
---@param values Color[]
function Material:SetColorArray(name, values) end
---@param nameID number
---@param values Color[]
function Material:SetColorArray(nameID, values) end
---@param name string
---@param values List_Vector4_
function Material:SetVectorArray(name, values) end
---@param nameID number
---@param values List_Vector4_
function Material:SetVectorArray(nameID, values) end
---@param name string
---@param values Vector4[]
function Material:SetVectorArray(name, values) end
---@param nameID number
---@param values Vector4[]
function Material:SetVectorArray(nameID, values) end
---@param name string
---@param values List_Matrix4x4_
function Material:SetMatrixArray(name, values) end
---@param nameID number
---@param values List_Matrix4x4_
function Material:SetMatrixArray(nameID, values) end
---@param name string
---@param values Matrix4x4[]
function Material:SetMatrixArray(name, values) end
---@param nameID number
---@param values Matrix4x4[]
function Material:SetMatrixArray(nameID, values) end
---@param name string
---@return number
function Material:GetFloat(name) end
---@param nameID number
---@return number
function Material:GetFloat(nameID) end
---@param name string
---@return number
function Material:GetInt(name) end
---@param nameID number
---@return number
function Material:GetInt(nameID) end
---@param name string
---@return Color
function Material:GetColor(name) end
---@param nameID number
---@return Color
function Material:GetColor(nameID) end
---@param name string
---@return Vector4
function Material:GetVector(name) end
---@param nameID number
---@return Vector4
function Material:GetVector(nameID) end
---@param name string
---@return Matrix4x4
function Material:GetMatrix(name) end
---@param nameID number
---@return Matrix4x4
function Material:GetMatrix(nameID) end
---@param name string
---@return Texture
function Material:GetTexture(name) end
---@param nameID number
---@return Texture
function Material:GetTexture(nameID) end
---@param name string
---@return number[]
function Material:GetFloatArray(name) end
---@param nameID number
---@return number[]
function Material:GetFloatArray(nameID) end
---@param name string
---@return Color[]
function Material:GetColorArray(name) end
---@param nameID number
---@return Color[]
function Material:GetColorArray(nameID) end
---@param name string
---@return Vector4[]
function Material:GetVectorArray(name) end
---@param nameID number
---@return Vector4[]
function Material:GetVectorArray(nameID) end
---@param name string
---@return Matrix4x4[]
function Material:GetMatrixArray(name) end
---@param nameID number
---@return Matrix4x4[]
function Material:GetMatrixArray(nameID) end
---@param name string
---@param values List_number_
function Material:GetFloatArray(name, values) end
---@param nameID number
---@param values List_number_
function Material:GetFloatArray(nameID, values) end
---@param name string
---@param values List_Color_
function Material:GetColorArray(name, values) end
---@param nameID number
---@param values List_Color_
function Material:GetColorArray(nameID, values) end
---@param name string
---@param values List_Vector4_
function Material:GetVectorArray(name, values) end
---@param nameID number
---@param values List_Vector4_
function Material:GetVectorArray(nameID, values) end
---@param name string
---@param values List_Matrix4x4_
function Material:GetMatrixArray(name, values) end
---@param nameID number
---@param values List_Matrix4x4_
function Material:GetMatrixArray(nameID, values) end
---@param name string
---@param value Vector2
function Material:SetTextureOffset(name, value) end
---@param nameID number
---@param value Vector2
function Material:SetTextureOffset(nameID, value) end
---@param name string
---@param value Vector2
function Material:SetTextureScale(name, value) end
---@param nameID number
---@param value Vector2
function Material:SetTextureScale(nameID, value) end
---@param name string
---@return Vector2
function Material:GetTextureOffset(name) end
---@param nameID number
---@return Vector2
function Material:GetTextureOffset(nameID) end
---@param name string
---@return Vector2
function Material:GetTextureScale(name) end
---@param nameID number
---@return Vector2
function Material:GetTextureScale(nameID) end

---@class MaterialGlobalIlluminationFlags
---@field None MaterialGlobalIlluminationFlags
---@field RealtimeEmissive MaterialGlobalIlluminationFlags
---@field BakedEmissive MaterialGlobalIlluminationFlags
---@field EmissiveIsBlack MaterialGlobalIlluminationFlags
---@field AnyEmissive MaterialGlobalIlluminationFlags
MaterialGlobalIlluminationFlags = {}

---@class MaterialPropertyBlock
---@field isEmpty boolean
MaterialPropertyBlock = {}
---@param name string
---@param value number
function MaterialPropertyBlock:AddFloat(name, value) end
---@param nameID number
---@param value number
function MaterialPropertyBlock:AddFloat(nameID, value) end
---@param name string
---@param value Vector4
function MaterialPropertyBlock:AddVector(name, value) end
---@param nameID number
---@param value Vector4
function MaterialPropertyBlock:AddVector(nameID, value) end
---@param name string
---@param value Color
function MaterialPropertyBlock:AddColor(name, value) end
---@param nameID number
---@param value Color
function MaterialPropertyBlock:AddColor(nameID, value) end
---@param name string
---@param value Matrix4x4
function MaterialPropertyBlock:AddMatrix(name, value) end
---@param nameID number
---@param value Matrix4x4
function MaterialPropertyBlock:AddMatrix(nameID, value) end
---@param name string
---@param value Texture
function MaterialPropertyBlock:AddTexture(name, value) end
---@param nameID number
---@param value Texture
function MaterialPropertyBlock:AddTexture(nameID, value) end
function MaterialPropertyBlock:Clear() end
---@param name string
---@param value number
function MaterialPropertyBlock:SetFloat(name, value) end
---@param nameID number
---@param value number
function MaterialPropertyBlock:SetFloat(nameID, value) end
---@param name string
---@param value number
function MaterialPropertyBlock:SetInt(name, value) end
---@param nameID number
---@param value number
function MaterialPropertyBlock:SetInt(nameID, value) end
---@param name string
---@param value Vector4
function MaterialPropertyBlock:SetVector(name, value) end
---@param nameID number
---@param value Vector4
function MaterialPropertyBlock:SetVector(nameID, value) end
---@param name string
---@param value Color
function MaterialPropertyBlock:SetColor(name, value) end
---@param nameID number
---@param value Color
function MaterialPropertyBlock:SetColor(nameID, value) end
---@param name string
---@param value Matrix4x4
function MaterialPropertyBlock:SetMatrix(name, value) end
---@param nameID number
---@param value Matrix4x4
function MaterialPropertyBlock:SetMatrix(nameID, value) end
---@param name string
---@param value ComputeBuffer
function MaterialPropertyBlock:SetBuffer(name, value) end
---@param nameID number
---@param value ComputeBuffer
function MaterialPropertyBlock:SetBuffer(nameID, value) end
---@param name string
---@param value GraphicsBuffer
function MaterialPropertyBlock:SetBuffer(name, value) end
---@param nameID number
---@param value GraphicsBuffer
function MaterialPropertyBlock:SetBuffer(nameID, value) end
---@param name string
---@param value Texture
function MaterialPropertyBlock:SetTexture(name, value) end
---@param nameID number
---@param value Texture
function MaterialPropertyBlock:SetTexture(nameID, value) end
---@param name string
---@param value RenderTexture
---@param element RenderTextureSubElement
function MaterialPropertyBlock:SetTexture(name, value, element) end
---@param nameID number
---@param value RenderTexture
---@param element RenderTextureSubElement
function MaterialPropertyBlock:SetTexture(nameID, value, element) end
---@param name string
---@param value ComputeBuffer
---@param offset number
---@param size number
function MaterialPropertyBlock:SetConstantBuffer(name, value, offset, size) end
---@param nameID number
---@param value ComputeBuffer
---@param offset number
---@param size number
function MaterialPropertyBlock:SetConstantBuffer(nameID, value, offset, size) end
---@param name string
---@param value GraphicsBuffer
---@param offset number
---@param size number
function MaterialPropertyBlock:SetConstantBuffer(name, value, offset, size) end
---@param nameID number
---@param value GraphicsBuffer
---@param offset number
---@param size number
function MaterialPropertyBlock:SetConstantBuffer(nameID, value, offset, size) end
---@param name string
---@param values List_number_
function MaterialPropertyBlock:SetFloatArray(name, values) end
---@param nameID number
---@param values List_number_
function MaterialPropertyBlock:SetFloatArray(nameID, values) end
---@param name string
---@param values number[]
function MaterialPropertyBlock:SetFloatArray(name, values) end
---@param nameID number
---@param values number[]
function MaterialPropertyBlock:SetFloatArray(nameID, values) end
---@param name string
---@param values List_Vector4_
function MaterialPropertyBlock:SetVectorArray(name, values) end
---@param nameID number
---@param values List_Vector4_
function MaterialPropertyBlock:SetVectorArray(nameID, values) end
---@param name string
---@param values Vector4[]
function MaterialPropertyBlock:SetVectorArray(name, values) end
---@param nameID number
---@param values Vector4[]
function MaterialPropertyBlock:SetVectorArray(nameID, values) end
---@param name string
---@param values List_Matrix4x4_
function MaterialPropertyBlock:SetMatrixArray(name, values) end
---@param nameID number
---@param values List_Matrix4x4_
function MaterialPropertyBlock:SetMatrixArray(nameID, values) end
---@param name string
---@param values Matrix4x4[]
function MaterialPropertyBlock:SetMatrixArray(name, values) end
---@param nameID number
---@param values Matrix4x4[]
function MaterialPropertyBlock:SetMatrixArray(nameID, values) end
---@param name string
---@return number
function MaterialPropertyBlock:GetFloat(name) end
---@param nameID number
---@return number
function MaterialPropertyBlock:GetFloat(nameID) end
---@param name string
---@return number
function MaterialPropertyBlock:GetInt(name) end
---@param nameID number
---@return number
function MaterialPropertyBlock:GetInt(nameID) end
---@param name string
---@return Vector4
function MaterialPropertyBlock:GetVector(name) end
---@param nameID number
---@return Vector4
function MaterialPropertyBlock:GetVector(nameID) end
---@param name string
---@return Color
function MaterialPropertyBlock:GetColor(name) end
---@param nameID number
---@return Color
function MaterialPropertyBlock:GetColor(nameID) end
---@param name string
---@return Matrix4x4
function MaterialPropertyBlock:GetMatrix(name) end
---@param nameID number
---@return Matrix4x4
function MaterialPropertyBlock:GetMatrix(nameID) end
---@param name string
---@return Texture
function MaterialPropertyBlock:GetTexture(name) end
---@param nameID number
---@return Texture
function MaterialPropertyBlock:GetTexture(nameID) end
---@param name string
---@return number[]
function MaterialPropertyBlock:GetFloatArray(name) end
---@param nameID number
---@return number[]
function MaterialPropertyBlock:GetFloatArray(nameID) end
---@param name string
---@return Vector4[]
function MaterialPropertyBlock:GetVectorArray(name) end
---@param nameID number
---@return Vector4[]
function MaterialPropertyBlock:GetVectorArray(nameID) end
---@param name string
---@return Matrix4x4[]
function MaterialPropertyBlock:GetMatrixArray(name) end
---@param nameID number
---@return Matrix4x4[]
function MaterialPropertyBlock:GetMatrixArray(nameID) end
---@param name string
---@param values List_number_
function MaterialPropertyBlock:GetFloatArray(name, values) end
---@param nameID number
---@param values List_number_
function MaterialPropertyBlock:GetFloatArray(nameID, values) end
---@param name string
---@param values List_Vector4_
function MaterialPropertyBlock:GetVectorArray(name, values) end
---@param nameID number
---@param values List_Vector4_
function MaterialPropertyBlock:GetVectorArray(nameID, values) end
---@param name string
---@param values List_Matrix4x4_
function MaterialPropertyBlock:GetMatrixArray(name, values) end
---@param nameID number
---@param values List_Matrix4x4_
function MaterialPropertyBlock:GetMatrixArray(nameID, values) end
---@param lightProbes List_SphericalHarmonicsL2_
function MaterialPropertyBlock:CopySHCoefficientArraysFrom(lightProbes) end
---@param lightProbes SphericalHarmonicsL2[]
function MaterialPropertyBlock:CopySHCoefficientArraysFrom(lightProbes) end
---@param lightProbes List_SphericalHarmonicsL2_
---@param sourceStart number
---@param destStart number
---@param count number
function MaterialPropertyBlock:CopySHCoefficientArraysFrom(lightProbes, sourceStart, destStart, count) end
---@param lightProbes SphericalHarmonicsL2[]
---@param sourceStart number
---@param destStart number
---@param count number
function MaterialPropertyBlock:CopySHCoefficientArraysFrom(lightProbes, sourceStart, destStart, count) end
---@param occlusionProbes List_Vector4_
function MaterialPropertyBlock:CopyProbeOcclusionArrayFrom(occlusionProbes) end
---@param occlusionProbes Vector4[]
function MaterialPropertyBlock:CopyProbeOcclusionArrayFrom(occlusionProbes) end
---@param occlusionProbes List_Vector4_
---@param sourceStart number
---@param destStart number
---@param count number
function MaterialPropertyBlock:CopyProbeOcclusionArrayFrom(occlusionProbes, sourceStart, destStart, count) end
---@param occlusionProbes Vector4[]
---@param sourceStart number
---@param destStart number
---@param count number
function MaterialPropertyBlock:CopyProbeOcclusionArrayFrom(occlusionProbes, sourceStart, destStart, count) end

---@class Mathf
---@field PI number
---@field Infinity number
---@field NegativeInfinity number
---@field Deg2Rad number
---@field Rad2Deg number
---@field Epsilon number
Mathf = {}
---@param value number
---@return number
function Mathf.ClosestPowerOfTwo(value) end
---@param value number
---@return boolean
function Mathf.IsPowerOfTwo(value) end
---@param value number
---@return number
function Mathf.NextPowerOfTwo(value) end
---@param value number
---@return number
function Mathf.GammaToLinearSpace(value) end
---@param value number
---@return number
function Mathf.LinearToGammaSpace(value) end
---@param kelvin number
---@return Color
function Mathf.CorrelatedColorTemperatureToRGB(kelvin) end
---@param val number
---@return UInt16
function Mathf.FloatToHalf(val) end
---@param val UInt16
---@return number
function Mathf.HalfToFloat(val) end
---@param x number
---@param y number
---@return number
function Mathf.PerlinNoise(x, y) end
---@param f number
---@return number
function Mathf.Sin(f) end
---@param f number
---@return number
function Mathf.Cos(f) end
---@param f number
---@return number
function Mathf.Tan(f) end
---@param f number
---@return number
function Mathf.Asin(f) end
---@param f number
---@return number
function Mathf.Acos(f) end
---@param f number
---@return number
function Mathf.Atan(f) end
---@param y number
---@param x number
---@return number
function Mathf.Atan2(y, x) end
---@param f number
---@return number
function Mathf.Sqrt(f) end
---@param f number
---@return number
function Mathf.Abs(f) end
---@param value number
---@return number
function Mathf.Abs(value) end
---@param a number
---@param b number
---@return number
function Mathf.Min(a, b) end
---@param values number[]
---@return number
function Mathf.Min(values) end
---@param a number
---@param b number
---@return number
function Mathf.Max(a, b) end
---@param values number[]
---@return number
function Mathf.Max(values) end
---@param f number
---@param p number
---@return number
function Mathf.Pow(f, p) end
---@param power number
---@return number
function Mathf.Exp(power) end
---@param f number
---@param p number
---@return number
function Mathf.Log(f, p) end
---@param f number
---@return number
function Mathf.Log(f) end
---@param f number
---@return number
function Mathf.Log10(f) end
---@param f number
---@return number
function Mathf.Ceil(f) end
---@param f number
---@return number
function Mathf.Floor(f) end
---@param f number
---@return number
function Mathf.Round(f) end
---@param f number
---@return number
function Mathf.CeilToInt(f) end
---@param f number
---@return number
function Mathf.FloorToInt(f) end
---@param f number
---@return number
function Mathf.RoundToInt(f) end
---@param f number
---@return number
function Mathf.Sign(f) end
---@param value number
---@param min number
---@param max number
---@return number
function Mathf.Clamp(value, min, max) end
---@param value number
---@return number
function Mathf.Clamp01(value) end
---@param a number
---@param b number
---@param t number
---@return number
function Mathf.Lerp(a, b, t) end
---@param a number
---@param b number
---@param t number
---@return number
function Mathf.LerpUnclamped(a, b, t) end
---@param a number
---@param b number
---@param t number
---@return number
function Mathf.LerpAngle(a, b, t) end
---@param current number
---@param target number
---@param maxDelta number
---@return number
function Mathf.MoveTowards(current, target, maxDelta) end
---@param current number
---@param target number
---@param maxDelta number
---@return number
function Mathf.MoveTowardsAngle(current, target, maxDelta) end
---@param from number
---@param to number
---@param t number
---@return number
function Mathf.SmoothStep(from, to, t) end
---@param value number
---@param absmax number
---@param gamma number
---@return number
function Mathf.Gamma(value, absmax, gamma) end
---@param a number
---@param b number
---@return boolean
function Mathf.Approximately(a, b) end
---@param current number
---@param target number
---@param currentVelocity number
---@param smoothTime number
---@param maxSpeed number
---@return number
function Mathf.SmoothDamp(current, target, currentVelocity, smoothTime, maxSpeed) end
---@param current number
---@param target number
---@param currentVelocity number
---@param smoothTime number
---@return number
function Mathf.SmoothDamp(current, target, currentVelocity, smoothTime) end
---@param current number
---@param target number
---@param currentVelocity number
---@param smoothTime number
---@param maxSpeed number
---@param deltaTime number
---@return number
function Mathf.SmoothDamp(current, target, currentVelocity, smoothTime, maxSpeed, deltaTime) end
---@param current number
---@param target number
---@param currentVelocity number
---@param smoothTime number
---@param maxSpeed number
---@return number
function Mathf.SmoothDampAngle(current, target, currentVelocity, smoothTime, maxSpeed) end
---@param current number
---@param target number
---@param currentVelocity number
---@param smoothTime number
---@return number
function Mathf.SmoothDampAngle(current, target, currentVelocity, smoothTime) end
---@param current number
---@param target number
---@param currentVelocity number
---@param smoothTime number
---@param maxSpeed number
---@param deltaTime number
---@return number
function Mathf.SmoothDampAngle(current, target, currentVelocity, smoothTime, maxSpeed, deltaTime) end
---@param t number
---@param length number
---@return number
function Mathf.Repeat(t, length) end
---@param t number
---@param length number
---@return number
function Mathf.PingPong(t, length) end
---@param a number
---@param b number
---@param value number
---@return number
function Mathf.InverseLerp(a, b, value) end
---@param current number
---@param target number
---@return number
function Mathf.DeltaAngle(current, target) end

---@class Matrix4x4
---@field m00 number
---@field m10 number
---@field m20 number
---@field m30 number
---@field m01 number
---@field m11 number
---@field m21 number
---@field m31 number
---@field m02 number
---@field m12 number
---@field m22 number
---@field m32 number
---@field m03 number
---@field m13 number
---@field m23 number
---@field m33 number
---@field rotation Quaternion
---@field lossyScale Vector3
---@field isIdentity boolean
---@field determinant number
---@field decomposeProjection FrustumPlanes
---@field inverse Matrix4x4
---@field transpose Matrix4x4
---@field zero Matrix4x4
---@field identity Matrix4x4
Matrix4x4 = {}
---@return boolean
function Matrix4x4:ValidTRS() end
---@param m Matrix4x4
---@return number
function Matrix4x4.Determinant(m) end
---@param pos Vector3
---@param q Quaternion
---@param s Vector3
---@return Matrix4x4
function Matrix4x4.TRS(pos, q, s) end
---@param pos Vector3
---@param q Quaternion
---@param s Vector3
function Matrix4x4:SetTRS(pos, q, s) end
---@param input Matrix4x4
---@param result Matrix4x4
---@return boolean
function Matrix4x4.Inverse3DAffine(input, result) end
---@param m Matrix4x4
---@return Matrix4x4
function Matrix4x4.Inverse(m) end
---@param m Matrix4x4
---@return Matrix4x4
function Matrix4x4.Transpose(m) end
---@param left number
---@param right number
---@param bottom number
---@param top number
---@param zNear number
---@param zFar number
---@return Matrix4x4
function Matrix4x4.Ortho(left, right, bottom, top, zNear, zFar) end
---@param fov number
---@param aspect number
---@param zNear number
---@param zFar number
---@return Matrix4x4
function Matrix4x4.Perspective(fov, aspect, zNear, zFar) end
---@param from Vector3
---@param to Vector3
---@param up Vector3
---@return Matrix4x4
function Matrix4x4.LookAt(from, to, up) end
---@param left number
---@param right number
---@param bottom number
---@param top number
---@param zNear number
---@param zFar number
---@return Matrix4x4
function Matrix4x4.Frustum(left, right, bottom, top, zNear, zFar) end
---@param fp FrustumPlanes
---@return Matrix4x4
function Matrix4x4.Frustum(fp) end
---@return number
function Matrix4x4:GetHashCode() end
---@param other any
---@return boolean
function Matrix4x4:Equals(other) end
---@param other Matrix4x4
---@return boolean
function Matrix4x4:Equals(other) end
---@param index number
---@return Vector4
function Matrix4x4:GetColumn(index) end
---@param index number
---@return Vector4
function Matrix4x4:GetRow(index) end
---@param index number
---@param column Vector4
function Matrix4x4:SetColumn(index, column) end
---@param index number
---@param row Vector4
function Matrix4x4:SetRow(index, row) end
---@param point Vector3
---@return Vector3
function Matrix4x4:MultiplyPoint(point) end
---@param point Vector3
---@return Vector3
function Matrix4x4:MultiplyPoint3x4(point) end
---@param vector Vector3
---@return Vector3
function Matrix4x4:MultiplyVector(vector) end
---@param plane Plane
---@return Plane
function Matrix4x4:TransformPlane(plane) end
---@param vector Vector3
---@return Matrix4x4
function Matrix4x4.Scale(vector) end
---@param vector Vector3
---@return Matrix4x4
function Matrix4x4.Translate(vector) end
---@param q Quaternion
---@return Matrix4x4
function Matrix4x4.Rotate(q) end
---@return string
function Matrix4x4:ToString() end
---@param format string
---@return string
function Matrix4x4:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Matrix4x4:ToString(format, formatProvider) end

---@class Mesh : Object
---@field indexFormat IndexFormat
---@field vertexBufferCount number
---@field blendShapeCount number
---@field bindposes Matrix4x4[]
---@field isReadable boolean
---@field vertexCount number
---@field subMeshCount number
---@field bounds Bounds
---@field vertices Vector3[]
---@field normals Vector3[]
---@field tangents Vector4[]
---@field uv Vector2[]
---@field uv2 Vector2[]
---@field uv3 Vector2[]
---@field uv4 Vector2[]
---@field uv5 Vector2[]
---@field uv6 Vector2[]
---@field uv7 Vector2[]
---@field uv8 Vector2[]
---@field colors Color[]
---@field colors32 Color32[]
---@field vertexAttributeCount number
---@field triangles number[]
---@field boneWeights BoneWeight[]
Mesh = {}
---@param indexCount number
---@param format IndexFormat
function Mesh:SetIndexBufferParams(indexCount, format) end
---@param index number
---@return VertexAttributeDescriptor
function Mesh:GetVertexAttribute(index) end
---@param attr VertexAttribute
---@return boolean
function Mesh:HasVertexAttribute(attr) end
---@param attr VertexAttribute
---@return number
function Mesh:GetVertexAttributeDimension(attr) end
---@param attr VertexAttribute
---@return VertexAttributeFormat
function Mesh:GetVertexAttributeFormat(attr) end
---@param index number
---@return IntPtr
function Mesh:GetNativeVertexBufferPtr(index) end
---@return IntPtr
function Mesh:GetNativeIndexBufferPtr() end
function Mesh:ClearBlendShapes() end
---@param shapeIndex number
---@return string
function Mesh:GetBlendShapeName(shapeIndex) end
---@param blendShapeName string
---@return number
function Mesh:GetBlendShapeIndex(blendShapeName) end
---@param shapeIndex number
---@return number
function Mesh:GetBlendShapeFrameCount(shapeIndex) end
---@param shapeIndex number
---@param frameIndex number
---@return number
function Mesh:GetBlendShapeFrameWeight(shapeIndex, frameIndex) end
---@param shapeIndex number
---@param frameIndex number
---@param deltaVertices Vector3[]
---@param deltaNormals Vector3[]
---@param deltaTangents Vector3[]
function Mesh:GetBlendShapeFrameVertices(shapeIndex, frameIndex, deltaVertices, deltaNormals, deltaTangents) end
---@param shapeName string
---@param frameWeight number
---@param deltaVertices Vector3[]
---@param deltaNormals Vector3[]
---@param deltaTangents Vector3[]
function Mesh:AddBlendShapeFrame(shapeName, frameWeight, deltaVertices, deltaNormals, deltaTangents) end
---@param bonesPerVertex NativeArray_number_
---@param weights NativeArray_BoneWeight1_
function Mesh:SetBoneWeights(bonesPerVertex, weights) end
---@return NativeArray_BoneWeight1_
function Mesh:GetAllBoneWeights() end
---@return NativeArray_number_
function Mesh:GetBonesPerVertex() end
---@param index number
---@param desc SubMeshDescriptor
---@param flags MeshUpdateFlags
function Mesh:SetSubMesh(index, desc, flags) end
---@param index number
---@return SubMeshDescriptor
function Mesh:GetSubMesh(index) end
function Mesh:MarkModified() end
---@param uvSetIndex number
---@return number
function Mesh:GetUVDistributionMetric(uvSetIndex) end
---@param vertices List_Vector3_
function Mesh:GetVertices(vertices) end
---@param inVertices List_Vector3_
function Mesh:SetVertices(inVertices) end
---@param inVertices List_Vector3_
---@param start number
---@param length number
function Mesh:SetVertices(inVertices, start, length) end
---@param inVertices List_Vector3_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetVertices(inVertices, start, length, flags) end
---@param inVertices Vector3[]
function Mesh:SetVertices(inVertices) end
---@param inVertices Vector3[]
---@param start number
---@param length number
function Mesh:SetVertices(inVertices, start, length) end
---@param inVertices Vector3[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetVertices(inVertices, start, length, flags) end
---@param inVertices NativeArray_T_
function Mesh:SetVertices(inVertices) end
---@param inVertices NativeArray_T_
---@param start number
---@param length number
function Mesh:SetVertices(inVertices, start, length) end
---@param inVertices NativeArray_T_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetVertices(inVertices, start, length, flags) end
---@param normals List_Vector3_
function Mesh:GetNormals(normals) end
---@param inNormals List_Vector3_
function Mesh:SetNormals(inNormals) end
---@param inNormals List_Vector3_
---@param start number
---@param length number
function Mesh:SetNormals(inNormals, start, length) end
---@param inNormals List_Vector3_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetNormals(inNormals, start, length, flags) end
---@param inNormals Vector3[]
function Mesh:SetNormals(inNormals) end
---@param inNormals Vector3[]
---@param start number
---@param length number
function Mesh:SetNormals(inNormals, start, length) end
---@param inNormals Vector3[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetNormals(inNormals, start, length, flags) end
---@param inNormals NativeArray_T_
function Mesh:SetNormals(inNormals) end
---@param inNormals NativeArray_T_
---@param start number
---@param length number
function Mesh:SetNormals(inNormals, start, length) end
---@param inNormals NativeArray_T_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetNormals(inNormals, start, length, flags) end
---@param tangents List_Vector4_
function Mesh:GetTangents(tangents) end
---@param inTangents List_Vector4_
function Mesh:SetTangents(inTangents) end
---@param inTangents List_Vector4_
---@param start number
---@param length number
function Mesh:SetTangents(inTangents, start, length) end
---@param inTangents List_Vector4_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetTangents(inTangents, start, length, flags) end
---@param inTangents Vector4[]
function Mesh:SetTangents(inTangents) end
---@param inTangents Vector4[]
---@param start number
---@param length number
function Mesh:SetTangents(inTangents, start, length) end
---@param inTangents Vector4[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetTangents(inTangents, start, length, flags) end
---@param inTangents NativeArray_T_
function Mesh:SetTangents(inTangents) end
---@param inTangents NativeArray_T_
---@param start number
---@param length number
function Mesh:SetTangents(inTangents, start, length) end
---@param inTangents NativeArray_T_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetTangents(inTangents, start, length, flags) end
---@param colors List_Color_
function Mesh:GetColors(colors) end
---@param inColors List_Color_
function Mesh:SetColors(inColors) end
---@param inColors List_Color_
---@param start number
---@param length number
function Mesh:SetColors(inColors, start, length) end
---@param inColors List_Color_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetColors(inColors, start, length, flags) end
---@param inColors Color[]
function Mesh:SetColors(inColors) end
---@param inColors Color[]
---@param start number
---@param length number
function Mesh:SetColors(inColors, start, length) end
---@param inColors Color[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetColors(inColors, start, length, flags) end
---@param colors List_Color32_
function Mesh:GetColors(colors) end
---@param inColors List_Color32_
function Mesh:SetColors(inColors) end
---@param inColors List_Color32_
---@param start number
---@param length number
function Mesh:SetColors(inColors, start, length) end
---@param inColors List_Color32_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetColors(inColors, start, length, flags) end
---@param inColors Color32[]
function Mesh:SetColors(inColors) end
---@param inColors Color32[]
---@param start number
---@param length number
function Mesh:SetColors(inColors, start, length) end
---@param inColors Color32[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetColors(inColors, start, length, flags) end
---@param inColors NativeArray_T_
function Mesh:SetColors(inColors) end
---@param inColors NativeArray_T_
---@param start number
---@param length number
function Mesh:SetColors(inColors, start, length) end
---@param inColors NativeArray_T_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetColors(inColors, start, length, flags) end
---@param channel number
---@param uvs List_Vector2_
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs List_Vector3_
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs List_Vector4_
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs List_Vector2_
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs List_Vector2_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs List_Vector3_
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs List_Vector3_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs List_Vector4_
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs List_Vector4_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs Vector2[]
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs Vector3[]
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs Vector4[]
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs Vector2[]
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs Vector2[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs Vector3[]
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs Vector3[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs Vector4[]
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs Vector4[]
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs NativeArray_T_
function Mesh:SetUVs(channel, uvs) end
---@param channel number
---@param uvs NativeArray_T_
---@param start number
---@param length number
function Mesh:SetUVs(channel, uvs, start, length) end
---@param channel number
---@param uvs NativeArray_T_
---@param start number
---@param length number
---@param flags MeshUpdateFlags
function Mesh:SetUVs(channel, uvs, start, length, flags) end
---@param channel number
---@param uvs List_Vector2_
function Mesh:GetUVs(channel, uvs) end
---@param channel number
---@param uvs List_Vector3_
function Mesh:GetUVs(channel, uvs) end
---@param channel number
---@param uvs List_Vector4_
function Mesh:GetUVs(channel, uvs) end
---@return VertexAttributeDescriptor[]
function Mesh:GetVertexAttributes() end
---@param attributes VertexAttributeDescriptor[]
---@return number
function Mesh:GetVertexAttributes(attributes) end
---@param attributes List_VertexAttributeDescriptor_
---@return number
function Mesh:GetVertexAttributes(attributes) end
---@param vertexCount number
---@param attributes VertexAttributeDescriptor[]
function Mesh:SetVertexBufferParams(vertexCount, attributes) end
---@param vertexCount number
---@param attributes NativeArray_VertexAttributeDescriptor_
function Mesh:SetVertexBufferParams(vertexCount, attributes) end
---@param data NativeArray_T_
---@param dataStart number
---@param meshBufferStart number
---@param count number
---@param stream number
---@param flags MeshUpdateFlags
function Mesh:SetVertexBufferData(data, dataStart, meshBufferStart, count, stream, flags) end
---@param data T[]
---@param dataStart number
---@param meshBufferStart number
---@param count number
---@param stream number
---@param flags MeshUpdateFlags
function Mesh:SetVertexBufferData(data, dataStart, meshBufferStart, count, stream, flags) end
---@param data List_T_
---@param dataStart number
---@param meshBufferStart number
---@param count number
---@param stream number
---@param flags MeshUpdateFlags
function Mesh:SetVertexBufferData(data, dataStart, meshBufferStart, count, stream, flags) end
---@param mesh Mesh
---@return Mesh.MeshDataArray
function Mesh.AcquireReadOnlyMeshData(mesh) end
---@param meshes Mesh[]
---@return Mesh.MeshDataArray
function Mesh.AcquireReadOnlyMeshData(meshes) end
---@param meshes List_Mesh_
---@return Mesh.MeshDataArray
function Mesh.AcquireReadOnlyMeshData(meshes) end
---@param meshCount number
---@return Mesh.MeshDataArray
function Mesh.AllocateWritableMeshData(meshCount) end
---@param data Mesh.MeshDataArray
---@param mesh Mesh
---@param flags MeshUpdateFlags
function Mesh.ApplyAndDisposeWritableMeshData(data, mesh, flags) end
---@param data Mesh.MeshDataArray
---@param meshes Mesh[]
---@param flags MeshUpdateFlags
function Mesh.ApplyAndDisposeWritableMeshData(data, meshes, flags) end
---@param data Mesh.MeshDataArray
---@param meshes List_Mesh_
---@param flags MeshUpdateFlags
function Mesh.ApplyAndDisposeWritableMeshData(data, meshes, flags) end
---@param submesh number
---@return number[]
function Mesh:GetTriangles(submesh) end
---@param submesh number
---@param applyBaseVertex boolean
---@return number[]
function Mesh:GetTriangles(submesh, applyBaseVertex) end
---@param triangles List_number_
---@param submesh number
function Mesh:GetTriangles(triangles, submesh) end
---@param triangles List_number_
---@param submesh number
---@param applyBaseVertex boolean
function Mesh:GetTriangles(triangles, submesh, applyBaseVertex) end
---@param triangles List_UInt16_
---@param submesh number
---@param applyBaseVertex boolean
function Mesh:GetTriangles(triangles, submesh, applyBaseVertex) end
---@param submesh number
---@return number[]
function Mesh:GetIndices(submesh) end
---@param submesh number
---@param applyBaseVertex boolean
---@return number[]
function Mesh:GetIndices(submesh, applyBaseVertex) end
---@param indices List_number_
---@param submesh number
function Mesh:GetIndices(indices, submesh) end
---@param indices List_number_
---@param submesh number
---@param applyBaseVertex boolean
function Mesh:GetIndices(indices, submesh, applyBaseVertex) end
---@param indices List_UInt16_
---@param submesh number
---@param applyBaseVertex boolean
function Mesh:GetIndices(indices, submesh, applyBaseVertex) end
---@param data NativeArray_T_
---@param dataStart number
---@param meshBufferStart number
---@param count number
---@param flags MeshUpdateFlags
function Mesh:SetIndexBufferData(data, dataStart, meshBufferStart, count, flags) end
---@param data T[]
---@param dataStart number
---@param meshBufferStart number
---@param count number
---@param flags MeshUpdateFlags
function Mesh:SetIndexBufferData(data, dataStart, meshBufferStart, count, flags) end
---@param data List_T_
---@param dataStart number
---@param meshBufferStart number
---@param count number
---@param flags MeshUpdateFlags
function Mesh:SetIndexBufferData(data, dataStart, meshBufferStart, count, flags) end
---@param submesh number
---@return number
function Mesh:GetIndexStart(submesh) end
---@param submesh number
---@return number
function Mesh:GetIndexCount(submesh) end
---@param submesh number
---@return number
function Mesh:GetBaseVertex(submesh) end
---@param triangles number[]
---@param submesh number
function Mesh:SetTriangles(triangles, submesh) end
---@param triangles number[]
---@param submesh number
---@param calculateBounds boolean
function Mesh:SetTriangles(triangles, submesh, calculateBounds) end
---@param triangles number[]
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, submesh, calculateBounds, baseVertex) end
---@param triangles number[]
---@param trianglesStart number
---@param trianglesLength number
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, trianglesStart, trianglesLength, submesh, calculateBounds, baseVertex) end
---@param triangles UInt16[]
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, submesh, calculateBounds, baseVertex) end
---@param triangles UInt16[]
---@param trianglesStart number
---@param trianglesLength number
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, trianglesStart, trianglesLength, submesh, calculateBounds, baseVertex) end
---@param triangles List_number_
---@param submesh number
function Mesh:SetTriangles(triangles, submesh) end
---@param triangles List_number_
---@param submesh number
---@param calculateBounds boolean
function Mesh:SetTriangles(triangles, submesh, calculateBounds) end
---@param triangles List_number_
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, submesh, calculateBounds, baseVertex) end
---@param triangles List_number_
---@param trianglesStart number
---@param trianglesLength number
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, trianglesStart, trianglesLength, submesh, calculateBounds, baseVertex) end
---@param triangles List_UInt16_
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, submesh, calculateBounds, baseVertex) end
---@param triangles List_UInt16_
---@param trianglesStart number
---@param trianglesLength number
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetTriangles(triangles, trianglesStart, trianglesLength, submesh, calculateBounds, baseVertex) end
---@param indices number[]
---@param topology MeshTopology
---@param submesh number
function Mesh:SetIndices(indices, topology, submesh) end
---@param indices number[]
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
function Mesh:SetIndices(indices, topology, submesh, calculateBounds) end
---@param indices number[]
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, topology, submesh, calculateBounds, baseVertex) end
---@param indices number[]
---@param indicesStart number
---@param indicesLength number
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, indicesStart, indicesLength, topology, submesh, calculateBounds, baseVertex) end
---@param indices UInt16[]
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, topology, submesh, calculateBounds, baseVertex) end
---@param indices UInt16[]
---@param indicesStart number
---@param indicesLength number
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, indicesStart, indicesLength, topology, submesh, calculateBounds, baseVertex) end
---@param indices NativeArray_T_
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, topology, submesh, calculateBounds, baseVertex) end
---@param indices NativeArray_T_
---@param indicesStart number
---@param indicesLength number
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, indicesStart, indicesLength, topology, submesh, calculateBounds, baseVertex) end
---@param indices List_number_
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, topology, submesh, calculateBounds, baseVertex) end
---@param indices List_number_
---@param indicesStart number
---@param indicesLength number
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, indicesStart, indicesLength, topology, submesh, calculateBounds, baseVertex) end
---@param indices List_UInt16_
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, topology, submesh, calculateBounds, baseVertex) end
---@param indices List_UInt16_
---@param indicesStart number
---@param indicesLength number
---@param topology MeshTopology
---@param submesh number
---@param calculateBounds boolean
---@param baseVertex number
function Mesh:SetIndices(indices, indicesStart, indicesLength, topology, submesh, calculateBounds, baseVertex) end
---@param desc SubMeshDescriptor[]
---@param start number
---@param count number
---@param flags MeshUpdateFlags
function Mesh:SetSubMeshes(desc, start, count, flags) end
---@param desc SubMeshDescriptor[]
---@param flags MeshUpdateFlags
function Mesh:SetSubMeshes(desc, flags) end
---@param desc List_SubMeshDescriptor_
---@param start number
---@param count number
---@param flags MeshUpdateFlags
function Mesh:SetSubMeshes(desc, start, count, flags) end
---@param desc List_SubMeshDescriptor_
---@param flags MeshUpdateFlags
function Mesh:SetSubMeshes(desc, flags) end
---@param desc NativeArray_T_
---@param start number
---@param count number
---@param flags MeshUpdateFlags
function Mesh:SetSubMeshes(desc, start, count, flags) end
---@param desc NativeArray_T_
---@param flags MeshUpdateFlags
function Mesh:SetSubMeshes(desc, flags) end
---@param bindposes List_Matrix4x4_
function Mesh:GetBindposes(bindposes) end
---@param boneWeights List_BoneWeight_
function Mesh:GetBoneWeights(boneWeights) end
---@param keepVertexLayout boolean
function Mesh:Clear(keepVertexLayout) end
function Mesh:Clear() end
function Mesh:RecalculateBounds() end
function Mesh:RecalculateNormals() end
function Mesh:RecalculateTangents() end
---@param flags MeshUpdateFlags
function Mesh:RecalculateBounds(flags) end
---@param flags MeshUpdateFlags
function Mesh:RecalculateNormals(flags) end
---@param flags MeshUpdateFlags
function Mesh:RecalculateTangents(flags) end
---@param uvSetIndex number
---@param uvAreaThreshold number
function Mesh:RecalculateUVDistributionMetric(uvSetIndex, uvAreaThreshold) end
---@param uvAreaThreshold number
function Mesh:RecalculateUVDistributionMetrics(uvAreaThreshold) end
function Mesh:MarkDynamic() end
---@param markNoLongerReadable boolean
function Mesh:UploadMeshData(markNoLongerReadable) end
function Mesh:Optimize() end
function Mesh:OptimizeIndexBuffers() end
function Mesh:OptimizeReorderVertexBuffer() end
---@param submesh number
---@return MeshTopology
function Mesh:GetTopology(submesh) end
---@param combine CombineInstance[]
---@param mergeSubMeshes boolean
---@param useMatrices boolean
---@param hasLightmapData boolean
function Mesh:CombineMeshes(combine, mergeSubMeshes, useMatrices, hasLightmapData) end
---@param combine CombineInstance[]
---@param mergeSubMeshes boolean
---@param useMatrices boolean
function Mesh:CombineMeshes(combine, mergeSubMeshes, useMatrices) end
---@param combine CombineInstance[]
---@param mergeSubMeshes boolean
function Mesh:CombineMeshes(combine, mergeSubMeshes) end
---@param combine CombineInstance[]
function Mesh:CombineMeshes(combine) end

---@class Mesh.MeshData
---@field vertexCount number
---@field vertexBufferCount number
---@field indexFormat IndexFormat
---@field subMeshCount number
Mesh.MeshData = {}
---@param attr VertexAttribute
---@return boolean
function Mesh.MeshData:HasVertexAttribute(attr) end
---@param attr VertexAttribute
---@return number
function Mesh.MeshData:GetVertexAttributeDimension(attr) end
---@param attr VertexAttribute
---@return VertexAttributeFormat
function Mesh.MeshData:GetVertexAttributeFormat(attr) end
---@param outVertices NativeArray_Vector3_
function Mesh.MeshData:GetVertices(outVertices) end
---@param outNormals NativeArray_Vector3_
function Mesh.MeshData:GetNormals(outNormals) end
---@param outTangents NativeArray_Vector4_
function Mesh.MeshData:GetTangents(outTangents) end
---@param outColors NativeArray_Color_
function Mesh.MeshData:GetColors(outColors) end
---@param outColors NativeArray_Color32_
function Mesh.MeshData:GetColors(outColors) end
---@param channel number
---@param outUVs NativeArray_Vector2_
function Mesh.MeshData:GetUVs(channel, outUVs) end
---@param channel number
---@param outUVs NativeArray_Vector3_
function Mesh.MeshData:GetUVs(channel, outUVs) end
---@param channel number
---@param outUVs NativeArray_Vector4_
function Mesh.MeshData:GetUVs(channel, outUVs) end
---@param stream number
---@return NativeArray_T_
function Mesh.MeshData:GetVertexData(stream) end
---@param vertexCount number
---@param attributes VertexAttributeDescriptor[]
function Mesh.MeshData:SetVertexBufferParams(vertexCount, attributes) end
---@param vertexCount number
---@param attributes NativeArray_VertexAttributeDescriptor_
function Mesh.MeshData:SetVertexBufferParams(vertexCount, attributes) end
---@param indexCount number
---@param format IndexFormat
function Mesh.MeshData:SetIndexBufferParams(indexCount, format) end
---@param outIndices NativeArray_UInt16_
---@param submesh number
---@param applyBaseVertex boolean
function Mesh.MeshData:GetIndices(outIndices, submesh, applyBaseVertex) end
---@param outIndices NativeArray_number_
---@param submesh number
---@param applyBaseVertex boolean
function Mesh.MeshData:GetIndices(outIndices, submesh, applyBaseVertex) end
---@return NativeArray_T_
function Mesh.MeshData:GetIndexData() end
---@param index number
---@return SubMeshDescriptor
function Mesh.MeshData:GetSubMesh(index) end
---@param index number
---@param desc SubMeshDescriptor
---@param flags MeshUpdateFlags
function Mesh.MeshData:SetSubMesh(index, desc, flags) end

---@class Mesh.MeshDataArray
---@field Length number
Mesh.MeshDataArray = {}
function Mesh.MeshDataArray:Dispose() end

---@class MeshFilter : Component
---@field sharedMesh Mesh
---@field mesh Mesh
MeshFilter = {}

---@class MeshRenderer : Renderer
---@field additionalVertexStreams Mesh
---@field enlightenVertexStream Mesh
---@field subMeshStartIndex number
MeshRenderer = {}

---@class MeshTopology
---@field Triangles MeshTopology
---@field Quads MeshTopology
---@field Lines MeshTopology
---@field LineStrip MeshTopology
---@field Points MeshTopology
MeshTopology = {}

---@class MeshUpdateFlags
---@field Default MeshUpdateFlags
---@field DontValidateIndices MeshUpdateFlags
---@field DontResetBoneBounds MeshUpdateFlags
---@field DontNotifyMeshUsers MeshUpdateFlags
---@field DontRecalculateBounds MeshUpdateFlags
MeshUpdateFlags = {}

---@class MessageEventArgs
---@field playerId number
---@field data number[]
MessageEventArgs = {}

---@class MissingComponentException : SystemException
MissingComponentException = {}

---@class MissingReferenceException : SystemException
MissingReferenceException = {}

---@class MixedLightingMode
---@field IndirectOnly MixedLightingMode
---@field Shadowmask MixedLightingMode
---@field Subtractive MixedLightingMode
MixedLightingMode = {}

---@class MonoBehaviour : Behaviour
---@field useGUILayout boolean
MonoBehaviour = {}
---@return boolean
function MonoBehaviour:IsInvoking() end
function MonoBehaviour:CancelInvoke() end
---@param methodName string
---@param time number
function MonoBehaviour:Invoke(methodName, time) end
---@param methodName string
---@param time number
---@param repeatRate number
function MonoBehaviour:InvokeRepeating(methodName, time, repeatRate) end
---@param methodName string
function MonoBehaviour:CancelInvoke(methodName) end
---@param methodName string
---@return boolean
function MonoBehaviour:IsInvoking(methodName) end
---@param methodName string
---@return Coroutine
function MonoBehaviour:StartCoroutine(methodName) end
---@param methodName string
---@param value any
---@return Coroutine
function MonoBehaviour:StartCoroutine(methodName, value) end
---@param routine IEnumerator
---@return Coroutine
function MonoBehaviour:StartCoroutine(routine) end
---@param routine IEnumerator
---@return Coroutine
function MonoBehaviour:StartCoroutine_Auto(routine) end
---@param routine IEnumerator
function MonoBehaviour:StopCoroutine(routine) end
---@param routine Coroutine
function MonoBehaviour:StopCoroutine(routine) end
---@param methodName string
function MonoBehaviour:StopCoroutine(methodName) end
function MonoBehaviour:StopAllCoroutines() end
---@param message any
function MonoBehaviour.print(message) end

---@class MotionVectorGenerationMode
---@field Camera MotionVectorGenerationMode
---@field Object MotionVectorGenerationMode
---@field ForceNoMotion MotionVectorGenerationMode
MotionVectorGenerationMode = {}

---@class MustExtensions
MustExtensions = {}
---@param value boolean
function MustExtensions.MustBeTrue(value) end
---@param value boolean
---@param message string
function MustExtensions.MustBeTrue(value, message) end
---@param value boolean
function MustExtensions.MustBeFalse(value) end
---@param value boolean
---@param message string
function MustExtensions.MustBeFalse(value, message) end
---@param actual number
---@param expected number
function MustExtensions.MustBeApproximatelyEqual(actual, expected) end
---@param actual number
---@param expected number
---@param message string
function MustExtensions.MustBeApproximatelyEqual(actual, expected, message) end
---@param actual number
---@param expected number
---@param tolerance number
function MustExtensions.MustBeApproximatelyEqual(actual, expected, tolerance) end
---@param actual number
---@param expected number
---@param tolerance number
---@param message string
function MustExtensions.MustBeApproximatelyEqual(actual, expected, tolerance, message) end
---@param actual number
---@param expected number
function MustExtensions.MustNotBeApproximatelyEqual(actual, expected) end
---@param actual number
---@param expected number
---@param message string
function MustExtensions.MustNotBeApproximatelyEqual(actual, expected, message) end
---@param actual number
---@param expected number
---@param tolerance number
function MustExtensions.MustNotBeApproximatelyEqual(actual, expected, tolerance) end
---@param actual number
---@param expected number
---@param tolerance number
---@param message string
function MustExtensions.MustNotBeApproximatelyEqual(actual, expected, tolerance, message) end
---@param actual T
---@param expected T
function MustExtensions.MustBeEqual(actual, expected) end
---@param actual T
---@param expected T
---@param message string
function MustExtensions.MustBeEqual(actual, expected, message) end
---@param actual T
---@param expected T
function MustExtensions.MustNotBeEqual(actual, expected) end
---@param actual T
---@param expected T
---@param message string
function MustExtensions.MustNotBeEqual(actual, expected, message) end
---@param expected T
function MustExtensions.MustBeNull(expected) end
---@param expected T
---@param message string
function MustExtensions.MustBeNull(expected, message) end
---@param expected T
function MustExtensions.MustNotBeNull(expected) end
---@param expected T
---@param message string
function MustExtensions.MustNotBeNull(expected, message) end

---@class NativeArrayOptions
---@field UninitializedMemory NativeArrayOptions
---@field ClearMemory NativeArrayOptions
NativeArrayOptions = {}

---@class NativeArrayUnsafeUtility
NativeArrayUnsafeUtility = {}
---@param dataPointer Void_
---@param length number
---@param allocator Allocator
---@return NativeArray_T_
function NativeArrayUnsafeUtility.ConvertExistingDataToNativeArray(dataPointer, length, allocator) end
---@param nativeArray NativeArray_T_
---@return Void_
function NativeArrayUnsafeUtility.GetUnsafePtr(nativeArray) end
---@param nativeArray NativeArray_T_
---@return Void_
function NativeArrayUnsafeUtility.GetUnsafeReadOnlyPtr(nativeArray) end
---@param nativeArray ReadOnly_T_
---@return Void_
function NativeArrayUnsafeUtility.GetUnsafeReadOnlyPtr(nativeArray) end
---@param nativeArray NativeArray_T_
---@return Void_
function NativeArrayUnsafeUtility.GetUnsafeBufferPointerWithoutChecks(nativeArray) end

---@class NativeContainerSupportsDeferredConvertListToArray : Attribute
NativeContainerSupportsDeferredConvertListToArray = {}

---@class NativeLeakDetection
---@field Mode NativeLeakDetectionMode
NativeLeakDetection = {}

---@class NativeLeakDetectionMode
---@field EnabledWithStackTrace NativeLeakDetectionMode
---@field Enabled NativeLeakDetectionMode
---@field Disabled NativeLeakDetectionMode
NativeLeakDetectionMode = {}

---@class NativeSliceExtensions
NativeSliceExtensions = {}
---@param thisArray NativeArray_T_
---@return NativeSlice_T_
function NativeSliceExtensions.Slice(thisArray) end
---@param thisArray NativeArray_T_
---@param start number
---@return NativeSlice_T_
function NativeSliceExtensions.Slice(thisArray, start) end
---@param thisArray NativeArray_T_
---@param start number
---@param length number
---@return NativeSlice_T_
function NativeSliceExtensions.Slice(thisArray, start, length) end
---@param thisSlice NativeSlice_T_
---@return NativeSlice_T_
function NativeSliceExtensions.Slice(thisSlice) end
---@param thisSlice NativeSlice_T_
---@param start number
---@return NativeSlice_T_
function NativeSliceExtensions.Slice(thisSlice, start) end
---@param thisSlice NativeSlice_T_
---@param start number
---@param length number
---@return NativeSlice_T_
function NativeSliceExtensions.Slice(thisSlice, start, length) end

---@class NativeSliceUnsafeUtility
NativeSliceUnsafeUtility = {}
---@param dataPointer Void_
---@param stride number
---@param length number
---@return NativeSlice_T_
function NativeSliceUnsafeUtility.ConvertExistingDataToNativeSlice(dataPointer, stride, length) end
---@param nativeSlice NativeSlice_T_
---@return Void_
function NativeSliceUnsafeUtility.GetUnsafePtr(nativeSlice) end
---@param nativeSlice NativeSlice_T_
---@return Void_
function NativeSliceUnsafeUtility.GetUnsafeReadOnlyPtr(nativeSlice) end

---@class NetworkReachability
---@field NotReachable NetworkReachability
---@field ReachableViaCarrierDataNetwork NetworkReachability
---@field ReachableViaLocalAreaNetwork NetworkReachability
NetworkReachability = {}

---@class Notification
---@field id PropertyName
Notification = {}

---@class NPOTSupport
---@field None NPOTSupport
---@field Restricted NPOTSupport
---@field Full NPOTSupport
NPOTSupport = {}

---@class Object
---@field name string
---@field hideFlags HideFlags
Object = {}
---@return number
function Object:GetInstanceID() end
---@return number
function Object:GetHashCode() end
---@param other any
---@return boolean
function Object:Equals(other) end
---@param original Object
---@param position Vector3
---@param rotation Quaternion
---@return Object
function Object.Instantiate(original, position, rotation) end
---@param original Object
---@param position Vector3
---@param rotation Quaternion
---@param parent Transform
---@return Object
function Object.Instantiate(original, position, rotation, parent) end
---@param original Object
---@return Object
function Object.Instantiate(original) end
---@param original Object
---@param parent Transform
---@return Object
function Object.Instantiate(original, parent) end
---@param original Object
---@param parent Transform
---@param instantiateInWorldSpace boolean
---@return Object
function Object.Instantiate(original, parent, instantiateInWorldSpace) end
---@param original T
---@return T
function Object.Instantiate(original) end
---@param original T
---@param position Vector3
---@param rotation Quaternion
---@return T
function Object.Instantiate(original, position, rotation) end
---@param original T
---@param position Vector3
---@param rotation Quaternion
---@param parent Transform
---@return T
function Object.Instantiate(original, position, rotation, parent) end
---@param original T
---@param parent Transform
---@return T
function Object.Instantiate(original, parent) end
---@param original T
---@param parent Transform
---@param worldPositionStays boolean
---@return T
function Object.Instantiate(original, parent, worldPositionStays) end
---@param obj Object
---@param t number
function Object.Destroy(obj, t) end
---@param obj Object
function Object.Destroy(obj) end
---@param obj Object
---@param allowDestroyingAssets boolean
function Object.DestroyImmediate(obj, allowDestroyingAssets) end
---@param obj Object
function Object.DestroyImmediate(obj) end
---@param type Type
---@return Object[]
function Object.FindObjectsOfType(type) end
---@param type Type
---@param includeInactive boolean
---@return Object[]
function Object.FindObjectsOfType(type, includeInactive) end
---@param target Object
function Object.DontDestroyOnLoad(target) end
---@param obj Object
---@param t number
function Object.DestroyObject(obj, t) end
---@param obj Object
function Object.DestroyObject(obj) end
---@param type Type
---@return Object[]
function Object.FindSceneObjectsOfType(type) end
---@param type Type
---@return Object[]
function Object.FindObjectsOfTypeIncludingAssets(type) end
---@return T[]
function Object.FindObjectsOfType() end
---@param includeInactive boolean
---@return T[]
function Object.FindObjectsOfType(includeInactive) end
---@return T
function Object.FindObjectOfType() end
---@param includeInactive boolean
---@return T
function Object.FindObjectOfType(includeInactive) end
---@param type Type
---@return Object[]
function Object.FindObjectsOfTypeAll(type) end
---@param type Type
---@return Object
function Object.FindObjectOfType(type) end
---@param type Type
---@param includeInactive boolean
---@return Object
function Object.FindObjectOfType(type, includeInactive) end
---@return string
function Object:ToString() end

---@class OcclusionArea : Component
---@field center Vector3
---@field size Vector3
OcclusionArea = {}

---@class OcclusionPortal : Component
---@field open boolean
OcclusionPortal = {}

---@class OnDemandRendering
---@field willCurrentFrameRender boolean
---@field renderFrameInterval number
---@field effectiveRenderFrameRate number
OnDemandRendering = {}

---@class OpaqueSortMode
---@field Default OpaqueSortMode
---@field FrontToBack OpaqueSortMode
---@field NoDistanceSort OpaqueSortMode
OpaqueSortMode = {}

---@class OpenGLESVersion
---@field None OpenGLESVersion
---@field OpenGLES20 OpenGLESVersion
---@field OpenGLES30 OpenGLESVersion
---@field OpenGLES31 OpenGLESVersion
---@field OpenGLES31AEP OpenGLESVersion
---@field OpenGLES32 OpenGLESVersion
OpenGLESVersion = {}

---@class OperatingSystemFamily
---@field Other OperatingSystemFamily
---@field MacOSX OperatingSystemFamily
---@field Windows OperatingSystemFamily
---@field Linux OperatingSystemFamily
OperatingSystemFamily = {}

---@class PassType
---@field Normal PassType
---@field Vertex PassType
---@field VertexLM PassType
---@field VertexLMRGBM PassType
---@field ForwardBase PassType
---@field ForwardAdd PassType
---@field LightPrePassBase PassType
---@field LightPrePassFinal PassType
---@field ShadowCaster PassType
---@field Deferred PassType
---@field Meta PassType
---@field MotionVectors PassType
---@field ScriptableRenderPipeline PassType
---@field ScriptableRenderPipelineDefaultUnlit PassType
PassType = {}

---@class PerObjectData
---@field None PerObjectData
---@field LightProbe PerObjectData
---@field ReflectionProbes PerObjectData
---@field LightProbeProxyVolume PerObjectData
---@field Lightmaps PerObjectData
---@field LightData PerObjectData
---@field MotionVectors PerObjectData
---@field LightIndices PerObjectData
---@field ReflectionProbeData PerObjectData
---@field OcclusionProbe PerObjectData
---@field OcclusionProbeProxyVolume PerObjectData
---@field ShadowMask PerObjectData
PerObjectData = {}

---@class PersistentListenerMode
---@field EventDefined PersistentListenerMode
---@field Void PersistentListenerMode
---@field Object PersistentListenerMode
---@field Int PersistentListenerMode
---@field Float PersistentListenerMode
---@field String PersistentListenerMode
---@field Bool PersistentListenerMode
PersistentListenerMode = {}

---@class PhotoCapture
---@field SupportedResolutions IEnumerable_Resolution_
PhotoCapture = {}
---@param showHolograms boolean
---@param onCreatedCallback PhotoCapture.OnCaptureResourceCreatedCallback
function PhotoCapture.CreateAsync(showHolograms, onCreatedCallback) end
---@param onCreatedCallback PhotoCapture.OnCaptureResourceCreatedCallback
function PhotoCapture.CreateAsync(onCreatedCallback) end
---@param setupParams CameraParameters
---@param onPhotoModeStartedCallback PhotoCapture.OnPhotoModeStartedCallback
function PhotoCapture:StartPhotoModeAsync(setupParams, onPhotoModeStartedCallback) end
---@param onPhotoModeStoppedCallback PhotoCapture.OnPhotoModeStoppedCallback
function PhotoCapture:StopPhotoModeAsync(onPhotoModeStoppedCallback) end
---@param filename string
---@param fileOutputFormat PhotoCaptureFileOutputFormat
---@param onCapturedPhotoToDiskCallback PhotoCapture.OnCapturedToDiskCallback
function PhotoCapture:TakePhotoAsync(filename, fileOutputFormat, onCapturedPhotoToDiskCallback) end
---@param onCapturedPhotoToMemoryCallback PhotoCapture.OnCapturedToMemoryCallback
function PhotoCapture:TakePhotoAsync(onCapturedPhotoToMemoryCallback) end
---@return IntPtr
function PhotoCapture:GetUnsafePointerToVideoDeviceController() end
function PhotoCapture:Dispose() end

---@class PhotoCapture.CaptureResultType
---@field Success PhotoCapture.CaptureResultType
---@field UnknownError PhotoCapture.CaptureResultType
PhotoCapture.CaptureResultType = {}

---@class PhotoCapture.PhotoCaptureResult
---@field resultType PhotoCapture.CaptureResultType
---@field hResult number
---@field success boolean
PhotoCapture.PhotoCaptureResult = {}

---@class PhotoCapture.OnCaptureResourceCreatedCallback : MulticastDelegate
PhotoCapture.OnCaptureResourceCreatedCallback = {}
---@param captureObject PhotoCapture
function PhotoCapture.OnCaptureResourceCreatedCallback:Invoke(captureObject) end
---@param captureObject PhotoCapture
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhotoCapture.OnCaptureResourceCreatedCallback:BeginInvoke(captureObject, callback, object) end
---@param result IAsyncResult
function PhotoCapture.OnCaptureResourceCreatedCallback:EndInvoke(result) end

---@class PhotoCapture.OnPhotoModeStartedCallback : MulticastDelegate
PhotoCapture.OnPhotoModeStartedCallback = {}
---@param result PhotoCapture.PhotoCaptureResult
function PhotoCapture.OnPhotoModeStartedCallback:Invoke(result) end
---@param result PhotoCapture.PhotoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhotoCapture.OnPhotoModeStartedCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function PhotoCapture.OnPhotoModeStartedCallback:EndInvoke(result) end

---@class PhotoCapture.OnPhotoModeStoppedCallback : MulticastDelegate
PhotoCapture.OnPhotoModeStoppedCallback = {}
---@param result PhotoCapture.PhotoCaptureResult
function PhotoCapture.OnPhotoModeStoppedCallback:Invoke(result) end
---@param result PhotoCapture.PhotoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhotoCapture.OnPhotoModeStoppedCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function PhotoCapture.OnPhotoModeStoppedCallback:EndInvoke(result) end

---@class PhotoCapture.OnCapturedToDiskCallback : MulticastDelegate
PhotoCapture.OnCapturedToDiskCallback = {}
---@param result PhotoCapture.PhotoCaptureResult
function PhotoCapture.OnCapturedToDiskCallback:Invoke(result) end
---@param result PhotoCapture.PhotoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhotoCapture.OnCapturedToDiskCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function PhotoCapture.OnCapturedToDiskCallback:EndInvoke(result) end

---@class PhotoCapture.OnCapturedToMemoryCallback : MulticastDelegate
PhotoCapture.OnCapturedToMemoryCallback = {}
---@param result PhotoCapture.PhotoCaptureResult
---@param photoCaptureFrame PhotoCaptureFrame
function PhotoCapture.OnCapturedToMemoryCallback:Invoke(result, photoCaptureFrame) end
---@param result PhotoCapture.PhotoCaptureResult
---@param photoCaptureFrame PhotoCaptureFrame
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhotoCapture.OnCapturedToMemoryCallback:BeginInvoke(result, photoCaptureFrame, callback, object) end
---@param result IAsyncResult
function PhotoCapture.OnCapturedToMemoryCallback:EndInvoke(result) end

---@class PhotoCaptureFileOutputFormat
---@field PNG PhotoCaptureFileOutputFormat
---@field JPG PhotoCaptureFileOutputFormat
PhotoCaptureFileOutputFormat = {}

---@class PhotoCaptureFrame
---@field dataLength number
---@field hasLocationData boolean
---@field pixelFormat CapturePixelFormat
PhotoCaptureFrame = {}
---@return boolean, Matrix4x4
function PhotoCaptureFrame:TryGetCameraToWorldMatrix() end
---@return boolean, Matrix4x4
function PhotoCaptureFrame:TryGetProjectionMatrix() end
---@param nearClipPlane number
---@param farClipPlane number
---@return boolean, Matrix4x4
function PhotoCaptureFrame:TryGetProjectionMatrix(nearClipPlane, farClipPlane) end
---@param targetTexture Texture2D
function PhotoCaptureFrame:UploadImageDataToTexture(targetTexture) end
---@return IntPtr
function PhotoCaptureFrame:GetUnsafePointerToBuffer() end
---@param byteBuffer List_number_
function PhotoCaptureFrame:CopyRawImageDataIntoBuffer(byteBuffer) end
function PhotoCaptureFrame:Dispose() end

---@class PhraseRecognitionSystem
---@field isSupported boolean
---@field Status SpeechSystemStatus
PhraseRecognitionSystem = {}
function PhraseRecognitionSystem.Restart() end
function PhraseRecognitionSystem.Shutdown() end

---@class PhraseRecognitionSystem.ErrorDelegate : MulticastDelegate
PhraseRecognitionSystem.ErrorDelegate = {}
---@param errorCode SpeechError
function PhraseRecognitionSystem.ErrorDelegate:Invoke(errorCode) end
---@param errorCode SpeechError
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhraseRecognitionSystem.ErrorDelegate:BeginInvoke(errorCode, callback, object) end
---@param result IAsyncResult
function PhraseRecognitionSystem.ErrorDelegate:EndInvoke(result) end

---@class PhraseRecognitionSystem.StatusDelegate : MulticastDelegate
PhraseRecognitionSystem.StatusDelegate = {}
---@param status SpeechSystemStatus
function PhraseRecognitionSystem.StatusDelegate:Invoke(status) end
---@param status SpeechSystemStatus
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhraseRecognitionSystem.StatusDelegate:BeginInvoke(status, callback, object) end
---@param result IAsyncResult
function PhraseRecognitionSystem.StatusDelegate:EndInvoke(result) end

---@class PhraseRecognizedEventArgs
---@field confidence ConfidenceLevel
---@field semanticMeanings SemanticMeaning[]
---@field text string
---@field phraseStartTime DateTime
---@field phraseDuration TimeSpan
PhraseRecognizedEventArgs = {}

---@class PhraseRecognizer
---@field IsRunning boolean
PhraseRecognizer = {}
function PhraseRecognizer:Start() end
function PhraseRecognizer:Stop() end
function PhraseRecognizer:Dispose() end

---@class PhraseRecognizer.PhraseRecognizedDelegate : MulticastDelegate
PhraseRecognizer.PhraseRecognizedDelegate = {}
---@param args PhraseRecognizedEventArgs
function PhraseRecognizer.PhraseRecognizedDelegate:Invoke(args) end
---@param args PhraseRecognizedEventArgs
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PhraseRecognizer.PhraseRecognizedDelegate:BeginInvoke(args, callback, object) end
---@param result IAsyncResult
function PhraseRecognizer.PhraseRecognizedDelegate:EndInvoke(result) end

---@class Ping
---@field isDone boolean
---@field time number
---@field ip string
Ping = {}
function Ping:DestroyPing() end

---@class PIX
PIX = {}
function PIX.BeginGPUCapture() end
function PIX.EndGPUCapture() end
---@return boolean
function PIX.IsAttached() end

---@class PixelPerfectRendering
---@field pixelSnapSpacing number
PixelPerfectRendering = {}

---@class Plane
---@field normal Vector3
---@field distance number
---@field flipped Plane
Plane = {}
---@param inNormal Vector3
---@param inPoint Vector3
function Plane:SetNormalAndPosition(inNormal, inPoint) end
---@param a Vector3
---@param b Vector3
---@param c Vector3
function Plane:Set3Points(a, b, c) end
function Plane:Flip() end
---@param translation Vector3
function Plane:Translate(translation) end
---@param plane Plane
---@param translation Vector3
---@return Plane
function Plane.Translate(plane, translation) end
---@param point Vector3
---@return Vector3
function Plane:ClosestPointOnPlane(point) end
---@param point Vector3
---@return number
function Plane:GetDistanceToPoint(point) end
---@param point Vector3
---@return boolean
function Plane:GetSide(point) end
---@param inPt0 Vector3
---@param inPt1 Vector3
---@return boolean
function Plane:SameSide(inPt0, inPt1) end
---@param ray Ray
---@return boolean, number
function Plane:Raycast(ray) end
---@return string
function Plane:ToString() end
---@param format string
---@return string
function Plane:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Plane:ToString(format, formatProvider) end

---@class PlatformKeywordSet
PlatformKeywordSet = {}
---@param define BuiltinShaderDefine
---@return boolean
function PlatformKeywordSet:IsEnabled(define) end
---@param define BuiltinShaderDefine
function PlatformKeywordSet:Enable(define) end
---@param define BuiltinShaderDefine
function PlatformKeywordSet:Disable(define) end

---@class Playable
---@field Null Playable
Playable = {}
---@param graph PlayableGraph
---@param inputCount number
---@return Playable
function Playable.Create(graph, inputCount) end
---@return PlayableHandle
function Playable:GetHandle() end
---@return boolean
function Playable:IsPlayableOfType() end
---@return Type
function Playable:GetPlayableType() end
---@param other Playable
---@return boolean
function Playable:Equals(other) end

---@class PlayableAsset : ScriptableObject
---@field duration number
---@field outputs IEnumerable_PlayableBinding_
PlayableAsset = {}
---@param graph PlayableGraph
---@param owner GameObject
---@return Playable
function PlayableAsset:CreatePlayable(graph, owner) end

---@class PlayableBehaviour
PlayableBehaviour = {}
---@param playable Playable
function PlayableBehaviour:OnGraphStart(playable) end
---@param playable Playable
function PlayableBehaviour:OnGraphStop(playable) end
---@param playable Playable
function PlayableBehaviour:OnPlayableCreate(playable) end
---@param playable Playable
function PlayableBehaviour:OnPlayableDestroy(playable) end
---@param playable Playable
---@param info FrameData
function PlayableBehaviour:OnBehaviourDelay(playable, info) end
---@param playable Playable
---@param info FrameData
function PlayableBehaviour:OnBehaviourPlay(playable, info) end
---@param playable Playable
---@param info FrameData
function PlayableBehaviour:OnBehaviourPause(playable, info) end
---@param playable Playable
---@param info FrameData
function PlayableBehaviour:PrepareData(playable, info) end
---@param playable Playable
---@param info FrameData
function PlayableBehaviour:PrepareFrame(playable, info) end
---@param playable Playable
---@param info FrameData
---@param playerData any
function PlayableBehaviour:ProcessFrame(playable, info, playerData) end
---@return any
function PlayableBehaviour:Clone() end

---@class PlayableBinding
---@field None PlayableBinding[]
---@field DefaultDuration number
---@field streamName string
---@field sourceObject Object
---@field outputTargetType Type
---@field sourceBindingType Type
---@field streamType DataStreamType
PlayableBinding = {}

---@class PlayableExtensions
PlayableExtensions = {}
---@param playable U
---@return boolean
function PlayableExtensions.IsNull(playable) end
---@param playable U
---@return boolean
function PlayableExtensions.IsValid(playable) end
---@param playable U
function PlayableExtensions.Destroy(playable) end
---@param playable U
---@return PlayableGraph
function PlayableExtensions.GetGraph(playable) end
---@param playable U
---@param value PlayState
function PlayableExtensions.SetPlayState(playable, value) end
---@param playable U
---@return PlayState
function PlayableExtensions.GetPlayState(playable) end
---@param playable U
function PlayableExtensions.Play(playable) end
---@param playable U
function PlayableExtensions.Pause(playable) end
---@param playable U
---@param value number
function PlayableExtensions.SetSpeed(playable, value) end
---@param playable U
---@return number
function PlayableExtensions.GetSpeed(playable) end
---@param playable U
---@param value number
function PlayableExtensions.SetDuration(playable, value) end
---@param playable U
---@return number
function PlayableExtensions.GetDuration(playable) end
---@param playable U
---@param value number
function PlayableExtensions.SetTime(playable, value) end
---@param playable U
---@return number
function PlayableExtensions.GetTime(playable) end
---@param playable U
---@return number
function PlayableExtensions.GetPreviousTime(playable) end
---@param playable U
---@param value boolean
function PlayableExtensions.SetDone(playable, value) end
---@param playable U
---@return boolean
function PlayableExtensions.IsDone(playable) end
---@param playable U
---@param value boolean
function PlayableExtensions.SetPropagateSetTime(playable, value) end
---@param playable U
---@return boolean
function PlayableExtensions.GetPropagateSetTime(playable) end
---@param playable U
---@return boolean
function PlayableExtensions.CanChangeInputs(playable) end
---@param playable U
---@return boolean
function PlayableExtensions.CanSetWeights(playable) end
---@param playable U
---@return boolean
function PlayableExtensions.CanDestroy(playable) end
---@param playable U
---@param value number
function PlayableExtensions.SetInputCount(playable, value) end
---@param playable U
---@return number
function PlayableExtensions.GetInputCount(playable) end
---@param playable U
---@param value number
function PlayableExtensions.SetOutputCount(playable, value) end
---@param playable U
---@return number
function PlayableExtensions.GetOutputCount(playable) end
---@param playable U
---@param inputPort number
---@return Playable
function PlayableExtensions.GetInput(playable, inputPort) end
---@param playable U
---@param outputPort number
---@return Playable
function PlayableExtensions.GetOutput(playable, outputPort) end
---@param playable U
---@param inputIndex number
---@param weight number
function PlayableExtensions.SetInputWeight(playable, inputIndex, weight) end
---@param playable U
---@param input V
---@param weight number
function PlayableExtensions.SetInputWeight(playable, input, weight) end
---@param playable U
---@param inputIndex number
---@return number
function PlayableExtensions.GetInputWeight(playable, inputIndex) end
---@param playable U
---@param inputIndex number
---@param sourcePlayable V
---@param sourceOutputIndex number
function PlayableExtensions.ConnectInput(playable, inputIndex, sourcePlayable, sourceOutputIndex) end
---@param playable U
---@param inputIndex number
---@param sourcePlayable V
---@param sourceOutputIndex number
---@param weight number
function PlayableExtensions.ConnectInput(playable, inputIndex, sourcePlayable, sourceOutputIndex, weight) end
---@param playable U
---@param inputPort number
function PlayableExtensions.DisconnectInput(playable, inputPort) end
---@param playable U
---@param sourcePlayable V
---@param sourceOutputIndex number
---@param weight number
---@return number
function PlayableExtensions.AddInput(playable, sourcePlayable, sourceOutputIndex, weight) end
---@param playable U
---@param delay number
function PlayableExtensions.SetDelay(playable, delay) end
---@param playable U
---@return number
function PlayableExtensions.GetDelay(playable) end
---@param playable U
---@return boolean
function PlayableExtensions.IsDelayed(playable) end
---@param playable U
---@param value number
function PlayableExtensions.SetLeadTime(playable, value) end
---@param playable U
---@return number
function PlayableExtensions.GetLeadTime(playable) end
---@param playable U
---@return PlayableTraversalMode
function PlayableExtensions.GetTraversalMode(playable) end
---@param playable U
---@param mode PlayableTraversalMode
function PlayableExtensions.SetTraversalMode(playable, mode) end

---@class PlayableGraph
PlayableGraph = {}
---@param index number
---@return Playable
function PlayableGraph:GetRootPlayable(index) end
---@param source U
---@param sourceOutputPort number
---@param destination V
---@param destinationInputPort number
---@return boolean
function PlayableGraph:Connect(source, sourceOutputPort, destination, destinationInputPort) end
---@param input U
---@param inputPort number
function PlayableGraph:Disconnect(input, inputPort) end
---@param playable U
function PlayableGraph:DestroyPlayable(playable) end
---@param playable U
function PlayableGraph:DestroySubgraph(playable) end
---@param output U
function PlayableGraph:DestroyOutput(output) end
---@return number
function PlayableGraph:GetOutputCountByType() end
---@param index number
---@return PlayableOutput
function PlayableGraph:GetOutput(index) end
---@param index number
---@return PlayableOutput
function PlayableGraph:GetOutputByType(index) end
function PlayableGraph:Evaluate() end
---@return PlayableGraph
function PlayableGraph.Create() end
---@param name string
---@return PlayableGraph
function PlayableGraph.Create(name) end
function PlayableGraph:Destroy() end
---@return boolean
function PlayableGraph:IsValid() end
---@return boolean
function PlayableGraph:IsPlaying() end
---@return boolean
function PlayableGraph:IsDone() end
function PlayableGraph:Play() end
function PlayableGraph:Stop() end
---@param deltaTime number
function PlayableGraph:Evaluate(deltaTime) end
---@return DirectorUpdateMode
function PlayableGraph:GetTimeUpdateMode() end
---@param value DirectorUpdateMode
function PlayableGraph:SetTimeUpdateMode(value) end
---@return IExposedPropertyTable
function PlayableGraph:GetResolver() end
---@param value IExposedPropertyTable
function PlayableGraph:SetResolver(value) end
---@return number
function PlayableGraph:GetPlayableCount() end
---@return number
function PlayableGraph:GetRootPlayableCount() end
---@return number
function PlayableGraph:GetOutputCount() end

---@class PlayableHandle
---@field Null PlayableHandle
PlayableHandle = {}
---@param p any
---@return boolean
function PlayableHandle:Equals(p) end
---@param other PlayableHandle
---@return boolean
function PlayableHandle:Equals(other) end
---@return number
function PlayableHandle:GetHashCode() end

---@class PlayableOutput
---@field Null PlayableOutput
PlayableOutput = {}
---@return PlayableOutputHandle
function PlayableOutput:GetHandle() end
---@return boolean
function PlayableOutput:IsPlayableOutputOfType() end
---@return Type
function PlayableOutput:GetPlayableOutputType() end
---@param other PlayableOutput
---@return boolean
function PlayableOutput:Equals(other) end

---@class PlayableOutputExtensions
PlayableOutputExtensions = {}
---@param output U
---@return boolean
function PlayableOutputExtensions.IsOutputNull(output) end
---@param output U
---@return boolean
function PlayableOutputExtensions.IsOutputValid(output) end
---@param output U
---@return Object
function PlayableOutputExtensions.GetReferenceObject(output) end
---@param output U
---@param value Object
function PlayableOutputExtensions.SetReferenceObject(output, value) end
---@param output U
---@return Object
function PlayableOutputExtensions.GetUserData(output) end
---@param output U
---@param value Object
function PlayableOutputExtensions.SetUserData(output, value) end
---@param output U
---@return Playable
function PlayableOutputExtensions.GetSourcePlayable(output) end
---@param output U
---@param value V
function PlayableOutputExtensions.SetSourcePlayable(output, value) end
---@param output U
---@param value V
---@param port number
function PlayableOutputExtensions.SetSourcePlayable(output, value, port) end
---@param output U
---@return number
function PlayableOutputExtensions.GetSourceOutputPort(output) end
---@param output U
---@return number
function PlayableOutputExtensions.GetWeight(output) end
---@param output U
---@param value number
function PlayableOutputExtensions.SetWeight(output, value) end
---@param output U
---@param origin Playable
---@param notification INotification
---@param context any
function PlayableOutputExtensions.PushNotification(output, origin, notification, context) end
---@param output U
---@return INotificationReceiver[]
function PlayableOutputExtensions.GetNotificationReceivers(output) end
---@param output U
---@param receiver INotificationReceiver
function PlayableOutputExtensions.AddNotificationReceiver(output, receiver) end
---@param output U
---@param receiver INotificationReceiver
function PlayableOutputExtensions.RemoveNotificationReceiver(output, receiver) end
---@param output U
---@return number
function PlayableOutputExtensions.GetSourceInputPort(output) end
---@param output U
---@param value number
function PlayableOutputExtensions.SetSourceInputPort(output, value) end
---@param output U
---@param value number
function PlayableOutputExtensions.SetSourceOutputPort(output, value) end

---@class PlayableOutputHandle
---@field Null PlayableOutputHandle
PlayableOutputHandle = {}
---@return number
function PlayableOutputHandle:GetHashCode() end
---@param p any
---@return boolean
function PlayableOutputHandle:Equals(p) end
---@param other PlayableOutputHandle
---@return boolean
function PlayableOutputHandle:Equals(other) end

---@class PlayableTraversalMode
---@field Mix PlayableTraversalMode
---@field Passthrough PlayableTraversalMode
PlayableTraversalMode = {}

---@class PlayerConnection : ScriptableObject
---@field instance PlayerConnection
---@field isConnected boolean
PlayerConnection = {}
function PlayerConnection:OnEnable() end
---@param messageId Guid
---@param callback UnityAction_MessageEventArgs_
function PlayerConnection:Register(messageId, callback) end
---@param messageId Guid
---@param callback UnityAction_MessageEventArgs_
function PlayerConnection:Unregister(messageId, callback) end
---@param callback UnityAction_number_
function PlayerConnection:RegisterConnection(callback) end
---@param callback UnityAction_number_
function PlayerConnection:RegisterDisconnection(callback) end
---@param callback UnityAction_number_
function PlayerConnection:UnregisterConnection(callback) end
---@param callback UnityAction_number_
function PlayerConnection:UnregisterDisconnection(callback) end
---@param messageId Guid
---@param data number[]
function PlayerConnection:Send(messageId, data) end
---@param messageId Guid
---@param data number[]
---@return boolean
function PlayerConnection:TrySend(messageId, data) end
---@param messageId Guid
---@param timeout number
---@return boolean
function PlayerConnection:BlockUntilRecvMsg(messageId, timeout) end
function PlayerConnection:DisconnectAll() end

---@class PlayerLoop
PlayerLoop = {}
---@return PlayerLoopSystem
function PlayerLoop.GetDefaultPlayerLoop() end
---@return PlayerLoopSystem
function PlayerLoop.GetCurrentPlayerLoop() end
---@param loop PlayerLoopSystem
function PlayerLoop.SetPlayerLoop(loop) end

---@class PlayerLoopSystem
---@field type Type
---@field subSystemList PlayerLoopSystem[]
---@field updateDelegate PlayerLoopSystem.UpdateFunction
---@field updateFunction IntPtr
---@field loopConditionFunction IntPtr
PlayerLoopSystem = {}
---@return string
function PlayerLoopSystem:ToString() end

---@class PlayerLoopSystem.UpdateFunction : MulticastDelegate
PlayerLoopSystem.UpdateFunction = {}
function PlayerLoopSystem.UpdateFunction:Invoke() end
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function PlayerLoopSystem.UpdateFunction:BeginInvoke(callback, object) end
---@param result IAsyncResult
function PlayerLoopSystem.UpdateFunction:EndInvoke(result) end

---@class PlayerPrefs
PlayerPrefs = {}
---@param key string
---@param value number
function PlayerPrefs.SetInt(key, value) end
---@param key string
---@param defaultValue number
---@return number
function PlayerPrefs.GetInt(key, defaultValue) end
---@param key string
---@return number
function PlayerPrefs.GetInt(key) end
---@param key string
---@param value number
function PlayerPrefs.SetFloat(key, value) end
---@param key string
---@param defaultValue number
---@return number
function PlayerPrefs.GetFloat(key, defaultValue) end
---@param key string
---@return number
function PlayerPrefs.GetFloat(key) end
---@param key string
---@param value string
function PlayerPrefs.SetString(key, value) end
---@param key string
---@param defaultValue string
---@return string
function PlayerPrefs.GetString(key, defaultValue) end
---@param key string
---@return string
function PlayerPrefs.GetString(key) end
---@param key string
---@return boolean
function PlayerPrefs.HasKey(key) end
---@param key string
function PlayerPrefs.DeleteKey(key) end
function PlayerPrefs.DeleteAll() end
function PlayerPrefs.Save() end

---@class PlayerPrefsException : Exception
PlayerPrefsException = {}

---@class PlayState
---@field Paused PlayState
---@field Playing PlayState
---@field Delayed PlayState
PlayState = {}

---@class Pose
---@field position Vector3
---@field rotation Quaternion
---@field forward Vector3
---@field right Vector3
---@field up Vector3
---@field identity Pose
Pose = {}
---@return string
function Pose:ToString() end
---@param format string
---@return string
function Pose:ToString(format) end
---@param lhs Pose
---@return Pose
function Pose:GetTransformedBy(lhs) end
---@param lhs Transform
---@return Pose
function Pose:GetTransformedBy(lhs) end
---@param obj any
---@return boolean
function Pose:Equals(obj) end
---@param other Pose
---@return boolean
function Pose:Equals(other) end
---@return number
function Pose:GetHashCode() end

---@class PostLateUpdate
PostLateUpdate = {}

---@class PostLateUpdate.PlayerSendFrameStarted
PostLateUpdate.PlayerSendFrameStarted = {}

---@class PostLateUpdate.UpdateRectTransform
PostLateUpdate.UpdateRectTransform = {}

---@class PostLateUpdate.UpdateCanvasRectTransform
PostLateUpdate.UpdateCanvasRectTransform = {}

---@class PostLateUpdate.PlayerUpdateCanvases
PostLateUpdate.PlayerUpdateCanvases = {}

---@class PostLateUpdate.UpdateAudio
PostLateUpdate.UpdateAudio = {}

---@class PostLateUpdate.UpdateVideo
PostLateUpdate.UpdateVideo = {}

---@class PostLateUpdate.DirectorLateUpdate
PostLateUpdate.DirectorLateUpdate = {}

---@class PostLateUpdate.ScriptRunDelayedDynamicFrameRate
PostLateUpdate.ScriptRunDelayedDynamicFrameRate = {}

---@class PostLateUpdate.VFXUpdate
PostLateUpdate.VFXUpdate = {}

---@class PostLateUpdate.ParticleSystemEndUpdateAll
PostLateUpdate.ParticleSystemEndUpdateAll = {}

---@class PostLateUpdate.EndGraphicsJobsAfterScriptLateUpdate
PostLateUpdate.EndGraphicsJobsAfterScriptLateUpdate = {}

---@class PostLateUpdate.UpdateSubstance
PostLateUpdate.UpdateSubstance = {}

---@class PostLateUpdate.UpdateCustomRenderTextures
PostLateUpdate.UpdateCustomRenderTextures = {}

---@class PostLateUpdate.XRPostLateUpdate
PostLateUpdate.XRPostLateUpdate = {}

---@class PostLateUpdate.UpdateAllRenderers
PostLateUpdate.UpdateAllRenderers = {}

---@class PostLateUpdate.UpdateLightProbeProxyVolumes
PostLateUpdate.UpdateLightProbeProxyVolumes = {}

---@class PostLateUpdate.EnlightenRuntimeUpdate
PostLateUpdate.EnlightenRuntimeUpdate = {}

---@class PostLateUpdate.UpdateAllSkinnedMeshes
PostLateUpdate.UpdateAllSkinnedMeshes = {}

---@class PostLateUpdate.ProcessWebSendMessages
PostLateUpdate.ProcessWebSendMessages = {}

---@class PostLateUpdate.SortingGroupsUpdate
PostLateUpdate.SortingGroupsUpdate = {}

---@class PostLateUpdate.UpdateVideoTextures
PostLateUpdate.UpdateVideoTextures = {}

---@class PostLateUpdate.DirectorRenderImage
PostLateUpdate.DirectorRenderImage = {}

---@class PostLateUpdate.PlayerEmitCanvasGeometry
PostLateUpdate.PlayerEmitCanvasGeometry = {}

---@class PostLateUpdate.FinishFrameRendering
PostLateUpdate.FinishFrameRendering = {}

---@class PostLateUpdate.BatchModeUpdate
PostLateUpdate.BatchModeUpdate = {}

---@class PostLateUpdate.PlayerSendFrameComplete
PostLateUpdate.PlayerSendFrameComplete = {}

---@class PostLateUpdate.UpdateCaptureScreenshot
PostLateUpdate.UpdateCaptureScreenshot = {}

---@class PostLateUpdate.PresentAfterDraw
PostLateUpdate.PresentAfterDraw = {}

---@class PostLateUpdate.ClearImmediateRenderers
PostLateUpdate.ClearImmediateRenderers = {}

---@class PostLateUpdate.XRPostPresent
PostLateUpdate.XRPostPresent = {}

---@class PostLateUpdate.UpdateResolution
PostLateUpdate.UpdateResolution = {}

---@class PostLateUpdate.InputEndFrame
PostLateUpdate.InputEndFrame = {}

---@class PostLateUpdate.GUIClearEvents
PostLateUpdate.GUIClearEvents = {}

---@class PostLateUpdate.ShaderHandleErrors
PostLateUpdate.ShaderHandleErrors = {}

---@class PostLateUpdate.ResetInputAxis
PostLateUpdate.ResetInputAxis = {}

---@class PostLateUpdate.ThreadedLoadingDebug
PostLateUpdate.ThreadedLoadingDebug = {}

---@class PostLateUpdate.ProfilerSynchronizeStats
PostLateUpdate.ProfilerSynchronizeStats = {}

---@class PostLateUpdate.MemoryFrameMaintenance
PostLateUpdate.MemoryFrameMaintenance = {}

---@class PostLateUpdate.ExecuteGameCenterCallbacks
PostLateUpdate.ExecuteGameCenterCallbacks = {}

---@class PostLateUpdate.XRPreEndFrame
PostLateUpdate.XRPreEndFrame = {}

---@class PostLateUpdate.ProfilerEndFrame
PostLateUpdate.ProfilerEndFrame = {}

---@class PostLateUpdate.PlayerSendFramePostPresent
PostLateUpdate.PlayerSendFramePostPresent = {}

---@class PostLateUpdate.PhysicsSkinnedClothBeginUpdate
PostLateUpdate.PhysicsSkinnedClothBeginUpdate = {}

---@class PostLateUpdate.PhysicsSkinnedClothFinishUpdate
PostLateUpdate.PhysicsSkinnedClothFinishUpdate = {}

---@class PostLateUpdate.TriggerEndOfFrameCallbacks
PostLateUpdate.TriggerEndOfFrameCallbacks = {}

---@class PreferBinarySerialization : Attribute
PreferBinarySerialization = {}

---@class PreLateUpdate
PreLateUpdate = {}

---@class PreLateUpdate.Physics2DLateUpdate
PreLateUpdate.Physics2DLateUpdate = {}

---@class PreLateUpdate.AIUpdatePostScript
PreLateUpdate.AIUpdatePostScript = {}

---@class PreLateUpdate.DirectorUpdateAnimationBegin
PreLateUpdate.DirectorUpdateAnimationBegin = {}

---@class PreLateUpdate.LegacyAnimationUpdate
PreLateUpdate.LegacyAnimationUpdate = {}

---@class PreLateUpdate.DirectorUpdateAnimationEnd
PreLateUpdate.DirectorUpdateAnimationEnd = {}

---@class PreLateUpdate.DirectorDeferredEvaluate
PreLateUpdate.DirectorDeferredEvaluate = {}

---@class PreLateUpdate.UIElementsUpdatePanels
PreLateUpdate.UIElementsUpdatePanels = {}

---@class PreLateUpdate.UpdateNetworkManager
PreLateUpdate.UpdateNetworkManager = {}

---@class PreLateUpdate.UpdateMasterServerInterface
PreLateUpdate.UpdateMasterServerInterface = {}

---@class PreLateUpdate.UNetUpdate
PreLateUpdate.UNetUpdate = {}

---@class PreLateUpdate.EndGraphicsJobsAfterScriptUpdate
PreLateUpdate.EndGraphicsJobsAfterScriptUpdate = {}

---@class PreLateUpdate.ParticleSystemBeginUpdateAll
PreLateUpdate.ParticleSystemBeginUpdateAll = {}

---@class PreLateUpdate.ScriptRunBehaviourLateUpdate
PreLateUpdate.ScriptRunBehaviourLateUpdate = {}

---@class PreLateUpdate.ConstraintManagerUpdate
PreLateUpdate.ConstraintManagerUpdate = {}

---@class PreUpdate
PreUpdate = {}

---@class PreUpdate.PhysicsUpdate
PreUpdate.PhysicsUpdate = {}

---@class PreUpdate.Physics2DUpdate
PreUpdate.Physics2DUpdate = {}

---@class PreUpdate.CheckTexFieldInput
PreUpdate.CheckTexFieldInput = {}

---@class PreUpdate.IMGUISendQueuedEvents
PreUpdate.IMGUISendQueuedEvents = {}

---@class PreUpdate.SendMouseEvents
PreUpdate.SendMouseEvents = {}

---@class PreUpdate.AIUpdate
PreUpdate.AIUpdate = {}

---@class PreUpdate.WindUpdate
PreUpdate.WindUpdate = {}

---@class PreUpdate.UpdateVideo
PreUpdate.UpdateVideo = {}

---@class PreUpdate.NewInputUpdate
PreUpdate.NewInputUpdate = {}

---@class PrimitiveType
---@field Sphere PrimitiveType
---@field Capsule PrimitiveType
---@field Cylinder PrimitiveType
---@field Cube PrimitiveType
---@field Plane PrimitiveType
---@field Quad PrimitiveType
PrimitiveType = {}

---@class Priority
---@field PriorityLow Priority
---@field PriorityHigh Priority
Priority = {}

---@class ProcessingState
---@field Unknown ProcessingState
---@field InQueue ProcessingState
---@field Reading ProcessingState
---@field Completed ProcessingState
---@field Failed ProcessingState
---@field Canceled ProcessingState
ProcessingState = {}

---@class Projector : Behaviour
---@field nearClipPlane number
---@field farClipPlane number
---@field fieldOfView number
---@field aspectRatio number
---@field orthographic boolean
---@field orthographicSize number
---@field ignoreLayers number
---@field material Material
Projector = {}

---@class PropertyName
PropertyName = {}
---@param prop PropertyName
---@return boolean
function PropertyName.IsNullOrEmpty(prop) end
---@return number
function PropertyName:GetHashCode() end
---@param other any
---@return boolean
function PropertyName:Equals(other) end
---@param other PropertyName
---@return boolean
function PropertyName:Equals(other) end
---@return string
function PropertyName:ToString() end

---@class QualityLevel
---@field Fastest QualityLevel
---@field Fast QualityLevel
---@field Simple QualityLevel
---@field Good QualityLevel
---@field Beautiful QualityLevel
---@field Fantastic QualityLevel
QualityLevel = {}

---@class QualitySettings : Object
---@field currentLevel QualityLevel
---@field pixelLightCount number
---@field shadows ShadowQuality
---@field shadowProjection ShadowProjection
---@field shadowCascades number
---@field shadowDistance number
---@field shadowResolution ShadowResolution
---@field shadowmaskMode ShadowmaskMode
---@field shadowNearPlaneOffset number
---@field shadowCascade2Split number
---@field shadowCascade4Split Vector3
---@field lodBias number
---@field anisotropicFiltering AnisotropicFiltering
---@field masterTextureLimit number
---@field maximumLODLevel number
---@field particleRaycastBudget number
---@field softParticles boolean
---@field softVegetation boolean
---@field vSyncCount number
---@field antiAliasing number
---@field asyncUploadTimeSlice number
---@field asyncUploadBufferSize number
---@field asyncUploadPersistentBuffer boolean
---@field realtimeReflectionProbes boolean
---@field billboardsFaceCameraPosition boolean
---@field resolutionScalingFixedDPIFactor number
---@field renderPipeline RenderPipelineAsset
---@field blendWeights BlendWeights
---@field skinWeights SkinWeights
---@field streamingMipmapsActive boolean
---@field streamingMipmapsMemoryBudget number
---@field streamingMipmapsRenderersPerFrame number
---@field streamingMipmapsMaxLevelReduction number
---@field streamingMipmapsAddAllCameras boolean
---@field streamingMipmapsMaxFileIORequests number
---@field maxQueuedFrames number
---@field names string[]
---@field desiredColorSpace ColorSpace
---@field activeColorSpace ColorSpace
QualitySettings = {}
---@param applyExpensiveChanges boolean
function QualitySettings.IncreaseLevel(applyExpensiveChanges) end
---@param applyExpensiveChanges boolean
function QualitySettings.DecreaseLevel(applyExpensiveChanges) end
---@param index number
function QualitySettings.SetQualityLevel(index) end
function QualitySettings.IncreaseLevel() end
function QualitySettings.DecreaseLevel() end
---@param index number
---@return RenderPipelineAsset
function QualitySettings.GetRenderPipelineAssetAt(index) end
---@return number
function QualitySettings.GetQualityLevel() end
---@param index number
---@param applyExpensiveChanges boolean
function QualitySettings.SetQualityLevel(index, applyExpensiveChanges) end

---@class Quaternion
---@field x number
---@field y number
---@field z number
---@field w number
---@field kEpsilon number
---@field identity Quaternion
---@field eulerAngles Vector3
---@field normalized Quaternion
Quaternion = {}
---@param fromDirection Vector3
---@param toDirection Vector3
---@return Quaternion
function Quaternion.FromToRotation(fromDirection, toDirection) end
---@param rotation Quaternion
---@return Quaternion
function Quaternion.Inverse(rotation) end
---@param a Quaternion
---@param b Quaternion
---@param t number
---@return Quaternion
function Quaternion.Slerp(a, b, t) end
---@param a Quaternion
---@param b Quaternion
---@param t number
---@return Quaternion
function Quaternion.SlerpUnclamped(a, b, t) end
---@param a Quaternion
---@param b Quaternion
---@param t number
---@return Quaternion
function Quaternion.Lerp(a, b, t) end
---@param a Quaternion
---@param b Quaternion
---@param t number
---@return Quaternion
function Quaternion.LerpUnclamped(a, b, t) end
---@param angle number
---@param axis Vector3
---@return Quaternion
function Quaternion.AngleAxis(angle, axis) end
---@param forward Vector3
---@param upwards Vector3
---@return Quaternion
function Quaternion.LookRotation(forward, upwards) end
---@param forward Vector3
---@return Quaternion
function Quaternion.LookRotation(forward) end
---@param newX number
---@param newY number
---@param newZ number
---@param newW number
function Quaternion:Set(newX, newY, newZ, newW) end
---@param a Quaternion
---@param b Quaternion
---@return number
function Quaternion.Dot(a, b) end
---@param view Vector3
function Quaternion:SetLookRotation(view) end
---@param view Vector3
---@param up Vector3
function Quaternion:SetLookRotation(view, up) end
---@param a Quaternion
---@param b Quaternion
---@return number
function Quaternion.Angle(a, b) end
---@param x number
---@param y number
---@param z number
---@return Quaternion
function Quaternion.Euler(x, y, z) end
---@param euler Vector3
---@return Quaternion
function Quaternion.Euler(euler) end
---@return number, Vector3
function Quaternion:ToAngleAxis() end
---@param fromDirection Vector3
---@param toDirection Vector3
function Quaternion:SetFromToRotation(fromDirection, toDirection) end
---@param from Quaternion
---@param to Quaternion
---@param maxDegreesDelta number
---@return Quaternion
function Quaternion.RotateTowards(from, to, maxDegreesDelta) end
---@param q Quaternion
---@return Quaternion
function Quaternion.Normalize(q) end
function Quaternion:Normalize() end
---@return number
function Quaternion:GetHashCode() end
---@param other any
---@return boolean
function Quaternion:Equals(other) end
---@param other Quaternion
---@return boolean
function Quaternion:Equals(other) end
---@return string
function Quaternion:ToString() end
---@param format string
---@return string
function Quaternion:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Quaternion:ToString(format, formatProvider) end
---@param x number
---@param y number
---@param z number
---@return Quaternion
function Quaternion.EulerRotation(x, y, z) end
---@param euler Vector3
---@return Quaternion
function Quaternion.EulerRotation(euler) end
---@param x number
---@param y number
---@param z number
function Quaternion:SetEulerRotation(x, y, z) end
---@param euler Vector3
function Quaternion:SetEulerRotation(euler) end
---@return Vector3
function Quaternion:ToEuler() end
---@param x number
---@param y number
---@param z number
---@return Quaternion
function Quaternion.EulerAngles(x, y, z) end
---@param euler Vector3
---@return Quaternion
function Quaternion.EulerAngles(euler) end
---@return Vector3, number
function Quaternion:ToAxisAngle() end
---@param x number
---@param y number
---@param z number
function Quaternion:SetEulerAngles(x, y, z) end
---@param euler Vector3
function Quaternion:SetEulerAngles(euler) end
---@param rotation Quaternion
---@return Vector3
function Quaternion.ToEulerAngles(rotation) end
---@return Vector3
function Quaternion:ToEulerAngles() end
---@param axis Vector3
---@param angle number
function Quaternion:SetAxisAngle(axis, angle) end
---@param axis Vector3
---@param angle number
---@return Quaternion
function Quaternion.AxisAngle(axis, angle) end

---@class Random
---@field state Random.State
---@field value number
---@field insideUnitSphere Vector3
---@field insideUnitCircle Vector2
---@field onUnitSphere Vector3
---@field rotation Quaternion
---@field rotationUniform Quaternion
---@field seed number
Random = {}
---@param seed number
function Random.InitState(seed) end
---@param minInclusive number
---@param maxInclusive number
---@return number
function Random.Range(minInclusive, maxInclusive) end
---@param minInclusive number
---@param maxExclusive number
---@return number
function Random.Range(minInclusive, maxExclusive) end
---@param min number
---@param max number
---@return number
function Random.RandomRange(min, max) end
---@return Color
function Random.ColorHSV() end
---@param hueMin number
---@param hueMax number
---@return Color
function Random.ColorHSV(hueMin, hueMax) end
---@param hueMin number
---@param hueMax number
---@param saturationMin number
---@param saturationMax number
---@return Color
function Random.ColorHSV(hueMin, hueMax, saturationMin, saturationMax) end
---@param hueMin number
---@param hueMax number
---@param saturationMin number
---@param saturationMax number
---@param valueMin number
---@param valueMax number
---@return Color
function Random.ColorHSV(hueMin, hueMax, saturationMin, saturationMax, valueMin, valueMax) end
---@param hueMin number
---@param hueMax number
---@param saturationMin number
---@param saturationMax number
---@param valueMin number
---@param valueMax number
---@param alphaMin number
---@param alphaMax number
---@return Color
function Random.ColorHSV(hueMin, hueMax, saturationMin, saturationMax, valueMin, valueMax, alphaMin, alphaMax) end

---@class Random.State
Random.State = {}

---@class RangeInt
---@field start number
---@field length number
---@field end number
RangeInt = {}

---@class RasterState
---@field defaultValue RasterState
---@field cullingMode CullMode
---@field depthClip boolean
---@field conservative boolean
---@field offsetUnits number
---@field offsetFactor number
RasterState = {}
---@param other RasterState
---@return boolean
function RasterState:Equals(other) end
---@param obj any
---@return boolean
function RasterState:Equals(obj) end
---@return number
function RasterState:GetHashCode() end

---@class Ray
---@field origin Vector3
---@field direction Vector3
Ray = {}
---@param distance number
---@return Vector3
function Ray:GetPoint(distance) end
---@return string
function Ray:ToString() end
---@param format string
---@return string
function Ray:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Ray:ToString(format, formatProvider) end

---@class Ray2D
---@field origin Vector2
---@field direction Vector2
Ray2D = {}
---@param distance number
---@return Vector2
function Ray2D:GetPoint(distance) end
---@return string
function Ray2D:ToString() end
---@param format string
---@return string
function Ray2D:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Ray2D:ToString(format, formatProvider) end

---@class ReadCommand
---@field Buffer Void_
---@field Offset number
---@field Size number
ReadCommand = {}

---@class ReadHandle
---@field JobHandle JobHandle
---@field Status ReadStatus
ReadHandle = {}
---@return boolean
function ReadHandle:IsValid() end
function ReadHandle:Dispose() end

---@class ReadStatus
---@field Complete ReadStatus
---@field InProgress ReadStatus
---@field Failed ReadStatus
ReadStatus = {}

---@class RealtimeGICPUUsage
---@field Low RealtimeGICPUUsage
---@field Medium RealtimeGICPUUsage
---@field High RealtimeGICPUUsage
---@field Unlimited RealtimeGICPUUsage
RealtimeGICPUUsage = {}

---@class ReceiveGI
---@field Lightmaps ReceiveGI
---@field LightProbes ReceiveGI
ReceiveGI = {}

---@class Rect
---@field zero Rect
---@field x number
---@field y number
---@field position Vector2
---@field center Vector2
---@field min Vector2
---@field max Vector2
---@field width number
---@field height number
---@field size Vector2
---@field xMin number
---@field yMin number
---@field xMax number
---@field yMax number
---@field left number
---@field right number
---@field top number
---@field bottom number
Rect = {}
---@param xmin number
---@param ymin number
---@param xmax number
---@param ymax number
---@return Rect
function Rect.MinMaxRect(xmin, ymin, xmax, ymax) end
---@param x number
---@param y number
---@param width number
---@param height number
function Rect:Set(x, y, width, height) end
---@param point Vector2
---@return boolean
function Rect:Contains(point) end
---@param point Vector3
---@return boolean
function Rect:Contains(point) end
---@param point Vector3
---@param allowInverse boolean
---@return boolean
function Rect:Contains(point, allowInverse) end
---@param other Rect
---@return boolean
function Rect:Overlaps(other) end
---@param other Rect
---@param allowInverse boolean
---@return boolean
function Rect:Overlaps(other, allowInverse) end
---@param rectangle Rect
---@param normalizedRectCoordinates Vector2
---@return Vector2
function Rect.NormalizedToPoint(rectangle, normalizedRectCoordinates) end
---@param rectangle Rect
---@param point Vector2
---@return Vector2
function Rect.PointToNormalized(rectangle, point) end
---@return number
function Rect:GetHashCode() end
---@param other any
---@return boolean
function Rect:Equals(other) end
---@param other Rect
---@return boolean
function Rect:Equals(other) end
---@return string
function Rect:ToString() end
---@param format string
---@return string
function Rect:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Rect:ToString(format, formatProvider) end

---@class RectInt
---@field x number
---@field y number
---@field center Vector2
---@field min Vector2Int
---@field max Vector2Int
---@field width number
---@field height number
---@field xMin number
---@field yMin number
---@field xMax number
---@field yMax number
---@field position Vector2Int
---@field size Vector2Int
---@field allPositionsWithin RectInt.PositionEnumerator
RectInt = {}
---@param minPosition Vector2Int
---@param maxPosition Vector2Int
function RectInt:SetMinMax(minPosition, maxPosition) end
---@param bounds RectInt
function RectInt:ClampToBounds(bounds) end
---@param position Vector2Int
---@return boolean
function RectInt:Contains(position) end
---@param other RectInt
---@return boolean
function RectInt:Overlaps(other) end
---@return string
function RectInt:ToString() end
---@param format string
---@return string
function RectInt:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function RectInt:ToString(format, formatProvider) end
---@param other RectInt
---@return boolean
function RectInt:Equals(other) end

---@class RectInt.PositionEnumerator
---@field Current Vector2Int
RectInt.PositionEnumerator = {}
---@return RectInt.PositionEnumerator
function RectInt.PositionEnumerator:GetEnumerator() end
---@return boolean
function RectInt.PositionEnumerator:MoveNext() end
function RectInt.PositionEnumerator:Reset() end

---@class RectOffset
---@field left number
---@field right number
---@field top number
---@field bottom number
---@field horizontal number
---@field vertical number
RectOffset = {}
---@return string
function RectOffset:ToString() end
---@param format string
---@return string
function RectOffset:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function RectOffset:ToString(format, formatProvider) end
---@param rect Rect
---@return Rect
function RectOffset:Add(rect) end
---@param rect Rect
---@return Rect
function RectOffset:Remove(rect) end

---@class RectTransform : Transform
---@field rect Rect
---@field anchorMin Vector2
---@field anchorMax Vector2
---@field anchoredPosition Vector2
---@field sizeDelta Vector2
---@field pivot Vector2
---@field anchoredPosition3D Vector3
---@field offsetMin Vector2
---@field offsetMax Vector2
RectTransform = {}
function RectTransform:ForceUpdateRectTransforms() end
---@param fourCornersArray Vector3[]
function RectTransform:GetLocalCorners(fourCornersArray) end
---@param fourCornersArray Vector3[]
function RectTransform:GetWorldCorners(fourCornersArray) end
---@param edge RectTransform.Edge
---@param inset number
---@param size number
function RectTransform:SetInsetAndSizeFromParentEdge(edge, inset, size) end
---@param axis RectTransform.Axis
---@param size number
function RectTransform:SetSizeWithCurrentAnchors(axis, size) end

---@class RectTransform.Edge
---@field Left RectTransform.Edge
---@field Right RectTransform.Edge
---@field Top RectTransform.Edge
---@field Bottom RectTransform.Edge
RectTransform.Edge = {}

---@class RectTransform.Axis
---@field Horizontal RectTransform.Axis
---@field Vertical RectTransform.Axis
RectTransform.Axis = {}

---@class RectTransform.ReapplyDrivenProperties : MulticastDelegate
RectTransform.ReapplyDrivenProperties = {}
---@param driven RectTransform
function RectTransform.ReapplyDrivenProperties:Invoke(driven) end
---@param driven RectTransform
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function RectTransform.ReapplyDrivenProperties:BeginInvoke(driven, callback, object) end
---@param result IAsyncResult
function RectTransform.ReapplyDrivenProperties:EndInvoke(result) end

---@class ReflectionCubemapCompression
---@field Uncompressed ReflectionCubemapCompression
---@field Compressed ReflectionCubemapCompression
---@field Auto ReflectionCubemapCompression
ReflectionCubemapCompression = {}

---@class ReflectionProbe : Behaviour
---@field type ReflectionProbeType
---@field size Vector3
---@field center Vector3
---@field nearClipPlane number
---@field farClipPlane number
---@field intensity number
---@field bounds Bounds
---@field hdr boolean
---@field renderDynamicObjects boolean
---@field shadowDistance number
---@field resolution number
---@field cullingMask number
---@field clearFlags ReflectionProbeClearFlags
---@field backgroundColor Color
---@field blendDistance number
---@field boxProjection boolean
---@field mode ReflectionProbeMode
---@field importance number
---@field refreshMode ReflectionProbeRefreshMode
---@field timeSlicingMode ReflectionProbeTimeSlicingMode
---@field bakedTexture Texture
---@field customBakedTexture Texture
---@field realtimeTexture RenderTexture
---@field texture Texture
---@field textureHDRDecodeValues Vector4
---@field minBakedCubemapResolution number
---@field maxBakedCubemapResolution number
---@field defaultTextureHDRDecodeValues Vector4
---@field defaultTexture Texture
ReflectionProbe = {}
function ReflectionProbe:Reset() end
---@return number
function ReflectionProbe:RenderProbe() end
---@param targetTexture RenderTexture
---@return number
function ReflectionProbe:RenderProbe(targetTexture) end
---@param renderId number
---@return boolean
function ReflectionProbe:IsFinishedRendering(renderId) end
---@param src Texture
---@param dst Texture
---@param blend number
---@param target RenderTexture
---@return boolean
function ReflectionProbe.BlendCubemap(src, dst, blend, target) end

---@class ReflectionProbe.ReflectionProbeEvent
---@field ReflectionProbeAdded ReflectionProbe.ReflectionProbeEvent
---@field ReflectionProbeRemoved ReflectionProbe.ReflectionProbeEvent
ReflectionProbe.ReflectionProbeEvent = {}

---@class ReflectionProbeBlendInfo
---@field probe ReflectionProbe
---@field weight number
ReflectionProbeBlendInfo = {}

---@class ReflectionProbeClearFlags
---@field Skybox ReflectionProbeClearFlags
---@field SolidColor ReflectionProbeClearFlags
ReflectionProbeClearFlags = {}

---@class ReflectionProbeMode
---@field Baked ReflectionProbeMode
---@field Realtime ReflectionProbeMode
---@field Custom ReflectionProbeMode
ReflectionProbeMode = {}

---@class ReflectionProbeRefreshMode
---@field OnAwake ReflectionProbeRefreshMode
---@field EveryFrame ReflectionProbeRefreshMode
---@field ViaScripting ReflectionProbeRefreshMode
ReflectionProbeRefreshMode = {}

---@class ReflectionProbeSortingCriteria
---@field None ReflectionProbeSortingCriteria
---@field Importance ReflectionProbeSortingCriteria
---@field Size ReflectionProbeSortingCriteria
---@field ImportanceThenSize ReflectionProbeSortingCriteria
ReflectionProbeSortingCriteria = {}

---@class ReflectionProbeTimeSlicingMode
---@field AllFacesAtOnce ReflectionProbeTimeSlicingMode
---@field IndividualFaces ReflectionProbeTimeSlicingMode
---@field NoTimeSlicing ReflectionProbeTimeSlicingMode
ReflectionProbeTimeSlicingMode = {}

---@class ReflectionProbeType
---@field Cube ReflectionProbeType
---@field Card ReflectionProbeType
ReflectionProbeType = {}

---@class ReflectionProbeUsage
---@field Off ReflectionProbeUsage
---@field BlendProbes ReflectionProbeUsage
---@field BlendProbesAndSkybox ReflectionProbeUsage
---@field Simple ReflectionProbeUsage
ReflectionProbeUsage = {}

---@class RenderBuffer
RenderBuffer = {}
---@return IntPtr
function RenderBuffer:GetNativeRenderBufferPtr() end

---@class RenderBufferLoadAction
---@field Load RenderBufferLoadAction
---@field Clear RenderBufferLoadAction
---@field DontCare RenderBufferLoadAction
RenderBufferLoadAction = {}

---@class RenderBufferStoreAction
---@field Store RenderBufferStoreAction
---@field Resolve RenderBufferStoreAction
---@field StoreAndResolve RenderBufferStoreAction
---@field DontCare RenderBufferStoreAction
RenderBufferStoreAction = {}

---@class Renderer : Component
---@field castShadows boolean
---@field motionVectors boolean
---@field useLightProbes boolean
---@field bounds Bounds
---@field enabled boolean
---@field isVisible boolean
---@field shadowCastingMode ShadowCastingMode
---@field receiveShadows boolean
---@field forceRenderingOff boolean
---@field motionVectorGenerationMode MotionVectorGenerationMode
---@field lightProbeUsage LightProbeUsage
---@field reflectionProbeUsage ReflectionProbeUsage
---@field renderingLayerMask number
---@field rendererPriority number
---@field rayTracingMode RayTracingMode
---@field sortingLayerName string
---@field sortingLayerID number
---@field sortingOrder number
---@field allowOcclusionWhenDynamic boolean
---@field isPartOfStaticBatch boolean
---@field worldToLocalMatrix Matrix4x4
---@field localToWorldMatrix Matrix4x4
---@field lightProbeProxyVolumeOverride GameObject
---@field probeAnchor Transform
---@field lightmapIndex number
---@field realtimeLightmapIndex number
---@field lightmapScaleOffset Vector4
---@field realtimeLightmapScaleOffset Vector4
---@field materials Material[]
---@field material Material
---@field sharedMaterial Material
---@field sharedMaterials Material[]
Renderer = {}
---@return boolean
function Renderer:HasPropertyBlock() end
---@param properties MaterialPropertyBlock
function Renderer:SetPropertyBlock(properties) end
---@param properties MaterialPropertyBlock
---@param materialIndex number
function Renderer:SetPropertyBlock(properties, materialIndex) end
---@param properties MaterialPropertyBlock
function Renderer:GetPropertyBlock(properties) end
---@param properties MaterialPropertyBlock
---@param materialIndex number
function Renderer:GetPropertyBlock(properties, materialIndex) end
---@param m List_Material_
function Renderer:GetMaterials(m) end
---@param m List_Material_
function Renderer:GetSharedMaterials(m) end
---@param result List_ReflectionProbeBlendInfo_
function Renderer:GetClosestReflectionProbes(result) end

---@class RendererExtensions
RendererExtensions = {}
---@param renderer Renderer
function RendererExtensions.UpdateGIMaterials(renderer) end

---@class RenderingPath
---@field UsePlayerSettings RenderingPath
---@field VertexLit RenderingPath
---@field Forward RenderingPath
---@field DeferredLighting RenderingPath
---@field DeferredShading RenderingPath
RenderingPath = {}

---@class RenderingThreadingMode
---@field Direct RenderingThreadingMode
---@field SingleThreaded RenderingThreadingMode
---@field MultiThreaded RenderingThreadingMode
---@field LegacyJobified RenderingThreadingMode
---@field NativeGraphicsJobs RenderingThreadingMode
---@field NativeGraphicsJobsWithoutRenderThread RenderingThreadingMode
RenderingThreadingMode = {}

---@class RenderPipeline
---@field disposed boolean
RenderPipeline = {}

---@class RenderPipelineAsset : ScriptableObject
---@field renderingLayerMaskNames string[]
---@field defaultMaterial Material
---@field autodeskInteractiveShader Shader
---@field autodeskInteractiveTransparentShader Shader
---@field autodeskInteractiveMaskedShader Shader
---@field terrainDetailLitShader Shader
---@field terrainDetailGrassShader Shader
---@field terrainDetailGrassBillboardShader Shader
---@field defaultParticleMaterial Material
---@field defaultLineMaterial Material
---@field defaultTerrainMaterial Material
---@field defaultUIMaterial Material
---@field defaultUIOverdrawMaterial Material
---@field defaultUIETC1SupportedMaterial Material
---@field default2DMaterial Material
---@field defaultShader Shader
---@field defaultSpeedTree7Shader Shader
---@field defaultSpeedTree8Shader Shader
RenderPipelineAsset = {}

---@class RenderPipelineManager
---@field currentPipeline RenderPipeline
RenderPipelineManager = {}

---@class RenderQueue
---@field Background RenderQueue
---@field Geometry RenderQueue
---@field AlphaTest RenderQueue
---@field GeometryLast RenderQueue
---@field Transparent RenderQueue
---@field Overlay RenderQueue
RenderQueue = {}

---@class RenderQueueRange
---@field minimumBound number
---@field maximumBound number
---@field all RenderQueueRange
---@field opaque RenderQueueRange
---@field transparent RenderQueueRange
---@field lowerBound number
---@field upperBound number
RenderQueueRange = {}
---@param other RenderQueueRange
---@return boolean
function RenderQueueRange:Equals(other) end
---@param obj any
---@return boolean
function RenderQueueRange:Equals(obj) end
---@return number
function RenderQueueRange:GetHashCode() end

---@class RenderSettings : Object
---@field ambientSkyboxAmount number
---@field fog boolean
---@field fogStartDistance number
---@field fogEndDistance number
---@field fogMode FogMode
---@field fogColor Color
---@field fogDensity number
---@field ambientMode AmbientMode
---@field ambientSkyColor Color
---@field ambientEquatorColor Color
---@field ambientGroundColor Color
---@field ambientIntensity number
---@field ambientLight Color
---@field subtractiveShadowColor Color
---@field skybox Material
---@field sun Light
---@field ambientProbe SphericalHarmonicsL2
---@field customReflection Cubemap
---@field reflectionIntensity number
---@field reflectionBounces number
---@field defaultReflectionMode DefaultReflectionMode
---@field defaultReflectionResolution number
---@field haloStrength number
---@field flareStrength number
---@field flareFadeSpeed number
RenderSettings = {}

---@class RenderStateBlock
---@field blendState BlendState
---@field rasterState RasterState
---@field depthState DepthState
---@field stencilState StencilState
---@field stencilReference number
---@field mask RenderStateMask
RenderStateBlock = {}
---@param other RenderStateBlock
---@return boolean
function RenderStateBlock:Equals(other) end
---@param obj any
---@return boolean
function RenderStateBlock:Equals(obj) end
---@return number
function RenderStateBlock:GetHashCode() end

---@class RenderStateMask
---@field Nothing RenderStateMask
---@field Blend RenderStateMask
---@field Raster RenderStateMask
---@field Depth RenderStateMask
---@field Stencil RenderStateMask
---@field Everything RenderStateMask
RenderStateMask = {}

---@class RenderTargetBinding
---@field colorRenderTargets RenderTargetIdentifier[]
---@field depthRenderTarget RenderTargetIdentifier
---@field colorLoadActions RenderBufferLoadAction[]
---@field colorStoreActions RenderBufferStoreAction[]
---@field depthLoadAction RenderBufferLoadAction
---@field depthStoreAction RenderBufferStoreAction
---@field flags RenderTargetFlags
RenderTargetBinding = {}

---@class RenderTargetBlendState
---@field defaultValue RenderTargetBlendState
---@field writeMask ColorWriteMask
---@field sourceColorBlendMode BlendMode
---@field destinationColorBlendMode BlendMode
---@field sourceAlphaBlendMode BlendMode
---@field destinationAlphaBlendMode BlendMode
---@field colorBlendOperation BlendOp
---@field alphaBlendOperation BlendOp
RenderTargetBlendState = {}
---@param other RenderTargetBlendState
---@return boolean
function RenderTargetBlendState:Equals(other) end
---@param obj any
---@return boolean
function RenderTargetBlendState:Equals(obj) end
---@return number
function RenderTargetBlendState:GetHashCode() end

---@class RenderTargetFlags
---@field None RenderTargetFlags
---@field ReadOnlyDepth RenderTargetFlags
---@field ReadOnlyStencil RenderTargetFlags
---@field ReadOnlyDepthStencil RenderTargetFlags
RenderTargetFlags = {}

---@class RenderTargetIdentifier
---@field AllDepthSlices number
RenderTargetIdentifier = {}
---@return string
function RenderTargetIdentifier:ToString() end
---@return number
function RenderTargetIdentifier:GetHashCode() end
---@param rhs RenderTargetIdentifier
---@return boolean
function RenderTargetIdentifier:Equals(rhs) end
---@param obj any
---@return boolean
function RenderTargetIdentifier:Equals(obj) end

---@class RenderTargetSetup
---@field color RenderBuffer[]
---@field depth RenderBuffer
---@field mipLevel number
---@field cubemapFace CubemapFace
---@field depthSlice number
---@field colorLoad RenderBufferLoadAction[]
---@field colorStore RenderBufferStoreAction[]
---@field depthLoad RenderBufferLoadAction
---@field depthStore RenderBufferStoreAction
RenderTargetSetup = {}

---@class RenderTexture : Texture
---@field width number
---@field height number
---@field dimension TextureDimension
---@field graphicsFormat GraphicsFormat
---@field useMipMap boolean
---@field sRGB boolean
---@field vrUsage VRTextureUsage
---@field memorylessMode RenderTextureMemoryless
---@field format RenderTextureFormat
---@field stencilFormat GraphicsFormat
---@field autoGenerateMips boolean
---@field volumeDepth number
---@field antiAliasing number
---@field bindTextureMS boolean
---@field enableRandomWrite boolean
---@field useDynamicScale boolean
---@field isPowerOfTwo boolean
---@field active RenderTexture
---@field colorBuffer RenderBuffer
---@field depthBuffer RenderBuffer
---@field depth number
---@field descriptor RenderTextureDescriptor
---@field isCubemap boolean
---@field isVolume boolean
---@field enabled boolean
RenderTexture = {}
---@return IntPtr
function RenderTexture:GetNativeDepthBufferPtr() end
---@param discardColor boolean
---@param discardDepth boolean
function RenderTexture:DiscardContents(discardColor, discardDepth) end
function RenderTexture:MarkRestoreExpected() end
function RenderTexture:DiscardContents() end
function RenderTexture:ResolveAntiAliasedSurface() end
---@param target RenderTexture
function RenderTexture:ResolveAntiAliasedSurface(target) end
---@param propertyName string
function RenderTexture:SetGlobalShaderProperty(propertyName) end
---@return boolean
function RenderTexture:Create() end
function RenderTexture:Release() end
---@return boolean
function RenderTexture:IsCreated() end
function RenderTexture:GenerateMips() end
---@param equirect RenderTexture
---@param eye Camera.MonoOrStereoscopicEye
function RenderTexture:ConvertToEquirect(equirect, eye) end
---@param rt RenderTexture
---@return boolean
function RenderTexture.SupportsStencil(rt) end
---@param temp RenderTexture
function RenderTexture.ReleaseTemporary(temp) end
---@param desc RenderTextureDescriptor
---@return RenderTexture
function RenderTexture.GetTemporary(desc) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format GraphicsFormat
---@param antiAliasing number
---@param memorylessMode RenderTextureMemoryless
---@param vrUsage VRTextureUsage
---@param useDynamicScale boolean
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, antiAliasing, memorylessMode, vrUsage, useDynamicScale) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format GraphicsFormat
---@param antiAliasing number
---@param memorylessMode RenderTextureMemoryless
---@param vrUsage VRTextureUsage
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, antiAliasing, memorylessMode, vrUsage) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format GraphicsFormat
---@param antiAliasing number
---@param memorylessMode RenderTextureMemoryless
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, antiAliasing, memorylessMode) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format GraphicsFormat
---@param antiAliasing number
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, antiAliasing) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format GraphicsFormat
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param memorylessMode RenderTextureMemoryless
---@param vrUsage VRTextureUsage
---@param useDynamicScale boolean
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, readWrite, antiAliasing, memorylessMode, vrUsage, useDynamicScale) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param memorylessMode RenderTextureMemoryless
---@param vrUsage VRTextureUsage
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, readWrite, antiAliasing, memorylessMode, vrUsage) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@param memorylessMode RenderTextureMemoryless
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, readWrite, antiAliasing, memorylessMode) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@param antiAliasing number
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, readWrite, antiAliasing) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format RenderTextureFormat
---@param readWrite RenderTextureReadWrite
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format, readWrite) end
---@param width number
---@param height number
---@param depthBuffer number
---@param format RenderTextureFormat
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer, format) end
---@param width number
---@param height number
---@param depthBuffer number
---@return RenderTexture
function RenderTexture.GetTemporary(width, height, depthBuffer) end
---@param width number
---@param height number
---@return RenderTexture
function RenderTexture.GetTemporary(width, height) end
---@return Vector2
function RenderTexture:GetTexelOffset() end

---@class RenderTextureCreationFlags
---@field MipMap RenderTextureCreationFlags
---@field AutoGenerateMips RenderTextureCreationFlags
---@field SRGB RenderTextureCreationFlags
---@field EyeTexture RenderTextureCreationFlags
---@field EnableRandomWrite RenderTextureCreationFlags
---@field CreatedFromScript RenderTextureCreationFlags
---@field AllowVerticalFlip RenderTextureCreationFlags
---@field NoResolvedColorSurface RenderTextureCreationFlags
---@field DynamicallyScalable RenderTextureCreationFlags
---@field BindMS RenderTextureCreationFlags
RenderTextureCreationFlags = {}

---@class RenderTextureDescriptor
---@field width number
---@field height number
---@field msaaSamples number
---@field volumeDepth number
---@field mipCount number
---@field graphicsFormat GraphicsFormat
---@field stencilFormat GraphicsFormat
---@field colorFormat RenderTextureFormat
---@field sRGB boolean
---@field depthBufferBits number
---@field dimension TextureDimension
---@field shadowSamplingMode ShadowSamplingMode
---@field vrUsage VRTextureUsage
---@field flags RenderTextureCreationFlags
---@field memoryless RenderTextureMemoryless
---@field useMipMap boolean
---@field autoGenerateMips boolean
---@field enableRandomWrite boolean
---@field bindMS boolean
---@field useDynamicScale boolean
RenderTextureDescriptor = {}

---@class RenderTextureFormat
---@field ARGB32 RenderTextureFormat
---@field Depth RenderTextureFormat
---@field ARGBHalf RenderTextureFormat
---@field Shadowmap RenderTextureFormat
---@field RGB565 RenderTextureFormat
---@field ARGB4444 RenderTextureFormat
---@field ARGB1555 RenderTextureFormat
---@field Default RenderTextureFormat
---@field ARGB2101010 RenderTextureFormat
---@field DefaultHDR RenderTextureFormat
---@field ARGB64 RenderTextureFormat
---@field ARGBFloat RenderTextureFormat
---@field RGFloat RenderTextureFormat
---@field RGHalf RenderTextureFormat
---@field RFloat RenderTextureFormat
---@field RHalf RenderTextureFormat
---@field R8 RenderTextureFormat
---@field ARGBInt RenderTextureFormat
---@field RGInt RenderTextureFormat
---@field RInt RenderTextureFormat
---@field BGRA32 RenderTextureFormat
---@field RGB111110Float RenderTextureFormat
---@field RG32 RenderTextureFormat
---@field RGBAUShort RenderTextureFormat
---@field RG16 RenderTextureFormat
---@field BGRA10101010_XR RenderTextureFormat
---@field BGR101010_XR RenderTextureFormat
---@field R16 RenderTextureFormat
RenderTextureFormat = {}

---@class RenderTextureMemoryless
---@field None RenderTextureMemoryless
---@field Color RenderTextureMemoryless
---@field Depth RenderTextureMemoryless
---@field MSAA RenderTextureMemoryless
RenderTextureMemoryless = {}

---@class RenderTextureReadWrite
---@field Default RenderTextureReadWrite
---@field Linear RenderTextureReadWrite
---@field sRGB RenderTextureReadWrite
RenderTextureReadWrite = {}

---@class RenderTextureSubElement
---@field Color RenderTextureSubElement
---@field Depth RenderTextureSubElement
---@field Stencil RenderTextureSubElement
---@field Default RenderTextureSubElement
RenderTextureSubElement = {}

---@class RequireComponent : Attribute
---@field m_Type0 Type
---@field m_Type1 Type
---@field m_Type2 Type
RequireComponent = {}

---@class Resolution
---@field width number
---@field height number
---@field refreshRate number
Resolution = {}
---@return string
function Resolution:ToString() end

---@class ResourceRequest : AsyncOperation
---@field asset Object
ResourceRequest = {}

---@class Resources
Resources = {}
---@param type Type
---@return Object[]
function Resources.FindObjectsOfTypeAll(type) end
---@return T[]
function Resources.FindObjectsOfTypeAll() end
---@param path string
---@return Object
function Resources.Load(path) end
---@param path string
---@return T
function Resources.Load(path) end
---@param path string
---@param systemTypeInstance Type
---@return Object
function Resources.Load(path, systemTypeInstance) end
---@param path string
---@return ResourceRequest
function Resources.LoadAsync(path) end
---@param path string
---@param type Type
---@return ResourceRequest
function Resources.LoadAsync(path, type) end
---@param path string
---@param systemTypeInstance Type
---@return Object[]
function Resources.LoadAll(path, systemTypeInstance) end
---@param path string
---@return Object[]
function Resources.LoadAll(path) end
---@param path string
---@return T[]
function Resources.LoadAll(path) end
---@param type Type
---@param path string
---@return Object
function Resources.GetBuiltinResource(type, path) end
---@param path string
---@return T
function Resources.GetBuiltinResource(path) end
---@param assetToUnload Object
function Resources.UnloadAsset(assetToUnload) end
---@return AsyncOperation
function Resources.UnloadUnusedAssets() end
---@param instanceID number
---@return Object
function Resources.InstanceIDToObject(instanceID) end
---@param instanceIDs NativeArray_number_
---@param objects List_Object_
function Resources.InstanceIDToObjectList(instanceIDs, objects) end

---@class ResourcesAPI
---@field overrideAPI ResourcesAPI
ResourcesAPI = {}

---@class RuntimeInitializeLoadType
---@field AfterSceneLoad RuntimeInitializeLoadType
---@field BeforeSceneLoad RuntimeInitializeLoadType
---@field AfterAssembliesLoaded RuntimeInitializeLoadType
---@field BeforeSplashScreen RuntimeInitializeLoadType
---@field SubsystemRegistration RuntimeInitializeLoadType
RuntimeInitializeLoadType = {}

---@class RuntimePlatform
---@field OSXEditor RuntimePlatform
---@field OSXPlayer RuntimePlatform
---@field WindowsPlayer RuntimePlatform
---@field OSXWebPlayer RuntimePlatform
---@field OSXDashboardPlayer RuntimePlatform
---@field WindowsWebPlayer RuntimePlatform
---@field WindowsEditor RuntimePlatform
---@field IPhonePlayer RuntimePlatform
---@field XBOX360 RuntimePlatform
---@field PS3 RuntimePlatform
---@field Android RuntimePlatform
---@field NaCl RuntimePlatform
---@field FlashPlayer RuntimePlatform
---@field LinuxPlayer RuntimePlatform
---@field LinuxEditor RuntimePlatform
---@field WebGLPlayer RuntimePlatform
---@field MetroPlayerX86 RuntimePlatform
---@field WSAPlayerX86 RuntimePlatform
---@field MetroPlayerX64 RuntimePlatform
---@field WSAPlayerX64 RuntimePlatform
---@field MetroPlayerARM RuntimePlatform
---@field WSAPlayerARM RuntimePlatform
---@field WP8Player RuntimePlatform
---@field BlackBerryPlayer RuntimePlatform
---@field TizenPlayer RuntimePlatform
---@field PSP2 RuntimePlatform
---@field PS4 RuntimePlatform
---@field PSM RuntimePlatform
---@field XboxOne RuntimePlatform
---@field SamsungTVPlayer RuntimePlatform
---@field WiiU RuntimePlatform
---@field tvOS RuntimePlatform
---@field Switch RuntimePlatform
---@field Lumin RuntimePlatform
---@field Stadia RuntimePlatform
---@field CloudRendering RuntimePlatform
---@field GameCoreScarlett RuntimePlatform
---@field GameCoreXboxSeries RuntimePlatform
---@field GameCoreXboxOne RuntimePlatform
---@field PS5 RuntimePlatform
RuntimePlatform = {}

---@class ScalableBufferManager
---@field widthScaleFactor number
---@field heightScaleFactor number
ScalableBufferManager = {}
---@param widthScale number
---@param heightScale number
function ScalableBufferManager.ResizeBuffers(widthScale, heightScale) end

---@class Scene
---@field handle number
---@field path string
---@field name string
---@field isLoaded boolean
---@field buildIndex number
---@field isDirty boolean
---@field rootCount number
---@field isSubScene boolean
Scene = {}
---@return boolean
function Scene:IsValid() end
---@return GameObject[]
function Scene:GetRootGameObjects() end
---@param rootGameObjects List_GameObject_
function Scene:GetRootGameObjects(rootGameObjects) end
---@return number
function Scene:GetHashCode() end
---@param other any
---@return boolean
function Scene:Equals(other) end

---@class SceneManager
---@field sceneCount number
---@field sceneCountInBuildSettings number
SceneManager = {}
---@return Scene
function SceneManager.GetActiveScene() end
---@param scene Scene
---@return boolean
function SceneManager.SetActiveScene(scene) end
---@param scenePath string
---@return Scene
function SceneManager.GetSceneByPath(scenePath) end
---@param name string
---@return Scene
function SceneManager.GetSceneByName(name) end
---@param buildIndex number
---@return Scene
function SceneManager.GetSceneByBuildIndex(buildIndex) end
---@param index number
---@return Scene
function SceneManager.GetSceneAt(index) end
---@param sceneName string
---@param parameters CreateSceneParameters
---@return Scene
function SceneManager.CreateScene(sceneName, parameters) end
---@param sourceScene Scene
---@param destinationScene Scene
function SceneManager.MergeScenes(sourceScene, destinationScene) end
---@param go GameObject
---@param scene Scene
function SceneManager.MoveGameObjectToScene(go, scene) end
---@return Scene[]
function SceneManager.GetAllScenes() end
---@param sceneName string
---@return Scene
function SceneManager.CreateScene(sceneName) end
---@param sceneName string
---@param mode LoadSceneMode
function SceneManager.LoadScene(sceneName, mode) end
---@param sceneName string
function SceneManager.LoadScene(sceneName) end
---@param sceneName string
---@param parameters LoadSceneParameters
---@return Scene
function SceneManager.LoadScene(sceneName, parameters) end
---@param sceneBuildIndex number
---@param mode LoadSceneMode
function SceneManager.LoadScene(sceneBuildIndex, mode) end
---@param sceneBuildIndex number
function SceneManager.LoadScene(sceneBuildIndex) end
---@param sceneBuildIndex number
---@param parameters LoadSceneParameters
---@return Scene
function SceneManager.LoadScene(sceneBuildIndex, parameters) end
---@param sceneBuildIndex number
---@param mode LoadSceneMode
---@return AsyncOperation
function SceneManager.LoadSceneAsync(sceneBuildIndex, mode) end
---@param sceneBuildIndex number
---@return AsyncOperation
function SceneManager.LoadSceneAsync(sceneBuildIndex) end
---@param sceneBuildIndex number
---@param parameters LoadSceneParameters
---@return AsyncOperation
function SceneManager.LoadSceneAsync(sceneBuildIndex, parameters) end
---@param sceneName string
---@param mode LoadSceneMode
---@return AsyncOperation
function SceneManager.LoadSceneAsync(sceneName, mode) end
---@param sceneName string
---@return AsyncOperation
function SceneManager.LoadSceneAsync(sceneName) end
---@param sceneName string
---@param parameters LoadSceneParameters
---@return AsyncOperation
function SceneManager.LoadSceneAsync(sceneName, parameters) end
---@param scene Scene
---@return boolean
function SceneManager.UnloadScene(scene) end
---@param sceneBuildIndex number
---@return boolean
function SceneManager.UnloadScene(sceneBuildIndex) end
---@param sceneName string
---@return boolean
function SceneManager.UnloadScene(sceneName) end
---@param sceneBuildIndex number
---@return AsyncOperation
function SceneManager.UnloadSceneAsync(sceneBuildIndex) end
---@param sceneName string
---@return AsyncOperation
function SceneManager.UnloadSceneAsync(sceneName) end
---@param scene Scene
---@return AsyncOperation
function SceneManager.UnloadSceneAsync(scene) end
---@param sceneBuildIndex number
---@param options UnloadSceneOptions
---@return AsyncOperation
function SceneManager.UnloadSceneAsync(sceneBuildIndex, options) end
---@param sceneName string
---@param options UnloadSceneOptions
---@return AsyncOperation
function SceneManager.UnloadSceneAsync(sceneName, options) end
---@param scene Scene
---@param options UnloadSceneOptions
---@return AsyncOperation
function SceneManager.UnloadSceneAsync(scene, options) end

---@class SceneManagerAPI
---@field overrideAPI SceneManagerAPI
SceneManagerAPI = {}

---@class SceneUtility
SceneUtility = {}
---@param buildIndex number
---@return string
function SceneUtility.GetScenePathByBuildIndex(buildIndex) end
---@param scenePath string
---@return number
function SceneUtility.GetBuildIndexByScenePath(scenePath) end

---@class ScopedRenderPass
ScopedRenderPass = {}
function ScopedRenderPass:Dispose() end

---@class ScopedSubPass
ScopedSubPass = {}
function ScopedSubPass:Dispose() end

---@class Screen
---@field width number
---@field height number
---@field dpi number
---@field orientation ScreenOrientation
---@field sleepTimeout number
---@field autorotateToPortrait boolean
---@field autorotateToPortraitUpsideDown boolean
---@field autorotateToLandscapeLeft boolean
---@field autorotateToLandscapeRight boolean
---@field currentResolution Resolution
---@field fullScreen boolean
---@field fullScreenMode FullScreenMode
---@field safeArea Rect
---@field cutouts Rect[]
---@field resolutions Resolution[]
---@field brightness number
---@field lockCursor boolean
Screen = {}
---@param width number
---@param height number
---@param fullscreenMode FullScreenMode
---@param preferredRefreshRate number
function Screen.SetResolution(width, height, fullscreenMode, preferredRefreshRate) end
---@param width number
---@param height number
---@param fullscreenMode FullScreenMode
function Screen.SetResolution(width, height, fullscreenMode) end
---@param width number
---@param height number
---@param fullscreen boolean
---@param preferredRefreshRate number
function Screen.SetResolution(width, height, fullscreen, preferredRefreshRate) end
---@param width number
---@param height number
---@param fullscreen boolean
function Screen.SetResolution(width, height, fullscreen) end

---@class ScreenOrientation
---@field Unknown ScreenOrientation
---@field Portrait ScreenOrientation
---@field PortraitUpsideDown ScreenOrientation
---@field LandscapeLeft ScreenOrientation
---@field LandscapeRight ScreenOrientation
---@field AutoRotation ScreenOrientation
---@field Landscape ScreenOrientation
ScreenOrientation = {}

---@class ScriptableCullingParameters
---@field maximumCullingPlaneCount number
---@field layerCount number
---@field maximumVisibleLights number
---@field cullingPlaneCount number
---@field isOrthographic boolean
---@field lodParameters LODParameters
---@field cullingMask number
---@field cullingMatrix Matrix4x4
---@field origin Vector3
---@field shadowDistance number
---@field cullingOptions CullingOptions
---@field reflectionProbeSortingCriteria ReflectionProbeSortingCriteria
---@field cameraProperties CameraProperties
---@field stereoViewMatrix Matrix4x4
---@field stereoProjectionMatrix Matrix4x4
---@field stereoSeparationDistance number
---@field accurateOcclusionThreshold number
---@field maximumPortalCullingJobs number
---@field cullingJobsLowerLimit number
---@field cullingJobsUpperLimit number
ScriptableCullingParameters = {}
---@param layerIndex number
---@return number
function ScriptableCullingParameters:GetLayerCullingDistance(layerIndex) end
---@param layerIndex number
---@param distance number
function ScriptableCullingParameters:SetLayerCullingDistance(layerIndex, distance) end
---@param index number
---@return Plane
function ScriptableCullingParameters:GetCullingPlane(index) end
---@param index number
---@param plane Plane
function ScriptableCullingParameters:SetCullingPlane(index, plane) end
---@param other ScriptableCullingParameters
---@return boolean
function ScriptableCullingParameters:Equals(other) end
---@param obj any
---@return boolean
function ScriptableCullingParameters:Equals(obj) end
---@return number
function ScriptableCullingParameters:GetHashCode() end

---@class ScriptableObject : Object
ScriptableObject = {}
function ScriptableObject:SetDirty() end
---@param className string
---@return ScriptableObject
function ScriptableObject.CreateInstance(className) end
---@param type Type
---@return ScriptableObject
function ScriptableObject.CreateInstance(type) end
---@return T
function ScriptableObject.CreateInstance() end

---@class ScriptableRenderContext
ScriptableRenderContext = {}
---@param camera Camera
function ScriptableRenderContext.EmitGeometryForCamera(camera) end
---@param width number
---@param height number
---@param samples number
---@param attachments NativeArray_AttachmentDescriptor_
---@param depthAttachmentIndex number
function ScriptableRenderContext:BeginRenderPass(width, height, samples, attachments, depthAttachmentIndex) end
---@param width number
---@param height number
---@param samples number
---@param attachments NativeArray_AttachmentDescriptor_
---@param depthAttachmentIndex number
---@return ScopedRenderPass
function ScriptableRenderContext:BeginScopedRenderPass(width, height, samples, attachments, depthAttachmentIndex) end
---@param colors NativeArray_number_
---@param inputs NativeArray_number_
---@param isDepthReadOnly boolean
---@param isStencilReadOnly boolean
function ScriptableRenderContext:BeginSubPass(colors, inputs, isDepthReadOnly, isStencilReadOnly) end
---@param colors NativeArray_number_
---@param inputs NativeArray_number_
---@param isDepthStencilReadOnly boolean
function ScriptableRenderContext:BeginSubPass(colors, inputs, isDepthStencilReadOnly) end
---@param colors NativeArray_number_
---@param isDepthReadOnly boolean
---@param isStencilReadOnly boolean
function ScriptableRenderContext:BeginSubPass(colors, isDepthReadOnly, isStencilReadOnly) end
---@param colors NativeArray_number_
---@param isDepthStencilReadOnly boolean
function ScriptableRenderContext:BeginSubPass(colors, isDepthStencilReadOnly) end
---@param colors NativeArray_number_
---@param inputs NativeArray_number_
---@param isDepthReadOnly boolean
---@param isStencilReadOnly boolean
---@return ScopedSubPass
function ScriptableRenderContext:BeginScopedSubPass(colors, inputs, isDepthReadOnly, isStencilReadOnly) end
---@param colors NativeArray_number_
---@param inputs NativeArray_number_
---@param isDepthStencilReadOnly boolean
---@return ScopedSubPass
function ScriptableRenderContext:BeginScopedSubPass(colors, inputs, isDepthStencilReadOnly) end
---@param colors NativeArray_number_
---@param isDepthReadOnly boolean
---@param isStencilReadOnly boolean
---@return ScopedSubPass
function ScriptableRenderContext:BeginScopedSubPass(colors, isDepthReadOnly, isStencilReadOnly) end
---@param colors NativeArray_number_
---@param isDepthStencilReadOnly boolean
---@return ScopedSubPass
function ScriptableRenderContext:BeginScopedSubPass(colors, isDepthStencilReadOnly) end
function ScriptableRenderContext:EndSubPass() end
function ScriptableRenderContext:EndRenderPass() end
function ScriptableRenderContext:Submit() end
---@param cullingResults CullingResults
---@param drawingSettings DrawingSettings
---@param filteringSettings FilteringSettings
function ScriptableRenderContext:DrawRenderers(cullingResults, drawingSettings, filteringSettings) end
---@param cullingResults CullingResults
---@param drawingSettings DrawingSettings
---@param filteringSettings FilteringSettings
---@param stateBlock RenderStateBlock
function ScriptableRenderContext:DrawRenderers(cullingResults, drawingSettings, filteringSettings, stateBlock) end
---@param cullingResults CullingResults
---@param drawingSettings DrawingSettings
---@param filteringSettings FilteringSettings
---@param renderTypes NativeArray_ShaderTagId_
---@param stateBlocks NativeArray_RenderStateBlock_
function ScriptableRenderContext:DrawRenderers(cullingResults, drawingSettings, filteringSettings, renderTypes, stateBlocks) end
---@param cullingResults CullingResults
---@param drawingSettings DrawingSettings
---@param filteringSettings FilteringSettings
---@param tagName ShaderTagId
---@param isPassTagName boolean
---@param tagValues NativeArray_ShaderTagId_
---@param stateBlocks NativeArray_RenderStateBlock_
function ScriptableRenderContext:DrawRenderers(cullingResults, drawingSettings, filteringSettings, tagName, isPassTagName, tagValues, stateBlocks) end
---@param settings ShadowDrawingSettings
function ScriptableRenderContext:DrawShadows(settings) end
---@param commandBuffer CommandBuffer
function ScriptableRenderContext:ExecuteCommandBuffer(commandBuffer) end
---@param commandBuffer CommandBuffer
---@param queueType ComputeQueueType
function ScriptableRenderContext:ExecuteCommandBufferAsync(commandBuffer, queueType) end
---@param camera Camera
---@param stereoSetup boolean
function ScriptableRenderContext:SetupCameraProperties(camera, stereoSetup) end
---@param camera Camera
---@param stereoSetup boolean
---@param eye number
function ScriptableRenderContext:SetupCameraProperties(camera, stereoSetup, eye) end
---@param camera Camera
function ScriptableRenderContext:StereoEndRender(camera) end
---@param camera Camera
---@param eye number
function ScriptableRenderContext:StereoEndRender(camera, eye) end
---@param camera Camera
---@param eye number
---@param isFinalPass boolean
function ScriptableRenderContext:StereoEndRender(camera, eye, isFinalPass) end
---@param camera Camera
function ScriptableRenderContext:StartMultiEye(camera) end
---@param camera Camera
---@param eye number
function ScriptableRenderContext:StartMultiEye(camera, eye) end
---@param camera Camera
function ScriptableRenderContext:StopMultiEye(camera) end
---@param camera Camera
function ScriptableRenderContext:DrawSkybox(camera) end
function ScriptableRenderContext:InvokeOnRenderObjectCallback() end
---@param camera Camera
---@param gizmoSubset GizmoSubset
function ScriptableRenderContext:DrawGizmos(camera, gizmoSubset) end
---@param camera Camera
function ScriptableRenderContext:DrawWireOverlay(camera) end
---@param camera Camera
function ScriptableRenderContext:DrawUIOverlay(camera) end
---@param parameters ScriptableCullingParameters
---@return CullingResults
function ScriptableRenderContext:Cull(parameters) end
---@param other ScriptableRenderContext
---@return boolean
function ScriptableRenderContext:Equals(other) end
---@param obj any
---@return boolean
function ScriptableRenderContext:Equals(obj) end
---@return number
function ScriptableRenderContext:GetHashCode() end

---@class ScriptPlayableBinding
ScriptPlayableBinding = {}
---@param name string
---@param key Object
---@param type Type
---@return PlayableBinding
function ScriptPlayableBinding.Create(name, key, type) end

---@class ScriptPlayableOutput
---@field Null ScriptPlayableOutput
ScriptPlayableOutput = {}
---@param graph PlayableGraph
---@param name string
---@return ScriptPlayableOutput
function ScriptPlayableOutput.Create(graph, name) end
---@return PlayableOutputHandle
function ScriptPlayableOutput:GetHandle() end

---@class SecondarySpriteTexture
---@field name string
---@field texture Texture2D
SecondarySpriteTexture = {}

---@class Security
Security = {}
---@param assemblyData number[]
---@param authorizationKey string
---@return Assembly
function Security.LoadAndVerifyAssembly(assemblyData, authorizationKey) end
---@param assemblyData number[]
---@return Assembly
function Security.LoadAndVerifyAssembly(assemblyData) end
---@param ip string
---@param atPort number
---@return boolean
function Security.PrefetchSocketPolicy(ip, atPort) end
---@param ip string
---@param atPort number
---@param timeout number
---@return boolean
function Security.PrefetchSocketPolicy(ip, atPort, timeout) end

---@class SemanticMeaning
---@field key string
---@field values string[]
SemanticMeaning = {}

---@class SendMessageOptions
---@field RequireReceiver SendMessageOptions
---@field DontRequireReceiver SendMessageOptions
SendMessageOptions = {}

---@class SerializeField : Attribute
SerializeField = {}

---@class SerializeReference : Attribute
SerializeReference = {}

---@class Shader : Object
---@field globalShaderHardwareTier ShaderHardwareTier
---@field maximumLOD number
---@field globalMaximumLOD number
---@field isSupported boolean
---@field globalRenderPipeline string
---@field renderQueue number
---@field passCount number
Shader = {}
---@param name string
---@return Shader
function Shader.Find(name) end
---@param keyword string
function Shader.EnableKeyword(keyword) end
---@param keyword string
function Shader.DisableKeyword(keyword) end
---@param keyword string
---@return boolean
function Shader.IsKeywordEnabled(keyword) end
function Shader.WarmupAllShaders() end
---@param name string
---@return number
function Shader.PropertyToID(name) end
---@param name string
---@return Shader
function Shader:GetDependency(name) end
---@param passIndex number
---@param tagName ShaderTagId
---@return ShaderTagId
function Shader:FindPassTagValue(passIndex, tagName) end
---@param name string
---@param value number
function Shader.SetGlobalFloat(name, value) end
---@param nameID number
---@param value number
function Shader.SetGlobalFloat(nameID, value) end
---@param name string
---@param value number
function Shader.SetGlobalInt(name, value) end
---@param nameID number
---@param value number
function Shader.SetGlobalInt(nameID, value) end
---@param name string
---@param value Vector4
function Shader.SetGlobalVector(name, value) end
---@param nameID number
---@param value Vector4
function Shader.SetGlobalVector(nameID, value) end
---@param name string
---@param value Color
function Shader.SetGlobalColor(name, value) end
---@param nameID number
---@param value Color
function Shader.SetGlobalColor(nameID, value) end
---@param name string
---@param value Matrix4x4
function Shader.SetGlobalMatrix(name, value) end
---@param nameID number
---@param value Matrix4x4
function Shader.SetGlobalMatrix(nameID, value) end
---@param name string
---@param value Texture
function Shader.SetGlobalTexture(name, value) end
---@param nameID number
---@param value Texture
function Shader.SetGlobalTexture(nameID, value) end
---@param name string
---@param value RenderTexture
---@param element RenderTextureSubElement
function Shader.SetGlobalTexture(name, value, element) end
---@param nameID number
---@param value RenderTexture
---@param element RenderTextureSubElement
function Shader.SetGlobalTexture(nameID, value, element) end
---@param name string
---@param value ComputeBuffer
function Shader.SetGlobalBuffer(name, value) end
---@param nameID number
---@param value ComputeBuffer
function Shader.SetGlobalBuffer(nameID, value) end
---@param name string
---@param value GraphicsBuffer
function Shader.SetGlobalBuffer(name, value) end
---@param nameID number
---@param value GraphicsBuffer
function Shader.SetGlobalBuffer(nameID, value) end
---@param name string
---@param value ComputeBuffer
---@param offset number
---@param size number
function Shader.SetGlobalConstantBuffer(name, value, offset, size) end
---@param nameID number
---@param value ComputeBuffer
---@param offset number
---@param size number
function Shader.SetGlobalConstantBuffer(nameID, value, offset, size) end
---@param name string
---@param value GraphicsBuffer
---@param offset number
---@param size number
function Shader.SetGlobalConstantBuffer(name, value, offset, size) end
---@param nameID number
---@param value GraphicsBuffer
---@param offset number
---@param size number
function Shader.SetGlobalConstantBuffer(nameID, value, offset, size) end
---@param name string
---@param values List_number_
function Shader.SetGlobalFloatArray(name, values) end
---@param nameID number
---@param values List_number_
function Shader.SetGlobalFloatArray(nameID, values) end
---@param name string
---@param values number[]
function Shader.SetGlobalFloatArray(name, values) end
---@param nameID number
---@param values number[]
function Shader.SetGlobalFloatArray(nameID, values) end
---@param name string
---@param values List_Vector4_
function Shader.SetGlobalVectorArray(name, values) end
---@param nameID number
---@param values List_Vector4_
function Shader.SetGlobalVectorArray(nameID, values) end
---@param name string
---@param values Vector4[]
function Shader.SetGlobalVectorArray(name, values) end
---@param nameID number
---@param values Vector4[]
function Shader.SetGlobalVectorArray(nameID, values) end
---@param name string
---@param values List_Matrix4x4_
function Shader.SetGlobalMatrixArray(name, values) end
---@param nameID number
---@param values List_Matrix4x4_
function Shader.SetGlobalMatrixArray(nameID, values) end
---@param name string
---@param values Matrix4x4[]
function Shader.SetGlobalMatrixArray(name, values) end
---@param nameID number
---@param values Matrix4x4[]
function Shader.SetGlobalMatrixArray(nameID, values) end
---@param name string
---@return number
function Shader.GetGlobalFloat(name) end
---@param nameID number
---@return number
function Shader.GetGlobalFloat(nameID) end
---@param name string
---@return number
function Shader.GetGlobalInt(name) end
---@param nameID number
---@return number
function Shader.GetGlobalInt(nameID) end
---@param name string
---@return Vector4
function Shader.GetGlobalVector(name) end
---@param nameID number
---@return Vector4
function Shader.GetGlobalVector(nameID) end
---@param name string
---@return Color
function Shader.GetGlobalColor(name) end
---@param nameID number
---@return Color
function Shader.GetGlobalColor(nameID) end
---@param name string
---@return Matrix4x4
function Shader.GetGlobalMatrix(name) end
---@param nameID number
---@return Matrix4x4
function Shader.GetGlobalMatrix(nameID) end
---@param name string
---@return Texture
function Shader.GetGlobalTexture(name) end
---@param nameID number
---@return Texture
function Shader.GetGlobalTexture(nameID) end
---@param name string
---@return number[]
function Shader.GetGlobalFloatArray(name) end
---@param nameID number
---@return number[]
function Shader.GetGlobalFloatArray(nameID) end
---@param name string
---@return Vector4[]
function Shader.GetGlobalVectorArray(name) end
---@param nameID number
---@return Vector4[]
function Shader.GetGlobalVectorArray(nameID) end
---@param name string
---@return Matrix4x4[]
function Shader.GetGlobalMatrixArray(name) end
---@param nameID number
---@return Matrix4x4[]
function Shader.GetGlobalMatrixArray(nameID) end
---@param name string
---@param values List_number_
function Shader.GetGlobalFloatArray(name, values) end
---@param nameID number
---@param values List_number_
function Shader.GetGlobalFloatArray(nameID, values) end
---@param name string
---@param values List_Vector4_
function Shader.GetGlobalVectorArray(name, values) end
---@param nameID number
---@param values List_Vector4_
function Shader.GetGlobalVectorArray(nameID, values) end
---@param name string
---@param values List_Matrix4x4_
function Shader.GetGlobalMatrixArray(name, values) end
---@param nameID number
---@param values List_Matrix4x4_
function Shader.GetGlobalMatrixArray(nameID, values) end
---@return number
function Shader:GetPropertyCount() end
---@param propertyName string
---@return number
function Shader:FindPropertyIndex(propertyName) end
---@param propertyIndex number
---@return string
function Shader:GetPropertyName(propertyIndex) end
---@param propertyIndex number
---@return number
function Shader:GetPropertyNameId(propertyIndex) end
---@param propertyIndex number
---@return ShaderPropertyType
function Shader:GetPropertyType(propertyIndex) end
---@param propertyIndex number
---@return string
function Shader:GetPropertyDescription(propertyIndex) end
---@param propertyIndex number
---@return ShaderPropertyFlags
function Shader:GetPropertyFlags(propertyIndex) end
---@param propertyIndex number
---@return string[]
function Shader:GetPropertyAttributes(propertyIndex) end
---@param propertyIndex number
---@return number
function Shader:GetPropertyDefaultFloatValue(propertyIndex) end
---@param propertyIndex number
---@return Vector4
function Shader:GetPropertyDefaultVectorValue(propertyIndex) end
---@param propertyIndex number
---@return Vector2
function Shader:GetPropertyRangeLimits(propertyIndex) end
---@param propertyIndex number
---@return TextureDimension
function Shader:GetPropertyTextureDimension(propertyIndex) end
---@param propertyIndex number
---@return string
function Shader:GetPropertyTextureDefaultName(propertyIndex) end
---@param propertyIndex number
---@return boolean, string, number
function Shader:FindTextureStack(propertyIndex) end

---@class ShaderHardwareTier
---@field Tier1 ShaderHardwareTier
---@field Tier2 ShaderHardwareTier
---@field Tier3 ShaderHardwareTier
ShaderHardwareTier = {}

---@class ShaderKeyword
---@field index number
ShaderKeyword = {}
---@param index ShaderKeyword
---@return string
function ShaderKeyword.GetGlobalKeywordName(index) end
---@param index ShaderKeyword
---@return ShaderKeywordType
function ShaderKeyword.GetGlobalKeywordType(index) end
---@param index ShaderKeyword
---@return boolean
function ShaderKeyword.IsKeywordLocal(index) end
---@param shader Shader
---@param index ShaderKeyword
---@return string
function ShaderKeyword.GetKeywordName(shader, index) end
---@param shader Shader
---@param index ShaderKeyword
---@return ShaderKeywordType
function ShaderKeyword.GetKeywordType(shader, index) end
---@param shader ComputeShader
---@param index ShaderKeyword
---@return string
function ShaderKeyword.GetKeywordName(shader, index) end
---@param shader ComputeShader
---@param index ShaderKeyword
---@return ShaderKeywordType
function ShaderKeyword.GetKeywordType(shader, index) end
---@return boolean
function ShaderKeyword:IsValid() end
---@return ShaderKeywordType
function ShaderKeyword:GetKeywordType() end
---@return string
function ShaderKeyword:GetKeywordName() end
---@return string
function ShaderKeyword:GetName() end

---@class ShaderKeywordSet
ShaderKeywordSet = {}
---@param keyword ShaderKeyword
---@return boolean
function ShaderKeywordSet:IsEnabled(keyword) end
---@param keyword ShaderKeyword
function ShaderKeywordSet:Enable(keyword) end
---@param keyword ShaderKeyword
function ShaderKeywordSet:Disable(keyword) end
---@return ShaderKeyword[]
function ShaderKeywordSet:GetShaderKeywords() end

---@class ShaderKeywordType
---@field None ShaderKeywordType
---@field BuiltinDefault ShaderKeywordType
---@field BuiltinExtra ShaderKeywordType
---@field BuiltinAutoStripped ShaderKeywordType
---@field UserDefined ShaderKeywordType
ShaderKeywordType = {}

---@class ShaderPropertyFlags
---@field None ShaderPropertyFlags
---@field HideInInspector ShaderPropertyFlags
---@field PerRendererData ShaderPropertyFlags
---@field NoScaleOffset ShaderPropertyFlags
---@field Normal ShaderPropertyFlags
---@field HDR ShaderPropertyFlags
---@field Gamma ShaderPropertyFlags
---@field NonModifiableTextureData ShaderPropertyFlags
---@field MainTexture ShaderPropertyFlags
---@field MainColor ShaderPropertyFlags
ShaderPropertyFlags = {}

---@class ShaderPropertyType
---@field Color ShaderPropertyType
---@field Vector ShaderPropertyType
---@field Float ShaderPropertyType
---@field Range ShaderPropertyType
---@field Texture ShaderPropertyType
ShaderPropertyType = {}

---@class ShaderTagId
---@field none ShaderTagId
---@field name string
ShaderTagId = {}
---@param obj any
---@return boolean
function ShaderTagId:Equals(obj) end
---@param other ShaderTagId
---@return boolean
function ShaderTagId:Equals(other) end
---@return number
function ShaderTagId:GetHashCode() end

---@class ShaderVariantCollection : Object
---@field shaderCount number
---@field variantCount number
---@field isWarmedUp boolean
ShaderVariantCollection = {}
function ShaderVariantCollection:Clear() end
function ShaderVariantCollection:WarmUp() end
---@param variant ShaderVariantCollection.ShaderVariant
---@return boolean
function ShaderVariantCollection:Add(variant) end
---@param variant ShaderVariantCollection.ShaderVariant
---@return boolean
function ShaderVariantCollection:Remove(variant) end
---@param variant ShaderVariantCollection.ShaderVariant
---@return boolean
function ShaderVariantCollection:Contains(variant) end

---@class ShaderVariantCollection.ShaderVariant
---@field shader Shader
---@field passType PassType
---@field keywords string[]
ShaderVariantCollection.ShaderVariant = {}

---@class ShadowCastingMode
---@field Off ShadowCastingMode
---@field On ShadowCastingMode
---@field TwoSided ShadowCastingMode
---@field ShadowsOnly ShadowCastingMode
ShadowCastingMode = {}

---@class ShadowDrawingSettings
---@field cullingResults CullingResults
---@field lightIndex number
---@field useRenderingLayerMaskTest boolean
---@field splitData ShadowSplitData
ShadowDrawingSettings = {}
---@param other ShadowDrawingSettings
---@return boolean
function ShadowDrawingSettings:Equals(other) end
---@param obj any
---@return boolean
function ShadowDrawingSettings:Equals(obj) end
---@return number
function ShadowDrawingSettings:GetHashCode() end

---@class ShadowMapPass
---@field PointlightPositiveX ShadowMapPass
---@field PointlightNegativeX ShadowMapPass
---@field PointlightPositiveY ShadowMapPass
---@field PointlightNegativeY ShadowMapPass
---@field PointlightPositiveZ ShadowMapPass
---@field PointlightNegativeZ ShadowMapPass
---@field DirectionalCascade0 ShadowMapPass
---@field DirectionalCascade1 ShadowMapPass
---@field DirectionalCascade2 ShadowMapPass
---@field DirectionalCascade3 ShadowMapPass
---@field Spotlight ShadowMapPass
---@field Pointlight ShadowMapPass
---@field Directional ShadowMapPass
---@field All ShadowMapPass
ShadowMapPass = {}

---@class ShadowmaskMode
---@field Shadowmask ShadowmaskMode
---@field DistanceShadowmask ShadowmaskMode
ShadowmaskMode = {}

---@class ShadowProjection
---@field CloseFit ShadowProjection
---@field StableFit ShadowProjection
ShadowProjection = {}

---@class ShadowQuality
---@field Disable ShadowQuality
---@field HardOnly ShadowQuality
---@field All ShadowQuality
ShadowQuality = {}

---@class ShadowResolution
---@field Low ShadowResolution
---@field Medium ShadowResolution
---@field High ShadowResolution
---@field VeryHigh ShadowResolution
ShadowResolution = {}

---@class ShadowSamplingMode
---@field CompareDepths ShadowSamplingMode
---@field RawDepth ShadowSamplingMode
---@field None ShadowSamplingMode
ShadowSamplingMode = {}

---@class ShadowSplitData
---@field maximumCullingPlaneCount number
---@field cullingPlaneCount number
---@field cullingSphere Vector4
---@field shadowCascadeBlendCullingFactor number
ShadowSplitData = {}
---@param index number
---@return Plane
function ShadowSplitData:GetCullingPlane(index) end
---@param index number
---@param plane Plane
function ShadowSplitData:SetCullingPlane(index, plane) end
---@param other ShadowSplitData
---@return boolean
function ShadowSplitData:Equals(other) end
---@param obj any
---@return boolean
function ShadowSplitData:Equals(obj) end
---@return number
function ShadowSplitData:GetHashCode() end

---@class SinglePassStereoMode
---@field None SinglePassStereoMode
---@field SideBySide SinglePassStereoMode
---@field Instancing SinglePassStereoMode
---@field Multiview SinglePassStereoMode
SinglePassStereoMode = {}

---@class SkinnedMeshRenderer : Renderer
---@field quality SkinQuality
---@field updateWhenOffscreen boolean
---@field forceMatrixRecalculationPerRender boolean
---@field rootBone Transform
---@field bones Transform[]
---@field sharedMesh Mesh
---@field skinnedMotionVectors boolean
---@field localBounds Bounds
SkinnedMeshRenderer = {}
---@param index number
---@return number
function SkinnedMeshRenderer:GetBlendShapeWeight(index) end
---@param index number
---@param value number
function SkinnedMeshRenderer:SetBlendShapeWeight(index, value) end
---@param mesh Mesh
function SkinnedMeshRenderer:BakeMesh(mesh) end
---@param mesh Mesh
---@param useScale boolean
function SkinnedMeshRenderer:BakeMesh(mesh, useScale) end

---@class SkinQuality
---@field Auto SkinQuality
---@field Bone1 SkinQuality
---@field Bone2 SkinQuality
---@field Bone4 SkinQuality
SkinQuality = {}

---@class SkinWeights
---@field OneBone SkinWeights
---@field TwoBones SkinWeights
---@field FourBones SkinWeights
---@field Unlimited SkinWeights
SkinWeights = {}

---@class Skybox : Behaviour
---@field material Material
Skybox = {}

---@class SleepTimeout
---@field NeverSleep number
---@field SystemSetting number
SleepTimeout = {}

---@class SnapAxis
---@field None SnapAxis
---@field X SnapAxis
---@field Y SnapAxis
---@field Z SnapAxis
---@field All SnapAxis
SnapAxis = {}

---@class Snapping
Snapping = {}
---@param val number
---@param snap number
---@return number
function Snapping.Snap(val, snap) end
---@param val Vector2
---@param snap Vector2
---@return Vector2
function Snapping.Snap(val, snap) end
---@param val Vector3
---@param snap Vector3
---@param axis SnapAxis
---@return Vector3
function Snapping.Snap(val, snap, axis) end

---@class SortingCriteria
---@field None SortingCriteria
---@field SortingLayer SortingCriteria
---@field RenderQueue SortingCriteria
---@field BackToFront SortingCriteria
---@field QuantizedFrontToBack SortingCriteria
---@field OptimizeStateChanges SortingCriteria
---@field CanvasOrder SortingCriteria
---@field RendererPriority SortingCriteria
---@field CommonOpaque SortingCriteria
---@field CommonTransparent SortingCriteria
SortingCriteria = {}

---@class SortingGroup : Behaviour
---@field sortingLayerName string
---@field sortingLayerID number
---@field sortingOrder number
SortingGroup = {}
function SortingGroup.UpdateAllSortingGroups() end

---@class SortingLayer
---@field id number
---@field name string
---@field value number
---@field layers SortingLayer[]
SortingLayer = {}
---@param id number
---@return number
function SortingLayer.GetLayerValueFromID(id) end
---@param name string
---@return number
function SortingLayer.GetLayerValueFromName(name) end
---@param name string
---@return number
function SortingLayer.NameToID(name) end
---@param id number
---@return string
function SortingLayer.IDToName(id) end
---@param id number
---@return boolean
function SortingLayer.IsValid(id) end

---@class SortingLayerRange
---@field lowerBound number
---@field upperBound number
---@field all SortingLayerRange
SortingLayerRange = {}
---@param other SortingLayerRange
---@return boolean
function SortingLayerRange:Equals(other) end
---@param obj any
---@return boolean
function SortingLayerRange:Equals(obj) end
---@return number
function SortingLayerRange:GetHashCode() end

---@class SortingSettings
---@field worldToCameraMatrix Matrix4x4
---@field cameraPosition Vector3
---@field customAxis Vector3
---@field criteria SortingCriteria
---@field distanceMetric DistanceMetric
SortingSettings = {}
---@param other SortingSettings
---@return boolean
function SortingSettings:Equals(other) end
---@param obj any
---@return boolean
function SortingSettings:Equals(obj) end
---@return number
function SortingSettings:GetHashCode() end

---@class Space
---@field World Space
---@field Self Space
Space = {}

---@class SparseTexture : Texture
---@field tileWidth number
---@field tileHeight number
---@field isCreated boolean
SparseTexture = {}
---@param tileX number
---@param tileY number
---@param miplevel number
---@param data Color32[]
function SparseTexture:UpdateTile(tileX, tileY, miplevel, data) end
---@param tileX number
---@param tileY number
---@param miplevel number
---@param data number[]
function SparseTexture:UpdateTileRaw(tileX, tileY, miplevel, data) end
---@param tileX number
---@param tileY number
---@param miplevel number
function SparseTexture:UnloadTile(tileX, tileY, miplevel) end

---@class SpeechError
---@field NoError SpeechError
---@field TopicLanguageNotSupported SpeechError
---@field GrammarLanguageMismatch SpeechError
---@field GrammarCompilationFailure SpeechError
---@field AudioQualityFailure SpeechError
---@field PauseLimitExceeded SpeechError
---@field TimeoutExceeded SpeechError
---@field NetworkFailure SpeechError
---@field MicrophoneUnavailable SpeechError
---@field UnknownError SpeechError
SpeechError = {}

---@class SpeechSystemStatus
---@field Stopped SpeechSystemStatus
---@field Running SpeechSystemStatus
---@field Failed SpeechSystemStatus
SpeechSystemStatus = {}

---@class SphericalHarmonicsL2
SphericalHarmonicsL2 = {}
function SphericalHarmonicsL2:Clear() end
---@param color Color
function SphericalHarmonicsL2:AddAmbientLight(color) end
---@param direction Vector3
---@param color Color
---@param intensity number
function SphericalHarmonicsL2:AddDirectionalLight(direction, color, intensity) end
---@param directions Vector3[]
---@param results Color[]
function SphericalHarmonicsL2:Evaluate(directions, results) end
---@return number
function SphericalHarmonicsL2:GetHashCode() end
---@param other any
---@return boolean
function SphericalHarmonicsL2:Equals(other) end
---@param other SphericalHarmonicsL2
---@return boolean
function SphericalHarmonicsL2:Equals(other) end

---@class SplashScreen
---@field isFinished boolean
SplashScreen = {}
function SplashScreen.Begin() end
---@param stopBehavior SplashScreen.StopBehavior
function SplashScreen.Stop(stopBehavior) end
function SplashScreen.Draw() end

---@class SplashScreen.StopBehavior
---@field StopImmediate SplashScreen.StopBehavior
---@field FadeOut SplashScreen.StopBehavior
SplashScreen.StopBehavior = {}

---@class Sprite : Object
---@field bounds Bounds
---@field rect Rect
---@field border Vector4
---@field texture Texture2D
---@field pixelsPerUnit number
---@field spriteAtlasTextureScale number
---@field associatedAlphaSplitTexture Texture2D
---@field pivot Vector2
---@field packed boolean
---@field packingMode SpritePackingMode
---@field packingRotation SpritePackingRotation
---@field textureRect Rect
---@field textureRectOffset Vector2
---@field vertices Vector2[]
---@field triangles UInt16[]
---@field uv Vector2[]
Sprite = {}
---@return number
function Sprite:GetPhysicsShapeCount() end
---@param shapeIdx number
---@return number
function Sprite:GetPhysicsShapePointCount(shapeIdx) end
---@param shapeIdx number
---@param physicsShape List_Vector2_
---@return number
function Sprite:GetPhysicsShape(shapeIdx, physicsShape) end
---@param physicsShapes IList_Vector2[]_
function Sprite:OverridePhysicsShape(physicsShapes) end
---@param vertices Vector2[]
---@param triangles UInt16[]
function Sprite:OverrideGeometry(vertices, triangles) end
---@param texture Texture2D
---@param rect Rect
---@param pivot Vector2
---@param pixelsPerUnit number
---@param extrude number
---@param meshType SpriteMeshType
---@param border Vector4
---@param generateFallbackPhysicsShape boolean
---@return Sprite
function Sprite.Create(texture, rect, pivot, pixelsPerUnit, extrude, meshType, border, generateFallbackPhysicsShape) end
---@param texture Texture2D
---@param rect Rect
---@param pivot Vector2
---@param pixelsPerUnit number
---@param extrude number
---@param meshType SpriteMeshType
---@param border Vector4
---@return Sprite
function Sprite.Create(texture, rect, pivot, pixelsPerUnit, extrude, meshType, border) end
---@param texture Texture2D
---@param rect Rect
---@param pivot Vector2
---@param pixelsPerUnit number
---@param extrude number
---@param meshType SpriteMeshType
---@return Sprite
function Sprite.Create(texture, rect, pivot, pixelsPerUnit, extrude, meshType) end
---@param texture Texture2D
---@param rect Rect
---@param pivot Vector2
---@param pixelsPerUnit number
---@param extrude number
---@return Sprite
function Sprite.Create(texture, rect, pivot, pixelsPerUnit, extrude) end
---@param texture Texture2D
---@param rect Rect
---@param pivot Vector2
---@param pixelsPerUnit number
---@return Sprite
function Sprite.Create(texture, rect, pivot, pixelsPerUnit) end
---@param texture Texture2D
---@param rect Rect
---@param pivot Vector2
---@return Sprite
function Sprite.Create(texture, rect, pivot) end

---@class SpriteAlignment
---@field Center SpriteAlignment
---@field TopLeft SpriteAlignment
---@field TopCenter SpriteAlignment
---@field TopRight SpriteAlignment
---@field LeftCenter SpriteAlignment
---@field RightCenter SpriteAlignment
---@field BottomLeft SpriteAlignment
---@field BottomCenter SpriteAlignment
---@field BottomRight SpriteAlignment
---@field Custom SpriteAlignment
SpriteAlignment = {}

---@class SpriteAtlas : Object
---@field isVariant boolean
---@field tag string
---@field spriteCount number
SpriteAtlas = {}
---@param sprite Sprite
---@return boolean
function SpriteAtlas:CanBindTo(sprite) end
---@param name string
---@return Sprite
function SpriteAtlas:GetSprite(name) end
---@param sprites Sprite[]
---@return number
function SpriteAtlas:GetSprites(sprites) end
---@param sprites Sprite[]
---@param name string
---@return number
function SpriteAtlas:GetSprites(sprites, name) end

---@class SpriteAtlasManager
SpriteAtlasManager = {}

---@class SpriteBone
---@field name string
---@field position Vector3
---@field rotation Quaternion
---@field length number
---@field parentId number
SpriteBone = {}

---@class SpriteDataAccessExtensions
SpriteDataAccessExtensions = {}
---@param sprite Sprite
---@param channel VertexAttribute
---@return NativeSlice_T_
function SpriteDataAccessExtensions.GetVertexAttribute(sprite, channel) end
---@param sprite Sprite
---@param channel VertexAttribute
---@param src NativeArray_T_
function SpriteDataAccessExtensions.SetVertexAttribute(sprite, channel, src) end
---@param sprite Sprite
---@return NativeArray_Matrix4x4_
function SpriteDataAccessExtensions.GetBindPoses(sprite) end
---@param sprite Sprite
---@param src NativeArray_Matrix4x4_
function SpriteDataAccessExtensions.SetBindPoses(sprite, src) end
---@param sprite Sprite
---@return NativeArray_UInt16_
function SpriteDataAccessExtensions.GetIndices(sprite) end
---@param sprite Sprite
---@param src NativeArray_UInt16_
function SpriteDataAccessExtensions.SetIndices(sprite, src) end
---@param sprite Sprite
---@return SpriteBone[]
function SpriteDataAccessExtensions.GetBones(sprite) end
---@param sprite Sprite
---@param src SpriteBone[]
function SpriteDataAccessExtensions.SetBones(sprite, src) end
---@param sprite Sprite
---@param channel VertexAttribute
---@return boolean
function SpriteDataAccessExtensions.HasVertexAttribute(sprite, channel) end
---@param sprite Sprite
---@param count number
function SpriteDataAccessExtensions.SetVertexCount(sprite, count) end
---@param sprite Sprite
---@return number
function SpriteDataAccessExtensions.GetVertexCount(sprite) end

---@class SpriteDrawMode
---@field Simple SpriteDrawMode
---@field Sliced SpriteDrawMode
---@field Tiled SpriteDrawMode
SpriteDrawMode = {}

---@class SpriteMaskInteraction
---@field None SpriteMaskInteraction
---@field VisibleInsideMask SpriteMaskInteraction
---@field VisibleOutsideMask SpriteMaskInteraction
SpriteMaskInteraction = {}

---@class SpriteMeshType
---@field FullRect SpriteMeshType
---@field Tight SpriteMeshType
SpriteMeshType = {}

---@class SpritePackingMode
---@field Tight SpritePackingMode
---@field Rectangle SpritePackingMode
SpritePackingMode = {}

---@class SpritePackingRotation
---@field None SpritePackingRotation
---@field FlipHorizontal SpritePackingRotation
---@field FlipVertical SpritePackingRotation
---@field Rotate180 SpritePackingRotation
---@field Any SpritePackingRotation
SpritePackingRotation = {}

---@class SpriteRenderer : Renderer
---@field sprite Sprite
---@field drawMode SpriteDrawMode
---@field size Vector2
---@field adaptiveModeThreshold number
---@field tileMode SpriteTileMode
---@field color Color
---@field maskInteraction SpriteMaskInteraction
---@field flipX boolean
---@field flipY boolean
---@field spriteSortPoint SpriteSortPoint
SpriteRenderer = {}

---@class SpriteRendererDataAccessExtensions
SpriteRendererDataAccessExtensions = {}
---@param renderer SpriteRenderer
function SpriteRendererDataAccessExtensions.DeactivateDeformableBuffer(renderer) end

---@class SpriteSortPoint
---@field Center SpriteSortPoint
---@field Pivot SpriteSortPoint
SpriteSortPoint = {}

---@class SpriteTileMode
---@field Continuous SpriteTileMode
---@field Adaptive SpriteTileMode
SpriteTileMode = {}

---@class StackTraceLogType
---@field None StackTraceLogType
---@field ScriptOnly StackTraceLogType
---@field Full StackTraceLogType
StackTraceLogType = {}

---@class StackTraceUtility
StackTraceUtility = {}
---@return string
function StackTraceUtility.ExtractStackTrace() end
---@param exception any
---@return string
function StackTraceUtility.ExtractStringFromException(exception) end

---@class StaticBatchingUtility
StaticBatchingUtility = {}
---@param staticBatchRoot GameObject
function StaticBatchingUtility.Combine(staticBatchRoot) end
---@param gos GameObject[]
---@param staticBatchRoot GameObject
function StaticBatchingUtility.Combine(gos, staticBatchRoot) end

---@class StencilOp
---@field Keep StencilOp
---@field Zero StencilOp
---@field Replace StencilOp
---@field IncrementSaturate StencilOp
---@field DecrementSaturate StencilOp
---@field Invert StencilOp
---@field IncrementWrap StencilOp
---@field DecrementWrap StencilOp
StencilOp = {}

---@class StencilState
---@field defaultValue StencilState
---@field enabled boolean
---@field readMask number
---@field writeMask number
---@field compareFunctionFront CompareFunction
---@field passOperationFront StencilOp
---@field failOperationFront StencilOp
---@field zFailOperationFront StencilOp
---@field compareFunctionBack CompareFunction
---@field passOperationBack StencilOp
---@field failOperationBack StencilOp
---@field zFailOperationBack StencilOp
StencilState = {}
---@param value CompareFunction
function StencilState:SetCompareFunction(value) end
---@param value StencilOp
function StencilState:SetPassOperation(value) end
---@param value StencilOp
function StencilState:SetFailOperation(value) end
---@param value StencilOp
function StencilState:SetZFailOperation(value) end
---@param other StencilState
---@return boolean
function StencilState:Equals(other) end
---@param obj any
---@return boolean
function StencilState:Equals(obj) end
---@return number
function StencilState:GetHashCode() end

---@class StereoTargetEyeMask
---@field None StereoTargetEyeMask
---@field Left StereoTargetEyeMask
---@field Right StereoTargetEyeMask
---@field Both StereoTargetEyeMask
StereoTargetEyeMask = {}

---@class SubMeshDescriptor
---@field bounds Bounds
---@field topology MeshTopology
---@field indexStart number
---@field indexCount number
---@field baseVertex number
---@field firstVertex number
---@field vertexCount number
SubMeshDescriptor = {}
---@return string
function SubMeshDescriptor:ToString() end

---@class SupportedRenderingFeatures
---@field active SupportedRenderingFeatures
---@field reflectionProbeModes SupportedRenderingFeatures.ReflectionProbeModes
---@field defaultMixedLightingModes SupportedRenderingFeatures.LightmapMixedBakeModes
---@field mixedLightingModes SupportedRenderingFeatures.LightmapMixedBakeModes
---@field lightmapBakeTypes LightmapBakeType
---@field lightmapsModes LightmapsMode
---@field enlighten boolean
---@field lightProbeProxyVolumes boolean
---@field motionVectors boolean
---@field receiveShadows boolean
---@field reflectionProbes boolean
---@field rendererPriority boolean
---@field terrainDetailUnsupported boolean
---@field rendersUIOverlay boolean
---@field overridesEnvironmentLighting boolean
---@field overridesFog boolean
---@field overridesRealtimeReflectionProbes boolean
---@field overridesOtherLightingSettings boolean
---@field editableMaterialRenderQueue boolean
---@field overridesLODBias boolean
---@field overridesMaximumLODLevel boolean
---@field rendererProbes boolean
---@field particleSystemInstancing boolean
---@field overridesShadowmask boolean
---@field overrideShadowmaskMessage string
---@field shadowmaskMessage string
SupportedRenderingFeatures = {}

---@class SupportedRenderingFeatures.ReflectionProbeModes
---@field None SupportedRenderingFeatures.ReflectionProbeModes
---@field Rotation SupportedRenderingFeatures.ReflectionProbeModes
SupportedRenderingFeatures.ReflectionProbeModes = {}

---@class SupportedRenderingFeatures.LightmapMixedBakeModes
---@field None SupportedRenderingFeatures.LightmapMixedBakeModes
---@field IndirectOnly SupportedRenderingFeatures.LightmapMixedBakeModes
---@field Subtractive SupportedRenderingFeatures.LightmapMixedBakeModes
---@field Shadowmask SupportedRenderingFeatures.LightmapMixedBakeModes
SupportedRenderingFeatures.LightmapMixedBakeModes = {}

---@class SynchronisationStage
---@field VertexProcessing SynchronisationStage
---@field PixelProcessing SynchronisationStage
SynchronisationStage = {}

---@class SynchronisationStageFlags
---@field VertexProcessing SynchronisationStageFlags
---@field PixelProcessing SynchronisationStageFlags
---@field ComputeProcessing SynchronisationStageFlags
---@field AllGPUOperations SynchronisationStageFlags
SynchronisationStageFlags = {}

---@class SystemInfo
---@field unsupportedIdentifier string
---@field batteryLevel number
---@field batteryStatus BatteryStatus
---@field operatingSystem string
---@field operatingSystemFamily OperatingSystemFamily
---@field processorType string
---@field processorFrequency number
---@field processorCount number
---@field systemMemorySize number
---@field deviceUniqueIdentifier string
---@field deviceName string
---@field deviceModel string
---@field supportsAccelerometer boolean
---@field supportsGyroscope boolean
---@field supportsLocationService boolean
---@field supportsVibration boolean
---@field supportsAudio boolean
---@field deviceType DeviceType
---@field graphicsMemorySize number
---@field graphicsDeviceName string
---@field graphicsDeviceVendor string
---@field graphicsDeviceID number
---@field graphicsDeviceVendorID number
---@field graphicsDeviceType GraphicsDeviceType
---@field graphicsUVStartsAtTop boolean
---@field graphicsDeviceVersion string
---@field graphicsShaderLevel number
---@field graphicsMultiThreaded boolean
---@field renderingThreadingMode RenderingThreadingMode
---@field hasHiddenSurfaceRemovalOnGPU boolean
---@field hasDynamicUniformArrayIndexingInFragmentShaders boolean
---@field supportsShadows boolean
---@field supportsRawShadowDepthSampling boolean
---@field supportsRenderTextures boolean
---@field supportsMotionVectors boolean
---@field supportsRenderToCubemap boolean
---@field supportsImageEffects boolean
---@field supports3DTextures boolean
---@field supportsCompressed3DTextures boolean
---@field supports2DArrayTextures boolean
---@field supports3DRenderTextures boolean
---@field supportsCubemapArrayTextures boolean
---@field copyTextureSupport CopyTextureSupport
---@field supportsComputeShaders boolean
---@field supportsGeometryShaders boolean
---@field supportsTessellationShaders boolean
---@field supportsRenderTargetArrayIndexFromVertexShader boolean
---@field supportsInstancing boolean
---@field supportsHardwareQuadTopology boolean
---@field supports32bitsIndexBuffer boolean
---@field supportsSparseTextures boolean
---@field supportedRenderTargetCount number
---@field supportsSeparatedRenderTargetsBlend boolean
---@field supportedRandomWriteTargetCount number
---@field supportsMultisampledTextures number
---@field supportsMultisampled2DArrayTextures boolean
---@field supportsMultisampleAutoResolve boolean
---@field supportsTextureWrapMirrorOnce number
---@field usesReversedZBuffer boolean
---@field supportsStencil number
---@field npotSupport NPOTSupport
---@field maxTextureSize number
---@field maxCubemapSize number
---@field maxComputeBufferInputsVertex number
---@field maxComputeBufferInputsFragment number
---@field maxComputeBufferInputsGeometry number
---@field maxComputeBufferInputsDomain number
---@field maxComputeBufferInputsHull number
---@field maxComputeBufferInputsCompute number
---@field maxComputeWorkGroupSize number
---@field maxComputeWorkGroupSizeX number
---@field maxComputeWorkGroupSizeY number
---@field maxComputeWorkGroupSizeZ number
---@field supportsAsyncCompute boolean
---@field supportsGpuRecorder boolean
---@field supportsGraphicsFence boolean
---@field supportsAsyncGPUReadback boolean
---@field supportsRayTracing boolean
---@field supportsSetConstantBuffer boolean
---@field constantBufferOffsetAlignment number
---@field minConstantBufferOffsetAlignment boolean
---@field hasMipMaxLevel boolean
---@field supportsMipStreaming boolean
---@field graphicsPixelFillrate number
---@field usesLoadStoreActions boolean
---@field hdrDisplaySupportFlags HDRDisplaySupportFlags
---@field supportsConservativeRaster boolean
---@field supportsMultiview boolean
---@field supportsStoreAndResolveAction boolean
---@field supportsVertexPrograms boolean
---@field supportsGPUFence boolean
SystemInfo = {}
---@param format RenderTextureFormat
---@return boolean
function SystemInfo.SupportsRenderTextureFormat(format) end
---@param format RenderTextureFormat
---@return boolean
function SystemInfo.SupportsBlendingOnRenderTextureFormat(format) end
---@param format TextureFormat
---@return boolean
function SystemInfo.SupportsTextureFormat(format) end
---@param format VertexAttributeFormat
---@param dimension number
---@return boolean
function SystemInfo.SupportsVertexAttributeFormat(format, dimension) end
---@param format GraphicsFormat
---@param usage FormatUsage
---@return boolean
function SystemInfo.IsFormatSupported(format, usage) end
---@param format GraphicsFormat
---@param usage FormatUsage
---@return GraphicsFormat
function SystemInfo.GetCompatibleFormat(format, usage) end
---@param format DefaultFormat
---@return GraphicsFormat
function SystemInfo.GetGraphicsFormat(format) end
---@param desc RenderTextureDescriptor
---@return number
function SystemInfo.GetRenderTextureSupportedMSAASampleCount(desc) end

---@class SystemLanguage
---@field Afrikaans SystemLanguage
---@field Arabic SystemLanguage
---@field Basque SystemLanguage
---@field Belarusian SystemLanguage
---@field Bulgarian SystemLanguage
---@field Catalan SystemLanguage
---@field Chinese SystemLanguage
---@field Czech SystemLanguage
---@field Danish SystemLanguage
---@field Dutch SystemLanguage
---@field English SystemLanguage
---@field Estonian SystemLanguage
---@field Faroese SystemLanguage
---@field Finnish SystemLanguage
---@field French SystemLanguage
---@field German SystemLanguage
---@field Greek SystemLanguage
---@field Hebrew SystemLanguage
---@field Icelandic SystemLanguage
---@field Indonesian SystemLanguage
---@field Italian SystemLanguage
---@field Japanese SystemLanguage
---@field Korean SystemLanguage
---@field Latvian SystemLanguage
---@field Lithuanian SystemLanguage
---@field Norwegian SystemLanguage
---@field Polish SystemLanguage
---@field Portuguese SystemLanguage
---@field Romanian SystemLanguage
---@field Russian SystemLanguage
---@field SerboCroatian SystemLanguage
---@field Slovak SystemLanguage
---@field Slovenian SystemLanguage
---@field Spanish SystemLanguage
---@field Swedish SystemLanguage
---@field Thai SystemLanguage
---@field Turkish SystemLanguage
---@field Ukrainian SystemLanguage
---@field Vietnamese SystemLanguage
---@field ChineseSimplified SystemLanguage
---@field ChineseTraditional SystemLanguage
---@field Unknown SystemLanguage
---@field Hungarian SystemLanguage
SystemLanguage = {}

---@class TexGenMode
---@field None TexGenMode
---@field SphereMap TexGenMode
---@field Object TexGenMode
---@field EyeLinear TexGenMode
---@field CubeReflect TexGenMode
---@field CubeNormal TexGenMode
TexGenMode = {}

---@class TextAsset : Object
---@field bytes number[]
---@field text string
TextAsset = {}
---@return string
function TextAsset:ToString() end

---@class Texture : Object
---@field GenerateAllMips number
---@field masterTextureLimit number
---@field mipmapCount number
---@field anisotropicFiltering AnisotropicFiltering
---@field graphicsFormat GraphicsFormat
---@field width number
---@field height number
---@field dimension TextureDimension
---@field isReadable boolean
---@field wrapMode TextureWrapMode
---@field wrapModeU TextureWrapMode
---@field wrapModeV TextureWrapMode
---@field wrapModeW TextureWrapMode
---@field filterMode FilterMode
---@field anisoLevel number
---@field mipMapBias number
---@field texelSize Vector2
---@field updateCount number
---@field totalTextureMemory UInt64
---@field desiredTextureMemory UInt64
---@field targetTextureMemory UInt64
---@field currentTextureMemory UInt64
---@field nonStreamingTextureMemory UInt64
---@field streamingMipmapUploadCount UInt64
---@field streamingRendererCount UInt64
---@field streamingTextureCount UInt64
---@field nonStreamingTextureCount UInt64
---@field streamingTexturePendingLoadCount UInt64
---@field streamingTextureLoadingCount UInt64
---@field streamingTextureForceLoadAll boolean
---@field streamingTextureDiscardUnusedMips boolean
---@field allowThreadedTextureCreation boolean
Texture = {}
---@param forcedMin number
---@param globalMax number
function Texture.SetGlobalAnisotropicFilteringLimits(forcedMin, globalMax) end
---@return IntPtr
function Texture:GetNativeTexturePtr() end
---@return number
function Texture:GetNativeTextureID() end
function Texture:IncrementUpdateCount() end
function Texture.SetStreamingTextureMaterialDebugProperties() end

---@class Texture2D : Texture
---@field format TextureFormat
---@field whiteTexture Texture2D
---@field blackTexture Texture2D
---@field redTexture Texture2D
---@field grayTexture Texture2D
---@field linearGrayTexture Texture2D
---@field normalTexture Texture2D
---@field isReadable boolean
---@field vtOnly boolean
---@field streamingMipmaps boolean
---@field streamingMipmapsPriority number
---@field requestedMipmapLevel number
---@field minimumMipmapLevel number
---@field calculatedMipmapLevel number
---@field desiredMipmapLevel number
---@field loadingMipmapLevel number
---@field loadedMipmapLevel number
Texture2D = {}
---@param highQuality boolean
function Texture2D:Compress(highQuality) end
function Texture2D:ClearRequestedMipmapLevel() end
---@return boolean
function Texture2D:IsRequestedMipmapLevelLoaded() end
function Texture2D:ClearMinimumMipmapLevel() end
---@param nativeTex IntPtr
function Texture2D:UpdateExternalTexture(nativeTex) end
---@return number[]
function Texture2D:GetRawTextureData() end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@param miplevel number
---@return Color[]
function Texture2D:GetPixels(x, y, blockWidth, blockHeight, miplevel) end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@return Color[]
function Texture2D:GetPixels(x, y, blockWidth, blockHeight) end
---@param miplevel number
---@return Color32[]
function Texture2D:GetPixels32(miplevel) end
---@return Color32[]
function Texture2D:GetPixels32() end
---@param textures Texture2D[]
---@param padding number
---@param maximumAtlasSize number
---@param makeNoLongerReadable boolean
---@return Rect[]
function Texture2D:PackTextures(textures, padding, maximumAtlasSize, makeNoLongerReadable) end
---@param textures Texture2D[]
---@param padding number
---@param maximumAtlasSize number
---@return Rect[]
function Texture2D:PackTextures(textures, padding, maximumAtlasSize) end
---@param textures Texture2D[]
---@param padding number
---@return Rect[]
function Texture2D:PackTextures(textures, padding) end
---@param width number
---@param height number
---@param format TextureFormat
---@param mipChain boolean
---@param linear boolean
---@param nativeTex IntPtr
---@return Texture2D
function Texture2D.CreateExternalTexture(width, height, format, mipChain, linear, nativeTex) end
---@param x number
---@param y number
---@param color Color
function Texture2D:SetPixel(x, y, color) end
---@param x number
---@param y number
---@param color Color
---@param mipLevel number
function Texture2D:SetPixel(x, y, color, mipLevel) end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@param colors Color[]
---@param miplevel number
function Texture2D:SetPixels(x, y, blockWidth, blockHeight, colors, miplevel) end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@param colors Color[]
function Texture2D:SetPixels(x, y, blockWidth, blockHeight, colors) end
---@param colors Color[]
---@param miplevel number
function Texture2D:SetPixels(colors, miplevel) end
---@param colors Color[]
function Texture2D:SetPixels(colors) end
---@param x number
---@param y number
---@return Color
function Texture2D:GetPixel(x, y) end
---@param x number
---@param y number
---@param mipLevel number
---@return Color
function Texture2D:GetPixel(x, y, mipLevel) end
---@param u number
---@param v number
---@return Color
function Texture2D:GetPixelBilinear(u, v) end
---@param u number
---@param v number
---@param mipLevel number
---@return Color
function Texture2D:GetPixelBilinear(u, v, mipLevel) end
---@param data IntPtr
---@param size number
function Texture2D:LoadRawTextureData(data, size) end
---@param data number[]
function Texture2D:LoadRawTextureData(data) end
---@param data NativeArray_T_
function Texture2D:LoadRawTextureData(data) end
---@param data T[]
---@param mipLevel number
---@param sourceDataStartIndex number
function Texture2D:SetPixelData(data, mipLevel, sourceDataStartIndex) end
---@param data NativeArray_T_
---@param mipLevel number
---@param sourceDataStartIndex number
function Texture2D:SetPixelData(data, mipLevel, sourceDataStartIndex) end
---@param mipLevel number
---@return NativeArray_T_
function Texture2D:GetPixelData(mipLevel) end
---@return NativeArray_T_
function Texture2D:GetRawTextureData() end
---@param updateMipmaps boolean
---@param makeNoLongerReadable boolean
function Texture2D:Apply(updateMipmaps, makeNoLongerReadable) end
---@param updateMipmaps boolean
function Texture2D:Apply(updateMipmaps) end
function Texture2D:Apply() end
---@param width number
---@param height number
---@return boolean
function Texture2D:Resize(width, height) end
---@param width number
---@param height number
---@param format TextureFormat
---@param hasMipMap boolean
---@return boolean
function Texture2D:Resize(width, height, format, hasMipMap) end
---@param width number
---@param height number
---@param format GraphicsFormat
---@param hasMipMap boolean
---@return boolean
function Texture2D:Resize(width, height, format, hasMipMap) end
---@param source Rect
---@param destX number
---@param destY number
---@param recalculateMipMaps boolean
function Texture2D:ReadPixels(source, destX, destY, recalculateMipMaps) end
---@param source Rect
---@param destX number
---@param destY number
function Texture2D:ReadPixels(source, destX, destY) end
---@param sizes Vector2[]
---@param padding number
---@param atlasSize number
---@param results List_Rect_
---@return boolean
function Texture2D.GenerateAtlas(sizes, padding, atlasSize, results) end
---@param colors Color32[]
---@param miplevel number
function Texture2D:SetPixels32(colors, miplevel) end
---@param colors Color32[]
function Texture2D:SetPixels32(colors) end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@param colors Color32[]
---@param miplevel number
function Texture2D:SetPixels32(x, y, blockWidth, blockHeight, colors, miplevel) end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@param colors Color32[]
function Texture2D:SetPixels32(x, y, blockWidth, blockHeight, colors) end
---@param miplevel number
---@return Color[]
function Texture2D:GetPixels(miplevel) end
---@return Color[]
function Texture2D:GetPixels() end

---@class Texture2D.EXRFlags
---@field None Texture2D.EXRFlags
---@field OutputAsFloat Texture2D.EXRFlags
---@field CompressZIP Texture2D.EXRFlags
---@field CompressRLE Texture2D.EXRFlags
---@field CompressPIZ Texture2D.EXRFlags
Texture2D.EXRFlags = {}

---@class Texture2DArray : Texture
---@field allSlices number
---@field depth number
---@field format TextureFormat
---@field isReadable boolean
Texture2DArray = {}
---@param arrayElement number
---@param miplevel number
---@return Color[]
function Texture2DArray:GetPixels(arrayElement, miplevel) end
---@param arrayElement number
---@return Color[]
function Texture2DArray:GetPixels(arrayElement) end
---@param arrayElement number
---@param miplevel number
---@return Color32[]
function Texture2DArray:GetPixels32(arrayElement, miplevel) end
---@param arrayElement number
---@return Color32[]
function Texture2DArray:GetPixels32(arrayElement) end
---@param colors Color[]
---@param arrayElement number
---@param miplevel number
function Texture2DArray:SetPixels(colors, arrayElement, miplevel) end
---@param colors Color[]
---@param arrayElement number
function Texture2DArray:SetPixels(colors, arrayElement) end
---@param colors Color32[]
---@param arrayElement number
---@param miplevel number
function Texture2DArray:SetPixels32(colors, arrayElement, miplevel) end
---@param colors Color32[]
---@param arrayElement number
function Texture2DArray:SetPixels32(colors, arrayElement) end
---@param updateMipmaps boolean
---@param makeNoLongerReadable boolean
function Texture2DArray:Apply(updateMipmaps, makeNoLongerReadable) end
---@param data T[]
---@param mipLevel number
---@param element number
---@param sourceDataStartIndex number
function Texture2DArray:SetPixelData(data, mipLevel, element, sourceDataStartIndex) end
---@param data NativeArray_T_
---@param mipLevel number
---@param element number
---@param sourceDataStartIndex number
function Texture2DArray:SetPixelData(data, mipLevel, element, sourceDataStartIndex) end
---@param mipLevel number
---@param element number
---@return NativeArray_T_
function Texture2DArray:GetPixelData(mipLevel, element) end
---@param updateMipmaps boolean
function Texture2DArray:Apply(updateMipmaps) end
function Texture2DArray:Apply() end

---@class Texture3D : Texture
---@field depth number
---@field format TextureFormat
---@field isReadable boolean
Texture3D = {}
---@param nativeTex IntPtr
function Texture3D:UpdateExternalTexture(nativeTex) end
---@param miplevel number
---@return Color[]
function Texture3D:GetPixels(miplevel) end
---@return Color[]
function Texture3D:GetPixels() end
---@param miplevel number
---@return Color32[]
function Texture3D:GetPixels32(miplevel) end
---@return Color32[]
function Texture3D:GetPixels32() end
---@param colors Color[]
---@param miplevel number
function Texture3D:SetPixels(colors, miplevel) end
---@param colors Color[]
function Texture3D:SetPixels(colors) end
---@param colors Color32[]
---@param miplevel number
function Texture3D:SetPixels32(colors, miplevel) end
---@param colors Color32[]
function Texture3D:SetPixels32(colors) end
---@param width number
---@param height number
---@param depth number
---@param format TextureFormat
---@param mipChain boolean
---@param nativeTex IntPtr
---@return Texture3D
function Texture3D.CreateExternalTexture(width, height, depth, format, mipChain, nativeTex) end
---@param updateMipmaps boolean
---@param makeNoLongerReadable boolean
function Texture3D:Apply(updateMipmaps, makeNoLongerReadable) end
---@param updateMipmaps boolean
function Texture3D:Apply(updateMipmaps) end
function Texture3D:Apply() end
---@param x number
---@param y number
---@param z number
---@param color Color
function Texture3D:SetPixel(x, y, z, color) end
---@param x number
---@param y number
---@param z number
---@param color Color
---@param mipLevel number
function Texture3D:SetPixel(x, y, z, color, mipLevel) end
---@param x number
---@param y number
---@param z number
---@return Color
function Texture3D:GetPixel(x, y, z) end
---@param x number
---@param y number
---@param z number
---@param mipLevel number
---@return Color
function Texture3D:GetPixel(x, y, z, mipLevel) end
---@param u number
---@param v number
---@param w number
---@return Color
function Texture3D:GetPixelBilinear(u, v, w) end
---@param u number
---@param v number
---@param w number
---@param mipLevel number
---@return Color
function Texture3D:GetPixelBilinear(u, v, w, mipLevel) end
---@param data T[]
---@param mipLevel number
---@param sourceDataStartIndex number
function Texture3D:SetPixelData(data, mipLevel, sourceDataStartIndex) end
---@param data NativeArray_T_
---@param mipLevel number
---@param sourceDataStartIndex number
function Texture3D:SetPixelData(data, mipLevel, sourceDataStartIndex) end
---@param mipLevel number
---@return NativeArray_T_
function Texture3D:GetPixelData(mipLevel) end

---@class TextureDimension
---@field Unknown TextureDimension
---@field None TextureDimension
---@field Any TextureDimension
---@field Tex2D TextureDimension
---@field Tex3D TextureDimension
---@field Cube TextureDimension
---@field Tex2DArray TextureDimension
---@field CubeArray TextureDimension
TextureDimension = {}

---@class TextureFormat
---@field Alpha8 TextureFormat
---@field ARGB4444 TextureFormat
---@field RGB24 TextureFormat
---@field RGBA32 TextureFormat
---@field ARGB32 TextureFormat
---@field RGB565 TextureFormat
---@field R16 TextureFormat
---@field DXT1 TextureFormat
---@field DXT5 TextureFormat
---@field RGBA4444 TextureFormat
---@field BGRA32 TextureFormat
---@field RHalf TextureFormat
---@field RGHalf TextureFormat
---@field RGBAHalf TextureFormat
---@field RFloat TextureFormat
---@field RGFloat TextureFormat
---@field RGBAFloat TextureFormat
---@field YUY2 TextureFormat
---@field RGB9e5Float TextureFormat
---@field BC4 TextureFormat
---@field BC5 TextureFormat
---@field BC6H TextureFormat
---@field BC7 TextureFormat
---@field DXT1Crunched TextureFormat
---@field DXT5Crunched TextureFormat
---@field PVRTC_RGB2 TextureFormat
---@field PVRTC_RGBA2 TextureFormat
---@field PVRTC_RGB4 TextureFormat
---@field PVRTC_RGBA4 TextureFormat
---@field ETC_RGB4 TextureFormat
---@field EAC_R TextureFormat
---@field EAC_R_SIGNED TextureFormat
---@field EAC_RG TextureFormat
---@field EAC_RG_SIGNED TextureFormat
---@field ETC2_RGB TextureFormat
---@field ETC2_RGBA1 TextureFormat
---@field ETC2_RGBA8 TextureFormat
---@field ASTC_4x4 TextureFormat
---@field ASTC_5x5 TextureFormat
---@field ASTC_6x6 TextureFormat
---@field ASTC_8x8 TextureFormat
---@field ASTC_10x10 TextureFormat
---@field ASTC_12x12 TextureFormat
---@field ETC_RGB4_3DS TextureFormat
---@field ETC_RGBA8_3DS TextureFormat
---@field RG16 TextureFormat
---@field R8 TextureFormat
---@field ETC_RGB4Crunched TextureFormat
---@field ETC2_RGBA8Crunched TextureFormat
---@field ASTC_HDR_4x4 TextureFormat
---@field ASTC_HDR_5x5 TextureFormat
---@field ASTC_HDR_6x6 TextureFormat
---@field ASTC_HDR_8x8 TextureFormat
---@field ASTC_HDR_10x10 TextureFormat
---@field ASTC_HDR_12x12 TextureFormat
---@field RG32 TextureFormat
---@field RGB48 TextureFormat
---@field RGBA64 TextureFormat
---@field ASTC_RGB_4x4 TextureFormat
---@field ASTC_RGB_5x5 TextureFormat
---@field ASTC_RGB_6x6 TextureFormat
---@field ASTC_RGB_8x8 TextureFormat
---@field ASTC_RGB_10x10 TextureFormat
---@field ASTC_RGB_12x12 TextureFormat
---@field ASTC_RGBA_4x4 TextureFormat
---@field ASTC_RGBA_5x5 TextureFormat
---@field ASTC_RGBA_6x6 TextureFormat
---@field ASTC_RGBA_8x8 TextureFormat
---@field ASTC_RGBA_10x10 TextureFormat
---@field ASTC_RGBA_12x12 TextureFormat
TextureFormat = {}

---@class TextureWrapMode
---@field Repeat TextureWrapMode
---@field Clamp TextureWrapMode
---@field Mirror TextureWrapMode
---@field MirrorOnce TextureWrapMode
TextureWrapMode = {}

---@class ThreadPriority
---@field Low ThreadPriority
---@field BelowNormal ThreadPriority
---@field Normal ThreadPriority
---@field High ThreadPriority
ThreadPriority = {}

---@class Time
---@field time number
---@field timeAsDouble number
---@field timeSinceLevelLoad number
---@field timeSinceLevelLoadAsDouble number
---@field deltaTime number
---@field fixedTime number
---@field fixedTimeAsDouble number
---@field unscaledTime number
---@field unscaledTimeAsDouble number
---@field fixedUnscaledTime number
---@field fixedUnscaledTimeAsDouble number
---@field unscaledDeltaTime number
---@field fixedUnscaledDeltaTime number
---@field fixedDeltaTime number
---@field maximumDeltaTime number
---@field smoothDeltaTime number
---@field maximumParticleDeltaTime number
---@field timeScale number
---@field frameCount number
---@field renderedFrameCount number
---@field realtimeSinceStartup number
---@field realtimeSinceStartupAsDouble number
---@field captureDeltaTime number
---@field captureFramerate number
---@field inFixedTimeStep boolean
Time = {}

---@class TimeUpdate
TimeUpdate = {}

---@class TimeUpdate.WaitForLastPresentationAndUpdateTime
TimeUpdate.WaitForLastPresentationAndUpdateTime = {}

---@class TouchScreenKeyboard
---@field isSupported boolean
---@field isInPlaceEditingAllowed boolean
---@field text string
---@field hideInput boolean
---@field active boolean
---@field done boolean
---@field wasCanceled boolean
---@field status TouchScreenKeyboard.Status
---@field characterLimit number
---@field canGetSelection boolean
---@field canSetSelection boolean
---@field selection RangeInt
---@field type TouchScreenKeyboardType
---@field targetDisplay number
---@field area Rect
---@field visible boolean
TouchScreenKeyboard = {}
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@param autocorrection boolean
---@param multiline boolean
---@param secure boolean
---@param alert boolean
---@param textPlaceholder string
---@param characterLimit number
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType, autocorrection, multiline, secure, alert, textPlaceholder, characterLimit) end
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@param autocorrection boolean
---@param multiline boolean
---@param secure boolean
---@param alert boolean
---@param textPlaceholder string
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType, autocorrection, multiline, secure, alert, textPlaceholder) end
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@param autocorrection boolean
---@param multiline boolean
---@param secure boolean
---@param alert boolean
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType, autocorrection, multiline, secure, alert) end
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@param autocorrection boolean
---@param multiline boolean
---@param secure boolean
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType, autocorrection, multiline, secure) end
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@param autocorrection boolean
---@param multiline boolean
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType, autocorrection, multiline) end
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@param autocorrection boolean
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType, autocorrection) end
---@param text string
---@param keyboardType TouchScreenKeyboardType
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text, keyboardType) end
---@param text string
---@return TouchScreenKeyboard
function TouchScreenKeyboard.Open(text) end

---@class TouchScreenKeyboard.Status
---@field Visible TouchScreenKeyboard.Status
---@field Done TouchScreenKeyboard.Status
---@field Canceled TouchScreenKeyboard.Status
---@field LostFocus TouchScreenKeyboard.Status
TouchScreenKeyboard.Status = {}

---@class TouchScreenKeyboardType
---@field Default TouchScreenKeyboardType
---@field ASCIICapable TouchScreenKeyboardType
---@field NumbersAndPunctuation TouchScreenKeyboardType
---@field URL TouchScreenKeyboardType
---@field NumberPad TouchScreenKeyboardType
---@field PhonePad TouchScreenKeyboardType
---@field NamePhonePad TouchScreenKeyboardType
---@field EmailAddress TouchScreenKeyboardType
---@field NintendoNetworkAccount TouchScreenKeyboardType
---@field Social TouchScreenKeyboardType
---@field Search TouchScreenKeyboardType
---@field DecimalPad TouchScreenKeyboardType
---@field OneTimeCode TouchScreenKeyboardType
TouchScreenKeyboardType = {}

---@class TrackedReference
TrackedReference = {}
---@param o any
---@return boolean
function TrackedReference:Equals(o) end
---@return number
function TrackedReference:GetHashCode() end

---@class TrailRenderer : Renderer
---@field numPositions number
---@field time number
---@field startWidth number
---@field endWidth number
---@field widthMultiplier number
---@field autodestruct boolean
---@field emitting boolean
---@field numCornerVertices number
---@field numCapVertices number
---@field minVertexDistance number
---@field startColor Color
---@field endColor Color
---@field positionCount number
---@field shadowBias number
---@field generateLightingData boolean
---@field textureMode LineTextureMode
---@field alignment LineAlignment
---@field widthCurve AnimationCurve
---@field colorGradient Gradient
TrailRenderer = {}
---@param index number
---@param position Vector3
function TrailRenderer:SetPosition(index, position) end
---@param index number
---@return Vector3
function TrailRenderer:GetPosition(index) end
function TrailRenderer:Clear() end
---@param mesh Mesh
---@param useTransform boolean
function TrailRenderer:BakeMesh(mesh, useTransform) end
---@param mesh Mesh
---@param camera Camera
---@param useTransform boolean
function TrailRenderer:BakeMesh(mesh, camera, useTransform) end
---@return number, Vector3[]
function TrailRenderer:GetPositions() end
---@param positions Vector3[]
function TrailRenderer:SetPositions(positions) end
---@param position Vector3
function TrailRenderer:AddPosition(position) end
---@param positions Vector3[]
function TrailRenderer:AddPositions(positions) end
---@param positions NativeArray_Vector3_
function TrailRenderer:SetPositions(positions) end
---@param positions NativeSlice_Vector3_
function TrailRenderer:SetPositions(positions) end
---@return number, NativeArray_Vector3_
function TrailRenderer:GetPositions() end
---@return number, NativeSlice_Vector3_
function TrailRenderer:GetPositions() end
---@return NativeArray_Vector3_
function TrailRenderer:AddPositions() end
---@return NativeSlice_Vector3_
function TrailRenderer:AddPositions() end

---@class Transform : Component
---@field position Vector3
---@field localPosition Vector3
---@field eulerAngles Vector3
---@field localEulerAngles Vector3
---@field right Vector3
---@field up Vector3
---@field forward Vector3
---@field rotation Quaternion
---@field localRotation Quaternion
---@field localScale Vector3
---@field parent Transform
---@field worldToLocalMatrix Matrix4x4
---@field localToWorldMatrix Matrix4x4
---@field root Transform
---@field childCount number
---@field lossyScale Vector3
---@field hasChanged boolean
---@field hierarchyCapacity number
---@field hierarchyCount number
Transform = {}
---@param p Transform
function Transform:SetParent(p) end
---@param parent Transform
---@param worldPositionStays boolean
function Transform:SetParent(parent, worldPositionStays) end
---@param position Vector3
---@param rotation Quaternion
function Transform:SetPositionAndRotation(position, rotation) end
---@param translation Vector3
---@param relativeTo Space
function Transform:Translate(translation, relativeTo) end
---@param translation Vector3
function Transform:Translate(translation) end
---@param x number
---@param y number
---@param z number
---@param relativeTo Space
function Transform:Translate(x, y, z, relativeTo) end
---@param x number
---@param y number
---@param z number
function Transform:Translate(x, y, z) end
---@param translation Vector3
---@param relativeTo Transform
function Transform:Translate(translation, relativeTo) end
---@param x number
---@param y number
---@param z number
---@param relativeTo Transform
function Transform:Translate(x, y, z, relativeTo) end
---@param eulers Vector3
---@param relativeTo Space
function Transform:Rotate(eulers, relativeTo) end
---@param eulers Vector3
function Transform:Rotate(eulers) end
---@param xAngle number
---@param yAngle number
---@param zAngle number
---@param relativeTo Space
function Transform:Rotate(xAngle, yAngle, zAngle, relativeTo) end
---@param xAngle number
---@param yAngle number
---@param zAngle number
function Transform:Rotate(xAngle, yAngle, zAngle) end
---@param axis Vector3
---@param angle number
---@param relativeTo Space
function Transform:Rotate(axis, angle, relativeTo) end
---@param axis Vector3
---@param angle number
function Transform:Rotate(axis, angle) end
---@param point Vector3
---@param axis Vector3
---@param angle number
function Transform:RotateAround(point, axis, angle) end
---@param target Transform
---@param worldUp Vector3
function Transform:LookAt(target, worldUp) end
---@param target Transform
function Transform:LookAt(target) end
---@param worldPosition Vector3
---@param worldUp Vector3
function Transform:LookAt(worldPosition, worldUp) end
---@param worldPosition Vector3
function Transform:LookAt(worldPosition) end
---@param direction Vector3
---@return Vector3
function Transform:TransformDirection(direction) end
---@param x number
---@param y number
---@param z number
---@return Vector3
function Transform:TransformDirection(x, y, z) end
---@param direction Vector3
---@return Vector3
function Transform:InverseTransformDirection(direction) end
---@param x number
---@param y number
---@param z number
---@return Vector3
function Transform:InverseTransformDirection(x, y, z) end
---@param vector Vector3
---@return Vector3
function Transform:TransformVector(vector) end
---@param x number
---@param y number
---@param z number
---@return Vector3
function Transform:TransformVector(x, y, z) end
---@param vector Vector3
---@return Vector3
function Transform:InverseTransformVector(vector) end
---@param x number
---@param y number
---@param z number
---@return Vector3
function Transform:InverseTransformVector(x, y, z) end
---@param position Vector3
---@return Vector3
function Transform:TransformPoint(position) end
---@param x number
---@param y number
---@param z number
---@return Vector3
function Transform:TransformPoint(x, y, z) end
---@param position Vector3
---@return Vector3
function Transform:InverseTransformPoint(position) end
---@param x number
---@param y number
---@param z number
---@return Vector3
function Transform:InverseTransformPoint(x, y, z) end
function Transform:DetachChildren() end
function Transform:SetAsFirstSibling() end
function Transform:SetAsLastSibling() end
---@param index number
function Transform:SetSiblingIndex(index) end
---@return number
function Transform:GetSiblingIndex() end
---@param n string
---@return Transform
function Transform:Find(n) end
---@param parent Transform
---@return boolean
function Transform:IsChildOf(parent) end
---@param n string
---@return Transform
function Transform:FindChild(n) end
---@return IEnumerator
function Transform:GetEnumerator() end
---@param axis Vector3
---@param angle number
function Transform:RotateAround(axis, angle) end
---@param axis Vector3
---@param angle number
function Transform:RotateAroundLocal(axis, angle) end
---@param index number
---@return Transform
function Transform:GetChild(index) end
---@return number
function Transform:GetChildCount() end

---@class TransparencySortMode
---@field Default TransparencySortMode
---@field Perspective TransparencySortMode
---@field Orthographic TransparencySortMode
---@field CustomAxis TransparencySortMode
TransparencySortMode = {}

---@class Types
Types = {}
---@param typeName string
---@param assemblyName string
---@return Type
function Types.GetType(typeName, assemblyName) end

---@class UnassignedReferenceException : SystemException
UnassignedReferenceException = {}

---@class UnityAction : MulticastDelegate
UnityAction = {}
function UnityAction:Invoke() end
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function UnityAction:BeginInvoke(callback, object) end
---@param result IAsyncResult
function UnityAction:EndInvoke(result) end

---@class UnityEvent : UnityEventBase
UnityEvent = {}
---@param call UnityAction
function UnityEvent:AddListener(call) end
---@param call UnityAction
function UnityEvent:RemoveListener(call) end
function UnityEvent:Invoke() end

---@class UnityEventBase
UnityEventBase = {}
---@return number
function UnityEventBase:GetPersistentEventCount() end
---@param index number
---@return Object
function UnityEventBase:GetPersistentTarget(index) end
---@param index number
---@return string
function UnityEventBase:GetPersistentMethodName(index) end
---@param index number
---@param state UnityEventCallState
function UnityEventBase:SetPersistentListenerState(index, state) end
function UnityEventBase:RemoveAllListeners() end
---@return string
function UnityEventBase:ToString() end
---@param obj any
---@param functionName string
---@param argumentTypes Type[]
---@return MethodInfo
function UnityEventBase.GetValidMethodInfo(obj, functionName, argumentTypes) end
---@param objectType Type
---@param functionName string
---@param argumentTypes Type[]
---@return MethodInfo
function UnityEventBase.GetValidMethodInfo(objectType, functionName, argumentTypes) end

---@class UnityEventCallState
---@field Off UnityEventCallState
---@field EditorAndRuntime UnityEventCallState
---@field RuntimeOnly UnityEventCallState
UnityEventCallState = {}

---@class UnityEventQueueSystem
UnityEventQueueSystem = {}
---@param eventPayloadName string
---@return string
function UnityEventQueueSystem.GenerateEventIdForPayload(eventPayloadName) end
---@return IntPtr
function UnityEventQueueSystem.GetGlobalEventQueue() end

---@class UnityException : SystemException
UnityException = {}

---@class UnitySurrogateSelector
UnitySurrogateSelector = {}
---@param type Type
---@param context StreamingContext
---@return ISerializationSurrogate, ISurrogateSelector
function UnitySurrogateSelector:GetSurrogate(type, context) end
---@param selector ISurrogateSelector
function UnitySurrogateSelector:ChainSelector(selector) end
---@return ISurrogateSelector
function UnitySurrogateSelector:GetNextSelector() end

---@class UnloadSceneOptions
---@field None UnloadSceneOptions
---@field UnloadAllEmbeddedSceneObjects UnloadSceneOptions
UnloadSceneOptions = {}

---@class UnsafeUtility
UnsafeUtility = {}
---@param field FieldInfo
---@return number
function UnsafeUtility.GetFieldOffset(field) end
---@param target any
---@return Void_, UInt64
function UnsafeUtility.PinGCObjectAndGetAddress(target) end
---@param target Array
---@return Void_, UInt64
function UnsafeUtility.PinGCArrayAndGetDataAddress(target) end
---@param gcHandle UInt64
function UnsafeUtility.ReleaseGCObject(gcHandle) end
---@param target any
---@param dstPtr Void_
function UnsafeUtility.CopyObjectAddressToPtr(target, dstPtr) end
---@return boolean
function UnsafeUtility.IsBlittable() end
---@param size number
---@param alignment number
---@param allocator Allocator
---@return Void_
function UnsafeUtility.Malloc(size, alignment, allocator) end
---@param memory Void_
---@param allocator Allocator
function UnsafeUtility.Free(memory, allocator) end
---@param allocator Allocator
---@return boolean
function UnsafeUtility.IsValidAllocator(allocator) end
---@param destination Void_
---@param source Void_
---@param size number
function UnsafeUtility.MemCpy(destination, source, size) end
---@param destination Void_
---@param source Void_
---@param size number
---@param count number
function UnsafeUtility.MemCpyReplicate(destination, source, size, count) end
---@param destination Void_
---@param destinationStride number
---@param source Void_
---@param sourceStride number
---@param elementSize number
---@param count number
function UnsafeUtility.MemCpyStride(destination, destinationStride, source, sourceStride, elementSize, count) end
---@param destination Void_
---@param source Void_
---@param size number
function UnsafeUtility.MemMove(destination, source, size) end
---@param destination Void_
---@param value number
---@param size number
function UnsafeUtility.MemSet(destination, value, size) end
---@param destination Void_
---@param size number
function UnsafeUtility.MemClear(destination, size) end
---@param ptr1 Void_
---@param ptr2 Void_
---@param size number
---@return number
function UnsafeUtility.MemCmp(ptr1, ptr2, size) end
---@param type Type
---@return number
function UnsafeUtility.SizeOf(type) end
---@param type Type
---@return boolean
function UnsafeUtility.IsBlittable(type) end
---@param type Type
---@return boolean
function UnsafeUtility.IsUnmanaged(type) end
---@param type Type
---@return boolean
function UnsafeUtility.IsValidNativeContainerElementType(type) end
---@return boolean
function UnsafeUtility.IsUnmanaged() end
---@return boolean
function UnsafeUtility.IsValidNativeContainerElementType() end
---@return number
function UnsafeUtility.AlignOf() end
---@param ptr Void_
---@return T
function UnsafeUtility.CopyPtrToStructure(ptr) end
---@param input T
---@param ptr Void_
function UnsafeUtility.CopyStructureToPtr(input, ptr) end
---@param source Void_
---@param index number
---@return T
function UnsafeUtility.ReadArrayElement(source, index) end
---@param source Void_
---@param index number
---@param stride number
---@return T
function UnsafeUtility.ReadArrayElementWithStride(source, index, stride) end
---@param destination Void_
---@param index number
---@param value T
function UnsafeUtility.WriteArrayElement(destination, index, value) end
---@param destination Void_
---@param index number
---@param stride number
---@param value T
function UnsafeUtility.WriteArrayElementWithStride(destination, index, stride, value) end
---@param output T
---@return Void_
function UnsafeUtility.AddressOf(output) end
---@return number
function UnsafeUtility.SizeOf() end
---@param from U
---@return T
function UnsafeUtility.As(from) end
---@param ptr Void_
---@return T
function UnsafeUtility.AsRef(ptr) end
---@param ptr Void_
---@param index number
---@return T
function UnsafeUtility.ArrayElementAsRef(ptr, index) end
---@param enumValue T
---@return number
function UnsafeUtility.EnumToInt(enumValue) end
---@param lhs T
---@param rhs T
---@return boolean
function UnsafeUtility.EnumEquals(lhs, rhs) end

---@class Update
Update = {}

---@class Update.ScriptRunBehaviourUpdate
Update.ScriptRunBehaviourUpdate = {}

---@class Update.DirectorUpdate
Update.DirectorUpdate = {}

---@class Update.ScriptRunDelayedDynamicFrameRate
Update.ScriptRunDelayedDynamicFrameRate = {}

---@class Update.ScriptRunDelayedTasks
Update.ScriptRunDelayedTasks = {}

---@class UserAuthorization
---@field WebCam UserAuthorization
---@field Microphone UserAuthorization
UserAuthorization = {}

---@class Utils
Utils = {}
---@param crashCategory ForcedCrashCategory
function Utils.ForceCrash(crashCategory) end
---@param message string
function Utils.NativeAssert(message) end
---@param message string
function Utils.NativeError(message) end
---@param message string
function Utils.NativeWarning(message) end

---@class Vector2
---@field x number
---@field y number
---@field kEpsilon number
---@field kEpsilonNormalSqrt number
---@field normalized Vector2
---@field magnitude number
---@field sqrMagnitude number
---@field zero Vector2
---@field one Vector2
---@field up Vector2
---@field down Vector2
---@field left Vector2
---@field right Vector2
---@field positiveInfinity Vector2
---@field negativeInfinity Vector2
Vector2 = {}
---@param newX number
---@param newY number
function Vector2:Set(newX, newY) end
---@param a Vector2
---@param b Vector2
---@param t number
---@return Vector2
function Vector2.Lerp(a, b, t) end
---@param a Vector2
---@param b Vector2
---@param t number
---@return Vector2
function Vector2.LerpUnclamped(a, b, t) end
---@param current Vector2
---@param target Vector2
---@param maxDistanceDelta number
---@return Vector2
function Vector2.MoveTowards(current, target, maxDistanceDelta) end
---@param a Vector2
---@param b Vector2
---@return Vector2
function Vector2.Scale(a, b) end
---@param scale Vector2
function Vector2:Scale(scale) end
function Vector2:Normalize() end
---@return string
function Vector2:ToString() end
---@param format string
---@return string
function Vector2:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Vector2:ToString(format, formatProvider) end
---@return number
function Vector2:GetHashCode() end
---@param other any
---@return boolean
function Vector2:Equals(other) end
---@param other Vector2
---@return boolean
function Vector2:Equals(other) end
---@param inDirection Vector2
---@param inNormal Vector2
---@return Vector2
function Vector2.Reflect(inDirection, inNormal) end
---@param inDirection Vector2
---@return Vector2
function Vector2.Perpendicular(inDirection) end
---@param lhs Vector2
---@param rhs Vector2
---@return number
function Vector2.Dot(lhs, rhs) end
---@param from Vector2
---@param to Vector2
---@return number
function Vector2.Angle(from, to) end
---@param from Vector2
---@param to Vector2
---@return number
function Vector2.SignedAngle(from, to) end
---@param a Vector2
---@param b Vector2
---@return number
function Vector2.Distance(a, b) end
---@param vector Vector2
---@param maxLength number
---@return Vector2
function Vector2.ClampMagnitude(vector, maxLength) end
---@param a Vector2
---@return number
function Vector2.SqrMagnitude(a) end
---@return number
function Vector2:SqrMagnitude() end
---@param lhs Vector2
---@param rhs Vector2
---@return Vector2
function Vector2.Min(lhs, rhs) end
---@param lhs Vector2
---@param rhs Vector2
---@return Vector2
function Vector2.Max(lhs, rhs) end
---@param current Vector2
---@param target Vector2
---@param currentVelocity Vector2
---@param smoothTime number
---@param maxSpeed number
---@return Vector2
function Vector2.SmoothDamp(current, target, currentVelocity, smoothTime, maxSpeed) end
---@param current Vector2
---@param target Vector2
---@param currentVelocity Vector2
---@param smoothTime number
---@return Vector2
function Vector2.SmoothDamp(current, target, currentVelocity, smoothTime) end
---@param current Vector2
---@param target Vector2
---@param currentVelocity Vector2
---@param smoothTime number
---@param maxSpeed number
---@param deltaTime number
---@return Vector2
function Vector2.SmoothDamp(current, target, currentVelocity, smoothTime, maxSpeed, deltaTime) end

---@class Vector2Int
---@field x number
---@field y number
---@field magnitude number
---@field sqrMagnitude number
---@field zero Vector2Int
---@field one Vector2Int
---@field up Vector2Int
---@field down Vector2Int
---@field left Vector2Int
---@field right Vector2Int
Vector2Int = {}
---@param x number
---@param y number
function Vector2Int:Set(x, y) end
---@param a Vector2Int
---@param b Vector2Int
---@return number
function Vector2Int.Distance(a, b) end
---@param lhs Vector2Int
---@param rhs Vector2Int
---@return Vector2Int
function Vector2Int.Min(lhs, rhs) end
---@param lhs Vector2Int
---@param rhs Vector2Int
---@return Vector2Int
function Vector2Int.Max(lhs, rhs) end
---@param a Vector2Int
---@param b Vector2Int
---@return Vector2Int
function Vector2Int.Scale(a, b) end
---@param scale Vector2Int
function Vector2Int:Scale(scale) end
---@param min Vector2Int
---@param max Vector2Int
function Vector2Int:Clamp(min, max) end
---@param v Vector2
---@return Vector2Int
function Vector2Int.FloorToInt(v) end
---@param v Vector2
---@return Vector2Int
function Vector2Int.CeilToInt(v) end
---@param v Vector2
---@return Vector2Int
function Vector2Int.RoundToInt(v) end
---@param other any
---@return boolean
function Vector2Int:Equals(other) end
---@param other Vector2Int
---@return boolean
function Vector2Int:Equals(other) end
---@return number
function Vector2Int:GetHashCode() end
---@return string
function Vector2Int:ToString() end
---@param format string
---@return string
function Vector2Int:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Vector2Int:ToString(format, formatProvider) end

---@class Vector3
---@field kEpsilon number
---@field kEpsilonNormalSqrt number
---@field x number
---@field y number
---@field z number
---@field normalized Vector3
---@field magnitude number
---@field sqrMagnitude number
---@field zero Vector3
---@field one Vector3
---@field forward Vector3
---@field back Vector3
---@field up Vector3
---@field down Vector3
---@field left Vector3
---@field right Vector3
---@field positiveInfinity Vector3
---@field negativeInfinity Vector3
---@field fwd Vector3
Vector3 = {}
---@param a Vector3
---@param b Vector3
---@param t number
---@return Vector3
function Vector3.Slerp(a, b, t) end
---@param a Vector3
---@param b Vector3
---@param t number
---@return Vector3
function Vector3.SlerpUnclamped(a, b, t) end
---@param normal Vector3
---@param tangent Vector3
function Vector3.OrthoNormalize(normal, tangent) end
---@param normal Vector3
---@param tangent Vector3
---@param binormal Vector3
function Vector3.OrthoNormalize(normal, tangent, binormal) end
---@param current Vector3
---@param target Vector3
---@param maxRadiansDelta number
---@param maxMagnitudeDelta number
---@return Vector3
function Vector3.RotateTowards(current, target, maxRadiansDelta, maxMagnitudeDelta) end
---@param a Vector3
---@param b Vector3
---@param t number
---@return Vector3
function Vector3.Lerp(a, b, t) end
---@param a Vector3
---@param b Vector3
---@param t number
---@return Vector3
function Vector3.LerpUnclamped(a, b, t) end
---@param current Vector3
---@param target Vector3
---@param maxDistanceDelta number
---@return Vector3
function Vector3.MoveTowards(current, target, maxDistanceDelta) end
---@param current Vector3
---@param target Vector3
---@param currentVelocity Vector3
---@param smoothTime number
---@param maxSpeed number
---@return Vector3
function Vector3.SmoothDamp(current, target, currentVelocity, smoothTime, maxSpeed) end
---@param current Vector3
---@param target Vector3
---@param currentVelocity Vector3
---@param smoothTime number
---@return Vector3
function Vector3.SmoothDamp(current, target, currentVelocity, smoothTime) end
---@param current Vector3
---@param target Vector3
---@param currentVelocity Vector3
---@param smoothTime number
---@param maxSpeed number
---@param deltaTime number
---@return Vector3
function Vector3.SmoothDamp(current, target, currentVelocity, smoothTime, maxSpeed, deltaTime) end
---@param newX number
---@param newY number
---@param newZ number
function Vector3:Set(newX, newY, newZ) end
---@param a Vector3
---@param b Vector3
---@return Vector3
function Vector3.Scale(a, b) end
---@param scale Vector3
function Vector3:Scale(scale) end
---@param lhs Vector3
---@param rhs Vector3
---@return Vector3
function Vector3.Cross(lhs, rhs) end
---@return number
function Vector3:GetHashCode() end
---@param other any
---@return boolean
function Vector3:Equals(other) end
---@param other Vector3
---@return boolean
function Vector3:Equals(other) end
---@param inDirection Vector3
---@param inNormal Vector3
---@return Vector3
function Vector3.Reflect(inDirection, inNormal) end
---@param value Vector3
---@return Vector3
function Vector3.Normalize(value) end
function Vector3:Normalize() end
---@param lhs Vector3
---@param rhs Vector3
---@return number
function Vector3.Dot(lhs, rhs) end
---@param vector Vector3
---@param onNormal Vector3
---@return Vector3
function Vector3.Project(vector, onNormal) end
---@param vector Vector3
---@param planeNormal Vector3
---@return Vector3
function Vector3.ProjectOnPlane(vector, planeNormal) end
---@param from Vector3
---@param to Vector3
---@return number
function Vector3.Angle(from, to) end
---@param from Vector3
---@param to Vector3
---@param axis Vector3
---@return number
function Vector3.SignedAngle(from, to, axis) end
---@param a Vector3
---@param b Vector3
---@return number
function Vector3.Distance(a, b) end
---@param vector Vector3
---@param maxLength number
---@return Vector3
function Vector3.ClampMagnitude(vector, maxLength) end
---@param vector Vector3
---@return number
function Vector3.Magnitude(vector) end
---@param vector Vector3
---@return number
function Vector3.SqrMagnitude(vector) end
---@param lhs Vector3
---@param rhs Vector3
---@return Vector3
function Vector3.Min(lhs, rhs) end
---@param lhs Vector3
---@param rhs Vector3
---@return Vector3
function Vector3.Max(lhs, rhs) end
---@return string
function Vector3:ToString() end
---@param format string
---@return string
function Vector3:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Vector3:ToString(format, formatProvider) end
---@param from Vector3
---@param to Vector3
---@return number
function Vector3.AngleBetween(from, to) end
---@param excludeThis Vector3
---@param fromThat Vector3
---@return Vector3
function Vector3.Exclude(excludeThis, fromThat) end

---@class Vector3Int
---@field x number
---@field y number
---@field z number
---@field magnitude number
---@field sqrMagnitude number
---@field zero Vector3Int
---@field one Vector3Int
---@field up Vector3Int
---@field down Vector3Int
---@field left Vector3Int
---@field right Vector3Int
---@field forward Vector3Int
---@field back Vector3Int
Vector3Int = {}
---@param x number
---@param y number
---@param z number
function Vector3Int:Set(x, y, z) end
---@param a Vector3Int
---@param b Vector3Int
---@return number
function Vector3Int.Distance(a, b) end
---@param lhs Vector3Int
---@param rhs Vector3Int
---@return Vector3Int
function Vector3Int.Min(lhs, rhs) end
---@param lhs Vector3Int
---@param rhs Vector3Int
---@return Vector3Int
function Vector3Int.Max(lhs, rhs) end
---@param a Vector3Int
---@param b Vector3Int
---@return Vector3Int
function Vector3Int.Scale(a, b) end
---@param scale Vector3Int
function Vector3Int:Scale(scale) end
---@param min Vector3Int
---@param max Vector3Int
function Vector3Int:Clamp(min, max) end
---@param v Vector3
---@return Vector3Int
function Vector3Int.FloorToInt(v) end
---@param v Vector3
---@return Vector3Int
function Vector3Int.CeilToInt(v) end
---@param v Vector3
---@return Vector3Int
function Vector3Int.RoundToInt(v) end
---@param other any
---@return boolean
function Vector3Int:Equals(other) end
---@param other Vector3Int
---@return boolean
function Vector3Int:Equals(other) end
---@return number
function Vector3Int:GetHashCode() end
---@return string
function Vector3Int:ToString() end
---@param format string
---@return string
function Vector3Int:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Vector3Int:ToString(format, formatProvider) end

---@class Vector4
---@field kEpsilon number
---@field x number
---@field y number
---@field z number
---@field w number
---@field normalized Vector4
---@field magnitude number
---@field sqrMagnitude number
---@field zero Vector4
---@field one Vector4
---@field positiveInfinity Vector4
---@field negativeInfinity Vector4
Vector4 = {}
---@param newX number
---@param newY number
---@param newZ number
---@param newW number
function Vector4:Set(newX, newY, newZ, newW) end
---@param a Vector4
---@param b Vector4
---@param t number
---@return Vector4
function Vector4.Lerp(a, b, t) end
---@param a Vector4
---@param b Vector4
---@param t number
---@return Vector4
function Vector4.LerpUnclamped(a, b, t) end
---@param current Vector4
---@param target Vector4
---@param maxDistanceDelta number
---@return Vector4
function Vector4.MoveTowards(current, target, maxDistanceDelta) end
---@param a Vector4
---@param b Vector4
---@return Vector4
function Vector4.Scale(a, b) end
---@param scale Vector4
function Vector4:Scale(scale) end
---@return number
function Vector4:GetHashCode() end
---@param other any
---@return boolean
function Vector4:Equals(other) end
---@param other Vector4
---@return boolean
function Vector4:Equals(other) end
---@param a Vector4
---@return Vector4
function Vector4.Normalize(a) end
function Vector4:Normalize() end
---@param a Vector4
---@param b Vector4
---@return number
function Vector4.Dot(a, b) end
---@param a Vector4
---@param b Vector4
---@return Vector4
function Vector4.Project(a, b) end
---@param a Vector4
---@param b Vector4
---@return number
function Vector4.Distance(a, b) end
---@param a Vector4
---@return number
function Vector4.Magnitude(a) end
---@param lhs Vector4
---@param rhs Vector4
---@return Vector4
function Vector4.Min(lhs, rhs) end
---@param lhs Vector4
---@param rhs Vector4
---@return Vector4
function Vector4.Max(lhs, rhs) end
---@return string
function Vector4:ToString() end
---@param format string
---@return string
function Vector4:ToString(format) end
---@param format string
---@param formatProvider IFormatProvider
---@return string
function Vector4:ToString(format, formatProvider) end
---@param a Vector4
---@return number
function Vector4.SqrMagnitude(a) end
---@return number
function Vector4:SqrMagnitude() end

---@class VertexAttributeDescriptor
---@field attribute VertexAttribute
---@field format VertexAttributeFormat
---@field dimension number
---@field stream number
VertexAttributeDescriptor = {}
---@return string
function VertexAttributeDescriptor:ToString() end
---@return number
function VertexAttributeDescriptor:GetHashCode() end
---@param other any
---@return boolean
function VertexAttributeDescriptor:Equals(other) end
---@param other VertexAttributeDescriptor
---@return boolean
function VertexAttributeDescriptor:Equals(other) end

---@class VertexAttributeFormat
---@field Float32 VertexAttributeFormat
---@field Float16 VertexAttributeFormat
---@field UNorm8 VertexAttributeFormat
---@field SNorm8 VertexAttributeFormat
---@field UNorm16 VertexAttributeFormat
---@field SNorm16 VertexAttributeFormat
---@field UInt8 VertexAttributeFormat
---@field SInt8 VertexAttributeFormat
---@field UInt16 VertexAttributeFormat
---@field SInt16 VertexAttributeFormat
---@field UInt32 VertexAttributeFormat
---@field SInt32 VertexAttributeFormat
VertexAttributeFormat = {}

---@class VideoCapture
---@field SupportedResolutions IEnumerable_Resolution_
---@field IsRecording boolean
VideoCapture = {}
---@param resolution Resolution
---@return IEnumerable_number_
function VideoCapture.GetSupportedFrameRatesForResolution(resolution) end
---@param showHolograms boolean
---@param onCreatedCallback VideoCapture.OnVideoCaptureResourceCreatedCallback
function VideoCapture.CreateAsync(showHolograms, onCreatedCallback) end
---@param onCreatedCallback VideoCapture.OnVideoCaptureResourceCreatedCallback
function VideoCapture.CreateAsync(onCreatedCallback) end
---@param setupParams CameraParameters
---@param audioState VideoCapture.AudioState
---@param onVideoModeStartedCallback VideoCapture.OnVideoModeStartedCallback
function VideoCapture:StartVideoModeAsync(setupParams, audioState, onVideoModeStartedCallback) end
---@param onVideoModeStoppedCallback VideoCapture.OnVideoModeStoppedCallback
function VideoCapture:StopVideoModeAsync(onVideoModeStoppedCallback) end
---@param filename string
---@param onStartedRecordingVideoCallback VideoCapture.OnStartedRecordingVideoCallback
function VideoCapture:StartRecordingAsync(filename, onStartedRecordingVideoCallback) end
---@param onStoppedRecordingVideoCallback VideoCapture.OnStoppedRecordingVideoCallback
function VideoCapture:StopRecordingAsync(onStoppedRecordingVideoCallback) end
---@return IntPtr
function VideoCapture:GetUnsafePointerToVideoDeviceController() end
function VideoCapture:Dispose() end

---@class VideoCapture.CaptureResultType
---@field Success VideoCapture.CaptureResultType
---@field UnknownError VideoCapture.CaptureResultType
VideoCapture.CaptureResultType = {}

---@class VideoCapture.AudioState
---@field MicAudio VideoCapture.AudioState
---@field ApplicationAudio VideoCapture.AudioState
---@field ApplicationAndMicAudio VideoCapture.AudioState
---@field None VideoCapture.AudioState
VideoCapture.AudioState = {}

---@class VideoCapture.VideoCaptureResult
---@field resultType VideoCapture.CaptureResultType
---@field hResult number
---@field success boolean
VideoCapture.VideoCaptureResult = {}

---@class VideoCapture.OnVideoCaptureResourceCreatedCallback : MulticastDelegate
VideoCapture.OnVideoCaptureResourceCreatedCallback = {}
---@param captureObject VideoCapture
function VideoCapture.OnVideoCaptureResourceCreatedCallback:Invoke(captureObject) end
---@param captureObject VideoCapture
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function VideoCapture.OnVideoCaptureResourceCreatedCallback:BeginInvoke(captureObject, callback, object) end
---@param result IAsyncResult
function VideoCapture.OnVideoCaptureResourceCreatedCallback:EndInvoke(result) end

---@class VideoCapture.OnVideoModeStartedCallback : MulticastDelegate
VideoCapture.OnVideoModeStartedCallback = {}
---@param result VideoCapture.VideoCaptureResult
function VideoCapture.OnVideoModeStartedCallback:Invoke(result) end
---@param result VideoCapture.VideoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function VideoCapture.OnVideoModeStartedCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function VideoCapture.OnVideoModeStartedCallback:EndInvoke(result) end

---@class VideoCapture.OnVideoModeStoppedCallback : MulticastDelegate
VideoCapture.OnVideoModeStoppedCallback = {}
---@param result VideoCapture.VideoCaptureResult
function VideoCapture.OnVideoModeStoppedCallback:Invoke(result) end
---@param result VideoCapture.VideoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function VideoCapture.OnVideoModeStoppedCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function VideoCapture.OnVideoModeStoppedCallback:EndInvoke(result) end

---@class VideoCapture.OnStartedRecordingVideoCallback : MulticastDelegate
VideoCapture.OnStartedRecordingVideoCallback = {}
---@param result VideoCapture.VideoCaptureResult
function VideoCapture.OnStartedRecordingVideoCallback:Invoke(result) end
---@param result VideoCapture.VideoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function VideoCapture.OnStartedRecordingVideoCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function VideoCapture.OnStartedRecordingVideoCallback:EndInvoke(result) end

---@class VideoCapture.OnStoppedRecordingVideoCallback : MulticastDelegate
VideoCapture.OnStoppedRecordingVideoCallback = {}
---@param result VideoCapture.VideoCaptureResult
function VideoCapture.OnStoppedRecordingVideoCallback:Invoke(result) end
---@param result VideoCapture.VideoCaptureResult
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function VideoCapture.OnStoppedRecordingVideoCallback:BeginInvoke(result, callback, object) end
---@param result IAsyncResult
function VideoCapture.OnStoppedRecordingVideoCallback:EndInvoke(result) end

---@class VideoShadersIncludeMode
---@field Never VideoShadersIncludeMode
---@field Referenced VideoShadersIncludeMode
---@field Always VideoShadersIncludeMode
VideoShadersIncludeMode = {}

---@class VirtualFileSystem
VirtualFileSystem = {}
---@param vfsFileName string
---@return boolean, string, UInt64, UInt64
function VirtualFileSystem.GetLocalFileSystemName(vfsFileName) end

---@class VisibleLight
---@field light Light
---@field lightType LightType
---@field finalColor Color
---@field screenRect Rect
---@field localToWorldMatrix Matrix4x4
---@field range number
---@field spotAngle number
---@field intersectsNearPlane boolean
---@field intersectsFarPlane boolean
VisibleLight = {}
---@param other VisibleLight
---@return boolean
function VisibleLight:Equals(other) end
---@param obj any
---@return boolean
function VisibleLight:Equals(obj) end
---@return number
function VisibleLight:GetHashCode() end

---@class VisibleReflectionProbe
---@field texture Texture
---@field reflectionProbe ReflectionProbe
---@field bounds Bounds
---@field localToWorldMatrix Matrix4x4
---@field hdrData Vector4
---@field center Vector3
---@field blendDistance number
---@field importance number
---@field isBoxProjection boolean
VisibleReflectionProbe = {}
---@param other VisibleReflectionProbe
---@return boolean
function VisibleReflectionProbe:Equals(other) end
---@param obj any
---@return boolean
function VisibleReflectionProbe:Equals(obj) end
---@return number
function VisibleReflectionProbe:GetHashCode() end

---@class VRTextureUsage
---@field None VRTextureUsage
---@field OneEye VRTextureUsage
---@field TwoEyes VRTextureUsage
---@field DeviceSpecific VRTextureUsage
VRTextureUsage = {}

---@class WaitForEndOfFrame : YieldInstruction
WaitForEndOfFrame = {}

---@class WaitForFixedUpdate : YieldInstruction
WaitForFixedUpdate = {}

---@class WaitForSeconds : YieldInstruction
WaitForSeconds = {}

---@class WaitForSecondsRealtime : CustomYieldInstruction
---@field waitTime number
---@field keepWaiting boolean
WaitForSecondsRealtime = {}
function WaitForSecondsRealtime:Reset() end

---@class WaitUntil : CustomYieldInstruction
---@field keepWaiting boolean
WaitUntil = {}

---@class WaitWhile : CustomYieldInstruction
---@field keepWaiting boolean
WaitWhile = {}

---@class WebCam
---@field Mode WebCamMode
WebCam = {}

---@class WebCamMode
---@field None WebCamMode
---@field PhotoMode WebCamMode
---@field VideoMode WebCamMode
WebCamMode = {}

---@class WeightedMode
---@field None WeightedMode
---@field In WeightedMode
---@field Out WeightedMode
---@field Both WeightedMode
WeightedMode = {}

---@class WrapMode
---@field Once WrapMode
---@field Loop WrapMode
---@field PingPong WrapMode
---@field Default WrapMode
---@field ClampForever WrapMode
---@field Clamp WrapMode
WrapMode = {}

---@class YieldInstruction
YieldInstruction = {}

---@class ArticulationBody : Behaviour
---@field jointType ArticulationJointType
---@field anchorPosition Vector3
---@field parentAnchorPosition Vector3
---@field anchorRotation Quaternion
---@field parentAnchorRotation Quaternion
---@field isRoot boolean
---@field linearLockX ArticulationDofLock
---@field linearLockY ArticulationDofLock
---@field linearLockZ ArticulationDofLock
---@field swingYLock ArticulationDofLock
---@field swingZLock ArticulationDofLock
---@field twistLock ArticulationDofLock
---@field xDrive ArticulationDrive
---@field yDrive ArticulationDrive
---@field zDrive ArticulationDrive
---@field immovable boolean
---@field useGravity boolean
---@field linearDamping number
---@field angularDamping number
---@field jointFriction number
---@field velocity Vector3
---@field angularVelocity Vector3
---@field mass number
---@field centerOfMass Vector3
---@field worldCenterOfMass Vector3
---@field inertiaTensor Vector3
---@field inertiaTensorRotation Quaternion
---@field sleepThreshold number
---@field solverIterations number
---@field solverVelocityIterations number
---@field maxAngularVelocity number
---@field maxLinearVelocity number
---@field maxJointVelocity number
---@field maxDepenetrationVelocity number
---@field jointPosition ArticulationReducedSpace
---@field jointVelocity ArticulationReducedSpace
---@field jointAcceleration ArticulationReducedSpace
---@field jointForce ArticulationReducedSpace
---@field dofCount number
---@field index number
ArticulationBody = {}
---@param force Vector3
function ArticulationBody:AddForce(force) end
---@param force Vector3
function ArticulationBody:AddRelativeForce(force) end
---@param torque Vector3
function ArticulationBody:AddTorque(torque) end
---@param torque Vector3
function ArticulationBody:AddRelativeTorque(torque) end
---@param force Vector3
---@param position Vector3
function ArticulationBody:AddForceAtPosition(force, position) end
function ArticulationBody:ResetCenterOfMass() end
function ArticulationBody:ResetInertiaTensor() end
function ArticulationBody:Sleep() end
---@return boolean
function ArticulationBody:IsSleeping() end
function ArticulationBody:WakeUp() end
---@param position Vector3
---@param rotation Quaternion
function ArticulationBody:TeleportRoot(position, rotation) end
---@param point Vector3
---@return Vector3
function ArticulationBody:GetClosestPoint(point) end
---@param relativePoint Vector3
---@return Vector3
function ArticulationBody:GetRelativePointVelocity(relativePoint) end
---@param worldPoint Vector3
---@return Vector3
function ArticulationBody:GetPointVelocity(worldPoint) end
---@param jacobian ArticulationJacobian
---@return number
function ArticulationBody:GetDenseJacobian(jacobian) end
---@param positions List_number_
---@return number
function ArticulationBody:GetJointPositions(positions) end
---@param positions List_number_
function ArticulationBody:SetJointPositions(positions) end
---@param velocities List_number_
---@return number
function ArticulationBody:GetJointVelocities(velocities) end
---@param velocities List_number_
function ArticulationBody:SetJointVelocities(velocities) end
---@param accelerations List_number_
---@return number
function ArticulationBody:GetJointAccelerations(accelerations) end
---@param accelerations List_number_
function ArticulationBody:SetJointAccelerations(accelerations) end
---@param forces List_number_
---@return number
function ArticulationBody:GetJointForces(forces) end
---@param forces List_number_
function ArticulationBody:SetJointForces(forces) end
---@param targets List_number_
---@return number
function ArticulationBody:GetDriveTargets(targets) end
---@param targets List_number_
function ArticulationBody:SetDriveTargets(targets) end
---@param targetVelocities List_number_
---@return number
function ArticulationBody:GetDriveTargetVelocities(targetVelocities) end
---@param targetVelocities List_number_
function ArticulationBody:SetDriveTargetVelocities(targetVelocities) end
---@param dofStartIndices List_number_
---@return number
function ArticulationBody:GetDofStartIndices(dofStartIndices) end

---@class ArticulationDofLock
---@field LockedMotion ArticulationDofLock
---@field LimitedMotion ArticulationDofLock
---@field FreeMotion ArticulationDofLock
ArticulationDofLock = {}

---@class ArticulationDrive
---@field lowerLimit number
---@field upperLimit number
---@field stiffness number
---@field damping number
---@field forceLimit number
---@field target number
---@field targetVelocity number
ArticulationDrive = {}

---@class ArticulationJacobian
---@field rows number
---@field columns number
---@field elements List_number_
ArticulationJacobian = {}

---@class ArticulationJointType
---@field FixedJoint ArticulationJointType
---@field PrismaticJoint ArticulationJointType
---@field RevoluteJoint ArticulationJointType
---@field SphericalJoint ArticulationJointType
ArticulationJointType = {}

---@class ArticulationReducedSpace
---@field dofCount number
ArticulationReducedSpace = {}

---@class BoxcastCommand
---@field center Vector3
---@field halfExtents Vector3
---@field orientation Quaternion
---@field direction Vector3
---@field distance number
---@field layerMask number
BoxcastCommand = {}
---@param commands NativeArray_BoxcastCommand_
---@param results NativeArray_RaycastHit_
---@param minCommandsPerJob number
---@param dependsOn JobHandle
---@return JobHandle
function BoxcastCommand.ScheduleBatch(commands, results, minCommandsPerJob, dependsOn) end

---@class BoxCollider : Collider
---@field center Vector3
---@field size Vector3
---@field extents Vector3
BoxCollider = {}

---@class CapsulecastCommand
---@field point1 Vector3
---@field point2 Vector3
---@field radius number
---@field direction Vector3
---@field distance number
---@field layerMask number
CapsulecastCommand = {}
---@param commands NativeArray_CapsulecastCommand_
---@param results NativeArray_RaycastHit_
---@param minCommandsPerJob number
---@param dependsOn JobHandle
---@return JobHandle
function CapsulecastCommand.ScheduleBatch(commands, results, minCommandsPerJob, dependsOn) end

---@class CapsuleCollider : Collider
---@field center Vector3
---@field radius number
---@field height number
---@field direction number
CapsuleCollider = {}

---@class CharacterController : Collider
---@field velocity Vector3
---@field isGrounded boolean
---@field collisionFlags CollisionFlags
---@field radius number
---@field height number
---@field center Vector3
---@field slopeLimit number
---@field stepOffset number
---@field skinWidth number
---@field minMoveDistance number
---@field detectCollisions boolean
---@field enableOverlapRecovery boolean
CharacterController = {}
---@param speed Vector3
---@return boolean
function CharacterController:SimpleMove(speed) end
---@param motion Vector3
---@return CollisionFlags
function CharacterController:Move(motion) end

---@class CharacterJoint : Joint
---@field targetRotation Quaternion
---@field targetAngularVelocity Vector3
---@field rotationDrive JointDrive
---@field swingAxis Vector3
---@field twistLimitSpring SoftJointLimitSpring
---@field swingLimitSpring SoftJointLimitSpring
---@field lowTwistLimit SoftJointLimit
---@field highTwistLimit SoftJointLimit
---@field swing1Limit SoftJointLimit
---@field swing2Limit SoftJointLimit
---@field enableProjection boolean
---@field projectionDistance number
---@field projectionAngle number
CharacterJoint = {}

---@class Collider : Component
---@field enabled boolean
---@field attachedRigidbody Rigidbody
---@field attachedArticulationBody ArticulationBody
---@field isTrigger boolean
---@field contactOffset number
---@field bounds Bounds
---@field sharedMaterial PhysicMaterial
---@field material PhysicMaterial
Collider = {}
---@param position Vector3
---@return Vector3
function Collider:ClosestPoint(position) end
---@param ray Ray
---@param maxDistance number
---@return boolean, RaycastHit
function Collider:Raycast(ray, maxDistance) end
---@param position Vector3
---@return Vector3
function Collider:ClosestPointOnBounds(position) end

---@class Collision
---@field relativeVelocity Vector3
---@field rigidbody Rigidbody
---@field collider Collider
---@field transform Transform
---@field gameObject GameObject
---@field contactCount number
---@field contacts ContactPoint[]
---@field impulse Vector3
---@field impactForceSum Vector3
---@field frictionForceSum Vector3
---@field other Component
Collision = {}
---@param index number
---@return ContactPoint
function Collision:GetContact(index) end
---@param contacts ContactPoint[]
---@return number
function Collision:GetContacts(contacts) end
---@param contacts List_ContactPoint_
---@return number
function Collision:GetContacts(contacts) end
---@return IEnumerator
function Collision:GetEnumerator() end

---@class CollisionDetectionMode
---@field Discrete CollisionDetectionMode
---@field Continuous CollisionDetectionMode
---@field ContinuousDynamic CollisionDetectionMode
---@field ContinuousSpeculative CollisionDetectionMode
CollisionDetectionMode = {}

---@class CollisionFlags
---@field None CollisionFlags
---@field Sides CollisionFlags
---@field Above CollisionFlags
---@field Below CollisionFlags
---@field CollidedSides CollisionFlags
---@field CollidedAbove CollisionFlags
---@field CollidedBelow CollisionFlags
CollisionFlags = {}

---@class ConfigurableJoint : Joint
---@field secondaryAxis Vector3
---@field xMotion ConfigurableJointMotion
---@field yMotion ConfigurableJointMotion
---@field zMotion ConfigurableJointMotion
---@field angularXMotion ConfigurableJointMotion
---@field angularYMotion ConfigurableJointMotion
---@field angularZMotion ConfigurableJointMotion
---@field linearLimitSpring SoftJointLimitSpring
---@field angularXLimitSpring SoftJointLimitSpring
---@field angularYZLimitSpring SoftJointLimitSpring
---@field linearLimit SoftJointLimit
---@field lowAngularXLimit SoftJointLimit
---@field highAngularXLimit SoftJointLimit
---@field angularYLimit SoftJointLimit
---@field angularZLimit SoftJointLimit
---@field targetPosition Vector3
---@field targetVelocity Vector3
---@field xDrive JointDrive
---@field yDrive JointDrive
---@field zDrive JointDrive
---@field targetRotation Quaternion
---@field targetAngularVelocity Vector3
---@field rotationDriveMode RotationDriveMode
---@field angularXDrive JointDrive
---@field angularYZDrive JointDrive
---@field slerpDrive JointDrive
---@field projectionMode JointProjectionMode
---@field projectionDistance number
---@field projectionAngle number
---@field configuredInWorldSpace boolean
---@field swapBodies boolean
ConfigurableJoint = {}

---@class ConfigurableJointMotion
---@field Locked ConfigurableJointMotion
---@field Limited ConfigurableJointMotion
---@field Free ConfigurableJointMotion
ConfigurableJointMotion = {}

---@class ConstantForce : Behaviour
---@field force Vector3
---@field relativeForce Vector3
---@field torque Vector3
---@field relativeTorque Vector3
ConstantForce = {}

---@class ContactPoint
---@field point Vector3
---@field normal Vector3
---@field thisCollider Collider
---@field otherCollider Collider
---@field separation number
ContactPoint = {}

---@class ControllerColliderHit
---@field controller CharacterController
---@field collider Collider
---@field rigidbody Rigidbody
---@field gameObject GameObject
---@field transform Transform
---@field point Vector3
---@field normal Vector3
---@field moveDirection Vector3
---@field moveLength number
ControllerColliderHit = {}

---@class FixedJoint : Joint
FixedJoint = {}

---@class ForceMode
---@field Force ForceMode
---@field Acceleration ForceMode
---@field Impulse ForceMode
---@field VelocityChange ForceMode
ForceMode = {}

---@class HingeJoint : Joint
---@field motor JointMotor
---@field limits JointLimits
---@field spring JointSpring
---@field useMotor boolean
---@field useLimits boolean
---@field useSpring boolean
---@field velocity number
---@field angle number
HingeJoint = {}

---@class Joint : Component
---@field connectedBody Rigidbody
---@field connectedArticulationBody ArticulationBody
---@field axis Vector3
---@field anchor Vector3
---@field connectedAnchor Vector3
---@field autoConfigureConnectedAnchor boolean
---@field breakForce number
---@field breakTorque number
---@field enableCollision boolean
---@field enablePreprocessing boolean
---@field massScale number
---@field connectedMassScale number
---@field currentForce Vector3
---@field currentTorque Vector3
Joint = {}

---@class JointDrive
---@field mode JointDriveMode
---@field positionSpring number
---@field positionDamper number
---@field maximumForce number
JointDrive = {}

---@class JointDriveMode
---@field None JointDriveMode
---@field Position JointDriveMode
---@field Velocity JointDriveMode
---@field PositionAndVelocity JointDriveMode
JointDriveMode = {}

---@class JointLimits
---@field minBounce number
---@field maxBounce number
---@field min number
---@field max number
---@field bounciness number
---@field bounceMinVelocity number
---@field contactDistance number
JointLimits = {}

---@class JointMotor
---@field targetVelocity number
---@field force number
---@field freeSpin boolean
JointMotor = {}

---@class JointProjectionMode
---@field None JointProjectionMode
---@field PositionAndRotation JointProjectionMode
---@field PositionOnly JointProjectionMode
JointProjectionMode = {}

---@class JointSpring
---@field spring number
---@field damper number
---@field targetPosition number
JointSpring = {}

---@class MeshCollider : Collider
---@field sharedMesh Mesh
---@field convex boolean
---@field inflateMesh boolean
---@field cookingOptions MeshColliderCookingOptions
---@field skinWidth number
---@field smoothSphereCollisions boolean
MeshCollider = {}

---@class MeshColliderCookingOptions
---@field None MeshColliderCookingOptions
---@field InflateConvexMesh MeshColliderCookingOptions
---@field CookForFasterSimulation MeshColliderCookingOptions
---@field EnableMeshCleaning MeshColliderCookingOptions
---@field WeldColocatedVertices MeshColliderCookingOptions
---@field UseFastMidphase MeshColliderCookingOptions
MeshColliderCookingOptions = {}

---@class PhysicMaterial : Object
---@field bounciness number
---@field dynamicFriction number
---@field staticFriction number
---@field frictionCombine PhysicMaterialCombine
---@field bounceCombine PhysicMaterialCombine
---@field bouncyness number
---@field frictionDirection2 Vector3
---@field dynamicFriction2 number
---@field staticFriction2 number
---@field frictionDirection Vector3
PhysicMaterial = {}

---@class PhysicMaterialCombine
---@field Average PhysicMaterialCombine
---@field Minimum PhysicMaterialCombine
---@field Multiply PhysicMaterialCombine
---@field Maximum PhysicMaterialCombine
PhysicMaterialCombine = {}

---@class Physics
---@field IgnoreRaycastLayer number
---@field DefaultRaycastLayers number
---@field AllLayers number
---@field kIgnoreRaycastLayer number
---@field kDefaultRaycastLayers number
---@field kAllLayers number
---@field minPenetrationForPenalty number
---@field gravity Vector3
---@field defaultContactOffset number
---@field sleepThreshold number
---@field queriesHitTriggers boolean
---@field queriesHitBackfaces boolean
---@field bounceThreshold number
---@field defaultMaxDepenetrationVelocity number
---@field defaultSolverIterations number
---@field defaultSolverVelocityIterations number
---@field bounceTreshold number
---@field sleepVelocity number
---@field sleepAngularVelocity number
---@field maxAngularVelocity number
---@field solverIterationCount number
---@field solverVelocityIterationCount number
---@field penetrationPenaltyForce number
---@field defaultMaxAngularSpeed number
---@field defaultPhysicsScene PhysicsScene
---@field autoSimulation boolean
---@field autoSyncTransforms boolean
---@field reuseCollisionCallbacks boolean
---@field interCollisionDistance number
---@field interCollisionStiffness number
---@field interCollisionSettingsToggle boolean
---@field clothGravity Vector3
Physics = {}
---@param collider1 Collider
---@param collider2 Collider
---@param ignore boolean
function Physics.IgnoreCollision(collider1, collider2, ignore) end
---@param collider1 Collider
---@param collider2 Collider
function Physics.IgnoreCollision(collider1, collider2) end
---@param layer1 number
---@param layer2 number
---@param ignore boolean
function Physics.IgnoreLayerCollision(layer1, layer2, ignore) end
---@param layer1 number
---@param layer2 number
function Physics.IgnoreLayerCollision(layer1, layer2) end
---@param layer1 number
---@param layer2 number
---@return boolean
function Physics.GetIgnoreLayerCollision(layer1, layer2) end
---@param collider1 Collider
---@param collider2 Collider
---@return boolean
function Physics.GetIgnoreCollision(collider1, collider2) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.Raycast(origin, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return boolean
function Physics.Raycast(origin, direction, maxDistance, layerMask) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@return boolean
function Physics.Raycast(origin, direction, maxDistance) end
---@param origin Vector3
---@param direction Vector3
---@return boolean
function Physics.Raycast(origin, direction) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.Raycast(origin, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return boolean, RaycastHit
function Physics.Raycast(origin, direction, maxDistance, layerMask) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@return boolean, RaycastHit
function Physics.Raycast(origin, direction, maxDistance) end
---@param origin Vector3
---@param direction Vector3
---@return boolean, RaycastHit
function Physics.Raycast(origin, direction) end
---@param ray Ray
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.Raycast(ray, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param maxDistance number
---@param layerMask number
---@return boolean
function Physics.Raycast(ray, maxDistance, layerMask) end
---@param ray Ray
---@param maxDistance number
---@return boolean
function Physics.Raycast(ray, maxDistance) end
---@param ray Ray
---@return boolean
function Physics.Raycast(ray) end
---@param ray Ray
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.Raycast(ray, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param maxDistance number
---@param layerMask number
---@return boolean, RaycastHit
function Physics.Raycast(ray, maxDistance, layerMask) end
---@param ray Ray
---@param maxDistance number
---@return boolean, RaycastHit
function Physics.Raycast(ray, maxDistance) end
---@param ray Ray
---@return boolean, RaycastHit
function Physics.Raycast(ray) end
---@param start Vector3
---@param end_ Vector3
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.Linecast(start, end_, layerMask, queryTriggerInteraction) end
---@param start Vector3
---@param end_ Vector3
---@param layerMask number
---@return boolean
function Physics.Linecast(start, end_, layerMask) end
---@param start Vector3
---@param end_ Vector3
---@return boolean
function Physics.Linecast(start, end_) end
---@param start Vector3
---@param end_ Vector3
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.Linecast(start, end_, layerMask, queryTriggerInteraction) end
---@param start Vector3
---@param end_ Vector3
---@param layerMask number
---@return boolean, RaycastHit
function Physics.Linecast(start, end_, layerMask) end
---@param start Vector3
---@param end_ Vector3
---@return boolean, RaycastHit
function Physics.Linecast(start, end_) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.CapsuleCast(point1, point2, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return boolean
function Physics.CapsuleCast(point1, point2, radius, direction, maxDistance, layerMask) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@return boolean
function Physics.CapsuleCast(point1, point2, radius, direction, maxDistance) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@return boolean
function Physics.CapsuleCast(point1, point2, radius, direction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.CapsuleCast(point1, point2, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return boolean, RaycastHit
function Physics.CapsuleCast(point1, point2, radius, direction, maxDistance, layerMask) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@return boolean, RaycastHit
function Physics.CapsuleCast(point1, point2, radius, direction, maxDistance) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@return boolean, RaycastHit
function Physics.CapsuleCast(point1, point2, radius, direction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.SphereCast(origin, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return boolean, RaycastHit
function Physics.SphereCast(origin, radius, direction, maxDistance, layerMask) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@return boolean, RaycastHit
function Physics.SphereCast(origin, radius, direction, maxDistance) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@return boolean, RaycastHit
function Physics.SphereCast(origin, radius, direction) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.SphereCast(ray, radius, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@param layerMask number
---@return boolean
function Physics.SphereCast(ray, radius, maxDistance, layerMask) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@return boolean
function Physics.SphereCast(ray, radius, maxDistance) end
---@param ray Ray
---@param radius number
---@return boolean
function Physics.SphereCast(ray, radius) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.SphereCast(ray, radius, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@param layerMask number
---@return boolean, RaycastHit
function Physics.SphereCast(ray, radius, maxDistance, layerMask) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@return boolean, RaycastHit
function Physics.SphereCast(ray, radius, maxDistance) end
---@param ray Ray
---@param radius number
---@return boolean, RaycastHit
function Physics.SphereCast(ray, radius) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.BoxCast(center, halfExtents, direction, orientation, maxDistance, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@return boolean
function Physics.BoxCast(center, halfExtents, direction, orientation, maxDistance, layerMask) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@return boolean
function Physics.BoxCast(center, halfExtents, direction, orientation, maxDistance) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@return boolean
function Physics.BoxCast(center, halfExtents, direction, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@return boolean
function Physics.BoxCast(center, halfExtents, direction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Physics.BoxCast(center, halfExtents, direction, orientation, maxDistance, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@return boolean, RaycastHit
function Physics.BoxCast(center, halfExtents, direction, orientation, maxDistance, layerMask) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@return boolean, RaycastHit
function Physics.BoxCast(center, halfExtents, direction, orientation, maxDistance) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@return boolean, RaycastHit
function Physics.BoxCast(center, halfExtents, direction, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@return boolean, RaycastHit
function Physics.BoxCast(center, halfExtents, direction) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Physics.RaycastAll(origin, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return RaycastHit[]
function Physics.RaycastAll(origin, direction, maxDistance, layerMask) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@return RaycastHit[]
function Physics.RaycastAll(origin, direction, maxDistance) end
---@param origin Vector3
---@param direction Vector3
---@return RaycastHit[]
function Physics.RaycastAll(origin, direction) end
---@param ray Ray
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Physics.RaycastAll(ray, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param maxDistance number
---@param layerMask number
---@return RaycastHit[]
function Physics.RaycastAll(ray, maxDistance, layerMask) end
---@param ray Ray
---@param maxDistance number
---@return RaycastHit[]
function Physics.RaycastAll(ray, maxDistance) end
---@param ray Ray
---@return RaycastHit[]
function Physics.RaycastAll(ray) end
---@param ray Ray
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.RaycastNonAlloc(ray, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@return number
function Physics.RaycastNonAlloc(ray, results, maxDistance, layerMask) end
---@param ray Ray
---@param results RaycastHit[]
---@param maxDistance number
---@return number
function Physics.RaycastNonAlloc(ray, results, maxDistance) end
---@param ray Ray
---@param results RaycastHit[]
---@return number
function Physics.RaycastNonAlloc(ray, results) end
---@param origin Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.RaycastNonAlloc(origin, direction, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@return number
function Physics.RaycastNonAlloc(origin, direction, results, maxDistance, layerMask) end
---@param origin Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@return number
function Physics.RaycastNonAlloc(origin, direction, results, maxDistance) end
---@param origin Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@return number
function Physics.RaycastNonAlloc(origin, direction, results) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Physics.CapsuleCastAll(point1, point2, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return RaycastHit[]
function Physics.CapsuleCastAll(point1, point2, radius, direction, maxDistance, layerMask) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@return RaycastHit[]
function Physics.CapsuleCastAll(point1, point2, radius, direction, maxDistance) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@return RaycastHit[]
function Physics.CapsuleCastAll(point1, point2, radius, direction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Physics.SphereCastAll(origin, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@return RaycastHit[]
function Physics.SphereCastAll(origin, radius, direction, maxDistance, layerMask) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@return RaycastHit[]
function Physics.SphereCastAll(origin, radius, direction, maxDistance) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@return RaycastHit[]
function Physics.SphereCastAll(origin, radius, direction) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Physics.SphereCastAll(ray, radius, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@param layerMask number
---@return RaycastHit[]
function Physics.SphereCastAll(ray, radius, maxDistance, layerMask) end
---@param ray Ray
---@param radius number
---@param maxDistance number
---@return RaycastHit[]
function Physics.SphereCastAll(ray, radius, maxDistance) end
---@param ray Ray
---@param radius number
---@return RaycastHit[]
function Physics.SphereCastAll(ray, radius) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return Collider[]
function Physics.OverlapCapsule(point0, point1, radius, layerMask, queryTriggerInteraction) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@param layerMask number
---@return Collider[]
function Physics.OverlapCapsule(point0, point1, radius, layerMask) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@return Collider[]
function Physics.OverlapCapsule(point0, point1, radius) end
---@param position Vector3
---@param radius number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return Collider[]
function Physics.OverlapSphere(position, radius, layerMask, queryTriggerInteraction) end
---@param position Vector3
---@param radius number
---@param layerMask number
---@return Collider[]
function Physics.OverlapSphere(position, radius, layerMask) end
---@param position Vector3
---@param radius number
---@return Collider[]
function Physics.OverlapSphere(position, radius) end
---@param step number
function Physics.Simulate(step) end
function Physics.SyncTransforms() end
---@param colliderA Collider
---@param positionA Vector3
---@param rotationA Quaternion
---@param colliderB Collider
---@param positionB Vector3
---@param rotationB Quaternion
---@return boolean, Vector3, number
function Physics.ComputePenetration(colliderA, positionA, rotationA, colliderB, positionB, rotationB) end
---@param point Vector3
---@param collider Collider
---@param position Vector3
---@param rotation Quaternion
---@return Vector3
function Physics.ClosestPoint(point, collider, position, rotation) end
---@param position Vector3
---@param radius number
---@param results Collider[]
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.OverlapSphereNonAlloc(position, radius, results, layerMask, queryTriggerInteraction) end
---@param position Vector3
---@param radius number
---@param results Collider[]
---@param layerMask number
---@return number
function Physics.OverlapSphereNonAlloc(position, radius, results, layerMask) end
---@param position Vector3
---@param radius number
---@param results Collider[]
---@return number
function Physics.OverlapSphereNonAlloc(position, radius, results) end
---@param position Vector3
---@param radius number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.CheckSphere(position, radius, layerMask, queryTriggerInteraction) end
---@param position Vector3
---@param radius number
---@param layerMask number
---@return boolean
function Physics.CheckSphere(position, radius, layerMask) end
---@param position Vector3
---@param radius number
---@return boolean
function Physics.CheckSphere(position, radius) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.CapsuleCastNonAlloc(point1, point2, radius, direction, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@return number
function Physics.CapsuleCastNonAlloc(point1, point2, radius, direction, results, maxDistance, layerMask) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@return number
function Physics.CapsuleCastNonAlloc(point1, point2, radius, direction, results, maxDistance) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@return number
function Physics.CapsuleCastNonAlloc(point1, point2, radius, direction, results) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.SphereCastNonAlloc(origin, radius, direction, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@return number
function Physics.SphereCastNonAlloc(origin, radius, direction, results, maxDistance, layerMask) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@return number
function Physics.SphereCastNonAlloc(origin, radius, direction, results, maxDistance) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@return number
function Physics.SphereCastNonAlloc(origin, radius, direction, results) end
---@param ray Ray
---@param radius number
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.SphereCastNonAlloc(ray, radius, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param ray Ray
---@param radius number
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@return number
function Physics.SphereCastNonAlloc(ray, radius, results, maxDistance, layerMask) end
---@param ray Ray
---@param radius number
---@param results RaycastHit[]
---@param maxDistance number
---@return number
function Physics.SphereCastNonAlloc(ray, radius, results, maxDistance) end
---@param ray Ray
---@param radius number
---@param results RaycastHit[]
---@return number
function Physics.SphereCastNonAlloc(ray, radius, results) end
---@param start Vector3
---@param end_ Vector3
---@param radius number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.CheckCapsule(start, end_, radius, layerMask, queryTriggerInteraction) end
---@param start Vector3
---@param end_ Vector3
---@param radius number
---@param layerMask number
---@return boolean
function Physics.CheckCapsule(start, end_, radius, layerMask) end
---@param start Vector3
---@param end_ Vector3
---@param radius number
---@return boolean
function Physics.CheckCapsule(start, end_, radius) end
---@param center Vector3
---@param halfExtents Vector3
---@param orientation Quaternion
---@param layermask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function Physics.CheckBox(center, halfExtents, orientation, layermask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param orientation Quaternion
---@param layerMask number
---@return boolean
function Physics.CheckBox(center, halfExtents, orientation, layerMask) end
---@param center Vector3
---@param halfExtents Vector3
---@param orientation Quaternion
---@return boolean
function Physics.CheckBox(center, halfExtents, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@return boolean
function Physics.CheckBox(center, halfExtents) end
---@param center Vector3
---@param halfExtents Vector3
---@param orientation Quaternion
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return Collider[]
function Physics.OverlapBox(center, halfExtents, orientation, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param orientation Quaternion
---@param layerMask number
---@return Collider[]
function Physics.OverlapBox(center, halfExtents, orientation, layerMask) end
---@param center Vector3
---@param halfExtents Vector3
---@param orientation Quaternion
---@return Collider[]
function Physics.OverlapBox(center, halfExtents, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@return Collider[]
function Physics.OverlapBox(center, halfExtents) end
---@param center Vector3
---@param halfExtents Vector3
---@param results Collider[]
---@param orientation Quaternion
---@param mask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.OverlapBoxNonAlloc(center, halfExtents, results, orientation, mask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param results Collider[]
---@param orientation Quaternion
---@param mask number
---@return number
function Physics.OverlapBoxNonAlloc(center, halfExtents, results, orientation, mask) end
---@param center Vector3
---@param halfExtents Vector3
---@param results Collider[]
---@param orientation Quaternion
---@return number
function Physics.OverlapBoxNonAlloc(center, halfExtents, results, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@param results Collider[]
---@return number
function Physics.OverlapBoxNonAlloc(center, halfExtents, results) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.BoxCastNonAlloc(center, halfExtents, direction, results, orientation, maxDistance, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param orientation Quaternion
---@return number
function Physics.BoxCastNonAlloc(center, halfExtents, direction, results, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param orientation Quaternion
---@param maxDistance number
---@return number
function Physics.BoxCastNonAlloc(center, halfExtents, direction, results, orientation, maxDistance) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@return number
function Physics.BoxCastNonAlloc(center, halfExtents, direction, results, orientation, maxDistance, layerMask) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@return number
function Physics.BoxCastNonAlloc(center, halfExtents, direction, results) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Physics.BoxCastAll(center, halfExtents, direction, orientation, maxDistance, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@return RaycastHit[]
function Physics.BoxCastAll(center, halfExtents, direction, orientation, maxDistance, layerMask) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@return RaycastHit[]
function Physics.BoxCastAll(center, halfExtents, direction, orientation, maxDistance) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@return RaycastHit[]
function Physics.BoxCastAll(center, halfExtents, direction, orientation) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@return RaycastHit[]
function Physics.BoxCastAll(center, halfExtents, direction) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@param results Collider[]
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function Physics.OverlapCapsuleNonAlloc(point0, point1, radius, results, layerMask, queryTriggerInteraction) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@param results Collider[]
---@param layerMask number
---@return number
function Physics.OverlapCapsuleNonAlloc(point0, point1, radius, results, layerMask) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@param results Collider[]
---@return number
function Physics.OverlapCapsuleNonAlloc(point0, point1, radius, results) end
---@param worldBounds Bounds
---@param subdivisions number
function Physics.RebuildBroadphaseRegions(worldBounds, subdivisions) end
---@param meshID number
---@param convex boolean
function Physics.BakeMesh(meshID, convex) end

---@class PhysicsScene
PhysicsScene = {}
---@return string
function PhysicsScene:ToString() end
---@return number
function PhysicsScene:GetHashCode() end
---@param other any
---@return boolean
function PhysicsScene:Equals(other) end
---@param other PhysicsScene
---@return boolean
function PhysicsScene:Equals(other) end
---@return boolean
function PhysicsScene:IsValid() end
---@return boolean
function PhysicsScene:IsEmpty() end
---@param step number
function PhysicsScene:Simulate(step) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean
function PhysicsScene:Raycast(origin, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function PhysicsScene:Raycast(origin, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param direction Vector3
---@param raycastHits RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:Raycast(origin, direction, raycastHits, maxDistance, layerMask, queryTriggerInteraction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function PhysicsScene:CapsuleCast(point1, point2, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param point1 Vector3
---@param point2 Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:CapsuleCast(point1, point2, radius, direction, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param point0 Vector3
---@param point1 Vector3
---@param radius number
---@param results Collider[]
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:OverlapCapsule(point0, point1, radius, results, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function PhysicsScene:SphereCast(origin, radius, direction, maxDistance, layerMask, queryTriggerInteraction) end
---@param origin Vector3
---@param radius number
---@param direction Vector3
---@param results RaycastHit[]
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:SphereCast(origin, radius, direction, results, maxDistance, layerMask, queryTriggerInteraction) end
---@param position Vector3
---@param radius number
---@param results Collider[]
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:OverlapSphere(position, radius, results, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function PhysicsScene:BoxCast(center, halfExtents, direction, orientation, maxDistance, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@return boolean, RaycastHit
function PhysicsScene:BoxCast(center, halfExtents, direction) end
---@param center Vector3
---@param halfExtents Vector3
---@param results Collider[]
---@param orientation Quaternion
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:OverlapBox(center, halfExtents, results, orientation, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param results Collider[]
---@return number
function PhysicsScene:OverlapBox(center, halfExtents, results) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@param orientation Quaternion
---@param maxDistance number
---@param layerMask number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return number
function PhysicsScene:BoxCast(center, halfExtents, direction, results, orientation, maxDistance, layerMask, queryTriggerInteraction) end
---@param center Vector3
---@param halfExtents Vector3
---@param direction Vector3
---@param results RaycastHit[]
---@return number
function PhysicsScene:BoxCast(center, halfExtents, direction, results) end

---@class PhysicsSceneExtensions
PhysicsSceneExtensions = {}
---@param scene Scene
---@return PhysicsScene
function PhysicsSceneExtensions.GetPhysicsScene(scene) end

---@class QueryTriggerInteraction
---@field UseGlobal QueryTriggerInteraction
---@field Ignore QueryTriggerInteraction
---@field Collide QueryTriggerInteraction
QueryTriggerInteraction = {}

---@class RaycastCommand
---@field from Vector3
---@field direction Vector3
---@field distance number
---@field layerMask number
---@field maxHits number
RaycastCommand = {}
---@param commands NativeArray_RaycastCommand_
---@param results NativeArray_RaycastHit_
---@param minCommandsPerJob number
---@param dependsOn JobHandle
---@return JobHandle
function RaycastCommand.ScheduleBatch(commands, results, minCommandsPerJob, dependsOn) end

---@class RaycastHit
---@field collider Collider
---@field point Vector3
---@field normal Vector3
---@field barycentricCoordinate Vector3
---@field distance number
---@field triangleIndex number
---@field textureCoord Vector2
---@field textureCoord2 Vector2
---@field textureCoord1 Vector2
---@field transform Transform
---@field rigidbody Rigidbody
---@field articulationBody ArticulationBody
---@field lightmapCoord Vector2
RaycastHit = {}

---@class Rigidbody : Component
---@field velocity Vector3
---@field angularVelocity Vector3
---@field drag number
---@field angularDrag number
---@field mass number
---@field useGravity boolean
---@field maxDepenetrationVelocity number
---@field isKinematic boolean
---@field freezeRotation boolean
---@field constraints RigidbodyConstraints
---@field collisionDetectionMode CollisionDetectionMode
---@field centerOfMass Vector3
---@field worldCenterOfMass Vector3
---@field inertiaTensorRotation Quaternion
---@field inertiaTensor Vector3
---@field detectCollisions boolean
---@field position Vector3
---@field rotation Quaternion
---@field interpolation RigidbodyInterpolation
---@field solverIterations number
---@field sleepThreshold number
---@field maxAngularVelocity number
---@field solverVelocityIterations number
---@field sleepVelocity number
---@field sleepAngularVelocity number
---@field useConeFriction boolean
---@field solverIterationCount number
---@field solverVelocityIterationCount number
Rigidbody = {}
---@param density number
function Rigidbody:SetDensity(density) end
---@param position Vector3
function Rigidbody:MovePosition(position) end
---@param rot Quaternion
function Rigidbody:MoveRotation(rot) end
function Rigidbody:Sleep() end
---@return boolean
function Rigidbody:IsSleeping() end
function Rigidbody:WakeUp() end
function Rigidbody:ResetCenterOfMass() end
function Rigidbody:ResetInertiaTensor() end
---@param relativePoint Vector3
---@return Vector3
function Rigidbody:GetRelativePointVelocity(relativePoint) end
---@param worldPoint Vector3
---@return Vector3
function Rigidbody:GetPointVelocity(worldPoint) end
---@param a number
function Rigidbody:SetMaxAngularVelocity(a) end
---@param force Vector3
---@param mode ForceMode
function Rigidbody:AddForce(force, mode) end
---@param force Vector3
function Rigidbody:AddForce(force) end
---@param x number
---@param y number
---@param z number
---@param mode ForceMode
function Rigidbody:AddForce(x, y, z, mode) end
---@param x number
---@param y number
---@param z number
function Rigidbody:AddForce(x, y, z) end
---@param force Vector3
---@param mode ForceMode
function Rigidbody:AddRelativeForce(force, mode) end
---@param force Vector3
function Rigidbody:AddRelativeForce(force) end
---@param x number
---@param y number
---@param z number
---@param mode ForceMode
function Rigidbody:AddRelativeForce(x, y, z, mode) end
---@param x number
---@param y number
---@param z number
function Rigidbody:AddRelativeForce(x, y, z) end
---@param torque Vector3
---@param mode ForceMode
function Rigidbody:AddTorque(torque, mode) end
---@param torque Vector3
function Rigidbody:AddTorque(torque) end
---@param x number
---@param y number
---@param z number
---@param mode ForceMode
function Rigidbody:AddTorque(x, y, z, mode) end
---@param x number
---@param y number
---@param z number
function Rigidbody:AddTorque(x, y, z) end
---@param torque Vector3
---@param mode ForceMode
function Rigidbody:AddRelativeTorque(torque, mode) end
---@param torque Vector3
function Rigidbody:AddRelativeTorque(torque) end
---@param x number
---@param y number
---@param z number
---@param mode ForceMode
function Rigidbody:AddRelativeTorque(x, y, z, mode) end
---@param x number
---@param y number
---@param z number
function Rigidbody:AddRelativeTorque(x, y, z) end
---@param force Vector3
---@param position Vector3
---@param mode ForceMode
function Rigidbody:AddForceAtPosition(force, position, mode) end
---@param force Vector3
---@param position Vector3
function Rigidbody:AddForceAtPosition(force, position) end
---@param explosionForce number
---@param explosionPosition Vector3
---@param explosionRadius number
---@param upwardsModifier number
---@param mode ForceMode
function Rigidbody:AddExplosionForce(explosionForce, explosionPosition, explosionRadius, upwardsModifier, mode) end
---@param explosionForce number
---@param explosionPosition Vector3
---@param explosionRadius number
---@param upwardsModifier number
function Rigidbody:AddExplosionForce(explosionForce, explosionPosition, explosionRadius, upwardsModifier) end
---@param explosionForce number
---@param explosionPosition Vector3
---@param explosionRadius number
function Rigidbody:AddExplosionForce(explosionForce, explosionPosition, explosionRadius) end
---@param position Vector3
---@return Vector3
function Rigidbody:ClosestPointOnBounds(position) end
---@param direction Vector3
---@param maxDistance number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return boolean, RaycastHit
function Rigidbody:SweepTest(direction, maxDistance, queryTriggerInteraction) end
---@param direction Vector3
---@param maxDistance number
---@return boolean, RaycastHit
function Rigidbody:SweepTest(direction, maxDistance) end
---@param direction Vector3
---@return boolean, RaycastHit
function Rigidbody:SweepTest(direction) end
---@param direction Vector3
---@param maxDistance number
---@param queryTriggerInteraction QueryTriggerInteraction
---@return RaycastHit[]
function Rigidbody:SweepTestAll(direction, maxDistance, queryTriggerInteraction) end
---@param direction Vector3
---@param maxDistance number
---@return RaycastHit[]
function Rigidbody:SweepTestAll(direction, maxDistance) end
---@param direction Vector3
---@return RaycastHit[]
function Rigidbody:SweepTestAll(direction) end

---@class RigidbodyConstraints
---@field None RigidbodyConstraints
---@field FreezePositionX RigidbodyConstraints
---@field FreezePositionY RigidbodyConstraints
---@field FreezePositionZ RigidbodyConstraints
---@field FreezeRotationX RigidbodyConstraints
---@field FreezeRotationY RigidbodyConstraints
---@field FreezeRotationZ RigidbodyConstraints
---@field FreezePosition RigidbodyConstraints
---@field FreezeRotation RigidbodyConstraints
---@field FreezeAll RigidbodyConstraints
RigidbodyConstraints = {}

---@class RigidbodyInterpolation
---@field None RigidbodyInterpolation
---@field Interpolate RigidbodyInterpolation
---@field Extrapolate RigidbodyInterpolation
RigidbodyInterpolation = {}

---@class RotationDriveMode
---@field XYAndZ RotationDriveMode
---@field Slerp RotationDriveMode
RotationDriveMode = {}

---@class SoftJointLimit
---@field limit number
---@field spring number
---@field damper number
---@field bounciness number
---@field contactDistance number
---@field bouncyness number
SoftJointLimit = {}

---@class SoftJointLimitSpring
---@field spring number
---@field damper number
SoftJointLimitSpring = {}

---@class SpherecastCommand
---@field origin Vector3
---@field radius number
---@field direction Vector3
---@field distance number
---@field layerMask number
SpherecastCommand = {}
---@param commands NativeArray_SpherecastCommand_
---@param results NativeArray_RaycastHit_
---@param minCommandsPerJob number
---@param dependsOn JobHandle
---@return JobHandle
function SpherecastCommand.ScheduleBatch(commands, results, minCommandsPerJob, dependsOn) end

---@class SphereCollider : Collider
---@field center Vector3
---@field radius number
SphereCollider = {}

---@class SpringJoint : Joint
---@field spring number
---@field damper number
---@field minDistance number
---@field maxDistance number
---@field tolerance number
SpringJoint = {}

---@class WheelFrictionCurve
---@field extremumSlip number
---@field extremumValue number
---@field asymptoteSlip number
---@field asymptoteValue number
---@field stiffness number
WheelFrictionCurve = {}

---@class AimConstraint : Behaviour
---@field weight number
---@field constraintActive boolean
---@field locked boolean
---@field rotationAtRest Vector3
---@field rotationOffset Vector3
---@field rotationAxis Axis
---@field aimVector Vector3
---@field upVector Vector3
---@field worldUpVector Vector3
---@field worldUpObject Transform
---@field worldUpType AimConstraint.WorldUpType
---@field sourceCount number
AimConstraint = {}
---@param sources List_ConstraintSource_
function AimConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function AimConstraint:SetSources(sources) end
---@param source ConstraintSource
---@return number
function AimConstraint:AddSource(source) end
---@param index number
function AimConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function AimConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function AimConstraint:SetSource(index, source) end

---@class AimConstraint.WorldUpType
---@field SceneUp AimConstraint.WorldUpType
---@field ObjectUp AimConstraint.WorldUpType
---@field ObjectRotationUp AimConstraint.WorldUpType
---@field Vector AimConstraint.WorldUpType
---@field None AimConstraint.WorldUpType
AimConstraint.WorldUpType = {}

---@class Animation : Behaviour
---@field clip AnimationClip
---@field playAutomatically boolean
---@field wrapMode WrapMode
---@field isPlaying boolean
---@field animatePhysics boolean
---@field animateOnlyIfVisible boolean
---@field cullingType AnimationCullingType
---@field localBounds Bounds
Animation = {}
function Animation:Stop() end
---@param name string
function Animation:Stop(name) end
function Animation:Rewind() end
---@param name string
function Animation:Rewind(name) end
function Animation:Sample() end
---@param name string
---@return boolean
function Animation:IsPlaying(name) end
---@return boolean
function Animation:Play() end
---@param mode PlayMode
---@return boolean
function Animation:Play(mode) end
---@param animation string
---@return boolean
function Animation:Play(animation) end
---@param animation string
---@param mode PlayMode
---@return boolean
function Animation:Play(animation, mode) end
---@param animation string
function Animation:CrossFade(animation) end
---@param animation string
---@param fadeLength number
function Animation:CrossFade(animation, fadeLength) end
---@param animation string
---@param fadeLength number
---@param mode PlayMode
function Animation:CrossFade(animation, fadeLength, mode) end
---@param animation string
function Animation:Blend(animation) end
---@param animation string
---@param targetWeight number
function Animation:Blend(animation, targetWeight) end
---@param animation string
---@param targetWeight number
---@param fadeLength number
function Animation:Blend(animation, targetWeight, fadeLength) end
---@param animation string
---@return AnimationState
function Animation:CrossFadeQueued(animation) end
---@param animation string
---@param fadeLength number
---@return AnimationState
function Animation:CrossFadeQueued(animation, fadeLength) end
---@param animation string
---@param fadeLength number
---@param queue QueueMode
---@return AnimationState
function Animation:CrossFadeQueued(animation, fadeLength, queue) end
---@param animation string
---@param fadeLength number
---@param queue QueueMode
---@param mode PlayMode
---@return AnimationState
function Animation:CrossFadeQueued(animation, fadeLength, queue, mode) end
---@param animation string
---@return AnimationState
function Animation:PlayQueued(animation) end
---@param animation string
---@param queue QueueMode
---@return AnimationState
function Animation:PlayQueued(animation, queue) end
---@param animation string
---@param queue QueueMode
---@param mode PlayMode
---@return AnimationState
function Animation:PlayQueued(animation, queue, mode) end
---@param clip AnimationClip
---@param newName string
function Animation:AddClip(clip, newName) end
---@param clip AnimationClip
---@param newName string
---@param firstFrame number
---@param lastFrame number
function Animation:AddClip(clip, newName, firstFrame, lastFrame) end
---@param clip AnimationClip
---@param newName string
---@param firstFrame number
---@param lastFrame number
---@param addLoopFrame boolean
function Animation:AddClip(clip, newName, firstFrame, lastFrame, addLoopFrame) end
---@param clip AnimationClip
function Animation:RemoveClip(clip) end
---@param clipName string
function Animation:RemoveClip(clipName) end
---@return number
function Animation:GetClipCount() end
---@param mode AnimationPlayMode
---@return boolean
function Animation:Play(mode) end
---@param animation string
---@param mode AnimationPlayMode
---@return boolean
function Animation:Play(animation, mode) end
---@param layer number
function Animation:SyncLayer(layer) end
---@return IEnumerator
function Animation:GetEnumerator() end
---@param name string
---@return AnimationClip
function Animation:GetClip(name) end

---@class AnimationBlendMode
---@field Blend AnimationBlendMode
---@field Additive AnimationBlendMode
AnimationBlendMode = {}

---@class AnimationClip : Motion
---@field length number
---@field frameRate number
---@field wrapMode WrapMode
---@field localBounds Bounds
---@field legacy boolean
---@field humanMotion boolean
---@field empty boolean
---@field hasGenericRootTransform boolean
---@field hasMotionFloatCurves boolean
---@field hasMotionCurves boolean
---@field hasRootCurves boolean
---@field events AnimationEvent[]
AnimationClip = {}
---@param go GameObject
---@param time number
function AnimationClip:SampleAnimation(go, time) end
---@param relativePath string
---@param type Type
---@param propertyName string
---@param curve AnimationCurve
function AnimationClip:SetCurve(relativePath, type, propertyName, curve) end
function AnimationClip:EnsureQuaternionContinuity() end
function AnimationClip:ClearCurves() end
---@param evt AnimationEvent
function AnimationClip:AddEvent(evt) end

---@class AnimationClipPair
---@field originalClip AnimationClip
---@field overrideClip AnimationClip
AnimationClipPair = {}

---@class AnimationClipPlayable
AnimationClipPlayable = {}
---@param graph PlayableGraph
---@param clip AnimationClip
---@return AnimationClipPlayable
function AnimationClipPlayable.Create(graph, clip) end
---@return PlayableHandle
function AnimationClipPlayable:GetHandle() end
---@param other AnimationClipPlayable
---@return boolean
function AnimationClipPlayable:Equals(other) end
---@return AnimationClip
function AnimationClipPlayable:GetAnimationClip() end
---@return boolean
function AnimationClipPlayable:GetApplyFootIK() end
---@param value boolean
function AnimationClipPlayable:SetApplyFootIK(value) end
---@return boolean
function AnimationClipPlayable:GetApplyPlayableIK() end
---@param value boolean
function AnimationClipPlayable:SetApplyPlayableIK(value) end

---@class AnimationCullingType
---@field AlwaysAnimate AnimationCullingType
---@field BasedOnRenderers AnimationCullingType
---@field BasedOnClipBounds AnimationCullingType
---@field BasedOnUserBounds AnimationCullingType
AnimationCullingType = {}

---@class AnimationEvent
---@field data string
---@field stringParameter string
---@field floatParameter number
---@field intParameter number
---@field objectReferenceParameter Object
---@field functionName string
---@field time number
---@field messageOptions SendMessageOptions
---@field isFiredByLegacy boolean
---@field isFiredByAnimator boolean
---@field animationState AnimationState
---@field animatorStateInfo AnimatorStateInfo
---@field animatorClipInfo AnimatorClipInfo
AnimationEvent = {}

---@class AnimationHumanStream
---@field isValid boolean
---@field humanScale number
---@field leftFootHeight number
---@field rightFootHeight number
---@field bodyLocalPosition Vector3
---@field bodyLocalRotation Quaternion
---@field bodyPosition Vector3
---@field bodyRotation Quaternion
---@field leftFootVelocity Vector3
---@field rightFootVelocity Vector3
AnimationHumanStream = {}
---@param muscle MuscleHandle
---@return number
function AnimationHumanStream:GetMuscle(muscle) end
---@param muscle MuscleHandle
---@param value number
function AnimationHumanStream:SetMuscle(muscle, value) end
function AnimationHumanStream:ResetToStancePose() end
---@param index AvatarIKGoal
---@return Vector3
function AnimationHumanStream:GetGoalPositionFromPose(index) end
---@param index AvatarIKGoal
---@return Quaternion
function AnimationHumanStream:GetGoalRotationFromPose(index) end
---@param index AvatarIKGoal
---@return Vector3
function AnimationHumanStream:GetGoalLocalPosition(index) end
---@param index AvatarIKGoal
---@param pos Vector3
function AnimationHumanStream:SetGoalLocalPosition(index, pos) end
---@param index AvatarIKGoal
---@return Quaternion
function AnimationHumanStream:GetGoalLocalRotation(index) end
---@param index AvatarIKGoal
---@param rot Quaternion
function AnimationHumanStream:SetGoalLocalRotation(index, rot) end
---@param index AvatarIKGoal
---@return Vector3
function AnimationHumanStream:GetGoalPosition(index) end
---@param index AvatarIKGoal
---@param pos Vector3
function AnimationHumanStream:SetGoalPosition(index, pos) end
---@param index AvatarIKGoal
---@return Quaternion
function AnimationHumanStream:GetGoalRotation(index) end
---@param index AvatarIKGoal
---@param rot Quaternion
function AnimationHumanStream:SetGoalRotation(index, rot) end
---@param index AvatarIKGoal
---@param value number
function AnimationHumanStream:SetGoalWeightPosition(index, value) end
---@param index AvatarIKGoal
---@param value number
function AnimationHumanStream:SetGoalWeightRotation(index, value) end
---@param index AvatarIKGoal
---@return number
function AnimationHumanStream:GetGoalWeightPosition(index) end
---@param index AvatarIKGoal
---@return number
function AnimationHumanStream:GetGoalWeightRotation(index) end
---@param index AvatarIKHint
---@return Vector3
function AnimationHumanStream:GetHintPosition(index) end
---@param index AvatarIKHint
---@param pos Vector3
function AnimationHumanStream:SetHintPosition(index, pos) end
---@param index AvatarIKHint
---@param value number
function AnimationHumanStream:SetHintWeightPosition(index, value) end
---@param index AvatarIKHint
---@return number
function AnimationHumanStream:GetHintWeightPosition(index) end
---@param lookAtPosition Vector3
function AnimationHumanStream:SetLookAtPosition(lookAtPosition) end
---@param weight number
function AnimationHumanStream:SetLookAtClampWeight(weight) end
---@param weight number
function AnimationHumanStream:SetLookAtBodyWeight(weight) end
---@param weight number
function AnimationHumanStream:SetLookAtHeadWeight(weight) end
---@param weight number
function AnimationHumanStream:SetLookAtEyesWeight(weight) end
function AnimationHumanStream:SolveIK() end

---@class AnimationLayerMixerPlayable
---@field Null AnimationLayerMixerPlayable
AnimationLayerMixerPlayable = {}
---@param graph PlayableGraph
---@param inputCount number
---@return AnimationLayerMixerPlayable
function AnimationLayerMixerPlayable.Create(graph, inputCount) end
---@return PlayableHandle
function AnimationLayerMixerPlayable:GetHandle() end
---@param other AnimationLayerMixerPlayable
---@return boolean
function AnimationLayerMixerPlayable:Equals(other) end
---@param layerIndex number
---@return boolean
function AnimationLayerMixerPlayable:IsLayerAdditive(layerIndex) end
---@param layerIndex number
---@param value boolean
function AnimationLayerMixerPlayable:SetLayerAdditive(layerIndex, value) end
---@param layerIndex number
---@param mask AvatarMask
function AnimationLayerMixerPlayable:SetLayerMaskFromAvatarMask(layerIndex, mask) end

---@class AnimationMixerPlayable
---@field Null AnimationMixerPlayable
AnimationMixerPlayable = {}
---@param graph PlayableGraph
---@param inputCount number
---@param normalizeWeights boolean
---@return AnimationMixerPlayable
function AnimationMixerPlayable.Create(graph, inputCount, normalizeWeights) end
---@return PlayableHandle
function AnimationMixerPlayable:GetHandle() end
---@param other AnimationMixerPlayable
---@return boolean
function AnimationMixerPlayable:Equals(other) end

---@class AnimationPlayableBinding
AnimationPlayableBinding = {}
---@param name string
---@param key Object
---@return PlayableBinding
function AnimationPlayableBinding.Create(name, key) end

---@class AnimationPlayableExtensions
AnimationPlayableExtensions = {}
---@param playable U
---@param clip AnimationClip
function AnimationPlayableExtensions.SetAnimatedProperties(playable, clip) end

---@class AnimationPlayableOutput
---@field Null AnimationPlayableOutput
AnimationPlayableOutput = {}
---@param graph PlayableGraph
---@param name string
---@param target Animator
---@return AnimationPlayableOutput
function AnimationPlayableOutput.Create(graph, name, target) end
---@return PlayableOutputHandle
function AnimationPlayableOutput:GetHandle() end
---@return Animator
function AnimationPlayableOutput:GetTarget() end
---@param value Animator
function AnimationPlayableOutput:SetTarget(value) end

---@class AnimationPlayableUtilities
AnimationPlayableUtilities = {}
---@param animator Animator
---@param playable Playable
---@param graph PlayableGraph
function AnimationPlayableUtilities.Play(animator, playable, graph) end
---@param animator Animator
---@param clip AnimationClip
---@return AnimationClipPlayable, PlayableGraph
function AnimationPlayableUtilities.PlayClip(animator, clip) end
---@param animator Animator
---@param inputCount number
---@return AnimationMixerPlayable, PlayableGraph
function AnimationPlayableUtilities.PlayMixer(animator, inputCount) end
---@param animator Animator
---@param inputCount number
---@return AnimationLayerMixerPlayable, PlayableGraph
function AnimationPlayableUtilities.PlayLayerMixer(animator, inputCount) end
---@param animator Animator
---@param controller RuntimeAnimatorController
---@return AnimatorControllerPlayable, PlayableGraph
function AnimationPlayableUtilities.PlayAnimatorController(animator, controller) end

---@class AnimationPlayMode
---@field Stop AnimationPlayMode
---@field Queue AnimationPlayMode
---@field Mix AnimationPlayMode
AnimationPlayMode = {}

---@class AnimationSceneHandleUtility
AnimationSceneHandleUtility = {}
---@param stream AnimationStream
---@param handles NativeArray_PropertySceneHandle_
---@param buffer NativeArray_number_
function AnimationSceneHandleUtility.ReadInts(stream, handles, buffer) end
---@param stream AnimationStream
---@param handles NativeArray_PropertySceneHandle_
---@param buffer NativeArray_number_
function AnimationSceneHandleUtility.ReadFloats(stream, handles, buffer) end

---@class AnimationScriptPlayable
---@field Null AnimationScriptPlayable
AnimationScriptPlayable = {}
---@param graph PlayableGraph
---@param jobData T
---@param inputCount number
---@return AnimationScriptPlayable
function AnimationScriptPlayable.Create(graph, jobData, inputCount) end
---@return PlayableHandle
function AnimationScriptPlayable:GetHandle() end
---@return T
function AnimationScriptPlayable:GetJobData() end
---@param jobData T
function AnimationScriptPlayable:SetJobData(jobData) end
---@param other AnimationScriptPlayable
---@return boolean
function AnimationScriptPlayable:Equals(other) end
---@param value boolean
function AnimationScriptPlayable:SetProcessInputs(value) end
---@return boolean
function AnimationScriptPlayable:GetProcessInputs() end

---@class AnimationState : TrackedReference
---@field enabled boolean
---@field weight number
---@field wrapMode WrapMode
---@field time number
---@field normalizedTime number
---@field speed number
---@field normalizedSpeed number
---@field length number
---@field layer number
---@field clip AnimationClip
---@field name string
---@field blendMode AnimationBlendMode
AnimationState = {}
---@param mix Transform
function AnimationState:AddMixingTransform(mix) end
---@param mix Transform
---@param recursive boolean
function AnimationState:AddMixingTransform(mix, recursive) end
---@param mix Transform
function AnimationState:RemoveMixingTransform(mix) end

---@class AnimationStream
---@field isValid boolean
---@field deltaTime number
---@field velocity Vector3
---@field angularVelocity Vector3
---@field rootMotionPosition Vector3
---@field rootMotionRotation Quaternion
---@field isHumanStream boolean
---@field inputStreamCount number
AnimationStream = {}
---@return AnimationHumanStream
function AnimationStream:AsHuman() end
---@param index number
---@return AnimationStream
function AnimationStream:GetInputStream(index) end
---@param index number
---@return number
function AnimationStream:GetInputWeight(index) end
---@param animationStream AnimationStream
function AnimationStream:CopyAnimationStreamMotion(animationStream) end

---@class AnimationStreamHandleUtility
AnimationStreamHandleUtility = {}
---@param stream AnimationStream
---@param handles NativeArray_PropertyStreamHandle_
---@param buffer NativeArray_number_
---@param useMask boolean
function AnimationStreamHandleUtility.WriteInts(stream, handles, buffer, useMask) end
---@param stream AnimationStream
---@param handles NativeArray_PropertyStreamHandle_
---@param buffer NativeArray_number_
---@param useMask boolean
function AnimationStreamHandleUtility.WriteFloats(stream, handles, buffer, useMask) end
---@param stream AnimationStream
---@param handles NativeArray_PropertyStreamHandle_
---@param buffer NativeArray_number_
function AnimationStreamHandleUtility.ReadInts(stream, handles, buffer) end
---@param stream AnimationStream
---@param handles NativeArray_PropertyStreamHandle_
---@param buffer NativeArray_number_
function AnimationStreamHandleUtility.ReadFloats(stream, handles, buffer) end

---@class Animator : Behaviour
---@field isOptimizable boolean
---@field isHuman boolean
---@field hasRootMotion boolean
---@field humanScale number
---@field isInitialized boolean
---@field deltaPosition Vector3
---@field deltaRotation Quaternion
---@field velocity Vector3
---@field angularVelocity Vector3
---@field rootPosition Vector3
---@field rootRotation Quaternion
---@field applyRootMotion boolean
---@field linearVelocityBlending boolean
---@field animatePhysics boolean
---@field updateMode AnimatorUpdateMode
---@field hasTransformHierarchy boolean
---@field gravityWeight number
---@field bodyPosition Vector3
---@field bodyRotation Quaternion
---@field stabilizeFeet boolean
---@field layerCount number
---@field parameters AnimatorControllerParameter[]
---@field parameterCount number
---@field feetPivotActive number
---@field pivotWeight number
---@field pivotPosition Vector3
---@field isMatchingTarget boolean
---@field speed number
---@field targetPosition Vector3
---@field targetRotation Quaternion
---@field cullingMode AnimatorCullingMode
---@field playbackTime number
---@field recorderStartTime number
---@field recorderStopTime number
---@field recorderMode AnimatorRecorderMode
---@field runtimeAnimatorController RuntimeAnimatorController
---@field hasBoundPlayables boolean
---@field avatar Avatar
---@field playableGraph PlayableGraph
---@field layersAffectMassCenter boolean
---@field leftFeetBottomHeight number
---@field rightFeetBottomHeight number
---@field logWarnings boolean
---@field fireEvents boolean
---@field keepAnimatorControllerStateOnDisable boolean
Animator = {}
---@param name string
---@return number
function Animator:GetFloat(name) end
---@param id number
---@return number
function Animator:GetFloat(id) end
---@param name string
---@param value number
function Animator:SetFloat(name, value) end
---@param name string
---@param value number
---@param dampTime number
---@param deltaTime number
function Animator:SetFloat(name, value, dampTime, deltaTime) end
---@param id number
---@param value number
function Animator:SetFloat(id, value) end
---@param id number
---@param value number
---@param dampTime number
---@param deltaTime number
function Animator:SetFloat(id, value, dampTime, deltaTime) end
---@param name string
---@return boolean
function Animator:GetBool(name) end
---@param id number
---@return boolean
function Animator:GetBool(id) end
---@param name string
---@param value boolean
function Animator:SetBool(name, value) end
---@param id number
---@param value boolean
function Animator:SetBool(id, value) end
---@param name string
---@return number
function Animator:GetInteger(name) end
---@param id number
---@return number
function Animator:GetInteger(id) end
---@param name string
---@param value number
function Animator:SetInteger(name, value) end
---@param id number
---@param value number
function Animator:SetInteger(id, value) end
---@param name string
function Animator:SetTrigger(name) end
---@param id number
function Animator:SetTrigger(id) end
---@param name string
function Animator:ResetTrigger(name) end
---@param id number
function Animator:ResetTrigger(id) end
---@param name string
---@return boolean
function Animator:IsParameterControlledByCurve(name) end
---@param id number
---@return boolean
function Animator:IsParameterControlledByCurve(id) end
---@param goal AvatarIKGoal
---@return Vector3
function Animator:GetIKPosition(goal) end
---@param goal AvatarIKGoal
---@param goalPosition Vector3
function Animator:SetIKPosition(goal, goalPosition) end
---@param goal AvatarIKGoal
---@return Quaternion
function Animator:GetIKRotation(goal) end
---@param goal AvatarIKGoal
---@param goalRotation Quaternion
function Animator:SetIKRotation(goal, goalRotation) end
---@param goal AvatarIKGoal
---@return number
function Animator:GetIKPositionWeight(goal) end
---@param goal AvatarIKGoal
---@param value number
function Animator:SetIKPositionWeight(goal, value) end
---@param goal AvatarIKGoal
---@return number
function Animator:GetIKRotationWeight(goal) end
---@param goal AvatarIKGoal
---@param value number
function Animator:SetIKRotationWeight(goal, value) end
---@param hint AvatarIKHint
---@return Vector3
function Animator:GetIKHintPosition(hint) end
---@param hint AvatarIKHint
---@param hintPosition Vector3
function Animator:SetIKHintPosition(hint, hintPosition) end
---@param hint AvatarIKHint
---@return number
function Animator:GetIKHintPositionWeight(hint) end
---@param hint AvatarIKHint
---@param value number
function Animator:SetIKHintPositionWeight(hint, value) end
---@param lookAtPosition Vector3
function Animator:SetLookAtPosition(lookAtPosition) end
---@param weight number
function Animator:SetLookAtWeight(weight) end
---@param weight number
---@param bodyWeight number
function Animator:SetLookAtWeight(weight, bodyWeight) end
---@param weight number
---@param bodyWeight number
---@param headWeight number
function Animator:SetLookAtWeight(weight, bodyWeight, headWeight) end
---@param weight number
---@param bodyWeight number
---@param headWeight number
---@param eyesWeight number
function Animator:SetLookAtWeight(weight, bodyWeight, headWeight, eyesWeight) end
---@param weight number
---@param bodyWeight number
---@param headWeight number
---@param eyesWeight number
---@param clampWeight number
function Animator:SetLookAtWeight(weight, bodyWeight, headWeight, eyesWeight, clampWeight) end
---@param humanBoneId HumanBodyBones
---@param rotation Quaternion
function Animator:SetBoneLocalRotation(humanBoneId, rotation) end
---@return T
function Animator:GetBehaviour() end
---@return T[]
function Animator:GetBehaviours() end
---@param fullPathHash number
---@param layerIndex number
---@return StateMachineBehaviour[]
function Animator:GetBehaviours(fullPathHash, layerIndex) end
---@param layerIndex number
---@return string
function Animator:GetLayerName(layerIndex) end
---@param layerName string
---@return number
function Animator:GetLayerIndex(layerName) end
---@param layerIndex number
---@return number
function Animator:GetLayerWeight(layerIndex) end
---@param layerIndex number
---@param weight number
function Animator:SetLayerWeight(layerIndex, weight) end
---@param layerIndex number
---@return AnimatorStateInfo
function Animator:GetCurrentAnimatorStateInfo(layerIndex) end
---@param layerIndex number
---@return AnimatorStateInfo
function Animator:GetNextAnimatorStateInfo(layerIndex) end
---@param layerIndex number
---@return AnimatorTransitionInfo
function Animator:GetAnimatorTransitionInfo(layerIndex) end
---@param layerIndex number
---@return number
function Animator:GetCurrentAnimatorClipInfoCount(layerIndex) end
---@param layerIndex number
---@return number
function Animator:GetNextAnimatorClipInfoCount(layerIndex) end
---@param layerIndex number
---@return AnimatorClipInfo[]
function Animator:GetCurrentAnimatorClipInfo(layerIndex) end
---@param layerIndex number
---@return AnimatorClipInfo[]
function Animator:GetNextAnimatorClipInfo(layerIndex) end
---@param layerIndex number
---@param clips List_AnimatorClipInfo_
function Animator:GetCurrentAnimatorClipInfo(layerIndex, clips) end
---@param layerIndex number
---@param clips List_AnimatorClipInfo_
function Animator:GetNextAnimatorClipInfo(layerIndex, clips) end
---@param layerIndex number
---@return boolean
function Animator:IsInTransition(layerIndex) end
---@param index number
---@return AnimatorControllerParameter
function Animator:GetParameter(index) end
---@param matchPosition Vector3
---@param matchRotation Quaternion
---@param targetBodyPart AvatarTarget
---@param weightMask MatchTargetWeightMask
---@param startNormalizedTime number
function Animator:MatchTarget(matchPosition, matchRotation, targetBodyPart, weightMask, startNormalizedTime) end
---@param matchPosition Vector3
---@param matchRotation Quaternion
---@param targetBodyPart AvatarTarget
---@param weightMask MatchTargetWeightMask
---@param startNormalizedTime number
---@param targetNormalizedTime number
function Animator:MatchTarget(matchPosition, matchRotation, targetBodyPart, weightMask, startNormalizedTime, targetNormalizedTime) end
---@param matchPosition Vector3
---@param matchRotation Quaternion
---@param targetBodyPart AvatarTarget
---@param weightMask MatchTargetWeightMask
---@param startNormalizedTime number
---@param targetNormalizedTime number
---@param completeMatch boolean
function Animator:MatchTarget(matchPosition, matchRotation, targetBodyPart, weightMask, startNormalizedTime, targetNormalizedTime, completeMatch) end
function Animator:InterruptMatchTarget() end
---@param completeMatch boolean
function Animator:InterruptMatchTarget(completeMatch) end
---@param normalizedTime number
function Animator:ForceStateNormalizedTime(normalizedTime) end
---@param stateName string
---@param fixedTransitionDuration number
function Animator:CrossFadeInFixedTime(stateName, fixedTransitionDuration) end
---@param stateName string
---@param fixedTransitionDuration number
---@param layer number
function Animator:CrossFadeInFixedTime(stateName, fixedTransitionDuration, layer) end
---@param stateName string
---@param fixedTransitionDuration number
---@param layer number
---@param fixedTimeOffset number
function Animator:CrossFadeInFixedTime(stateName, fixedTransitionDuration, layer, fixedTimeOffset) end
---@param stateName string
---@param fixedTransitionDuration number
---@param layer number
---@param fixedTimeOffset number
---@param normalizedTransitionTime number
function Animator:CrossFadeInFixedTime(stateName, fixedTransitionDuration, layer, fixedTimeOffset, normalizedTransitionTime) end
---@param stateHashName number
---@param fixedTransitionDuration number
---@param layer number
---@param fixedTimeOffset number
function Animator:CrossFadeInFixedTime(stateHashName, fixedTransitionDuration, layer, fixedTimeOffset) end
---@param stateHashName number
---@param fixedTransitionDuration number
---@param layer number
function Animator:CrossFadeInFixedTime(stateHashName, fixedTransitionDuration, layer) end
---@param stateHashName number
---@param fixedTransitionDuration number
function Animator:CrossFadeInFixedTime(stateHashName, fixedTransitionDuration) end
---@param stateHashName number
---@param fixedTransitionDuration number
---@param layer number
---@param fixedTimeOffset number
---@param normalizedTransitionTime number
function Animator:CrossFadeInFixedTime(stateHashName, fixedTransitionDuration, layer, fixedTimeOffset, normalizedTransitionTime) end
function Animator:WriteDefaultValues() end
---@param stateName string
---@param normalizedTransitionDuration number
---@param layer number
---@param normalizedTimeOffset number
function Animator:CrossFade(stateName, normalizedTransitionDuration, layer, normalizedTimeOffset) end
---@param stateName string
---@param normalizedTransitionDuration number
---@param layer number
function Animator:CrossFade(stateName, normalizedTransitionDuration, layer) end
---@param stateName string
---@param normalizedTransitionDuration number
function Animator:CrossFade(stateName, normalizedTransitionDuration) end
---@param stateName string
---@param normalizedTransitionDuration number
---@param layer number
---@param normalizedTimeOffset number
---@param normalizedTransitionTime number
function Animator:CrossFade(stateName, normalizedTransitionDuration, layer, normalizedTimeOffset, normalizedTransitionTime) end
---@param stateHashName number
---@param normalizedTransitionDuration number
---@param layer number
---@param normalizedTimeOffset number
---@param normalizedTransitionTime number
function Animator:CrossFade(stateHashName, normalizedTransitionDuration, layer, normalizedTimeOffset, normalizedTransitionTime) end
---@param stateHashName number
---@param normalizedTransitionDuration number
---@param layer number
---@param normalizedTimeOffset number
function Animator:CrossFade(stateHashName, normalizedTransitionDuration, layer, normalizedTimeOffset) end
---@param stateHashName number
---@param normalizedTransitionDuration number
---@param layer number
function Animator:CrossFade(stateHashName, normalizedTransitionDuration, layer) end
---@param stateHashName number
---@param normalizedTransitionDuration number
function Animator:CrossFade(stateHashName, normalizedTransitionDuration) end
---@param stateName string
---@param layer number
function Animator:PlayInFixedTime(stateName, layer) end
---@param stateName string
function Animator:PlayInFixedTime(stateName) end
---@param stateName string
---@param layer number
---@param fixedTime number
function Animator:PlayInFixedTime(stateName, layer, fixedTime) end
---@param stateNameHash number
---@param layer number
---@param fixedTime number
function Animator:PlayInFixedTime(stateNameHash, layer, fixedTime) end
---@param stateNameHash number
---@param layer number
function Animator:PlayInFixedTime(stateNameHash, layer) end
---@param stateNameHash number
function Animator:PlayInFixedTime(stateNameHash) end
---@param stateName string
---@param layer number
function Animator:Play(stateName, layer) end
---@param stateName string
function Animator:Play(stateName) end
---@param stateName string
---@param layer number
---@param normalizedTime number
function Animator:Play(stateName, layer, normalizedTime) end
---@param stateNameHash number
---@param layer number
---@param normalizedTime number
function Animator:Play(stateNameHash, layer, normalizedTime) end
---@param stateNameHash number
---@param layer number
function Animator:Play(stateNameHash, layer) end
---@param stateNameHash number
function Animator:Play(stateNameHash) end
---@param targetIndex AvatarTarget
---@param targetNormalizedTime number
function Animator:SetTarget(targetIndex, targetNormalizedTime) end
---@param transform Transform
---@return boolean
function Animator:IsControlled(transform) end
---@param humanBoneId HumanBodyBones
---@return Transform
function Animator:GetBoneTransform(humanBoneId) end
function Animator:StartPlayback() end
function Animator:StopPlayback() end
---@param frameCount number
function Animator:StartRecording(frameCount) end
function Animator:StopRecording() end
---@param layerIndex number
---@param stateID number
---@return boolean
function Animator:HasState(layerIndex, stateID) end
---@param name string
---@return number
function Animator.StringToHash(name) end
---@param deltaTime number
function Animator:Update(deltaTime) end
function Animator:Rebind() end
function Animator:ApplyBuiltinRootMotion() end
---@param name string
---@return Vector3
function Animator:GetVector(name) end
---@param id number
---@return Vector3
function Animator:GetVector(id) end
---@param name string
---@param value Vector3
function Animator:SetVector(name, value) end
---@param id number
---@param value Vector3
function Animator:SetVector(id, value) end
---@param name string
---@return Quaternion
function Animator:GetQuaternion(name) end
---@param id number
---@return Quaternion
function Animator:GetQuaternion(id) end
---@param name string
---@param value Quaternion
function Animator:SetQuaternion(name, value) end
---@param id number
---@param value Quaternion
function Animator:SetQuaternion(id, value) end

---@class AnimatorClipInfo
---@field clip AnimationClip
---@field weight number
AnimatorClipInfo = {}

---@class AnimatorControllerParameter
---@field name string
---@field nameHash number
---@field type AnimatorControllerParameterType
---@field defaultFloat number
---@field defaultInt number
---@field defaultBool boolean
AnimatorControllerParameter = {}
---@param o any
---@return boolean
function AnimatorControllerParameter:Equals(o) end
---@return number
function AnimatorControllerParameter:GetHashCode() end

---@class AnimatorControllerParameterType
---@field Float AnimatorControllerParameterType
---@field Int AnimatorControllerParameterType
---@field Bool AnimatorControllerParameterType
---@field Trigger AnimatorControllerParameterType
AnimatorControllerParameterType = {}

---@class AnimatorControllerPlayable
---@field Null AnimatorControllerPlayable
AnimatorControllerPlayable = {}
---@param graph PlayableGraph
---@param controller RuntimeAnimatorController
---@return AnimatorControllerPlayable
function AnimatorControllerPlayable.Create(graph, controller) end
---@return PlayableHandle
function AnimatorControllerPlayable:GetHandle() end
---@param handle PlayableHandle
function AnimatorControllerPlayable:SetHandle(handle) end
---@param other AnimatorControllerPlayable
---@return boolean
function AnimatorControllerPlayable:Equals(other) end
---@param name string
---@return number
function AnimatorControllerPlayable:GetFloat(name) end
---@param id number
---@return number
function AnimatorControllerPlayable:GetFloat(id) end
---@param name string
---@param value number
function AnimatorControllerPlayable:SetFloat(name, value) end
---@param id number
---@param value number
function AnimatorControllerPlayable:SetFloat(id, value) end
---@param name string
---@return boolean
function AnimatorControllerPlayable:GetBool(name) end
---@param id number
---@return boolean
function AnimatorControllerPlayable:GetBool(id) end
---@param name string
---@param value boolean
function AnimatorControllerPlayable:SetBool(name, value) end
---@param id number
---@param value boolean
function AnimatorControllerPlayable:SetBool(id, value) end
---@param name string
---@return number
function AnimatorControllerPlayable:GetInteger(name) end
---@param id number
---@return number
function AnimatorControllerPlayable:GetInteger(id) end
---@param name string
---@param value number
function AnimatorControllerPlayable:SetInteger(name, value) end
---@param id number
---@param value number
function AnimatorControllerPlayable:SetInteger(id, value) end
---@param name string
function AnimatorControllerPlayable:SetTrigger(name) end
---@param id number
function AnimatorControllerPlayable:SetTrigger(id) end
---@param name string
function AnimatorControllerPlayable:ResetTrigger(name) end
---@param id number
function AnimatorControllerPlayable:ResetTrigger(id) end
---@param name string
---@return boolean
function AnimatorControllerPlayable:IsParameterControlledByCurve(name) end
---@param id number
---@return boolean
function AnimatorControllerPlayable:IsParameterControlledByCurve(id) end
---@return number
function AnimatorControllerPlayable:GetLayerCount() end
---@param layerIndex number
---@return string
function AnimatorControllerPlayable:GetLayerName(layerIndex) end
---@param layerName string
---@return number
function AnimatorControllerPlayable:GetLayerIndex(layerName) end
---@param layerIndex number
---@return number
function AnimatorControllerPlayable:GetLayerWeight(layerIndex) end
---@param layerIndex number
---@param weight number
function AnimatorControllerPlayable:SetLayerWeight(layerIndex, weight) end
---@param layerIndex number
---@return AnimatorStateInfo
function AnimatorControllerPlayable:GetCurrentAnimatorStateInfo(layerIndex) end
---@param layerIndex number
---@return AnimatorStateInfo
function AnimatorControllerPlayable:GetNextAnimatorStateInfo(layerIndex) end
---@param layerIndex number
---@return AnimatorTransitionInfo
function AnimatorControllerPlayable:GetAnimatorTransitionInfo(layerIndex) end
---@param layerIndex number
---@return AnimatorClipInfo[]
function AnimatorControllerPlayable:GetCurrentAnimatorClipInfo(layerIndex) end
---@param layerIndex number
---@param clips List_AnimatorClipInfo_
function AnimatorControllerPlayable:GetCurrentAnimatorClipInfo(layerIndex, clips) end
---@param layerIndex number
---@param clips List_AnimatorClipInfo_
function AnimatorControllerPlayable:GetNextAnimatorClipInfo(layerIndex, clips) end
---@param layerIndex number
---@return number
function AnimatorControllerPlayable:GetCurrentAnimatorClipInfoCount(layerIndex) end
---@param layerIndex number
---@return number
function AnimatorControllerPlayable:GetNextAnimatorClipInfoCount(layerIndex) end
---@param layerIndex number
---@return AnimatorClipInfo[]
function AnimatorControllerPlayable:GetNextAnimatorClipInfo(layerIndex) end
---@param layerIndex number
---@return boolean
function AnimatorControllerPlayable:IsInTransition(layerIndex) end
---@return number
function AnimatorControllerPlayable:GetParameterCount() end
---@param index number
---@return AnimatorControllerParameter
function AnimatorControllerPlayable:GetParameter(index) end
---@param stateName string
---@param transitionDuration number
function AnimatorControllerPlayable:CrossFadeInFixedTime(stateName, transitionDuration) end
---@param stateName string
---@param transitionDuration number
---@param layer number
function AnimatorControllerPlayable:CrossFadeInFixedTime(stateName, transitionDuration, layer) end
---@param stateName string
---@param transitionDuration number
---@param layer number
---@param fixedTime number
function AnimatorControllerPlayable:CrossFadeInFixedTime(stateName, transitionDuration, layer, fixedTime) end
---@param stateNameHash number
---@param transitionDuration number
function AnimatorControllerPlayable:CrossFadeInFixedTime(stateNameHash, transitionDuration) end
---@param stateNameHash number
---@param transitionDuration number
---@param layer number
function AnimatorControllerPlayable:CrossFadeInFixedTime(stateNameHash, transitionDuration, layer) end
---@param stateNameHash number
---@param transitionDuration number
---@param layer number
---@param fixedTime number
function AnimatorControllerPlayable:CrossFadeInFixedTime(stateNameHash, transitionDuration, layer, fixedTime) end
---@param stateName string
---@param transitionDuration number
function AnimatorControllerPlayable:CrossFade(stateName, transitionDuration) end
---@param stateName string
---@param transitionDuration number
---@param layer number
function AnimatorControllerPlayable:CrossFade(stateName, transitionDuration, layer) end
---@param stateName string
---@param transitionDuration number
---@param layer number
---@param normalizedTime number
function AnimatorControllerPlayable:CrossFade(stateName, transitionDuration, layer, normalizedTime) end
---@param stateNameHash number
---@param transitionDuration number
function AnimatorControllerPlayable:CrossFade(stateNameHash, transitionDuration) end
---@param stateNameHash number
---@param transitionDuration number
---@param layer number
function AnimatorControllerPlayable:CrossFade(stateNameHash, transitionDuration, layer) end
---@param stateNameHash number
---@param transitionDuration number
---@param layer number
---@param normalizedTime number
function AnimatorControllerPlayable:CrossFade(stateNameHash, transitionDuration, layer, normalizedTime) end
---@param stateName string
function AnimatorControllerPlayable:PlayInFixedTime(stateName) end
---@param stateName string
---@param layer number
function AnimatorControllerPlayable:PlayInFixedTime(stateName, layer) end
---@param stateName string
---@param layer number
---@param fixedTime number
function AnimatorControllerPlayable:PlayInFixedTime(stateName, layer, fixedTime) end
---@param stateNameHash number
function AnimatorControllerPlayable:PlayInFixedTime(stateNameHash) end
---@param stateNameHash number
---@param layer number
function AnimatorControllerPlayable:PlayInFixedTime(stateNameHash, layer) end
---@param stateNameHash number
---@param layer number
---@param fixedTime number
function AnimatorControllerPlayable:PlayInFixedTime(stateNameHash, layer, fixedTime) end
---@param stateName string
function AnimatorControllerPlayable:Play(stateName) end
---@param stateName string
---@param layer number
function AnimatorControllerPlayable:Play(stateName, layer) end
---@param stateName string
---@param layer number
---@param normalizedTime number
function AnimatorControllerPlayable:Play(stateName, layer, normalizedTime) end
---@param stateNameHash number
function AnimatorControllerPlayable:Play(stateNameHash) end
---@param stateNameHash number
---@param layer number
function AnimatorControllerPlayable:Play(stateNameHash, layer) end
---@param stateNameHash number
---@param layer number
---@param normalizedTime number
function AnimatorControllerPlayable:Play(stateNameHash, layer, normalizedTime) end
---@param layerIndex number
---@param stateID number
---@return boolean
function AnimatorControllerPlayable:HasState(layerIndex, stateID) end

---@class AnimatorCullingMode
---@field AlwaysAnimate AnimatorCullingMode
---@field CullUpdateTransforms AnimatorCullingMode
---@field CullCompletely AnimatorCullingMode
AnimatorCullingMode = {}

---@class AnimatorJobExtensions
AnimatorJobExtensions = {}
---@param animator Animator
---@param jobHandle JobHandle
function AnimatorJobExtensions.AddJobDependency(animator, jobHandle) end
---@param animator Animator
---@param transform Transform
---@return TransformStreamHandle
function AnimatorJobExtensions.BindStreamTransform(animator, transform) end
---@param animator Animator
---@param transform Transform
---@param type Type
---@param property string
---@return PropertyStreamHandle
function AnimatorJobExtensions.BindStreamProperty(animator, transform, type, property) end
---@param animator Animator
---@param property string
---@param type CustomStreamPropertyType
---@return PropertyStreamHandle
function AnimatorJobExtensions.BindCustomStreamProperty(animator, property, type) end
---@param animator Animator
---@param transform Transform
---@param type Type
---@param property string
---@param isObjectReference boolean
---@return PropertyStreamHandle
function AnimatorJobExtensions.BindStreamProperty(animator, transform, type, property, isObjectReference) end
---@param animator Animator
---@param transform Transform
---@return TransformSceneHandle
function AnimatorJobExtensions.BindSceneTransform(animator, transform) end
---@param animator Animator
---@param transform Transform
---@param type Type
---@param property string
---@return PropertySceneHandle
function AnimatorJobExtensions.BindSceneProperty(animator, transform, type, property) end
---@param animator Animator
---@param transform Transform
---@param type Type
---@param property string
---@param isObjectReference boolean
---@return PropertySceneHandle
function AnimatorJobExtensions.BindSceneProperty(animator, transform, type, property, isObjectReference) end
---@param animator Animator
---@param stream AnimationStream
---@return boolean
function AnimatorJobExtensions.OpenAnimationStream(animator, stream) end
---@param animator Animator
---@param stream AnimationStream
function AnimatorJobExtensions.CloseAnimationStream(animator, stream) end
---@param animator Animator
function AnimatorJobExtensions.ResolveAllStreamHandles(animator) end
---@param animator Animator
function AnimatorJobExtensions.ResolveAllSceneHandles(animator) end

---@class AnimatorOverrideController : RuntimeAnimatorController
---@field runtimeAnimatorController RuntimeAnimatorController
---@field overridesCount number
---@field clips AnimationClipPair[]
AnimatorOverrideController = {}
---@param overrides List_KeyValuePair_AnimationClip__AnimationClip__
function AnimatorOverrideController:GetOverrides(overrides) end
---@param overrides IList_KeyValuePair_AnimationClip__AnimationClip__
function AnimatorOverrideController:ApplyOverrides(overrides) end

---@class AnimatorRecorderMode
---@field Offline AnimatorRecorderMode
---@field Playback AnimatorRecorderMode
---@field Record AnimatorRecorderMode
AnimatorRecorderMode = {}

---@class AnimatorStateInfo
---@field fullPathHash number
---@field nameHash number
---@field shortNameHash number
---@field normalizedTime number
---@field length number
---@field speed number
---@field speedMultiplier number
---@field tagHash number
---@field loop boolean
AnimatorStateInfo = {}
---@param name string
---@return boolean
function AnimatorStateInfo:IsName(name) end
---@param tag string
---@return boolean
function AnimatorStateInfo:IsTag(tag) end

---@class AnimatorTransitionInfo
---@field fullPathHash number
---@field nameHash number
---@field userNameHash number
---@field durationUnit DurationUnit
---@field duration number
---@field normalizedTime number
---@field anyState boolean
AnimatorTransitionInfo = {}
---@param name string
---@return boolean
function AnimatorTransitionInfo:IsName(name) end
---@param name string
---@return boolean
function AnimatorTransitionInfo:IsUserName(name) end

---@class AnimatorUpdateMode
---@field Normal AnimatorUpdateMode
---@field AnimatePhysics AnimatorUpdateMode
---@field UnscaledTime AnimatorUpdateMode
AnimatorUpdateMode = {}

---@class AnimatorUtility
AnimatorUtility = {}
---@param go GameObject
---@param exposedTransforms string[]
function AnimatorUtility.OptimizeTransformHierarchy(go, exposedTransforms) end
---@param go GameObject
function AnimatorUtility.DeoptimizeTransformHierarchy(go) end

---@class ArmDof
---@field ShoulderDownUp ArmDof
---@field ShoulderFrontBack ArmDof
---@field ArmDownUp ArmDof
---@field ArmFrontBack ArmDof
---@field ArmRollInOut ArmDof
---@field ForeArmCloseOpen ArmDof
---@field ForeArmRollInOut ArmDof
---@field HandDownUp ArmDof
---@field HandInOut ArmDof
---@field LastArmDof ArmDof
ArmDof = {}

---@class Avatar : Object
---@field isValid boolean
---@field isHuman boolean
---@field humanDescription HumanDescription
Avatar = {}

---@class AvatarBuilder
AvatarBuilder = {}
---@param go GameObject
---@param humanDescription HumanDescription
---@return Avatar
function AvatarBuilder.BuildHumanAvatar(go, humanDescription) end
---@param go GameObject
---@param rootMotionTransformName string
---@return Avatar
function AvatarBuilder.BuildGenericAvatar(go, rootMotionTransformName) end

---@class AvatarIKGoal
---@field LeftFoot AvatarIKGoal
---@field RightFoot AvatarIKGoal
---@field LeftHand AvatarIKGoal
---@field RightHand AvatarIKGoal
AvatarIKGoal = {}

---@class AvatarIKHint
---@field LeftKnee AvatarIKHint
---@field RightKnee AvatarIKHint
---@field LeftElbow AvatarIKHint
---@field RightElbow AvatarIKHint
AvatarIKHint = {}

---@class AvatarMask : Object
---@field humanoidBodyPartCount number
---@field transformCount number
AvatarMask = {}
---@param index AvatarMaskBodyPart
---@return boolean
function AvatarMask:GetHumanoidBodyPartActive(index) end
---@param index AvatarMaskBodyPart
---@param value boolean
function AvatarMask:SetHumanoidBodyPartActive(index, value) end
---@param transform Transform
function AvatarMask:AddTransformPath(transform) end
---@param transform Transform
---@param recursive boolean
function AvatarMask:AddTransformPath(transform, recursive) end
---@param transform Transform
function AvatarMask:RemoveTransformPath(transform) end
---@param transform Transform
---@param recursive boolean
function AvatarMask:RemoveTransformPath(transform, recursive) end
---@param index number
---@return string
function AvatarMask:GetTransformPath(index) end
---@param index number
---@param path string
function AvatarMask:SetTransformPath(index, path) end
---@param index number
---@return boolean
function AvatarMask:GetTransformActive(index) end
---@param index number
---@param value boolean
function AvatarMask:SetTransformActive(index, value) end

---@class AvatarMaskBodyPart
---@field Root AvatarMaskBodyPart
---@field Body AvatarMaskBodyPart
---@field Head AvatarMaskBodyPart
---@field LeftLeg AvatarMaskBodyPart
---@field RightLeg AvatarMaskBodyPart
---@field LeftArm AvatarMaskBodyPart
---@field RightArm AvatarMaskBodyPart
---@field LeftFingers AvatarMaskBodyPart
---@field RightFingers AvatarMaskBodyPart
---@field LeftFootIK AvatarMaskBodyPart
---@field RightFootIK AvatarMaskBodyPart
---@field LeftHandIK AvatarMaskBodyPart
---@field RightHandIK AvatarMaskBodyPart
---@field LastBodyPart AvatarMaskBodyPart
AvatarMaskBodyPart = {}

---@class AvatarTarget
---@field Root AvatarTarget
---@field Body AvatarTarget
---@field LeftFoot AvatarTarget
---@field RightFoot AvatarTarget
---@field LeftHand AvatarTarget
---@field RightHand AvatarTarget
AvatarTarget = {}

---@class Axis
---@field None Axis
---@field X Axis
---@field Y Axis
---@field Z Axis
Axis = {}

---@class BodyDof
---@field SpineFrontBack BodyDof
---@field SpineLeftRight BodyDof
---@field SpineRollLeftRight BodyDof
---@field ChestFrontBack BodyDof
---@field ChestLeftRight BodyDof
---@field ChestRollLeftRight BodyDof
---@field UpperChestFrontBack BodyDof
---@field UpperChestLeftRight BodyDof
---@field UpperChestRollLeftRight BodyDof
---@field LastBodyDof BodyDof
BodyDof = {}

---@class ConstraintSource
---@field sourceTransform Transform
---@field weight number
ConstraintSource = {}

---@class CustomStreamPropertyType
---@field Float CustomStreamPropertyType
---@field Bool CustomStreamPropertyType
---@field Int CustomStreamPropertyType
CustomStreamPropertyType = {}

---@class DurationUnit
---@field Fixed DurationUnit
---@field Normalized DurationUnit
DurationUnit = {}

---@class FingerDof
---@field ProximalDownUp FingerDof
---@field ProximalInOut FingerDof
---@field IntermediateCloseOpen FingerDof
---@field DistalCloseOpen FingerDof
---@field LastFingerDof FingerDof
FingerDof = {}

---@class HeadDof
---@field NeckFrontBack HeadDof
---@field NeckLeftRight HeadDof
---@field NeckRollLeftRight HeadDof
---@field HeadFrontBack HeadDof
---@field HeadLeftRight HeadDof
---@field HeadRollLeftRight HeadDof
---@field LeftEyeDownUp HeadDof
---@field LeftEyeInOut HeadDof
---@field RightEyeDownUp HeadDof
---@field RightEyeInOut HeadDof
---@field JawDownUp HeadDof
---@field JawLeftRight HeadDof
---@field LastHeadDof HeadDof
HeadDof = {}

---@class HumanBodyBones
---@field Hips HumanBodyBones
---@field LeftUpperLeg HumanBodyBones
---@field RightUpperLeg HumanBodyBones
---@field LeftLowerLeg HumanBodyBones
---@field RightLowerLeg HumanBodyBones
---@field LeftFoot HumanBodyBones
---@field RightFoot HumanBodyBones
---@field Spine HumanBodyBones
---@field Chest HumanBodyBones
---@field UpperChest HumanBodyBones
---@field Neck HumanBodyBones
---@field Head HumanBodyBones
---@field LeftShoulder HumanBodyBones
---@field RightShoulder HumanBodyBones
---@field LeftUpperArm HumanBodyBones
---@field RightUpperArm HumanBodyBones
---@field LeftLowerArm HumanBodyBones
---@field RightLowerArm HumanBodyBones
---@field LeftHand HumanBodyBones
---@field RightHand HumanBodyBones
---@field LeftToes HumanBodyBones
---@field RightToes HumanBodyBones
---@field LeftEye HumanBodyBones
---@field RightEye HumanBodyBones
---@field Jaw HumanBodyBones
---@field LeftThumbProximal HumanBodyBones
---@field LeftThumbIntermediate HumanBodyBones
---@field LeftThumbDistal HumanBodyBones
---@field LeftIndexProximal HumanBodyBones
---@field LeftIndexIntermediate HumanBodyBones
---@field LeftIndexDistal HumanBodyBones
---@field LeftMiddleProximal HumanBodyBones
---@field LeftMiddleIntermediate HumanBodyBones
---@field LeftMiddleDistal HumanBodyBones
---@field LeftRingProximal HumanBodyBones
---@field LeftRingIntermediate HumanBodyBones
---@field LeftRingDistal HumanBodyBones
---@field LeftLittleProximal HumanBodyBones
---@field LeftLittleIntermediate HumanBodyBones
---@field LeftLittleDistal HumanBodyBones
---@field RightThumbProximal HumanBodyBones
---@field RightThumbIntermediate HumanBodyBones
---@field RightThumbDistal HumanBodyBones
---@field RightIndexProximal HumanBodyBones
---@field RightIndexIntermediate HumanBodyBones
---@field RightIndexDistal HumanBodyBones
---@field RightMiddleProximal HumanBodyBones
---@field RightMiddleIntermediate HumanBodyBones
---@field RightMiddleDistal HumanBodyBones
---@field RightRingProximal HumanBodyBones
---@field RightRingIntermediate HumanBodyBones
---@field RightRingDistal HumanBodyBones
---@field RightLittleProximal HumanBodyBones
---@field RightLittleIntermediate HumanBodyBones
---@field RightLittleDistal HumanBodyBones
---@field LastBone HumanBodyBones
HumanBodyBones = {}

---@class HumanBone
---@field limit HumanLimit
---@field boneName string
---@field humanName string
HumanBone = {}

---@class HumanDescription
---@field human HumanBone[]
---@field skeleton SkeletonBone[]
---@field upperArmTwist number
---@field lowerArmTwist number
---@field upperLegTwist number
---@field lowerLegTwist number
---@field armStretch number
---@field legStretch number
---@field feetSpacing number
---@field hasTranslationDoF boolean
HumanDescription = {}

---@class HumanLimit
---@field useDefaultValues boolean
---@field min Vector3
---@field max Vector3
---@field center Vector3
---@field axisLength number
HumanLimit = {}

---@class HumanPartDof
---@field Body HumanPartDof
---@field Head HumanPartDof
---@field LeftLeg HumanPartDof
---@field RightLeg HumanPartDof
---@field LeftArm HumanPartDof
---@field RightArm HumanPartDof
---@field LeftThumb HumanPartDof
---@field LeftIndex HumanPartDof
---@field LeftMiddle HumanPartDof
---@field LeftRing HumanPartDof
---@field LeftLittle HumanPartDof
---@field RightThumb HumanPartDof
---@field RightIndex HumanPartDof
---@field RightMiddle HumanPartDof
---@field RightRing HumanPartDof
---@field RightLittle HumanPartDof
---@field LastHumanPartDof HumanPartDof
HumanPartDof = {}

---@class HumanPose
---@field bodyPosition Vector3
---@field bodyRotation Quaternion
---@field muscles number[]
HumanPose = {}

---@class HumanPoseHandler
HumanPoseHandler = {}
function HumanPoseHandler:Dispose() end
---@param humanPose HumanPose
function HumanPoseHandler:GetHumanPose(humanPose) end
---@param humanPose HumanPose
function HumanPoseHandler:SetHumanPose(humanPose) end
---@param humanPose HumanPose
function HumanPoseHandler:GetInternalHumanPose(humanPose) end
---@param humanPose HumanPose
function HumanPoseHandler:SetInternalHumanPose(humanPose) end
---@param avatarPose NativeArray_number_
function HumanPoseHandler:GetInternalAvatarPose(avatarPose) end
---@param avatarPose NativeArray_number_
function HumanPoseHandler:SetInternalAvatarPose(avatarPose) end

---@class HumanTrait
---@field MuscleCount number
---@field MuscleName string[]
---@field BoneCount number
---@field BoneName string[]
---@field RequiredBoneCount number
HumanTrait = {}
---@param i number
---@param dofIndex number
---@return number
function HumanTrait.MuscleFromBone(i, dofIndex) end
---@param i number
---@return number
function HumanTrait.BoneFromMuscle(i) end
---@param i number
---@return boolean
function HumanTrait.RequiredBone(i) end
---@param i number
---@return number
function HumanTrait.GetMuscleDefaultMin(i) end
---@param i number
---@return number
function HumanTrait.GetMuscleDefaultMax(i) end
---@param i number
---@return number
function HumanTrait.GetBoneDefaultHierarchyMass(i) end
---@param i number
---@return number
function HumanTrait.GetParentBone(i) end

---@class IAnimationClipSource
IAnimationClipSource = {}
---@param results List_AnimationClip_
function IAnimationClipSource:GetAnimationClips(results) end

---@class IAnimationJob
IAnimationJob = {}
---@param stream AnimationStream
function IAnimationJob:ProcessAnimation(stream) end
---@param stream AnimationStream
function IAnimationJob:ProcessRootMotion(stream) end

---@class IAnimationJobPlayable
IAnimationJobPlayable = {}
---@return T
function IAnimationJobPlayable:GetJobData() end
---@param jobData T
function IAnimationJobPlayable:SetJobData(jobData) end

---@class IAnimationWindowPreview
IAnimationWindowPreview = {}
function IAnimationWindowPreview:StartPreview() end
function IAnimationWindowPreview:StopPreview() end
---@param graph PlayableGraph
function IAnimationWindowPreview:UpdatePreviewGraph(graph) end
---@param graph PlayableGraph
---@param inputPlayable Playable
---@return Playable
function IAnimationWindowPreview:BuildPreviewGraph(graph, inputPlayable) end

---@class IConstraint
---@field weight number
---@field constraintActive boolean
---@field locked boolean
---@field sourceCount number
IConstraint = {}
---@param source ConstraintSource
---@return number
function IConstraint:AddSource(source) end
---@param index number
function IConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function IConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function IConstraint:SetSource(index, source) end
---@param sources List_ConstraintSource_
function IConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function IConstraint:SetSources(sources) end

---@class LegDof
---@field UpperLegFrontBack LegDof
---@field UpperLegInOut LegDof
---@field UpperLegRollInOut LegDof
---@field LegCloseOpen LegDof
---@field LegRollInOut LegDof
---@field FootCloseOpen LegDof
---@field FootInOut LegDof
---@field ToesUpDown LegDof
---@field LastLegDof LegDof
LegDof = {}

---@class LookAtConstraint : Behaviour
---@field weight number
---@field roll number
---@field constraintActive boolean
---@field locked boolean
---@field rotationAtRest Vector3
---@field rotationOffset Vector3
---@field worldUpObject Transform
---@field useUpObject boolean
---@field sourceCount number
LookAtConstraint = {}
---@param sources List_ConstraintSource_
function LookAtConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function LookAtConstraint:SetSources(sources) end
---@param source ConstraintSource
---@return number
function LookAtConstraint:AddSource(source) end
---@param index number
function LookAtConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function LookAtConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function LookAtConstraint:SetSource(index, source) end

---@class MatchTargetWeightMask
---@field positionXYZWeight Vector3
---@field rotationWeight number
MatchTargetWeightMask = {}

---@class Motion : Object
---@field averageDuration number
---@field averageAngularSpeed number
---@field averageSpeed Vector3
---@field apparentSpeed number
---@field isLooping boolean
---@field legacy boolean
---@field isHumanMotion boolean
---@field isAnimatorMotion boolean
Motion = {}
---@param val boolean
---@return boolean
function Motion:ValidateIfRetargetable(val) end

---@class MuscleHandle
---@field humanPartDof HumanPartDof
---@field dof number
---@field name string
---@field muscleHandleCount number
MuscleHandle = {}
---@return MuscleHandle[]
function MuscleHandle.GetMuscleHandles() end

---@class ParentConstraint : Behaviour
---@field weight number
---@field constraintActive boolean
---@field locked boolean
---@field sourceCount number
---@field translationAtRest Vector3
---@field rotationAtRest Vector3
---@field translationOffsets Vector3[]
---@field rotationOffsets Vector3[]
---@field translationAxis Axis
---@field rotationAxis Axis
ParentConstraint = {}
---@param index number
---@return Vector3
function ParentConstraint:GetTranslationOffset(index) end
---@param index number
---@param value Vector3
function ParentConstraint:SetTranslationOffset(index, value) end
---@param index number
---@return Vector3
function ParentConstraint:GetRotationOffset(index) end
---@param index number
---@param value Vector3
function ParentConstraint:SetRotationOffset(index, value) end
---@param sources List_ConstraintSource_
function ParentConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function ParentConstraint:SetSources(sources) end
---@param source ConstraintSource
---@return number
function ParentConstraint:AddSource(source) end
---@param index number
function ParentConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function ParentConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function ParentConstraint:SetSource(index, source) end

---@class PlayMode
---@field StopSameLayer PlayMode
---@field StopAll PlayMode
PlayMode = {}

---@class PositionConstraint : Behaviour
---@field weight number
---@field translationAtRest Vector3
---@field translationOffset Vector3
---@field translationAxis Axis
---@field constraintActive boolean
---@field locked boolean
---@field sourceCount number
PositionConstraint = {}
---@param sources List_ConstraintSource_
function PositionConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function PositionConstraint:SetSources(sources) end
---@param source ConstraintSource
---@return number
function PositionConstraint:AddSource(source) end
---@param index number
function PositionConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function PositionConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function PositionConstraint:SetSource(index, source) end

---@class PropertySceneHandle
PropertySceneHandle = {}
---@param stream AnimationStream
---@return boolean
function PropertySceneHandle:IsValid(stream) end
---@param stream AnimationStream
function PropertySceneHandle:Resolve(stream) end
---@param stream AnimationStream
---@return boolean
function PropertySceneHandle:IsResolved(stream) end
---@param stream AnimationStream
---@return number
function PropertySceneHandle:GetFloat(stream) end
---@param stream AnimationStream
---@param value number
function PropertySceneHandle:SetFloat(stream, value) end
---@param stream AnimationStream
---@return number
function PropertySceneHandle:GetInt(stream) end
---@param stream AnimationStream
---@param value number
function PropertySceneHandle:SetInt(stream, value) end
---@param stream AnimationStream
---@return boolean
function PropertySceneHandle:GetBool(stream) end
---@param stream AnimationStream
---@param value boolean
function PropertySceneHandle:SetBool(stream, value) end

---@class PropertyStreamHandle
PropertyStreamHandle = {}
---@param stream AnimationStream
---@return boolean
function PropertyStreamHandle:IsValid(stream) end
---@param stream AnimationStream
function PropertyStreamHandle:Resolve(stream) end
---@param stream AnimationStream
---@return boolean
function PropertyStreamHandle:IsResolved(stream) end
---@param stream AnimationStream
---@return number
function PropertyStreamHandle:GetFloat(stream) end
---@param stream AnimationStream
---@param value number
function PropertyStreamHandle:SetFloat(stream, value) end
---@param stream AnimationStream
---@return number
function PropertyStreamHandle:GetInt(stream) end
---@param stream AnimationStream
---@param value number
function PropertyStreamHandle:SetInt(stream, value) end
---@param stream AnimationStream
---@return boolean
function PropertyStreamHandle:GetBool(stream) end
---@param stream AnimationStream
---@param value boolean
function PropertyStreamHandle:SetBool(stream, value) end
---@param stream AnimationStream
---@return boolean
function PropertyStreamHandle:GetReadMask(stream) end

---@class QueueMode
---@field CompleteOthers QueueMode
---@field PlayNow QueueMode
QueueMode = {}

---@class RotationConstraint : Behaviour
---@field weight number
---@field rotationAtRest Vector3
---@field rotationOffset Vector3
---@field rotationAxis Axis
---@field constraintActive boolean
---@field locked boolean
---@field sourceCount number
RotationConstraint = {}
---@param sources List_ConstraintSource_
function RotationConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function RotationConstraint:SetSources(sources) end
---@param source ConstraintSource
---@return number
function RotationConstraint:AddSource(source) end
---@param index number
function RotationConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function RotationConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function RotationConstraint:SetSource(index, source) end

---@class RuntimeAnimatorController : Object
---@field animationClips AnimationClip[]
RuntimeAnimatorController = {}

---@class ScaleConstraint : Behaviour
---@field weight number
---@field scaleAtRest Vector3
---@field scaleOffset Vector3
---@field scalingAxis Axis
---@field constraintActive boolean
---@field locked boolean
---@field sourceCount number
ScaleConstraint = {}
---@param sources List_ConstraintSource_
function ScaleConstraint:GetSources(sources) end
---@param sources List_ConstraintSource_
function ScaleConstraint:SetSources(sources) end
---@param source ConstraintSource
---@return number
function ScaleConstraint:AddSource(source) end
---@param index number
function ScaleConstraint:RemoveSource(index) end
---@param index number
---@return ConstraintSource
function ScaleConstraint:GetSource(index) end
---@param index number
---@param source ConstraintSource
function ScaleConstraint:SetSource(index, source) end

---@class SkeletonBone
---@field name string
---@field position Vector3
---@field rotation Quaternion
---@field scale Vector3
---@field transformModified number
SkeletonBone = {}

---@class StateMachineBehaviour : ScriptableObject
StateMachineBehaviour = {}
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
function StateMachineBehaviour:OnStateEnter(animator, stateInfo, layerIndex) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
function StateMachineBehaviour:OnStateUpdate(animator, stateInfo, layerIndex) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
function StateMachineBehaviour:OnStateExit(animator, stateInfo, layerIndex) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
function StateMachineBehaviour:OnStateMove(animator, stateInfo, layerIndex) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
function StateMachineBehaviour:OnStateIK(animator, stateInfo, layerIndex) end
---@param animator Animator
---@param stateMachinePathHash number
function StateMachineBehaviour:OnStateMachineEnter(animator, stateMachinePathHash) end
---@param animator Animator
---@param stateMachinePathHash number
function StateMachineBehaviour:OnStateMachineExit(animator, stateMachinePathHash) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateEnter(animator, stateInfo, layerIndex, controller) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateUpdate(animator, stateInfo, layerIndex, controller) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateExit(animator, stateInfo, layerIndex, controller) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateMove(animator, stateInfo, layerIndex, controller) end
---@param animator Animator
---@param stateInfo AnimatorStateInfo
---@param layerIndex number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateIK(animator, stateInfo, layerIndex, controller) end
---@param animator Animator
---@param stateMachinePathHash number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateMachineEnter(animator, stateMachinePathHash, controller) end
---@param animator Animator
---@param stateMachinePathHash number
---@param controller AnimatorControllerPlayable
function StateMachineBehaviour:OnStateMachineExit(animator, stateMachinePathHash, controller) end

---@class TransformSceneHandle
TransformSceneHandle = {}
---@param stream AnimationStream
---@return boolean
function TransformSceneHandle:IsValid(stream) end
---@param stream AnimationStream
---@return Vector3
function TransformSceneHandle:GetPosition(stream) end
---@param stream AnimationStream
---@param position Vector3
function TransformSceneHandle:SetPosition(stream, position) end
---@param stream AnimationStream
---@return Vector3
function TransformSceneHandle:GetLocalPosition(stream) end
---@param stream AnimationStream
---@param position Vector3
function TransformSceneHandle:SetLocalPosition(stream, position) end
---@param stream AnimationStream
---@return Quaternion
function TransformSceneHandle:GetRotation(stream) end
---@param stream AnimationStream
---@param rotation Quaternion
function TransformSceneHandle:SetRotation(stream, rotation) end
---@param stream AnimationStream
---@return Quaternion
function TransformSceneHandle:GetLocalRotation(stream) end
---@param stream AnimationStream
---@param rotation Quaternion
function TransformSceneHandle:SetLocalRotation(stream, rotation) end
---@param stream AnimationStream
---@return Vector3
function TransformSceneHandle:GetLocalScale(stream) end
---@param stream AnimationStream
---@return Vector3, Quaternion, Vector3
function TransformSceneHandle:GetLocalTRS(stream) end
---@param stream AnimationStream
---@return Vector3, Quaternion
function TransformSceneHandle:GetGlobalTR(stream) end
---@param stream AnimationStream
---@param scale Vector3
function TransformSceneHandle:SetLocalScale(stream, scale) end

---@class TransformStreamHandle
TransformStreamHandle = {}
---@param stream AnimationStream
---@return boolean
function TransformStreamHandle:IsValid(stream) end
---@param stream AnimationStream
function TransformStreamHandle:Resolve(stream) end
---@param stream AnimationStream
---@return boolean
function TransformStreamHandle:IsResolved(stream) end
---@param stream AnimationStream
---@return Vector3
function TransformStreamHandle:GetPosition(stream) end
---@param stream AnimationStream
---@param position Vector3
function TransformStreamHandle:SetPosition(stream, position) end
---@param stream AnimationStream
---@return Quaternion
function TransformStreamHandle:GetRotation(stream) end
---@param stream AnimationStream
---@param rotation Quaternion
function TransformStreamHandle:SetRotation(stream, rotation) end
---@param stream AnimationStream
---@return Vector3
function TransformStreamHandle:GetLocalPosition(stream) end
---@param stream AnimationStream
---@param position Vector3
function TransformStreamHandle:SetLocalPosition(stream, position) end
---@param stream AnimationStream
---@return Quaternion
function TransformStreamHandle:GetLocalRotation(stream) end
---@param stream AnimationStream
---@param rotation Quaternion
function TransformStreamHandle:SetLocalRotation(stream, rotation) end
---@param stream AnimationStream
---@return Vector3
function TransformStreamHandle:GetLocalScale(stream) end
---@param stream AnimationStream
---@param scale Vector3
function TransformStreamHandle:SetLocalScale(stream, scale) end
---@param stream AnimationStream
---@return boolean
function TransformStreamHandle:GetPositionReadMask(stream) end
---@param stream AnimationStream
---@return boolean
function TransformStreamHandle:GetRotationReadMask(stream) end
---@param stream AnimationStream
---@return boolean
function TransformStreamHandle:GetScaleReadMask(stream) end
---@param stream AnimationStream
---@return Vector3, Quaternion, Vector3
function TransformStreamHandle:GetLocalTRS(stream) end
---@param stream AnimationStream
---@param position Vector3
---@param rotation Quaternion
---@param scale Vector3
---@param useMask boolean
function TransformStreamHandle:SetLocalTRS(stream, position, rotation, scale, useMask) end
---@param stream AnimationStream
---@return Vector3, Quaternion
function TransformStreamHandle:GetGlobalTR(stream) end
---@param stream AnimationStream
---@param position Vector3
---@param rotation Quaternion
---@param useMask boolean
function TransformStreamHandle:SetGlobalTR(stream, position, rotation, useMask) end

---@class AudioBehaviour : Behaviour
AudioBehaviour = {}

---@class AudioChorusFilter : Behaviour
---@field dryMix number
---@field wetMix1 number
---@field wetMix2 number
---@field wetMix3 number
---@field delay number
---@field rate number
---@field depth number
---@field feedback number
AudioChorusFilter = {}

---@class AudioClip : Object
---@field length number
---@field samples number
---@field channels number
---@field frequency number
---@field isReadyToPlay boolean
---@field loadType AudioClipLoadType
---@field preloadAudioData boolean
---@field ambisonic boolean
---@field loadInBackground boolean
---@field loadState AudioDataLoadState
AudioClip = {}
---@return boolean
function AudioClip:LoadAudioData() end
---@return boolean
function AudioClip:UnloadAudioData() end
---@param data number[]
---@param offsetSamples number
---@return boolean
function AudioClip:GetData(data, offsetSamples) end
---@param data number[]
---@param offsetSamples number
---@return boolean
function AudioClip:SetData(data, offsetSamples) end
---@param name string
---@param lengthSamples number
---@param channels number
---@param frequency number
---@param _3D boolean
---@param stream boolean
---@return AudioClip
function AudioClip.Create(name, lengthSamples, channels, frequency, _3D, stream) end
---@param name string
---@param lengthSamples number
---@param channels number
---@param frequency number
---@param _3D boolean
---@param stream boolean
---@param pcmreadercallback AudioClip.PCMReaderCallback
---@return AudioClip
function AudioClip.Create(name, lengthSamples, channels, frequency, _3D, stream, pcmreadercallback) end
---@param name string
---@param lengthSamples number
---@param channels number
---@param frequency number
---@param _3D boolean
---@param stream boolean
---@param pcmreadercallback AudioClip.PCMReaderCallback
---@param pcmsetpositioncallback AudioClip.PCMSetPositionCallback
---@return AudioClip
function AudioClip.Create(name, lengthSamples, channels, frequency, _3D, stream, pcmreadercallback, pcmsetpositioncallback) end
---@param name string
---@param lengthSamples number
---@param channels number
---@param frequency number
---@param stream boolean
---@return AudioClip
function AudioClip.Create(name, lengthSamples, channels, frequency, stream) end
---@param name string
---@param lengthSamples number
---@param channels number
---@param frequency number
---@param stream boolean
---@param pcmreadercallback AudioClip.PCMReaderCallback
---@return AudioClip
function AudioClip.Create(name, lengthSamples, channels, frequency, stream, pcmreadercallback) end
---@param name string
---@param lengthSamples number
---@param channels number
---@param frequency number
---@param stream boolean
---@param pcmreadercallback AudioClip.PCMReaderCallback
---@param pcmsetpositioncallback AudioClip.PCMSetPositionCallback
---@return AudioClip
function AudioClip.Create(name, lengthSamples, channels, frequency, stream, pcmreadercallback, pcmsetpositioncallback) end

---@class AudioClip.PCMReaderCallback : MulticastDelegate
AudioClip.PCMReaderCallback = {}
---@param data number[]
function AudioClip.PCMReaderCallback:Invoke(data) end
---@param data number[]
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function AudioClip.PCMReaderCallback:BeginInvoke(data, callback, object) end
---@param result IAsyncResult
function AudioClip.PCMReaderCallback:EndInvoke(result) end

---@class AudioClip.PCMSetPositionCallback : MulticastDelegate
AudioClip.PCMSetPositionCallback = {}
---@param position number
function AudioClip.PCMSetPositionCallback:Invoke(position) end
---@param position number
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function AudioClip.PCMSetPositionCallback:BeginInvoke(position, callback, object) end
---@param result IAsyncResult
function AudioClip.PCMSetPositionCallback:EndInvoke(result) end

---@class AudioClipLoadType
---@field DecompressOnLoad AudioClipLoadType
---@field CompressedInMemory AudioClipLoadType
---@field Streaming AudioClipLoadType
AudioClipLoadType = {}

---@class AudioClipPlayable
AudioClipPlayable = {}
---@param graph PlayableGraph
---@param clip AudioClip
---@param looping boolean
---@return AudioClipPlayable
function AudioClipPlayable.Create(graph, clip, looping) end
---@return PlayableHandle
function AudioClipPlayable:GetHandle() end
---@param other AudioClipPlayable
---@return boolean
function AudioClipPlayable:Equals(other) end
---@return AudioClip
function AudioClipPlayable:GetClip() end
---@param value AudioClip
function AudioClipPlayable:SetClip(value) end
---@return boolean
function AudioClipPlayable:GetLooped() end
---@param value boolean
function AudioClipPlayable:SetLooped(value) end
---@return boolean
function AudioClipPlayable:IsPlaying() end
---@return boolean
function AudioClipPlayable:IsChannelPlaying() end
---@return number
function AudioClipPlayable:GetStartDelay() end
---@return number
function AudioClipPlayable:GetPauseDelay() end
---@param startTime number
---@param startDelay number
function AudioClipPlayable:Seek(startTime, startDelay) end
---@param startTime number
---@param startDelay number
---@param duration number
function AudioClipPlayable:Seek(startTime, startDelay, duration) end

---@class AudioCompressionFormat
---@field PCM AudioCompressionFormat
---@field Vorbis AudioCompressionFormat
---@field ADPCM AudioCompressionFormat
---@field MP3 AudioCompressionFormat
---@field VAG AudioCompressionFormat
---@field HEVAG AudioCompressionFormat
---@field XMA AudioCompressionFormat
---@field AAC AudioCompressionFormat
---@field GCADPCM AudioCompressionFormat
---@field ATRAC9 AudioCompressionFormat
AudioCompressionFormat = {}

---@class AudioConfiguration
---@field speakerMode AudioSpeakerMode
---@field dspBufferSize number
---@field sampleRate number
---@field numRealVoices number
---@field numVirtualVoices number
AudioConfiguration = {}

---@class AudioDataLoadState
---@field Unloaded AudioDataLoadState
---@field Loading AudioDataLoadState
---@field Loaded AudioDataLoadState
---@field Failed AudioDataLoadState
AudioDataLoadState = {}

---@class AudioDistortionFilter : Behaviour
---@field distortionLevel number
AudioDistortionFilter = {}

---@class AudioEchoFilter : Behaviour
---@field delay number
---@field decayRatio number
---@field dryMix number
---@field wetMix number
AudioEchoFilter = {}

---@class AudioHighPassFilter : Behaviour
---@field cutoffFrequency number
---@field highpassResonanceQ number
AudioHighPassFilter = {}

---@class AudioListener : AudioBehaviour
---@field volume number
---@field pause boolean
---@field velocityUpdateMode AudioVelocityUpdateMode
AudioListener = {}
---@param numSamples number
---@param channel number
---@return number[]
function AudioListener.GetOutputData(numSamples, channel) end
---@param samples number[]
---@param channel number
function AudioListener.GetOutputData(samples, channel) end
---@param numSamples number
---@param channel number
---@param window FFTWindow
---@return number[]
function AudioListener.GetSpectrumData(numSamples, channel, window) end
---@param samples number[]
---@param channel number
---@param window FFTWindow
function AudioListener.GetSpectrumData(samples, channel, window) end

---@class AudioLowPassFilter : Behaviour
---@field customCutoffCurve AnimationCurve
---@field cutoffFrequency number
---@field lowpassResonanceQ number
AudioLowPassFilter = {}

---@class AudioMixer : Object
---@field outputAudioMixerGroup AudioMixerGroup
---@field updateMode AudioMixerUpdateMode
AudioMixer = {}
---@param name string
---@return AudioMixerSnapshot
function AudioMixer:FindSnapshot(name) end
---@param subPath string
---@return AudioMixerGroup[]
function AudioMixer:FindMatchingGroups(subPath) end
---@param snapshots AudioMixerSnapshot[]
---@param weights number[]
---@param timeToReach number
function AudioMixer:TransitionToSnapshots(snapshots, weights, timeToReach) end
---@param name string
---@param value number
---@return boolean
function AudioMixer:SetFloat(name, value) end
---@param name string
---@return boolean
function AudioMixer:ClearFloat(name) end
---@param name string
---@return boolean, number
function AudioMixer:GetFloat(name) end

---@class AudioMixerGroup : Object
---@field audioMixer AudioMixer
AudioMixerGroup = {}

---@class AudioMixerPlayable
AudioMixerPlayable = {}
---@param graph PlayableGraph
---@param inputCount number
---@param normalizeInputVolumes boolean
---@return AudioMixerPlayable
function AudioMixerPlayable.Create(graph, inputCount, normalizeInputVolumes) end
---@return PlayableHandle
function AudioMixerPlayable:GetHandle() end
---@param other AudioMixerPlayable
---@return boolean
function AudioMixerPlayable:Equals(other) end

---@class AudioMixerSnapshot : Object
---@field audioMixer AudioMixer
AudioMixerSnapshot = {}
---@param timeToReach number
function AudioMixerSnapshot:TransitionTo(timeToReach) end

---@class AudioMixerUpdateMode
---@field Normal AudioMixerUpdateMode
---@field UnscaledTime AudioMixerUpdateMode
AudioMixerUpdateMode = {}

---@class AudioPlayableBinding
AudioPlayableBinding = {}
---@param name string
---@param key Object
---@return PlayableBinding
function AudioPlayableBinding.Create(name, key) end

---@class AudioPlayableOutput
---@field Null AudioPlayableOutput
AudioPlayableOutput = {}
---@param graph PlayableGraph
---@param name string
---@param target AudioSource
---@return AudioPlayableOutput
function AudioPlayableOutput.Create(graph, name, target) end
---@return PlayableOutputHandle
function AudioPlayableOutput:GetHandle() end
---@return AudioSource
function AudioPlayableOutput:GetTarget() end
---@param value AudioSource
function AudioPlayableOutput:SetTarget(value) end
---@return boolean
function AudioPlayableOutput:GetEvaluateOnSeek() end
---@param value boolean
function AudioPlayableOutput:SetEvaluateOnSeek(value) end

---@class AudioRenderer
AudioRenderer = {}
---@return boolean
function AudioRenderer.Start() end
---@return boolean
function AudioRenderer.Stop() end
---@return number
function AudioRenderer.GetSampleCountForCaptureFrame() end
---@param buffer NativeArray_number_
---@return boolean
function AudioRenderer.Render(buffer) end

---@class AudioReverbFilter : Behaviour
---@field reverbPreset AudioReverbPreset
---@field dryLevel number
---@field room number
---@field roomHF number
---@field roomRolloffFactor number
---@field decayTime number
---@field decayHFRatio number
---@field reflectionsLevel number
---@field reflectionsDelay number
---@field reverbLevel number
---@field reverbDelay number
---@field diffusion number
---@field density number
---@field hfReference number
---@field roomLF number
---@field lfReference number
AudioReverbFilter = {}

---@class AudioReverbPreset
---@field Off AudioReverbPreset
---@field Generic AudioReverbPreset
---@field PaddedCell AudioReverbPreset
---@field Room AudioReverbPreset
---@field Bathroom AudioReverbPreset
---@field Livingroom AudioReverbPreset
---@field Stoneroom AudioReverbPreset
---@field Auditorium AudioReverbPreset
---@field Concerthall AudioReverbPreset
---@field Cave AudioReverbPreset
---@field Arena AudioReverbPreset
---@field Hangar AudioReverbPreset
---@field CarpetedHallway AudioReverbPreset
---@field Hallway AudioReverbPreset
---@field StoneCorridor AudioReverbPreset
---@field Alley AudioReverbPreset
---@field Forest AudioReverbPreset
---@field City AudioReverbPreset
---@field Mountains AudioReverbPreset
---@field Quarry AudioReverbPreset
---@field Plain AudioReverbPreset
---@field ParkingLot AudioReverbPreset
---@field SewerPipe AudioReverbPreset
---@field Underwater AudioReverbPreset
---@field Drugged AudioReverbPreset
---@field Dizzy AudioReverbPreset
---@field Psychotic AudioReverbPreset
---@field User AudioReverbPreset
AudioReverbPreset = {}

---@class AudioReverbZone : Behaviour
---@field minDistance number
---@field maxDistance number
---@field reverbPreset AudioReverbPreset
---@field room number
---@field roomHF number
---@field roomLF number
---@field decayTime number
---@field decayHFRatio number
---@field reflections number
---@field reflectionsDelay number
---@field reverb number
---@field reverbDelay number
---@field HFReference number
---@field LFReference number
---@field roomRolloffFactor number
---@field diffusion number
---@field density number
AudioReverbZone = {}

---@class AudioRolloffMode
---@field Logarithmic AudioRolloffMode
---@field Linear AudioRolloffMode
---@field Custom AudioRolloffMode
AudioRolloffMode = {}

---@class AudioSettings
---@field driverCapabilities AudioSpeakerMode
---@field speakerMode AudioSpeakerMode
---@field dspTime number
---@field outputSampleRate number
AudioSettings = {}
---@return number, number
function AudioSettings.GetDSPBufferSize() end
---@param bufferLength number
---@param numBuffers number
function AudioSettings.SetDSPBufferSize(bufferLength, numBuffers) end
---@return string
function AudioSettings.GetSpatializerPluginName() end
---@return AudioConfiguration
function AudioSettings.GetConfiguration() end
---@param config AudioConfiguration
---@return boolean
function AudioSettings.Reset(config) end

---@class AudioSettings.AudioConfigurationChangeHandler : MulticastDelegate
AudioSettings.AudioConfigurationChangeHandler = {}
---@param deviceWasChanged boolean
function AudioSettings.AudioConfigurationChangeHandler:Invoke(deviceWasChanged) end
---@param deviceWasChanged boolean
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function AudioSettings.AudioConfigurationChangeHandler:BeginInvoke(deviceWasChanged, callback, object) end
---@param result IAsyncResult
function AudioSettings.AudioConfigurationChangeHandler:EndInvoke(result) end

---@class AudioSettings.Mobile
---@field muteState boolean
---@field stopAudioOutputOnMute boolean
---@field audioOutputStarted boolean
AudioSettings.Mobile = {}
function AudioSettings.Mobile.StartAudioOutput() end
function AudioSettings.Mobile.StopAudioOutput() end

---@class AudioSource : AudioBehaviour
---@field volume number
---@field pitch number
---@field time number
---@field timeSamples number
---@field clip AudioClip
---@field outputAudioMixerGroup AudioMixerGroup
---@field isPlaying boolean
---@field isVirtual boolean
---@field loop boolean
---@field ignoreListenerVolume boolean
---@field playOnAwake boolean
---@field ignoreListenerPause boolean
---@field velocityUpdateMode AudioVelocityUpdateMode
---@field panStereo number
---@field spatialBlend number
---@field spatialize boolean
---@field spatializePostEffects boolean
---@field reverbZoneMix number
---@field bypassEffects boolean
---@field bypassListenerEffects boolean
---@field bypassReverbZones boolean
---@field dopplerLevel number
---@field spread number
---@field priority number
---@field mute boolean
---@field minDistance number
---@field maxDistance number
---@field rolloffMode AudioRolloffMode
---@field minVolume number
---@field maxVolume number
---@field rolloffFactor number
AudioSource = {}
function AudioSource:Play() end
---@param delay UInt64
function AudioSource:Play(delay) end
---@param delay number
function AudioSource:PlayDelayed(delay) end
---@param time number
function AudioSource:PlayScheduled(time) end
---@param clip AudioClip
function AudioSource:PlayOneShot(clip) end
---@param clip AudioClip
---@param volumeScale number
function AudioSource:PlayOneShot(clip, volumeScale) end
---@param time number
function AudioSource:SetScheduledStartTime(time) end
---@param time number
function AudioSource:SetScheduledEndTime(time) end
function AudioSource:Stop() end
function AudioSource:Pause() end
function AudioSource:UnPause() end
---@param clip AudioClip
---@param position Vector3
function AudioSource.PlayClipAtPoint(clip, position) end
---@param clip AudioClip
---@param position Vector3
---@param volume number
function AudioSource.PlayClipAtPoint(clip, position, volume) end
---@param type AudioSourceCurveType
---@param curve AnimationCurve
function AudioSource:SetCustomCurve(type, curve) end
---@param type AudioSourceCurveType
---@return AnimationCurve
function AudioSource:GetCustomCurve(type) end
---@param numSamples number
---@param channel number
---@return number[]
function AudioSource:GetOutputData(numSamples, channel) end
---@param samples number[]
---@param channel number
function AudioSource:GetOutputData(samples, channel) end
---@param numSamples number
---@param channel number
---@param window FFTWindow
---@return number[]
function AudioSource:GetSpectrumData(numSamples, channel, window) end
---@param samples number[]
---@param channel number
---@param window FFTWindow
function AudioSource:GetSpectrumData(samples, channel, window) end
---@param index number
---@param value number
---@return boolean
function AudioSource:SetSpatializerFloat(index, value) end
---@param index number
---@return boolean, number
function AudioSource:GetSpatializerFloat(index) end
---@param index number
---@return boolean, number
function AudioSource:GetAmbisonicDecoderFloat(index) end
---@param index number
---@param value number
---@return boolean
function AudioSource:SetAmbisonicDecoderFloat(index, value) end

---@class AudioSourceCurveType
---@field CustomRolloff AudioSourceCurveType
---@field SpatialBlend AudioSourceCurveType
---@field ReverbZoneMix AudioSourceCurveType
---@field Spread AudioSourceCurveType
AudioSourceCurveType = {}

---@class AudioSpeakerMode
---@field Raw AudioSpeakerMode
---@field Mono AudioSpeakerMode
---@field Stereo AudioSpeakerMode
---@field Quad AudioSpeakerMode
---@field Surround AudioSpeakerMode
---@field Mode5point1 AudioSpeakerMode
---@field Mode7point1 AudioSpeakerMode
---@field Prologic AudioSpeakerMode
AudioSpeakerMode = {}

---@class AudioVelocityUpdateMode
---@field Auto AudioVelocityUpdateMode
---@field Fixed AudioVelocityUpdateMode
---@field Dynamic AudioVelocityUpdateMode
AudioVelocityUpdateMode = {}

---@class FFTWindow
---@field Rectangular FFTWindow
---@field Triangle FFTWindow
---@field Hamming FFTWindow
---@field Hanning FFTWindow
---@field Blackman FFTWindow
---@field BlackmanHarris FFTWindow
FFTWindow = {}

---@class Microphone
---@field devices string[]
Microphone = {}
---@param deviceName string
---@param loop boolean
---@param lengthSec number
---@param frequency number
---@return AudioClip
function Microphone.Start(deviceName, loop, lengthSec, frequency) end
---@param deviceName string
function Microphone.End(deviceName) end
---@param deviceName string
---@return boolean
function Microphone.IsRecording(deviceName) end
---@param deviceName string
---@return number
function Microphone.GetPosition(deviceName) end
---@param deviceName string
---@return number, number
function Microphone.GetDeviceCaps(deviceName) end

---@class MovieTexture : Texture
---@field audioClip AudioClip
---@field loop boolean
---@field isPlaying boolean
---@field isReadyToPlay boolean
---@field duration number
MovieTexture = {}
function MovieTexture:Play() end
function MovieTexture:Stop() end
function MovieTexture:Pause() end

---@class WebCamDevice
---@field name string
---@field isFrontFacing boolean
---@field kind WebCamKind
---@field depthCameraName string
---@field isAutoFocusPointSupported boolean
---@field availableResolutions Resolution[]
WebCamDevice = {}

---@class WebCamFlags
---@field FrontFacing WebCamFlags
---@field AutoFocusPointSupported WebCamFlags
WebCamFlags = {}

---@class WebCamKind
---@field WideAngle WebCamKind
---@field Telephoto WebCamKind
---@field ColorAndDepth WebCamKind
---@field UltraWideAngle WebCamKind
WebCamKind = {}

---@class WebCamTexture : Texture
---@field devices WebCamDevice[]
---@field isPlaying boolean
---@field deviceName string
---@field requestedFPS number
---@field requestedWidth number
---@field requestedHeight number
---@field videoRotationAngle number
---@field videoVerticallyMirrored boolean
---@field didUpdateThisFrame boolean
---@field autoFocusPoint Nullable_Vector2_
---@field isDepth boolean
WebCamTexture = {}
function WebCamTexture:Play() end
function WebCamTexture:Pause() end
function WebCamTexture:Stop() end
---@param x number
---@param y number
---@return Color
function WebCamTexture:GetPixel(x, y) end
---@return Color[]
function WebCamTexture:GetPixels() end
---@param x number
---@param y number
---@param blockWidth number
---@param blockHeight number
---@return Color[]
function WebCamTexture:GetPixels(x, y, blockWidth, blockHeight) end
---@return Color32[]
function WebCamTexture:GetPixels32() end
---@param colors Color32[]
---@return Color32[]
function WebCamTexture:GetPixels32(colors) end

---@class NavMesh
---@field AllAreas number
---@field onPreUpdate NavMesh.OnNavMeshPreUpdate
---@field avoidancePredictionTime number
---@field pathfindingIterationsPerFrame number
NavMesh = {}
---@param sourcePosition Vector3
---@param targetPosition Vector3
---@param areaMask number
---@return boolean, NavMeshHit
function NavMesh.Raycast(sourcePosition, targetPosition, areaMask) end
---@param sourcePosition Vector3
---@param targetPosition Vector3
---@param areaMask number
---@param path NavMeshPath
---@return boolean
function NavMesh.CalculatePath(sourcePosition, targetPosition, areaMask, path) end
---@param sourcePosition Vector3
---@param areaMask number
---@return boolean, NavMeshHit
function NavMesh.FindClosestEdge(sourcePosition, areaMask) end
---@param sourcePosition Vector3
---@param maxDistance number
---@param areaMask number
---@return boolean, NavMeshHit
function NavMesh.SamplePosition(sourcePosition, maxDistance, areaMask) end
---@param layer number
---@param cost number
function NavMesh.SetLayerCost(layer, cost) end
---@param layer number
---@return number
function NavMesh.GetLayerCost(layer) end
---@param layerName string
---@return number
function NavMesh.GetNavMeshLayerFromName(layerName) end
---@param areaIndex number
---@param cost number
function NavMesh.SetAreaCost(areaIndex, cost) end
---@param areaIndex number
---@return number
function NavMesh.GetAreaCost(areaIndex) end
---@param areaName string
---@return number
function NavMesh.GetAreaFromName(areaName) end
---@return NavMeshTriangulation
function NavMesh.CalculateTriangulation() end
---@return Vector3[], number[]
function NavMesh.Triangulate() end
function NavMesh.AddOffMeshLinks() end
function NavMesh.RestoreNavMesh() end
---@param navMeshData NavMeshData
---@return NavMeshDataInstance
function NavMesh.AddNavMeshData(navMeshData) end
---@param navMeshData NavMeshData
---@param position Vector3
---@param rotation Quaternion
---@return NavMeshDataInstance
function NavMesh.AddNavMeshData(navMeshData, position, rotation) end
---@param handle NavMeshDataInstance
function NavMesh.RemoveNavMeshData(handle) end
---@param link NavMeshLinkData
---@return NavMeshLinkInstance
function NavMesh.AddLink(link) end
---@param link NavMeshLinkData
---@param position Vector3
---@param rotation Quaternion
---@return NavMeshLinkInstance
function NavMesh.AddLink(link, position, rotation) end
---@param handle NavMeshLinkInstance
function NavMesh.RemoveLink(handle) end
---@param sourcePosition Vector3
---@param maxDistance number
---@param filter NavMeshQueryFilter
---@return boolean, NavMeshHit
function NavMesh.SamplePosition(sourcePosition, maxDistance, filter) end
---@param sourcePosition Vector3
---@param filter NavMeshQueryFilter
---@return boolean, NavMeshHit
function NavMesh.FindClosestEdge(sourcePosition, filter) end
---@param sourcePosition Vector3
---@param targetPosition Vector3
---@param filter NavMeshQueryFilter
---@return boolean, NavMeshHit
function NavMesh.Raycast(sourcePosition, targetPosition, filter) end
---@param sourcePosition Vector3
---@param targetPosition Vector3
---@param filter NavMeshQueryFilter
---@param path NavMeshPath
---@return boolean
function NavMesh.CalculatePath(sourcePosition, targetPosition, filter, path) end
---@return NavMeshBuildSettings
function NavMesh.CreateSettings() end
---@param agentTypeID number
function NavMesh.RemoveSettings(agentTypeID) end
---@param agentTypeID number
---@return NavMeshBuildSettings
function NavMesh.GetSettingsByID(agentTypeID) end
---@return number
function NavMesh.GetSettingsCount() end
---@param index number
---@return NavMeshBuildSettings
function NavMesh.GetSettingsByIndex(index) end
---@param agentTypeID number
---@return string
function NavMesh.GetSettingsNameFromID(agentTypeID) end
function NavMesh.RemoveAllNavMeshData() end

---@class NavMesh.OnNavMeshPreUpdate : MulticastDelegate
NavMesh.OnNavMeshPreUpdate = {}
function NavMesh.OnNavMeshPreUpdate:Invoke() end
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function NavMesh.OnNavMeshPreUpdate:BeginInvoke(callback, object) end
---@param result IAsyncResult
function NavMesh.OnNavMeshPreUpdate:EndInvoke(result) end

---@class NavMeshAgent : Behaviour
---@field destination Vector3
---@field stoppingDistance number
---@field velocity Vector3
---@field nextPosition Vector3
---@field steeringTarget Vector3
---@field desiredVelocity Vector3
---@field remainingDistance number
---@field baseOffset number
---@field isOnOffMeshLink boolean
---@field currentOffMeshLinkData OffMeshLinkData
---@field nextOffMeshLinkData OffMeshLinkData
---@field autoTraverseOffMeshLink boolean
---@field autoBraking boolean
---@field autoRepath boolean
---@field hasPath boolean
---@field pathPending boolean
---@field isPathStale boolean
---@field pathStatus NavMeshPathStatus
---@field pathEndPosition Vector3
---@field isStopped boolean
---@field path NavMeshPath
---@field navMeshOwner Object
---@field agentTypeID number
---@field walkableMask number
---@field areaMask number
---@field speed number
---@field angularSpeed number
---@field acceleration number
---@field updatePosition boolean
---@field updateRotation boolean
---@field updateUpAxis boolean
---@field radius number
---@field height number
---@field obstacleAvoidanceType ObstacleAvoidanceType
---@field avoidancePriority number
---@field isOnNavMesh boolean
NavMeshAgent = {}
---@param target Vector3
---@return boolean
function NavMeshAgent:SetDestination(target) end
---@param activated boolean
function NavMeshAgent:ActivateCurrentOffMeshLink(activated) end
function NavMeshAgent:CompleteOffMeshLink() end
---@param newPosition Vector3
---@return boolean
function NavMeshAgent:Warp(newPosition) end
---@param offset Vector3
function NavMeshAgent:Move(offset) end
function NavMeshAgent:Stop() end
---@param stopUpdates boolean
function NavMeshAgent:Stop(stopUpdates) end
function NavMeshAgent:Resume() end
function NavMeshAgent:ResetPath() end
---@param path NavMeshPath
---@return boolean
function NavMeshAgent:SetPath(path) end
---@return boolean, NavMeshHit
function NavMeshAgent:FindClosestEdge() end
---@param targetPosition Vector3
---@return boolean, NavMeshHit
function NavMeshAgent:Raycast(targetPosition) end
---@param targetPosition Vector3
---@param path NavMeshPath
---@return boolean
function NavMeshAgent:CalculatePath(targetPosition, path) end
---@param areaMask number
---@param maxDistance number
---@return boolean, NavMeshHit
function NavMeshAgent:SamplePathPosition(areaMask, maxDistance) end
---@param layer number
---@param cost number
function NavMeshAgent:SetLayerCost(layer, cost) end
---@param layer number
---@return number
function NavMeshAgent:GetLayerCost(layer) end
---@param areaIndex number
---@param areaCost number
function NavMeshAgent:SetAreaCost(areaIndex, areaCost) end
---@param areaIndex number
---@return number
function NavMeshAgent:GetAreaCost(areaIndex) end

---@class NavMeshBuildDebugFlags
---@field None NavMeshBuildDebugFlags
---@field InputGeometry NavMeshBuildDebugFlags
---@field Voxels NavMeshBuildDebugFlags
---@field Regions NavMeshBuildDebugFlags
---@field RawContours NavMeshBuildDebugFlags
---@field SimplifiedContours NavMeshBuildDebugFlags
---@field PolygonMeshes NavMeshBuildDebugFlags
---@field PolygonMeshesDetail NavMeshBuildDebugFlags
---@field All NavMeshBuildDebugFlags
NavMeshBuildDebugFlags = {}

---@class NavMeshBuildDebugSettings
---@field flags NavMeshBuildDebugFlags
NavMeshBuildDebugSettings = {}

---@class NavMeshBuilder
NavMeshBuilder = {}
---@param includedWorldBounds Bounds
---@param includedLayerMask number
---@param geometry NavMeshCollectGeometry
---@param defaultArea number
---@param markups List_NavMeshBuildMarkup_
---@param results List_NavMeshBuildSource_
function NavMeshBuilder.CollectSources(includedWorldBounds, includedLayerMask, geometry, defaultArea, markups, results) end
---@param root Transform
---@param includedLayerMask number
---@param geometry NavMeshCollectGeometry
---@param defaultArea number
---@param markups List_NavMeshBuildMarkup_
---@param results List_NavMeshBuildSource_
function NavMeshBuilder.CollectSources(root, includedLayerMask, geometry, defaultArea, markups, results) end
---@param buildSettings NavMeshBuildSettings
---@param sources List_NavMeshBuildSource_
---@param localBounds Bounds
---@param position Vector3
---@param rotation Quaternion
---@return NavMeshData
function NavMeshBuilder.BuildNavMeshData(buildSettings, sources, localBounds, position, rotation) end
---@param data NavMeshData
---@param buildSettings NavMeshBuildSettings
---@param sources List_NavMeshBuildSource_
---@param localBounds Bounds
---@return boolean
function NavMeshBuilder.UpdateNavMeshData(data, buildSettings, sources, localBounds) end
---@param data NavMeshData
---@param buildSettings NavMeshBuildSettings
---@param sources List_NavMeshBuildSource_
---@param localBounds Bounds
---@return AsyncOperation
function NavMeshBuilder.UpdateNavMeshDataAsync(data, buildSettings, sources, localBounds) end
---@param data NavMeshData
function NavMeshBuilder.Cancel(data) end

---@class NavMeshBuildMarkup
---@field overrideArea boolean
---@field area number
---@field ignoreFromBuild boolean
---@field root Transform
NavMeshBuildMarkup = {}

---@class NavMeshBuildSettings
---@field agentTypeID number
---@field agentRadius number
---@field agentHeight number
---@field agentSlope number
---@field agentClimb number
---@field minRegionArea number
---@field overrideVoxelSize boolean
---@field voxelSize number
---@field overrideTileSize boolean
---@field tileSize number
---@field maxJobWorkers number
---@field preserveTilesOutsideBounds boolean
---@field debug NavMeshBuildDebugSettings
NavMeshBuildSettings = {}
---@param buildBounds Bounds
---@return string[]
function NavMeshBuildSettings:ValidationReport(buildBounds) end

---@class NavMeshBuildSource
---@field transform Matrix4x4
---@field size Vector3
---@field shape NavMeshBuildSourceShape
---@field area number
---@field sourceObject Object
---@field component Component
NavMeshBuildSource = {}

---@class NavMeshBuildSourceShape
---@field Mesh NavMeshBuildSourceShape
---@field Terrain NavMeshBuildSourceShape
---@field Box NavMeshBuildSourceShape
---@field Sphere NavMeshBuildSourceShape
---@field Capsule NavMeshBuildSourceShape
---@field ModifierBox NavMeshBuildSourceShape
NavMeshBuildSourceShape = {}

---@class NavMeshCollectGeometry
---@field RenderMeshes NavMeshCollectGeometry
---@field PhysicsColliders NavMeshCollectGeometry
NavMeshCollectGeometry = {}

---@class NavMeshData : Object
---@field sourceBounds Bounds
---@field position Vector3
---@field rotation Quaternion
NavMeshData = {}

---@class NavMeshDataInstance
---@field valid boolean
---@field owner Object
NavMeshDataInstance = {}
function NavMeshDataInstance:Remove() end

---@class NavMeshHit
---@field position Vector3
---@field normal Vector3
---@field distance number
---@field mask number
---@field hit boolean
NavMeshHit = {}

---@class NavMeshLinkData
---@field startPosition Vector3
---@field endPosition Vector3
---@field costModifier number
---@field bidirectional boolean
---@field width number
---@field area number
---@field agentTypeID number
NavMeshLinkData = {}

---@class NavMeshLinkInstance
---@field valid boolean
---@field owner Object
NavMeshLinkInstance = {}
function NavMeshLinkInstance:Remove() end

---@class NavMeshObstacle : Behaviour
---@field height number
---@field radius number
---@field velocity Vector3
---@field carving boolean
---@field carveOnlyStationary boolean
---@field carvingMoveThreshold number
---@field carvingTimeToStationary number
---@field shape NavMeshObstacleShape
---@field center Vector3
---@field size Vector3
NavMeshObstacle = {}

---@class NavMeshObstacleShape
---@field Capsule NavMeshObstacleShape
---@field Box NavMeshObstacleShape
NavMeshObstacleShape = {}

---@class NavMeshPath
---@field corners Vector3[]
---@field status NavMeshPathStatus
NavMeshPath = {}
---@return number, Vector3[]
function NavMeshPath:GetCornersNonAlloc() end
function NavMeshPath:ClearCorners() end

---@class NavMeshPathStatus
---@field PathComplete NavMeshPathStatus
---@field PathPartial NavMeshPathStatus
---@field PathInvalid NavMeshPathStatus
NavMeshPathStatus = {}

---@class NavMeshQueryFilter
---@field areaMask number
---@field agentTypeID number
NavMeshQueryFilter = {}
---@param areaIndex number
---@return number
function NavMeshQueryFilter:GetAreaCost(areaIndex) end
---@param areaIndex number
---@param cost number
function NavMeshQueryFilter:SetAreaCost(areaIndex, cost) end

---@class NavMeshTriangulation
---@field vertices Vector3[]
---@field indices number[]
---@field areas number[]
---@field layers number[]
NavMeshTriangulation = {}

---@class ObstacleAvoidanceType
---@field NoObstacleAvoidance ObstacleAvoidanceType
---@field LowQualityObstacleAvoidance ObstacleAvoidanceType
---@field MedQualityObstacleAvoidance ObstacleAvoidanceType
---@field GoodQualityObstacleAvoidance ObstacleAvoidanceType
---@field HighQualityObstacleAvoidance ObstacleAvoidanceType
ObstacleAvoidanceType = {}

---@class OffMeshLink : Behaviour
---@field activated boolean
---@field occupied boolean
---@field costOverride number
---@field biDirectional boolean
---@field navMeshLayer number
---@field area number
---@field autoUpdatePositions boolean
---@field startTransform Transform
---@field endTransform Transform
OffMeshLink = {}
function OffMeshLink:UpdatePositions() end

---@class OffMeshLinkData
---@field valid boolean
---@field activated boolean
---@field linkType OffMeshLinkType
---@field startPos Vector3
---@field endPos Vector3
---@field offMeshLink OffMeshLink
OffMeshLinkData = {}

---@class OffMeshLinkType
---@field LinkTypeManual OffMeshLinkType
---@field LinkTypeDropDown OffMeshLinkType
---@field LinkTypeJumpAcross OffMeshLinkType
OffMeshLinkType = {}

---@class ParticleCollisionEvent
---@field intersection Vector3
---@field normal Vector3
---@field velocity Vector3
---@field colliderComponent Component
ParticleCollisionEvent = {}

---@class ParticlePhysicsExtensions
ParticlePhysicsExtensions = {}
---@param ps ParticleSystem
---@param go GameObject
---@param collisionEvents ParticleCollisionEvent[]
---@return number
function ParticlePhysicsExtensions.GetCollisionEvents(ps, go, collisionEvents) end
---@param ps ParticleSystem
---@return number
function ParticlePhysicsExtensions.GetSafeCollisionEventSize(ps) end
---@param ps ParticleSystem
---@param go GameObject
---@param collisionEvents List_ParticleCollisionEvent_
---@return number
function ParticlePhysicsExtensions.GetCollisionEvents(ps, go, collisionEvents) end
---@param ps ParticleSystem
---@param type ParticleSystemTriggerEventType
---@return number
function ParticlePhysicsExtensions.GetSafeTriggerParticlesSize(ps, type) end
---@param ps ParticleSystem
---@param type ParticleSystemTriggerEventType
---@param particles List_ParticleSystem.Particle_
---@return number
function ParticlePhysicsExtensions.GetTriggerParticles(ps, type, particles) end
---@param ps ParticleSystem
---@param type ParticleSystemTriggerEventType
---@param particles List_ParticleSystem.Particle_
---@return number, ParticleSystem.ColliderData
function ParticlePhysicsExtensions.GetTriggerParticles(ps, type, particles) end
---@param ps ParticleSystem
---@param type ParticleSystemTriggerEventType
---@param particles List_ParticleSystem.Particle_
---@param offset number
---@param count number
function ParticlePhysicsExtensions.SetTriggerParticles(ps, type, particles, offset, count) end
---@param ps ParticleSystem
---@param type ParticleSystemTriggerEventType
---@param particles List_ParticleSystem.Particle_
function ParticlePhysicsExtensions.SetTriggerParticles(ps, type, particles) end

---@class ParticleSystem : Component
---@field startDelay number
---@field loop boolean
---@field playOnAwake boolean
---@field duration number
---@field playbackSpeed number
---@field enableEmission boolean
---@field emissionRate number
---@field startSpeed number
---@field startSize number
---@field startColor Color
---@field startRotation number
---@field startRotation3D Vector3
---@field startLifetime number
---@field gravityModifier number
---@field maxParticles number
---@field simulationSpace ParticleSystemSimulationSpace
---@field scalingMode ParticleSystemScalingMode
---@field automaticCullingEnabled boolean
---@field isPlaying boolean
---@field isEmitting boolean
---@field isStopped boolean
---@field isPaused boolean
---@field particleCount number
---@field time number
---@field randomSeed number
---@field useAutoRandomSeed boolean
---@field proceduralSimulationSupported boolean
---@field main ParticleSystem.MainModule
---@field emission ParticleSystem.EmissionModule
---@field shape ParticleSystem.ShapeModule
---@field velocityOverLifetime ParticleSystem.VelocityOverLifetimeModule
---@field limitVelocityOverLifetime ParticleSystem.LimitVelocityOverLifetimeModule
---@field inheritVelocity ParticleSystem.InheritVelocityModule
---@field lifetimeByEmitterSpeed ParticleSystem.LifetimeByEmitterSpeedModule
---@field forceOverLifetime ParticleSystem.ForceOverLifetimeModule
---@field colorOverLifetime ParticleSystem.ColorOverLifetimeModule
---@field colorBySpeed ParticleSystem.ColorBySpeedModule
---@field sizeOverLifetime ParticleSystem.SizeOverLifetimeModule
---@field sizeBySpeed ParticleSystem.SizeBySpeedModule
---@field rotationOverLifetime ParticleSystem.RotationOverLifetimeModule
---@field rotationBySpeed ParticleSystem.RotationBySpeedModule
---@field externalForces ParticleSystem.ExternalForcesModule
---@field noise ParticleSystem.NoiseModule
---@field collision ParticleSystem.CollisionModule
---@field trigger ParticleSystem.TriggerModule
---@field subEmitters ParticleSystem.SubEmittersModule
---@field textureSheetAnimation ParticleSystem.TextureSheetAnimationModule
---@field lights ParticleSystem.LightsModule
---@field trails ParticleSystem.TrailModule
---@field customData ParticleSystem.CustomDataModule
ParticleSystem = {}
---@param position Vector3
---@param velocity Vector3
---@param size number
---@param lifetime number
---@param color Color32
function ParticleSystem:Emit(position, velocity, size, lifetime, color) end
---@param particle ParticleSystem.Particle
function ParticleSystem:Emit(particle) end
---@param size number
---@param offset number
---@return ParticleSystem.Particle[]
function ParticleSystem:SetParticles(size, offset) end
---@param size number
---@return ParticleSystem.Particle[]
function ParticleSystem:SetParticles(size) end
---@return ParticleSystem.Particle[]
function ParticleSystem:SetParticles() end
---@param size number
---@param offset number
---@return NativeArray_ParticleSystem.Particle_
function ParticleSystem:SetParticles(size, offset) end
---@param size number
---@return NativeArray_ParticleSystem.Particle_
function ParticleSystem:SetParticles(size) end
---@return NativeArray_ParticleSystem.Particle_
function ParticleSystem:SetParticles() end
---@param size number
---@param offset number
---@return number, ParticleSystem.Particle[]
function ParticleSystem:GetParticles(size, offset) end
---@param size number
---@return number, ParticleSystem.Particle[]
function ParticleSystem:GetParticles(size) end
---@return number, ParticleSystem.Particle[]
function ParticleSystem:GetParticles() end
---@param size number
---@param offset number
---@return number, NativeArray_ParticleSystem.Particle_
function ParticleSystem:GetParticles(size, offset) end
---@param size number
---@return number, NativeArray_ParticleSystem.Particle_
function ParticleSystem:GetParticles(size) end
---@return number, NativeArray_ParticleSystem.Particle_
function ParticleSystem:GetParticles() end
---@param customData List_Vector4_
---@param streamIndex ParticleSystemCustomData
function ParticleSystem:SetCustomParticleData(customData, streamIndex) end
---@param customData List_Vector4_
---@param streamIndex ParticleSystemCustomData
---@return number
function ParticleSystem:GetCustomParticleData(customData, streamIndex) end
---@return ParticleSystem.PlaybackState
function ParticleSystem:GetPlaybackState() end
---@param playbackState ParticleSystem.PlaybackState
function ParticleSystem:SetPlaybackState(playbackState) end
---@return ParticleSystem.Trails
function ParticleSystem:GetTrails() end
---@param trailData ParticleSystem.Trails
function ParticleSystem:SetTrails(trailData) end
---@param t number
---@param withChildren boolean
---@param restart boolean
---@param fixedTimeStep boolean
function ParticleSystem:Simulate(t, withChildren, restart, fixedTimeStep) end
---@param t number
---@param withChildren boolean
---@param restart boolean
function ParticleSystem:Simulate(t, withChildren, restart) end
---@param t number
---@param withChildren boolean
function ParticleSystem:Simulate(t, withChildren) end
---@param t number
function ParticleSystem:Simulate(t) end
---@param withChildren boolean
function ParticleSystem:Play(withChildren) end
function ParticleSystem:Play() end
---@param withChildren boolean
function ParticleSystem:Pause(withChildren) end
function ParticleSystem:Pause() end
---@param withChildren boolean
---@param stopBehavior ParticleSystemStopBehavior
function ParticleSystem:Stop(withChildren, stopBehavior) end
---@param withChildren boolean
function ParticleSystem:Stop(withChildren) end
function ParticleSystem:Stop() end
---@param withChildren boolean
function ParticleSystem:Clear(withChildren) end
function ParticleSystem:Clear() end
---@param withChildren boolean
---@return boolean
function ParticleSystem:IsAlive(withChildren) end
---@return boolean
function ParticleSystem:IsAlive() end
---@param count number
function ParticleSystem:Emit(count) end
---@param emitParams ParticleSystem.EmitParams
---@param count number
function ParticleSystem:Emit(emitParams, count) end
---@param subEmitterIndex number
function ParticleSystem:TriggerSubEmitter(subEmitterIndex) end
---@param subEmitterIndex number
---@param particle ParticleSystem.Particle
function ParticleSystem:TriggerSubEmitter(subEmitterIndex, particle) end
---@param subEmitterIndex number
---@param particles List_ParticleSystem.Particle_
function ParticleSystem:TriggerSubEmitter(subEmitterIndex, particles) end
function ParticleSystem.ResetPreMappedBufferMemory() end
---@param vertexBuffersCount number
---@param indexBuffersCount number
function ParticleSystem.SetMaximumPreMappedBufferCounts(vertexBuffersCount, indexBuffersCount) end

---@class ParticleSystem.MainModule
---@field randomizeRotationDirection number
---@field duration number
---@field loop boolean
---@field prewarm boolean
---@field startDelay ParticleSystem.MinMaxCurve
---@field startDelayMultiplier number
---@field startLifetime ParticleSystem.MinMaxCurve
---@field startLifetimeMultiplier number
---@field startSpeed ParticleSystem.MinMaxCurve
---@field startSpeedMultiplier number
---@field startSize3D boolean
---@field startSize ParticleSystem.MinMaxCurve
---@field startSizeMultiplier number
---@field startSizeX ParticleSystem.MinMaxCurve
---@field startSizeXMultiplier number
---@field startSizeY ParticleSystem.MinMaxCurve
---@field startSizeYMultiplier number
---@field startSizeZ ParticleSystem.MinMaxCurve
---@field startSizeZMultiplier number
---@field startRotation3D boolean
---@field startRotation ParticleSystem.MinMaxCurve
---@field startRotationMultiplier number
---@field startRotationX ParticleSystem.MinMaxCurve
---@field startRotationXMultiplier number
---@field startRotationY ParticleSystem.MinMaxCurve
---@field startRotationYMultiplier number
---@field startRotationZ ParticleSystem.MinMaxCurve
---@field startRotationZMultiplier number
---@field flipRotation number
---@field startColor ParticleSystem.MinMaxGradient
---@field gravityModifier ParticleSystem.MinMaxCurve
---@field gravityModifierMultiplier number
---@field simulationSpace ParticleSystemSimulationSpace
---@field customSimulationSpace Transform
---@field simulationSpeed number
---@field useUnscaledTime boolean
---@field scalingMode ParticleSystemScalingMode
---@field playOnAwake boolean
---@field maxParticles number
---@field emitterVelocityMode ParticleSystemEmitterVelocityMode
---@field stopAction ParticleSystemStopAction
---@field ringBufferMode ParticleSystemRingBufferMode
---@field ringBufferLoopRange Vector2
---@field cullingMode ParticleSystemCullingMode
ParticleSystem.MainModule = {}

---@class ParticleSystem.EmissionModule
---@field type ParticleSystemEmissionType
---@field rate ParticleSystem.MinMaxCurve
---@field rateMultiplier number
---@field enabled boolean
---@field rateOverTime ParticleSystem.MinMaxCurve
---@field rateOverTimeMultiplier number
---@field rateOverDistance ParticleSystem.MinMaxCurve
---@field rateOverDistanceMultiplier number
---@field burstCount number
ParticleSystem.EmissionModule = {}
---@param bursts ParticleSystem.Burst[]
function ParticleSystem.EmissionModule:SetBursts(bursts) end
---@param bursts ParticleSystem.Burst[]
---@param size number
function ParticleSystem.EmissionModule:SetBursts(bursts, size) end
---@param bursts ParticleSystem.Burst[]
---@return number
function ParticleSystem.EmissionModule:GetBursts(bursts) end
---@param index number
---@param burst ParticleSystem.Burst
function ParticleSystem.EmissionModule:SetBurst(index, burst) end
---@param index number
---@return ParticleSystem.Burst
function ParticleSystem.EmissionModule:GetBurst(index) end

---@class ParticleSystem.ShapeModule
---@field box Vector3
---@field meshScale number
---@field randomDirection boolean
---@field enabled boolean
---@field shapeType ParticleSystemShapeType
---@field randomDirectionAmount number
---@field sphericalDirectionAmount number
---@field randomPositionAmount number
---@field alignToDirection boolean
---@field radius number
---@field radiusMode ParticleSystemShapeMultiModeValue
---@field radiusSpread number
---@field radiusSpeed ParticleSystem.MinMaxCurve
---@field radiusSpeedMultiplier number
---@field radiusThickness number
---@field angle number
---@field length number
---@field boxThickness Vector3
---@field meshShapeType ParticleSystemMeshShapeType
---@field mesh Mesh
---@field meshRenderer MeshRenderer
---@field skinnedMeshRenderer SkinnedMeshRenderer
---@field sprite Sprite
---@field spriteRenderer SpriteRenderer
---@field useMeshMaterialIndex boolean
---@field meshMaterialIndex number
---@field useMeshColors boolean
---@field normalOffset number
---@field meshSpawnMode ParticleSystemShapeMultiModeValue
---@field meshSpawnSpread number
---@field meshSpawnSpeed ParticleSystem.MinMaxCurve
---@field meshSpawnSpeedMultiplier number
---@field arc number
---@field arcMode ParticleSystemShapeMultiModeValue
---@field arcSpread number
---@field arcSpeed ParticleSystem.MinMaxCurve
---@field arcSpeedMultiplier number
---@field donutRadius number
---@field position Vector3
---@field rotation Vector3
---@field scale Vector3
---@field texture Texture2D
---@field textureClipChannel ParticleSystemShapeTextureChannel
---@field textureClipThreshold number
---@field textureColorAffectsParticles boolean
---@field textureAlphaAffectsParticles boolean
---@field textureBilinearFiltering boolean
---@field textureUVChannel number
ParticleSystem.ShapeModule = {}

---@class ParticleSystem.CollisionModule
---@field maxPlaneCount number
---@field enabled boolean
---@field type ParticleSystemCollisionType
---@field mode ParticleSystemCollisionMode
---@field dampen ParticleSystem.MinMaxCurve
---@field dampenMultiplier number
---@field bounce ParticleSystem.MinMaxCurve
---@field bounceMultiplier number
---@field lifetimeLoss ParticleSystem.MinMaxCurve
---@field lifetimeLossMultiplier number
---@field minKillSpeed number
---@field maxKillSpeed number
---@field collidesWith LayerMask
---@field enableDynamicColliders boolean
---@field maxCollisionShapes number
---@field quality ParticleSystemCollisionQuality
---@field voxelSize number
---@field radiusScale number
---@field sendCollisionMessages boolean
---@field colliderForce number
---@field multiplyColliderForceByCollisionAngle boolean
---@field multiplyColliderForceByParticleSpeed boolean
---@field multiplyColliderForceByParticleSize boolean
---@field planeCount number
---@field enableInteriorCollisions boolean
ParticleSystem.CollisionModule = {}
---@param transform Transform
function ParticleSystem.CollisionModule:AddPlane(transform) end
---@param index number
function ParticleSystem.CollisionModule:RemovePlane(index) end
---@param transform Transform
function ParticleSystem.CollisionModule:RemovePlane(transform) end
---@param index number
---@param transform Transform
function ParticleSystem.CollisionModule:SetPlane(index, transform) end
---@param index number
---@return Transform
function ParticleSystem.CollisionModule:GetPlane(index) end

---@class ParticleSystem.TriggerModule
---@field maxColliderCount number
---@field enabled boolean
---@field inside ParticleSystemOverlapAction
---@field outside ParticleSystemOverlapAction
---@field enter ParticleSystemOverlapAction
---@field exit ParticleSystemOverlapAction
---@field colliderQueryMode ParticleSystemColliderQueryMode
---@field radiusScale number
---@field colliderCount number
ParticleSystem.TriggerModule = {}
---@param collider Component
function ParticleSystem.TriggerModule:AddCollider(collider) end
---@param index number
function ParticleSystem.TriggerModule:RemoveCollider(index) end
---@param collider Component
function ParticleSystem.TriggerModule:RemoveCollider(collider) end
---@param index number
---@param collider Component
function ParticleSystem.TriggerModule:SetCollider(index, collider) end
---@param index number
---@return Component
function ParticleSystem.TriggerModule:GetCollider(index) end

---@class ParticleSystem.SubEmittersModule
---@field birth0 ParticleSystem
---@field birth1 ParticleSystem
---@field collision0 ParticleSystem
---@field collision1 ParticleSystem
---@field death0 ParticleSystem
---@field death1 ParticleSystem
---@field enabled boolean
---@field subEmittersCount number
ParticleSystem.SubEmittersModule = {}
---@param subEmitter ParticleSystem
---@param type ParticleSystemSubEmitterType
---@param properties ParticleSystemSubEmitterProperties
---@param emitProbability number
function ParticleSystem.SubEmittersModule:AddSubEmitter(subEmitter, type, properties, emitProbability) end
---@param subEmitter ParticleSystem
---@param type ParticleSystemSubEmitterType
---@param properties ParticleSystemSubEmitterProperties
function ParticleSystem.SubEmittersModule:AddSubEmitter(subEmitter, type, properties) end
---@param index number
function ParticleSystem.SubEmittersModule:RemoveSubEmitter(index) end
---@param subEmitter ParticleSystem
function ParticleSystem.SubEmittersModule:RemoveSubEmitter(subEmitter) end
---@param index number
---@param subEmitter ParticleSystem
function ParticleSystem.SubEmittersModule:SetSubEmitterSystem(index, subEmitter) end
---@param index number
---@param type ParticleSystemSubEmitterType
function ParticleSystem.SubEmittersModule:SetSubEmitterType(index, type) end
---@param index number
---@param properties ParticleSystemSubEmitterProperties
function ParticleSystem.SubEmittersModule:SetSubEmitterProperties(index, properties) end
---@param index number
---@param emitProbability number
function ParticleSystem.SubEmittersModule:SetSubEmitterEmitProbability(index, emitProbability) end
---@param index number
---@return ParticleSystem
function ParticleSystem.SubEmittersModule:GetSubEmitterSystem(index) end
---@param index number
---@return ParticleSystemSubEmitterType
function ParticleSystem.SubEmittersModule:GetSubEmitterType(index) end
---@param index number
---@return ParticleSystemSubEmitterProperties
function ParticleSystem.SubEmittersModule:GetSubEmitterProperties(index) end
---@param index number
---@return number
function ParticleSystem.SubEmittersModule:GetSubEmitterEmitProbability(index) end

---@class ParticleSystem.TextureSheetAnimationModule
---@field flipU number
---@field flipV number
---@field useRandomRow boolean
---@field enabled boolean
---@field mode ParticleSystemAnimationMode
---@field timeMode ParticleSystemAnimationTimeMode
---@field fps number
---@field numTilesX number
---@field numTilesY number
---@field animation ParticleSystemAnimationType
---@field rowMode ParticleSystemAnimationRowMode
---@field frameOverTime ParticleSystem.MinMaxCurve
---@field frameOverTimeMultiplier number
---@field startFrame ParticleSystem.MinMaxCurve
---@field startFrameMultiplier number
---@field cycleCount number
---@field rowIndex number
---@field uvChannelMask UVChannelFlags
---@field spriteCount number
---@field speedRange Vector2
ParticleSystem.TextureSheetAnimationModule = {}
---@param sprite Sprite
function ParticleSystem.TextureSheetAnimationModule:AddSprite(sprite) end
---@param index number
function ParticleSystem.TextureSheetAnimationModule:RemoveSprite(index) end
---@param index number
---@param sprite Sprite
function ParticleSystem.TextureSheetAnimationModule:SetSprite(index, sprite) end
---@param index number
---@return Sprite
function ParticleSystem.TextureSheetAnimationModule:GetSprite(index) end

---@class ParticleSystem.Particle
---@field lifetime number
---@field randomValue number
---@field size number
---@field color Color32
---@field position Vector3
---@field velocity Vector3
---@field animatedVelocity Vector3
---@field totalVelocity Vector3
---@field remainingLifetime number
---@field startLifetime number
---@field startColor Color32
---@field randomSeed number
---@field axisOfRotation Vector3
---@field startSize number
---@field startSize3D Vector3
---@field rotation number
---@field rotation3D Vector3
---@field angularVelocity number
---@field angularVelocity3D Vector3
ParticleSystem.Particle = {}
---@param system ParticleSystem
---@return number
function ParticleSystem.Particle:GetCurrentSize(system) end
---@param system ParticleSystem
---@return Vector3
function ParticleSystem.Particle:GetCurrentSize3D(system) end
---@param system ParticleSystem
---@return Color32
function ParticleSystem.Particle:GetCurrentColor(system) end
---@param index number
function ParticleSystem.Particle:SetMeshIndex(index) end
---@param system ParticleSystem
---@return number
function ParticleSystem.Particle:GetMeshIndex(system) end

---@class ParticleSystem.Burst
---@field time number
---@field count ParticleSystem.MinMaxCurve
---@field minCount number
---@field maxCount number
---@field cycleCount number
---@field repeatInterval number
---@field probability number
ParticleSystem.Burst = {}

---@class ParticleSystem.MinMaxCurve
---@field mode ParticleSystemCurveMode
---@field curveMultiplier number
---@field curveMax AnimationCurve
---@field curveMin AnimationCurve
---@field constantMax number
---@field constantMin number
---@field constant number
---@field curve AnimationCurve
ParticleSystem.MinMaxCurve = {}
---@param time number
---@return number
function ParticleSystem.MinMaxCurve:Evaluate(time) end
---@param time number
---@param lerpFactor number
---@return number
function ParticleSystem.MinMaxCurve:Evaluate(time, lerpFactor) end

---@class ParticleSystem.MinMaxGradient
---@field mode ParticleSystemGradientMode
---@field gradientMax Gradient
---@field gradientMin Gradient
---@field colorMax Color
---@field colorMin Color
---@field color Color
---@field gradient Gradient
ParticleSystem.MinMaxGradient = {}
---@param time number
---@return Color
function ParticleSystem.MinMaxGradient:Evaluate(time) end
---@param time number
---@param lerpFactor number
---@return Color
function ParticleSystem.MinMaxGradient:Evaluate(time, lerpFactor) end

---@class ParticleSystem.EmitParams
---@field particle ParticleSystem.Particle
---@field position Vector3
---@field applyShapeToPosition boolean
---@field velocity Vector3
---@field startLifetime number
---@field startSize number
---@field startSize3D Vector3
---@field axisOfRotation Vector3
---@field rotation number
---@field rotation3D Vector3
---@field angularVelocity number
---@field angularVelocity3D Vector3
---@field startColor Color32
---@field randomSeed number
---@field meshIndex number
ParticleSystem.EmitParams = {}
function ParticleSystem.EmitParams:ResetPosition() end
function ParticleSystem.EmitParams:ResetVelocity() end
function ParticleSystem.EmitParams:ResetAxisOfRotation() end
function ParticleSystem.EmitParams:ResetRotation() end
function ParticleSystem.EmitParams:ResetAngularVelocity() end
function ParticleSystem.EmitParams:ResetStartSize() end
function ParticleSystem.EmitParams:ResetStartColor() end
function ParticleSystem.EmitParams:ResetRandomSeed() end
function ParticleSystem.EmitParams:ResetStartLifetime() end
function ParticleSystem.EmitParams:ResetMeshIndex() end

---@class ParticleSystem.PlaybackState
ParticleSystem.PlaybackState = {}

---@class ParticleSystem.Trails
ParticleSystem.Trails = {}

---@class ParticleSystem.ColliderData
ParticleSystem.ColliderData = {}
---@param particleIndex number
---@return number
function ParticleSystem.ColliderData:GetColliderCount(particleIndex) end
---@param particleIndex number
---@param colliderIndex number
---@return Component
function ParticleSystem.ColliderData:GetCollider(particleIndex, colliderIndex) end

---@class ParticleSystem.VelocityOverLifetimeModule
---@field enabled boolean
---@field x ParticleSystem.MinMaxCurve
---@field y ParticleSystem.MinMaxCurve
---@field z ParticleSystem.MinMaxCurve
---@field xMultiplier number
---@field yMultiplier number
---@field zMultiplier number
---@field orbitalX ParticleSystem.MinMaxCurve
---@field orbitalY ParticleSystem.MinMaxCurve
---@field orbitalZ ParticleSystem.MinMaxCurve
---@field orbitalXMultiplier number
---@field orbitalYMultiplier number
---@field orbitalZMultiplier number
---@field orbitalOffsetX ParticleSystem.MinMaxCurve
---@field orbitalOffsetY ParticleSystem.MinMaxCurve
---@field orbitalOffsetZ ParticleSystem.MinMaxCurve
---@field orbitalOffsetXMultiplier number
---@field orbitalOffsetYMultiplier number
---@field orbitalOffsetZMultiplier number
---@field radial ParticleSystem.MinMaxCurve
---@field radialMultiplier number
---@field speedModifier ParticleSystem.MinMaxCurve
---@field speedModifierMultiplier number
---@field space ParticleSystemSimulationSpace
ParticleSystem.VelocityOverLifetimeModule = {}

---@class ParticleSystem.LimitVelocityOverLifetimeModule
---@field enabled boolean
---@field limitX ParticleSystem.MinMaxCurve
---@field limitXMultiplier number
---@field limitY ParticleSystem.MinMaxCurve
---@field limitYMultiplier number
---@field limitZ ParticleSystem.MinMaxCurve
---@field limitZMultiplier number
---@field limit ParticleSystem.MinMaxCurve
---@field limitMultiplier number
---@field dampen number
---@field separateAxes boolean
---@field space ParticleSystemSimulationSpace
---@field drag ParticleSystem.MinMaxCurve
---@field dragMultiplier number
---@field multiplyDragByParticleSize boolean
---@field multiplyDragByParticleVelocity boolean
ParticleSystem.LimitVelocityOverLifetimeModule = {}

---@class ParticleSystem.InheritVelocityModule
---@field enabled boolean
---@field mode ParticleSystemInheritVelocityMode
---@field curve ParticleSystem.MinMaxCurve
---@field curveMultiplier number
ParticleSystem.InheritVelocityModule = {}

---@class ParticleSystem.LifetimeByEmitterSpeedModule
---@field enabled boolean
---@field curve ParticleSystem.MinMaxCurve
---@field curveMultiplier number
---@field range Vector2
ParticleSystem.LifetimeByEmitterSpeedModule = {}

---@class ParticleSystem.ForceOverLifetimeModule
---@field enabled boolean
---@field x ParticleSystem.MinMaxCurve
---@field y ParticleSystem.MinMaxCurve
---@field z ParticleSystem.MinMaxCurve
---@field xMultiplier number
---@field yMultiplier number
---@field zMultiplier number
---@field space ParticleSystemSimulationSpace
---@field randomized boolean
ParticleSystem.ForceOverLifetimeModule = {}

---@class ParticleSystem.ColorOverLifetimeModule
---@field enabled boolean
---@field color ParticleSystem.MinMaxGradient
ParticleSystem.ColorOverLifetimeModule = {}

---@class ParticleSystem.ColorBySpeedModule
---@field enabled boolean
---@field color ParticleSystem.MinMaxGradient
---@field range Vector2
ParticleSystem.ColorBySpeedModule = {}

---@class ParticleSystem.SizeOverLifetimeModule
---@field enabled boolean
---@field size ParticleSystem.MinMaxCurve
---@field sizeMultiplier number
---@field x ParticleSystem.MinMaxCurve
---@field xMultiplier number
---@field y ParticleSystem.MinMaxCurve
---@field yMultiplier number
---@field z ParticleSystem.MinMaxCurve
---@field zMultiplier number
---@field separateAxes boolean
ParticleSystem.SizeOverLifetimeModule = {}

---@class ParticleSystem.SizeBySpeedModule
---@field enabled boolean
---@field size ParticleSystem.MinMaxCurve
---@field sizeMultiplier number
---@field x ParticleSystem.MinMaxCurve
---@field xMultiplier number
---@field y ParticleSystem.MinMaxCurve
---@field yMultiplier number
---@field z ParticleSystem.MinMaxCurve
---@field zMultiplier number
---@field separateAxes boolean
---@field range Vector2
ParticleSystem.SizeBySpeedModule = {}

---@class ParticleSystem.RotationOverLifetimeModule
---@field enabled boolean
---@field x ParticleSystem.MinMaxCurve
---@field xMultiplier number
---@field y ParticleSystem.MinMaxCurve
---@field yMultiplier number
---@field z ParticleSystem.MinMaxCurve
---@field zMultiplier number
---@field separateAxes boolean
ParticleSystem.RotationOverLifetimeModule = {}

---@class ParticleSystem.RotationBySpeedModule
---@field enabled boolean
---@field x ParticleSystem.MinMaxCurve
---@field xMultiplier number
---@field y ParticleSystem.MinMaxCurve
---@field yMultiplier number
---@field z ParticleSystem.MinMaxCurve
---@field zMultiplier number
---@field separateAxes boolean
---@field range Vector2
ParticleSystem.RotationBySpeedModule = {}

---@class ParticleSystem.ExternalForcesModule
---@field enabled boolean
---@field multiplier number
---@field multiplierCurve ParticleSystem.MinMaxCurve
---@field influenceFilter ParticleSystemGameObjectFilter
---@field influenceMask LayerMask
---@field influenceCount number
ParticleSystem.ExternalForcesModule = {}
---@param field ParticleSystemForceField
---@return boolean
function ParticleSystem.ExternalForcesModule:IsAffectedBy(field) end
---@param field ParticleSystemForceField
function ParticleSystem.ExternalForcesModule:AddInfluence(field) end
---@param index number
function ParticleSystem.ExternalForcesModule:RemoveInfluence(index) end
---@param field ParticleSystemForceField
function ParticleSystem.ExternalForcesModule:RemoveInfluence(field) end
function ParticleSystem.ExternalForcesModule:RemoveAllInfluences() end
---@param index number
---@param field ParticleSystemForceField
function ParticleSystem.ExternalForcesModule:SetInfluence(index, field) end
---@param index number
---@return ParticleSystemForceField
function ParticleSystem.ExternalForcesModule:GetInfluence(index) end

---@class ParticleSystem.NoiseModule
---@field enabled boolean
---@field separateAxes boolean
---@field strength ParticleSystem.MinMaxCurve
---@field strengthMultiplier number
---@field strengthX ParticleSystem.MinMaxCurve
---@field strengthXMultiplier number
---@field strengthY ParticleSystem.MinMaxCurve
---@field strengthYMultiplier number
---@field strengthZ ParticleSystem.MinMaxCurve
---@field strengthZMultiplier number
---@field frequency number
---@field damping boolean
---@field octaveCount number
---@field octaveMultiplier number
---@field octaveScale number
---@field quality ParticleSystemNoiseQuality
---@field scrollSpeed ParticleSystem.MinMaxCurve
---@field scrollSpeedMultiplier number
---@field remapEnabled boolean
---@field remap ParticleSystem.MinMaxCurve
---@field remapMultiplier number
---@field remapX ParticleSystem.MinMaxCurve
---@field remapXMultiplier number
---@field remapY ParticleSystem.MinMaxCurve
---@field remapYMultiplier number
---@field remapZ ParticleSystem.MinMaxCurve
---@field remapZMultiplier number
---@field positionAmount ParticleSystem.MinMaxCurve
---@field rotationAmount ParticleSystem.MinMaxCurve
---@field sizeAmount ParticleSystem.MinMaxCurve
ParticleSystem.NoiseModule = {}

---@class ParticleSystem.LightsModule
---@field enabled boolean
---@field ratio number
---@field useRandomDistribution boolean
---@field light Light
---@field useParticleColor boolean
---@field sizeAffectsRange boolean
---@field alphaAffectsIntensity boolean
---@field range ParticleSystem.MinMaxCurve
---@field rangeMultiplier number
---@field intensity ParticleSystem.MinMaxCurve
---@field intensityMultiplier number
---@field maxLights number
ParticleSystem.LightsModule = {}

---@class ParticleSystem.TrailModule
---@field enabled boolean
---@field mode ParticleSystemTrailMode
---@field ratio number
---@field lifetime ParticleSystem.MinMaxCurve
---@field lifetimeMultiplier number
---@field minVertexDistance number
---@field textureMode ParticleSystemTrailTextureMode
---@field worldSpace boolean
---@field dieWithParticles boolean
---@field sizeAffectsWidth boolean
---@field sizeAffectsLifetime boolean
---@field inheritParticleColor boolean
---@field colorOverLifetime ParticleSystem.MinMaxGradient
---@field widthOverTrail ParticleSystem.MinMaxCurve
---@field widthOverTrailMultiplier number
---@field colorOverTrail ParticleSystem.MinMaxGradient
---@field generateLightingData boolean
---@field ribbonCount number
---@field shadowBias number
---@field splitSubEmitterRibbons boolean
---@field attachRibbonsToTransform boolean
ParticleSystem.TrailModule = {}

---@class ParticleSystem.CustomDataModule
---@field enabled boolean
ParticleSystem.CustomDataModule = {}
---@param stream ParticleSystemCustomData
---@param mode ParticleSystemCustomDataMode
function ParticleSystem.CustomDataModule:SetMode(stream, mode) end
---@param stream ParticleSystemCustomData
---@return ParticleSystemCustomDataMode
function ParticleSystem.CustomDataModule:GetMode(stream) end
---@param stream ParticleSystemCustomData
---@param count number
function ParticleSystem.CustomDataModule:SetVectorComponentCount(stream, count) end
---@param stream ParticleSystemCustomData
---@return number
function ParticleSystem.CustomDataModule:GetVectorComponentCount(stream) end
---@param stream ParticleSystemCustomData
---@param component number
---@param curve ParticleSystem.MinMaxCurve
function ParticleSystem.CustomDataModule:SetVector(stream, component, curve) end
---@param stream ParticleSystemCustomData
---@param component number
---@return ParticleSystem.MinMaxCurve
function ParticleSystem.CustomDataModule:GetVector(stream, component) end
---@param stream ParticleSystemCustomData
---@param gradient ParticleSystem.MinMaxGradient
function ParticleSystem.CustomDataModule:SetColor(stream, gradient) end
---@param stream ParticleSystemCustomData
---@return ParticleSystem.MinMaxGradient
function ParticleSystem.CustomDataModule:GetColor(stream) end

---@class ParticleSystemAnimationMode
---@field Grid ParticleSystemAnimationMode
---@field Sprites ParticleSystemAnimationMode
ParticleSystemAnimationMode = {}

---@class ParticleSystemAnimationRowMode
---@field Custom ParticleSystemAnimationRowMode
---@field Random ParticleSystemAnimationRowMode
---@field MeshIndex ParticleSystemAnimationRowMode
ParticleSystemAnimationRowMode = {}

---@class ParticleSystemAnimationTimeMode
---@field Lifetime ParticleSystemAnimationTimeMode
---@field Speed ParticleSystemAnimationTimeMode
---@field FPS ParticleSystemAnimationTimeMode
ParticleSystemAnimationTimeMode = {}

---@class ParticleSystemAnimationType
---@field WholeSheet ParticleSystemAnimationType
---@field SingleRow ParticleSystemAnimationType
ParticleSystemAnimationType = {}

---@class ParticleSystemColliderQueryMode
---@field Disabled ParticleSystemColliderQueryMode
---@field One ParticleSystemColliderQueryMode
---@field All ParticleSystemColliderQueryMode
ParticleSystemColliderQueryMode = {}

---@class ParticleSystemCollisionMode
---@field Collision3D ParticleSystemCollisionMode
---@field Collision2D ParticleSystemCollisionMode
ParticleSystemCollisionMode = {}

---@class ParticleSystemCollisionQuality
---@field High ParticleSystemCollisionQuality
---@field Medium ParticleSystemCollisionQuality
---@field Low ParticleSystemCollisionQuality
ParticleSystemCollisionQuality = {}

---@class ParticleSystemCollisionType
---@field Planes ParticleSystemCollisionType
---@field World ParticleSystemCollisionType
ParticleSystemCollisionType = {}

---@class ParticleSystemCullingMode
---@field Automatic ParticleSystemCullingMode
---@field PauseAndCatchup ParticleSystemCullingMode
---@field Pause ParticleSystemCullingMode
---@field AlwaysSimulate ParticleSystemCullingMode
ParticleSystemCullingMode = {}

---@class ParticleSystemCurveMode
---@field Constant ParticleSystemCurveMode
---@field Curve ParticleSystemCurveMode
---@field TwoCurves ParticleSystemCurveMode
---@field TwoConstants ParticleSystemCurveMode
ParticleSystemCurveMode = {}

---@class ParticleSystemCustomData
---@field Custom1 ParticleSystemCustomData
---@field Custom2 ParticleSystemCustomData
ParticleSystemCustomData = {}

---@class ParticleSystemCustomDataMode
---@field Disabled ParticleSystemCustomDataMode
---@field Vector ParticleSystemCustomDataMode
---@field Color ParticleSystemCustomDataMode
ParticleSystemCustomDataMode = {}

---@class ParticleSystemEmissionType
---@field Time ParticleSystemEmissionType
---@field Distance ParticleSystemEmissionType
ParticleSystemEmissionType = {}

---@class ParticleSystemEmitterVelocityMode
---@field Transform ParticleSystemEmitterVelocityMode
---@field Rigidbody ParticleSystemEmitterVelocityMode
ParticleSystemEmitterVelocityMode = {}

---@class ParticleSystemForceField : Component
---@field shape ParticleSystemForceFieldShape
---@field startRange number
---@field endRange number
---@field length number
---@field gravityFocus number
---@field rotationRandomness Vector2
---@field multiplyDragByParticleSize boolean
---@field multiplyDragByParticleVelocity boolean
---@field vectorField Texture3D
---@field directionX ParticleSystem.MinMaxCurve
---@field directionY ParticleSystem.MinMaxCurve
---@field directionZ ParticleSystem.MinMaxCurve
---@field gravity ParticleSystem.MinMaxCurve
---@field rotationSpeed ParticleSystem.MinMaxCurve
---@field rotationAttraction ParticleSystem.MinMaxCurve
---@field drag ParticleSystem.MinMaxCurve
---@field vectorFieldSpeed ParticleSystem.MinMaxCurve
---@field vectorFieldAttraction ParticleSystem.MinMaxCurve
ParticleSystemForceField = {}

---@class ParticleSystemForceFieldShape
---@field Sphere ParticleSystemForceFieldShape
---@field Hemisphere ParticleSystemForceFieldShape
---@field Cylinder ParticleSystemForceFieldShape
---@field Box ParticleSystemForceFieldShape
ParticleSystemForceFieldShape = {}

---@class ParticleSystemGameObjectFilter
---@field LayerMask ParticleSystemGameObjectFilter
---@field List ParticleSystemGameObjectFilter
---@field LayerMaskAndList ParticleSystemGameObjectFilter
ParticleSystemGameObjectFilter = {}

---@class ParticleSystemGradientMode
---@field Color ParticleSystemGradientMode
---@field Gradient ParticleSystemGradientMode
---@field TwoColors ParticleSystemGradientMode
---@field TwoGradients ParticleSystemGradientMode
---@field RandomColor ParticleSystemGradientMode
ParticleSystemGradientMode = {}

---@class ParticleSystemInheritVelocityMode
---@field Initial ParticleSystemInheritVelocityMode
---@field Current ParticleSystemInheritVelocityMode
ParticleSystemInheritVelocityMode = {}

---@class ParticleSystemMeshShapeType
---@field Vertex ParticleSystemMeshShapeType
---@field Edge ParticleSystemMeshShapeType
---@field Triangle ParticleSystemMeshShapeType
ParticleSystemMeshShapeType = {}

---@class ParticleSystemNoiseQuality
---@field Low ParticleSystemNoiseQuality
---@field Medium ParticleSystemNoiseQuality
---@field High ParticleSystemNoiseQuality
ParticleSystemNoiseQuality = {}

---@class ParticleSystemOverlapAction
---@field Ignore ParticleSystemOverlapAction
---@field Kill ParticleSystemOverlapAction
---@field Callback ParticleSystemOverlapAction
ParticleSystemOverlapAction = {}

---@class ParticleSystemRenderer : Renderer
---@field alignment ParticleSystemRenderSpace
---@field renderMode ParticleSystemRenderMode
---@field sortMode ParticleSystemSortMode
---@field lengthScale number
---@field velocityScale number
---@field cameraVelocityScale number
---@field normalDirection number
---@field shadowBias number
---@field sortingFudge number
---@field minParticleSize number
---@field maxParticleSize number
---@field pivot Vector3
---@field flip Vector3
---@field maskInteraction SpriteMaskInteraction
---@field trailMaterial Material
---@field enableGPUInstancing boolean
---@field allowRoll boolean
---@field freeformStretching boolean
---@field rotateWithStretchDirection boolean
---@field mesh Mesh
---@field meshCount number
---@field activeVertexStreamsCount number
ParticleSystemRenderer = {}
---@param streams ParticleSystemVertexStreams
function ParticleSystemRenderer:EnableVertexStreams(streams) end
---@param streams ParticleSystemVertexStreams
function ParticleSystemRenderer:DisableVertexStreams(streams) end
---@param streams ParticleSystemVertexStreams
---@return boolean
function ParticleSystemRenderer:AreVertexStreamsEnabled(streams) end
---@param streams ParticleSystemVertexStreams
---@return ParticleSystemVertexStreams
function ParticleSystemRenderer:GetEnabledVertexStreams(streams) end
---@return number, Mesh[]
function ParticleSystemRenderer:GetMeshes() end
---@param meshes Mesh[]
---@param size number
function ParticleSystemRenderer:SetMeshes(meshes, size) end
---@param meshes Mesh[]
function ParticleSystemRenderer:SetMeshes(meshes) end
---@param mesh Mesh
---@param useTransform boolean
function ParticleSystemRenderer:BakeMesh(mesh, useTransform) end
---@param mesh Mesh
---@param camera Camera
---@param useTransform boolean
function ParticleSystemRenderer:BakeMesh(mesh, camera, useTransform) end
---@param mesh Mesh
---@param useTransform boolean
function ParticleSystemRenderer:BakeTrailsMesh(mesh, useTransform) end
---@param mesh Mesh
---@param camera Camera
---@param useTransform boolean
function ParticleSystemRenderer:BakeTrailsMesh(mesh, camera, useTransform) end
---@param streams List_ParticleSystemVertexStream_
function ParticleSystemRenderer:SetActiveVertexStreams(streams) end
---@param streams List_ParticleSystemVertexStream_
function ParticleSystemRenderer:GetActiveVertexStreams(streams) end

---@class ParticleSystemRenderMode
---@field Billboard ParticleSystemRenderMode
---@field Stretch ParticleSystemRenderMode
---@field HorizontalBillboard ParticleSystemRenderMode
---@field VerticalBillboard ParticleSystemRenderMode
---@field Mesh ParticleSystemRenderMode
---@field None ParticleSystemRenderMode
ParticleSystemRenderMode = {}

---@class ParticleSystemRenderSpace
---@field View ParticleSystemRenderSpace
---@field World ParticleSystemRenderSpace
---@field Local ParticleSystemRenderSpace
---@field Facing ParticleSystemRenderSpace
---@field Velocity ParticleSystemRenderSpace
ParticleSystemRenderSpace = {}

---@class ParticleSystemRingBufferMode
---@field Disabled ParticleSystemRingBufferMode
---@field PauseUntilReplaced ParticleSystemRingBufferMode
---@field LoopUntilReplaced ParticleSystemRingBufferMode
ParticleSystemRingBufferMode = {}

---@class ParticleSystemScalingMode
---@field Hierarchy ParticleSystemScalingMode
---@field Local ParticleSystemScalingMode
---@field Shape ParticleSystemScalingMode
ParticleSystemScalingMode = {}

---@class ParticleSystemShapeMultiModeValue
---@field Random ParticleSystemShapeMultiModeValue
---@field Loop ParticleSystemShapeMultiModeValue
---@field PingPong ParticleSystemShapeMultiModeValue
---@field BurstSpread ParticleSystemShapeMultiModeValue
ParticleSystemShapeMultiModeValue = {}

---@class ParticleSystemShapeTextureChannel
---@field Red ParticleSystemShapeTextureChannel
---@field Green ParticleSystemShapeTextureChannel
---@field Blue ParticleSystemShapeTextureChannel
---@field Alpha ParticleSystemShapeTextureChannel
ParticleSystemShapeTextureChannel = {}

---@class ParticleSystemShapeType
---@field Sphere ParticleSystemShapeType
---@field SphereShell ParticleSystemShapeType
---@field Hemisphere ParticleSystemShapeType
---@field HemisphereShell ParticleSystemShapeType
---@field Cone ParticleSystemShapeType
---@field Box ParticleSystemShapeType
---@field Mesh ParticleSystemShapeType
---@field ConeShell ParticleSystemShapeType
---@field ConeVolume ParticleSystemShapeType
---@field ConeVolumeShell ParticleSystemShapeType
---@field Circle ParticleSystemShapeType
---@field CircleEdge ParticleSystemShapeType
---@field SingleSidedEdge ParticleSystemShapeType
---@field MeshRenderer ParticleSystemShapeType
---@field SkinnedMeshRenderer ParticleSystemShapeType
---@field BoxShell ParticleSystemShapeType
---@field BoxEdge ParticleSystemShapeType
---@field Donut ParticleSystemShapeType
---@field Rectangle ParticleSystemShapeType
---@field Sprite ParticleSystemShapeType
---@field SpriteRenderer ParticleSystemShapeType
ParticleSystemShapeType = {}

---@class ParticleSystemSimulationSpace
---@field Local ParticleSystemSimulationSpace
---@field World ParticleSystemSimulationSpace
---@field Custom ParticleSystemSimulationSpace
ParticleSystemSimulationSpace = {}

---@class ParticleSystemSortMode
---@field None ParticleSystemSortMode
---@field Distance ParticleSystemSortMode
---@field OldestInFront ParticleSystemSortMode
---@field YoungestInFront ParticleSystemSortMode
---@field Depth ParticleSystemSortMode
ParticleSystemSortMode = {}

---@class ParticleSystemStopAction
---@field None ParticleSystemStopAction
---@field Disable ParticleSystemStopAction
---@field Destroy ParticleSystemStopAction
---@field Callback ParticleSystemStopAction
ParticleSystemStopAction = {}

---@class ParticleSystemStopBehavior
---@field StopEmittingAndClear ParticleSystemStopBehavior
---@field StopEmitting ParticleSystemStopBehavior
ParticleSystemStopBehavior = {}

---@class ParticleSystemSubEmitterProperties
---@field InheritNothing ParticleSystemSubEmitterProperties
---@field InheritEverything ParticleSystemSubEmitterProperties
---@field InheritColor ParticleSystemSubEmitterProperties
---@field InheritSize ParticleSystemSubEmitterProperties
---@field InheritRotation ParticleSystemSubEmitterProperties
---@field InheritLifetime ParticleSystemSubEmitterProperties
---@field InheritDuration ParticleSystemSubEmitterProperties
ParticleSystemSubEmitterProperties = {}

---@class ParticleSystemSubEmitterType
---@field Birth ParticleSystemSubEmitterType
---@field Collision ParticleSystemSubEmitterType
---@field Death ParticleSystemSubEmitterType
---@field Trigger ParticleSystemSubEmitterType
---@field Manual ParticleSystemSubEmitterType
ParticleSystemSubEmitterType = {}

---@class ParticleSystemTrailMode
---@field PerParticle ParticleSystemTrailMode
---@field Ribbon ParticleSystemTrailMode
ParticleSystemTrailMode = {}

---@class ParticleSystemTrailTextureMode
---@field Stretch ParticleSystemTrailTextureMode
---@field Tile ParticleSystemTrailTextureMode
---@field DistributePerSegment ParticleSystemTrailTextureMode
---@field RepeatPerSegment ParticleSystemTrailTextureMode
ParticleSystemTrailTextureMode = {}

---@class ParticleSystemTriggerEventType
---@field Inside ParticleSystemTriggerEventType
---@field Outside ParticleSystemTriggerEventType
---@field Enter ParticleSystemTriggerEventType
---@field Exit ParticleSystemTriggerEventType
ParticleSystemTriggerEventType = {}

---@class ParticleSystemVertexStream
---@field Position ParticleSystemVertexStream
---@field Normal ParticleSystemVertexStream
---@field Tangent ParticleSystemVertexStream
---@field Color ParticleSystemVertexStream
---@field UV ParticleSystemVertexStream
---@field UV2 ParticleSystemVertexStream
---@field UV3 ParticleSystemVertexStream
---@field UV4 ParticleSystemVertexStream
---@field AnimBlend ParticleSystemVertexStream
---@field AnimFrame ParticleSystemVertexStream
---@field Center ParticleSystemVertexStream
---@field VertexID ParticleSystemVertexStream
---@field SizeX ParticleSystemVertexStream
---@field SizeXY ParticleSystemVertexStream
---@field SizeXYZ ParticleSystemVertexStream
---@field Rotation ParticleSystemVertexStream
---@field Rotation3D ParticleSystemVertexStream
---@field RotationSpeed ParticleSystemVertexStream
---@field RotationSpeed3D ParticleSystemVertexStream
---@field Velocity ParticleSystemVertexStream
---@field Speed ParticleSystemVertexStream
---@field AgePercent ParticleSystemVertexStream
---@field InvStartLifetime ParticleSystemVertexStream
---@field StableRandomX ParticleSystemVertexStream
---@field StableRandomXY ParticleSystemVertexStream
---@field StableRandomXYZ ParticleSystemVertexStream
---@field StableRandomXYZW ParticleSystemVertexStream
---@field VaryingRandomX ParticleSystemVertexStream
---@field VaryingRandomXY ParticleSystemVertexStream
---@field VaryingRandomXYZ ParticleSystemVertexStream
---@field VaryingRandomXYZW ParticleSystemVertexStream
---@field Custom1X ParticleSystemVertexStream
---@field Custom1XY ParticleSystemVertexStream
---@field Custom1XYZ ParticleSystemVertexStream
---@field Custom1XYZW ParticleSystemVertexStream
---@field Custom2X ParticleSystemVertexStream
---@field Custom2XY ParticleSystemVertexStream
---@field Custom2XYZ ParticleSystemVertexStream
---@field Custom2XYZW ParticleSystemVertexStream
---@field NoiseSumX ParticleSystemVertexStream
---@field NoiseSumXY ParticleSystemVertexStream
---@field NoiseSumXYZ ParticleSystemVertexStream
---@field NoiseImpulseX ParticleSystemVertexStream
---@field NoiseImpulseXY ParticleSystemVertexStream
---@field NoiseImpulseXYZ ParticleSystemVertexStream
---@field MeshIndex ParticleSystemVertexStream
ParticleSystemVertexStream = {}

---@class ParticleSystemVertexStreams
---@field Position ParticleSystemVertexStreams
---@field Normal ParticleSystemVertexStreams
---@field Tangent ParticleSystemVertexStreams
---@field Color ParticleSystemVertexStreams
---@field UV ParticleSystemVertexStreams
---@field UV2BlendAndFrame ParticleSystemVertexStreams
---@field CenterAndVertexID ParticleSystemVertexStreams
---@field Size ParticleSystemVertexStreams
---@field Rotation ParticleSystemVertexStreams
---@field Velocity ParticleSystemVertexStreams
---@field Lifetime ParticleSystemVertexStreams
---@field Custom1 ParticleSystemVertexStreams
---@field Custom2 ParticleSystemVertexStreams
---@field Random ParticleSystemVertexStreams
---@field None ParticleSystemVertexStreams
---@field All ParticleSystemVertexStreams
ParticleSystemVertexStreams = {}

---@class UVChannelFlags
---@field UV0 UVChannelFlags
---@field UV1 UVChannelFlags
---@field UV2 UVChannelFlags
---@field UV3 UVChannelFlags
UVChannelFlags = {}

---@class AbstractEventData
---@field used boolean
AbstractEventData = {}
function AbstractEventData:Reset() end
function AbstractEventData:Use() end

---@class AnimationTriggers
---@field normalTrigger string
---@field highlightedTrigger string
---@field pressedTrigger string
---@field selectedTrigger string
---@field disabledTrigger string
AnimationTriggers = {}

---@class AspectRatioFitter : UIBehaviour
---@field aspectMode AspectRatioFitter.AspectMode
---@field aspectRatio number
AspectRatioFitter = {}
function AspectRatioFitter:SetLayoutHorizontal() end
function AspectRatioFitter:SetLayoutVertical() end
---@return boolean
function AspectRatioFitter:IsComponentValidOnObject() end
---@return boolean
function AspectRatioFitter:IsAspectModeValid() end

---@class AspectRatioFitter.AspectMode
---@field None AspectRatioFitter.AspectMode
---@field WidthControlsHeight AspectRatioFitter.AspectMode
---@field HeightControlsWidth AspectRatioFitter.AspectMode
---@field FitInParent AspectRatioFitter.AspectMode
---@field EnvelopeParent AspectRatioFitter.AspectMode
AspectRatioFitter.AspectMode = {}

---@class AxisEventData : BaseEventData
---@field moveVector Vector2
---@field moveDir MoveDirection
AxisEventData = {}

---@class BaseEventData : AbstractEventData
---@field currentInputModule BaseInputModule
---@field selectedObject GameObject
BaseEventData = {}

---@class BaseInput : UIBehaviour
---@field compositionString string
---@field imeCompositionMode IMECompositionMode
---@field compositionCursorPos Vector2
---@field mousePresent boolean
---@field mousePosition Vector2
---@field mouseScrollDelta Vector2
---@field touchSupported boolean
---@field touchCount number
BaseInput = {}
---@param button number
---@return boolean
function BaseInput:GetMouseButtonDown(button) end
---@param button number
---@return boolean
function BaseInput:GetMouseButtonUp(button) end
---@param button number
---@return boolean
function BaseInput:GetMouseButton(button) end
---@param index number
---@return Touch
function BaseInput:GetTouch(index) end
---@param axisName string
---@return number
function BaseInput:GetAxisRaw(axisName) end
---@param buttonName string
---@return boolean
function BaseInput:GetButtonDown(buttonName) end

---@class BaseInputModule : UIBehaviour
---@field input BaseInput
---@field inputOverride BaseInput
BaseInputModule = {}
function BaseInputModule:Process() end
---@param pointerId number
---@return boolean
function BaseInputModule:IsPointerOverGameObject(pointerId) end
---@return boolean
function BaseInputModule:ShouldActivateModule() end
function BaseInputModule:DeactivateModule() end
function BaseInputModule:ActivateModule() end
function BaseInputModule:UpdateModule() end
---@return boolean
function BaseInputModule:IsModuleSupported() end

---@class BaseMeshEffect : UIBehaviour
BaseMeshEffect = {}
---@param mesh Mesh
function BaseMeshEffect:ModifyMesh(mesh) end
---@param vh VertexHelper
function BaseMeshEffect:ModifyMesh(vh) end

---@class BaseRaycaster : UIBehaviour
---@field eventCamera Camera
---@field priority number
---@field sortOrderPriority number
---@field renderOrderPriority number
---@field rootRaycaster BaseRaycaster
BaseRaycaster = {}
---@param eventData PointerEventData
---@param resultAppendList List_RaycastResult_
function BaseRaycaster:Raycast(eventData, resultAppendList) end
---@return string
function BaseRaycaster:ToString() end

---@class BaseVertexEffect
BaseVertexEffect = {}
---@param vertices List_UIVertex_
function BaseVertexEffect:ModifyVertices(vertices) end

---@class Button : Selectable
---@field onClick Button.ButtonClickedEvent
Button = {}
---@param eventData PointerEventData
function Button:OnPointerClick(eventData) end
---@param eventData BaseEventData
function Button:OnSubmit(eventData) end

---@class Button.ButtonClickedEvent : UnityEvent
Button.ButtonClickedEvent = {}

---@class CanvasScaler : UIBehaviour
---@field uiScaleMode CanvasScaler.ScaleMode
---@field referencePixelsPerUnit number
---@field scaleFactor number
---@field referenceResolution Vector2
---@field screenMatchMode CanvasScaler.ScreenMatchMode
---@field matchWidthOrHeight number
---@field physicalUnit CanvasScaler.Unit
---@field fallbackScreenDPI number
---@field defaultSpriteDPI number
---@field dynamicPixelsPerUnit number
CanvasScaler = {}

---@class CanvasScaler.ScaleMode
---@field ConstantPixelSize CanvasScaler.ScaleMode
---@field ScaleWithScreenSize CanvasScaler.ScaleMode
---@field ConstantPhysicalSize CanvasScaler.ScaleMode
CanvasScaler.ScaleMode = {}

---@class CanvasScaler.ScreenMatchMode
---@field MatchWidthOrHeight CanvasScaler.ScreenMatchMode
---@field Expand CanvasScaler.ScreenMatchMode
---@field Shrink CanvasScaler.ScreenMatchMode
CanvasScaler.ScreenMatchMode = {}

---@class CanvasScaler.Unit
---@field Centimeters CanvasScaler.Unit
---@field Millimeters CanvasScaler.Unit
---@field Inches CanvasScaler.Unit
---@field Points CanvasScaler.Unit
---@field Picas CanvasScaler.Unit
CanvasScaler.Unit = {}

---@class CanvasUpdate
---@field Prelayout CanvasUpdate
---@field Layout CanvasUpdate
---@field PostLayout CanvasUpdate
---@field PreRender CanvasUpdate
---@field LatePreRender CanvasUpdate
---@field MaxUpdateValue CanvasUpdate
CanvasUpdate = {}

---@class CanvasUpdateRegistry
---@field instance CanvasUpdateRegistry
CanvasUpdateRegistry = {}
---@param element ICanvasElement
function CanvasUpdateRegistry.RegisterCanvasElementForLayoutRebuild(element) end
---@param element ICanvasElement
---@return boolean
function CanvasUpdateRegistry.TryRegisterCanvasElementForLayoutRebuild(element) end
---@param element ICanvasElement
function CanvasUpdateRegistry.RegisterCanvasElementForGraphicRebuild(element) end
---@param element ICanvasElement
---@return boolean
function CanvasUpdateRegistry.TryRegisterCanvasElementForGraphicRebuild(element) end
---@param element ICanvasElement
function CanvasUpdateRegistry.UnRegisterCanvasElementForRebuild(element) end
---@return boolean
function CanvasUpdateRegistry.IsRebuildingLayout() end
---@return boolean
function CanvasUpdateRegistry.IsRebuildingGraphics() end

---@class ClipperRegistry
---@field instance ClipperRegistry
ClipperRegistry = {}
function ClipperRegistry:Cull() end
---@param c IClipper
function ClipperRegistry.Register(c) end
---@param c IClipper
function ClipperRegistry.Unregister(c) end

---@class Clipping
Clipping = {}
---@param rectMaskParents List_RectMask2D_
---@return Rect, boolean
function Clipping.FindCullAndClipWorldRect(rectMaskParents) end

---@class ColorBlock
---@field defaultColorBlock ColorBlock
---@field normalColor Color
---@field highlightedColor Color
---@field pressedColor Color
---@field selectedColor Color
---@field disabledColor Color
---@field colorMultiplier number
---@field fadeDuration number
ColorBlock = {}
---@param obj any
---@return boolean
function ColorBlock:Equals(obj) end
---@param other ColorBlock
---@return boolean
function ColorBlock:Equals(other) end
---@return number
function ColorBlock:GetHashCode() end

---@class ContentSizeFitter : UIBehaviour
---@field horizontalFit ContentSizeFitter.FitMode
---@field verticalFit ContentSizeFitter.FitMode
ContentSizeFitter = {}
function ContentSizeFitter:SetLayoutHorizontal() end
function ContentSizeFitter:SetLayoutVertical() end

---@class ContentSizeFitter.FitMode
---@field Unconstrained ContentSizeFitter.FitMode
---@field MinSize ContentSizeFitter.FitMode
---@field PreferredSize ContentSizeFitter.FitMode
ContentSizeFitter.FitMode = {}

---@class DefaultControls
---@field factory DefaultControls.IFactoryControls
DefaultControls = {}
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreatePanel(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateButton(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateText(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateImage(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateRawImage(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateSlider(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateScrollbar(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateToggle(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateInputField(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateDropdown(resources) end
---@param resources DefaultControls.Resources
---@return GameObject
function DefaultControls.CreateScrollView(resources) end

---@class DefaultControls.IFactoryControls
DefaultControls.IFactoryControls = {}
---@param name string
---@param components Type[]
---@return GameObject
function DefaultControls.IFactoryControls:CreateGameObject(name, components) end

---@class DefaultControls.Resources
---@field standard Sprite
---@field background Sprite
---@field inputField Sprite
---@field knob Sprite
---@field checkmark Sprite
---@field dropdown Sprite
---@field mask Sprite
DefaultControls.Resources = {}

---@class Dropdown : Selectable
---@field template RectTransform
---@field captionText Text
---@field captionImage Image
---@field itemText Text
---@field itemImage Image
---@field options List_Dropdown.OptionData_
---@field onValueChanged Dropdown.DropdownEvent
---@field alphaFadeSpeed number
---@field value number
Dropdown = {}
---@param input number
function Dropdown:SetValueWithoutNotify(input) end
function Dropdown:RefreshShownValue() end
---@param options List_Dropdown.OptionData_
function Dropdown:AddOptions(options) end
---@param options List_string_
function Dropdown:AddOptions(options) end
---@param options List_Sprite_
function Dropdown:AddOptions(options) end
function Dropdown:ClearOptions() end
---@param eventData PointerEventData
function Dropdown:OnPointerClick(eventData) end
---@param eventData BaseEventData
function Dropdown:OnSubmit(eventData) end
---@param eventData BaseEventData
function Dropdown:OnCancel(eventData) end
function Dropdown:Show() end
function Dropdown:Hide() end

---@class Dropdown.OptionData
---@field text string
---@field image Sprite
Dropdown.OptionData = {}

---@class Dropdown.OptionDataList
---@field options List_Dropdown.OptionData_
Dropdown.OptionDataList = {}

---@class Dropdown.DropdownEvent : UnityEvent_number_
Dropdown.DropdownEvent = {}

---@class EventHandle
---@field Unused EventHandle
---@field Used EventHandle
EventHandle = {}

---@class EventSystem : UIBehaviour
---@field current EventSystem
---@field sendNavigationEvents boolean
---@field pixelDragThreshold number
---@field currentInputModule BaseInputModule
---@field firstSelectedGameObject GameObject
---@field currentSelectedGameObject GameObject
---@field lastSelectedGameObject GameObject
---@field isFocused boolean
---@field alreadySelecting boolean
EventSystem = {}
function EventSystem:UpdateModules() end
---@param selected GameObject
---@param pointer BaseEventData
function EventSystem:SetSelectedGameObject(selected, pointer) end
---@param selected GameObject
function EventSystem:SetSelectedGameObject(selected) end
---@param eventData PointerEventData
---@param raycastResults List_RaycastResult_
function EventSystem:RaycastAll(eventData, raycastResults) end
---@return boolean
function EventSystem:IsPointerOverGameObject() end
---@param pointerId number
---@return boolean
function EventSystem:IsPointerOverGameObject(pointerId) end
---@return string
function EventSystem:ToString() end

---@class EventTrigger : MonoBehaviour
---@field delegates List_EventTrigger.Entry_
---@field triggers List_EventTrigger.Entry_
EventTrigger = {}
---@param eventData PointerEventData
function EventTrigger:OnPointerEnter(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnPointerExit(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnDrag(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnDrop(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnPointerDown(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnPointerUp(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnPointerClick(eventData) end
---@param eventData BaseEventData
function EventTrigger:OnSelect(eventData) end
---@param eventData BaseEventData
function EventTrigger:OnDeselect(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnScroll(eventData) end
---@param eventData AxisEventData
function EventTrigger:OnMove(eventData) end
---@param eventData BaseEventData
function EventTrigger:OnUpdateSelected(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnInitializePotentialDrag(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnBeginDrag(eventData) end
---@param eventData PointerEventData
function EventTrigger:OnEndDrag(eventData) end
---@param eventData BaseEventData
function EventTrigger:OnSubmit(eventData) end
---@param eventData BaseEventData
function EventTrigger:OnCancel(eventData) end

---@class EventTrigger.TriggerEvent : UnityEvent_BaseEventData_
EventTrigger.TriggerEvent = {}

---@class EventTrigger.Entry
---@field eventID EventTriggerType
---@field callback EventTrigger.TriggerEvent
EventTrigger.Entry = {}

---@class EventTriggerType
---@field PointerEnter EventTriggerType
---@field PointerExit EventTriggerType
---@field PointerDown EventTriggerType
---@field PointerUp EventTriggerType
---@field PointerClick EventTriggerType
---@field Drag EventTriggerType
---@field Drop EventTriggerType
---@field Scroll EventTriggerType
---@field UpdateSelected EventTriggerType
---@field Select EventTriggerType
---@field Deselect EventTriggerType
---@field Move EventTriggerType
---@field InitializePotentialDrag EventTriggerType
---@field BeginDrag EventTriggerType
---@field EndDrag EventTriggerType
---@field Submit EventTriggerType
---@field Cancel EventTriggerType
EventTriggerType = {}

---@class ExecuteEvents
---@field pointerEnterHandler EventFunction_IPointerEnterHandler_
---@field pointerExitHandler EventFunction_IPointerExitHandler_
---@field pointerDownHandler EventFunction_IPointerDownHandler_
---@field pointerUpHandler EventFunction_IPointerUpHandler_
---@field pointerClickHandler EventFunction_IPointerClickHandler_
---@field initializePotentialDrag EventFunction_IInitializePotentialDragHandler_
---@field beginDragHandler EventFunction_IBeginDragHandler_
---@field dragHandler EventFunction_IDragHandler_
---@field endDragHandler EventFunction_IEndDragHandler_
---@field dropHandler EventFunction_IDropHandler_
---@field scrollHandler EventFunction_IScrollHandler_
---@field updateSelectedHandler EventFunction_IUpdateSelectedHandler_
---@field selectHandler EventFunction_ISelectHandler_
---@field deselectHandler EventFunction_IDeselectHandler_
---@field moveHandler EventFunction_IMoveHandler_
---@field submitHandler EventFunction_ISubmitHandler_
---@field cancelHandler EventFunction_ICancelHandler_
ExecuteEvents = {}
---@param data BaseEventData
---@return T
function ExecuteEvents.ValidateEventData(data) end
---@param target GameObject
---@param eventData BaseEventData
---@param functor EventFunction_T_
---@return boolean
function ExecuteEvents.Execute(target, eventData, functor) end
---@param root GameObject
---@param eventData BaseEventData
---@param callbackFunction EventFunction_T_
---@return GameObject
function ExecuteEvents.ExecuteHierarchy(root, eventData, callbackFunction) end
---@param go GameObject
---@return boolean
function ExecuteEvents.CanHandleEvent(go) end
---@param root GameObject
---@return GameObject
function ExecuteEvents.GetEventHandler(root) end

---@class ExecuteEvents.EventFunction_1 : MulticastDelegate
ExecuteEvents.EventFunction_1 = {}
---@param handler ExecuteEvents.EventFunction_1.T1
---@param eventData BaseEventData
function ExecuteEvents.EventFunction_1:Invoke(handler, eventData) end
---@param handler ExecuteEvents.EventFunction_1.T1
---@param eventData BaseEventData
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function ExecuteEvents.EventFunction_1:BeginInvoke(handler, eventData, callback, object) end
---@param result IAsyncResult
function ExecuteEvents.EventFunction_1:EndInvoke(result) end

---@class FontData
---@field defaultFontData FontData
---@field font Font
---@field fontSize number
---@field fontStyle FontStyle
---@field bestFit boolean
---@field minSize number
---@field maxSize number
---@field alignment TextAnchor
---@field alignByGeometry boolean
---@field richText boolean
---@field horizontalOverflow HorizontalWrapMode
---@field verticalOverflow VerticalWrapMode
---@field lineSpacing number
FontData = {}

---@class FontUpdateTracker
FontUpdateTracker = {}
---@param t Text
function FontUpdateTracker.TrackText(t) end
---@param t Text
function FontUpdateTracker.UntrackText(t) end

---@class Graphic : UIBehaviour
---@field defaultGraphicMaterial Material
---@field color Color
---@field raycastTarget boolean
---@field raycastPadding Vector4
---@field depth number
---@field rectTransform RectTransform
---@field canvas Canvas
---@field canvasRenderer CanvasRenderer
---@field defaultMaterial Material
---@field material Material
---@field materialForRendering Material
---@field mainTexture Texture
Graphic = {}
function Graphic:SetAllDirty() end
function Graphic:SetLayoutDirty() end
function Graphic:SetVerticesDirty() end
function Graphic:SetMaterialDirty() end
function Graphic:OnCullingChanged() end
---@param update CanvasUpdate
function Graphic:Rebuild(update) end
function Graphic:LayoutComplete() end
function Graphic:GraphicUpdateComplete() end
function Graphic:SetNativeSize() end
---@param sp Vector2
---@param eventCamera Camera
---@return boolean
function Graphic:Raycast(sp, eventCamera) end
---@param point Vector2
---@return Vector2
function Graphic:PixelAdjustPoint(point) end
---@return Rect
function Graphic:GetPixelAdjustedRect() end
---@param targetColor Color
---@param duration number
---@param ignoreTimeScale boolean
---@param useAlpha boolean
function Graphic:CrossFadeColor(targetColor, duration, ignoreTimeScale, useAlpha) end
---@param targetColor Color
---@param duration number
---@param ignoreTimeScale boolean
---@param useAlpha boolean
---@param useRGB boolean
function Graphic:CrossFadeColor(targetColor, duration, ignoreTimeScale, useAlpha, useRGB) end
---@param alpha number
---@param duration number
---@param ignoreTimeScale boolean
function Graphic:CrossFadeAlpha(alpha, duration, ignoreTimeScale) end
---@param action UnityAction
function Graphic:RegisterDirtyLayoutCallback(action) end
---@param action UnityAction
function Graphic:UnregisterDirtyLayoutCallback(action) end
---@param action UnityAction
function Graphic:RegisterDirtyVerticesCallback(action) end
---@param action UnityAction
function Graphic:UnregisterDirtyVerticesCallback(action) end
---@param action UnityAction
function Graphic:RegisterDirtyMaterialCallback(action) end
---@param action UnityAction
function Graphic:UnregisterDirtyMaterialCallback(action) end

---@class GraphicRaycaster : BaseRaycaster
---@field sortOrderPriority number
---@field renderOrderPriority number
---@field ignoreReversedGraphics boolean
---@field blockingObjects GraphicRaycaster.BlockingObjects
---@field blockingMask LayerMask
---@field eventCamera Camera
GraphicRaycaster = {}
---@param eventData PointerEventData
---@param resultAppendList List_RaycastResult_
function GraphicRaycaster:Raycast(eventData, resultAppendList) end

---@class GraphicRaycaster.BlockingObjects
---@field None GraphicRaycaster.BlockingObjects
---@field TwoD GraphicRaycaster.BlockingObjects
---@field ThreeD GraphicRaycaster.BlockingObjects
---@field All GraphicRaycaster.BlockingObjects
GraphicRaycaster.BlockingObjects = {}

---@class GraphicRegistry
---@field instance GraphicRegistry
GraphicRegistry = {}
---@param c Canvas
---@param graphic Graphic
function GraphicRegistry.RegisterGraphicForCanvas(c, graphic) end
---@param c Canvas
---@param graphic Graphic
function GraphicRegistry.RegisterRaycastGraphicForCanvas(c, graphic) end
---@param c Canvas
---@param graphic Graphic
function GraphicRegistry.UnregisterGraphicForCanvas(c, graphic) end
---@param c Canvas
---@param graphic Graphic
function GraphicRegistry.UnregisterRaycastGraphicForCanvas(c, graphic) end
---@param canvas Canvas
---@return IList_Graphic_
function GraphicRegistry.GetGraphicsForCanvas(canvas) end
---@param canvas Canvas
---@return IList_Graphic_
function GraphicRegistry.GetRaycastableGraphicsForCanvas(canvas) end

---@class GridLayoutGroup : LayoutGroup
---@field startCorner GridLayoutGroup.Corner
---@field startAxis GridLayoutGroup.Axis
---@field cellSize Vector2
---@field spacing Vector2
---@field constraint GridLayoutGroup.Constraint
---@field constraintCount number
GridLayoutGroup = {}
function GridLayoutGroup:CalculateLayoutInputHorizontal() end
function GridLayoutGroup:CalculateLayoutInputVertical() end
function GridLayoutGroup:SetLayoutHorizontal() end
function GridLayoutGroup:SetLayoutVertical() end

---@class GridLayoutGroup.Corner
---@field UpperLeft GridLayoutGroup.Corner
---@field UpperRight GridLayoutGroup.Corner
---@field LowerLeft GridLayoutGroup.Corner
---@field LowerRight GridLayoutGroup.Corner
GridLayoutGroup.Corner = {}

---@class GridLayoutGroup.Axis
---@field Horizontal GridLayoutGroup.Axis
---@field Vertical GridLayoutGroup.Axis
GridLayoutGroup.Axis = {}

---@class GridLayoutGroup.Constraint
---@field Flexible GridLayoutGroup.Constraint
---@field FixedColumnCount GridLayoutGroup.Constraint
---@field FixedRowCount GridLayoutGroup.Constraint
GridLayoutGroup.Constraint = {}

---@class HorizontalLayoutGroup : HorizontalOrVerticalLayoutGroup
HorizontalLayoutGroup = {}
function HorizontalLayoutGroup:CalculateLayoutInputHorizontal() end
function HorizontalLayoutGroup:CalculateLayoutInputVertical() end
function HorizontalLayoutGroup:SetLayoutHorizontal() end
function HorizontalLayoutGroup:SetLayoutVertical() end

---@class HorizontalOrVerticalLayoutGroup : LayoutGroup
---@field spacing number
---@field childForceExpandWidth boolean
---@field childForceExpandHeight boolean
---@field childControlWidth boolean
---@field childControlHeight boolean
---@field childScaleWidth boolean
---@field childScaleHeight boolean
---@field reverseArrangement boolean
HorizontalOrVerticalLayoutGroup = {}

---@class IBeginDragHandler
IBeginDragHandler = {}
---@param eventData PointerEventData
function IBeginDragHandler:OnBeginDrag(eventData) end

---@class ICancelHandler
ICancelHandler = {}
---@param eventData BaseEventData
function ICancelHandler:OnCancel(eventData) end

---@class ICanvasElement
---@field transform Transform
ICanvasElement = {}
---@param executing CanvasUpdate
function ICanvasElement:Rebuild(executing) end
function ICanvasElement:LayoutComplete() end
function ICanvasElement:GraphicUpdateComplete() end
---@return boolean
function ICanvasElement:IsDestroyed() end

---@class IClippable
---@field gameObject GameObject
---@field rectTransform RectTransform
IClippable = {}
function IClippable:RecalculateClipping() end
---@param clipRect Rect
---@param validRect boolean
function IClippable:Cull(clipRect, validRect) end
---@param value Rect
---@param validRect boolean
function IClippable:SetClipRect(value, validRect) end
---@param clipSoftness Vector2
function IClippable:SetClipSoftness(clipSoftness) end

---@class IClipper
IClipper = {}
function IClipper:PerformClipping() end

---@class IDeselectHandler
IDeselectHandler = {}
---@param eventData BaseEventData
function IDeselectHandler:OnDeselect(eventData) end

---@class IDragHandler
IDragHandler = {}
---@param eventData PointerEventData
function IDragHandler:OnDrag(eventData) end

---@class IDropHandler
IDropHandler = {}
---@param eventData PointerEventData
function IDropHandler:OnDrop(eventData) end

---@class IEndDragHandler
IEndDragHandler = {}
---@param eventData PointerEventData
function IEndDragHandler:OnEndDrag(eventData) end

---@class IEventSystemHandler
IEventSystemHandler = {}

---@class IInitializePotentialDragHandler
IInitializePotentialDragHandler = {}
---@param eventData PointerEventData
function IInitializePotentialDragHandler:OnInitializePotentialDrag(eventData) end

---@class ILayoutController
ILayoutController = {}
function ILayoutController:SetLayoutHorizontal() end
function ILayoutController:SetLayoutVertical() end

---@class ILayoutElement
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
ILayoutElement = {}
function ILayoutElement:CalculateLayoutInputHorizontal() end
function ILayoutElement:CalculateLayoutInputVertical() end

---@class ILayoutGroup
ILayoutGroup = {}

---@class ILayoutIgnorer
---@field ignoreLayout boolean
ILayoutIgnorer = {}

---@class ILayoutSelfController
ILayoutSelfController = {}

---@class Image : MaskableGraphic
---@field sprite Sprite
---@field overrideSprite Sprite
---@field type Image.Type
---@field preserveAspect boolean
---@field fillCenter boolean
---@field fillMethod Image.FillMethod
---@field fillAmount number
---@field fillClockwise boolean
---@field fillOrigin number
---@field eventAlphaThreshold number
---@field alphaHitTestMinimumThreshold number
---@field useSpriteMesh boolean
---@field defaultETC1GraphicMaterial Material
---@field mainTexture Texture
---@field hasBorder boolean
---@field pixelsPerUnitMultiplier number
---@field pixelsPerUnit number
---@field material Material
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
Image = {}
function Image:DisableSpriteOptimizations() end
function Image:OnBeforeSerialize() end
function Image:OnAfterDeserialize() end
function Image:SetNativeSize() end
function Image:CalculateLayoutInputHorizontal() end
function Image:CalculateLayoutInputVertical() end
---@param screenPoint Vector2
---@param eventCamera Camera
---@return boolean
function Image:IsRaycastLocationValid(screenPoint, eventCamera) end

---@class Image.Type
---@field Simple Image.Type
---@field Sliced Image.Type
---@field Tiled Image.Type
---@field Filled Image.Type
Image.Type = {}

---@class Image.FillMethod
---@field Horizontal Image.FillMethod
---@field Vertical Image.FillMethod
---@field Radial90 Image.FillMethod
---@field Radial180 Image.FillMethod
---@field Radial360 Image.FillMethod
Image.FillMethod = {}

---@class Image.OriginHorizontal
---@field Left Image.OriginHorizontal
---@field Right Image.OriginHorizontal
Image.OriginHorizontal = {}

---@class Image.OriginVertical
---@field Bottom Image.OriginVertical
---@field Top Image.OriginVertical
Image.OriginVertical = {}

---@class Image.Origin90
---@field BottomLeft Image.Origin90
---@field TopLeft Image.Origin90
---@field TopRight Image.Origin90
---@field BottomRight Image.Origin90
Image.Origin90 = {}

---@class Image.Origin180
---@field Bottom Image.Origin180
---@field Left Image.Origin180
---@field Top Image.Origin180
---@field Right Image.Origin180
Image.Origin180 = {}

---@class Image.Origin360
---@field Bottom Image.Origin360
---@field Right Image.Origin360
---@field Top Image.Origin360
---@field Left Image.Origin360
Image.Origin360 = {}

---@class IMask
---@field rectTransform RectTransform
IMask = {}
---@return boolean
function IMask:Enabled() end

---@class IMaskable
IMaskable = {}
function IMaskable:RecalculateMasking() end

---@class IMaterialModifier
IMaterialModifier = {}
---@param baseMaterial Material
---@return Material
function IMaterialModifier:GetModifiedMaterial(baseMaterial) end

---@class IMeshModifier
IMeshModifier = {}
---@param mesh Mesh
function IMeshModifier:ModifyMesh(mesh) end
---@param verts VertexHelper
function IMeshModifier:ModifyMesh(verts) end

---@class IMoveHandler
IMoveHandler = {}
---@param eventData AxisEventData
function IMoveHandler:OnMove(eventData) end

---@class InputField : Selectable
---@field shouldHideMobileInput boolean
---@field shouldActivateOnSelect boolean
---@field text string
---@field isFocused boolean
---@field caretBlinkRate number
---@field caretWidth number
---@field textComponent Text
---@field placeholder Graphic
---@field caretColor Color
---@field customCaretColor boolean
---@field selectionColor Color
---@field onEndEdit InputField.SubmitEvent
---@field onValueChange InputField.OnChangeEvent
---@field onValueChanged InputField.OnChangeEvent
---@field onValidateInput InputField.OnValidateInput
---@field characterLimit number
---@field contentType InputField.ContentType
---@field lineType InputField.LineType
---@field inputType InputField.InputType
---@field touchScreenKeyboard TouchScreenKeyboard
---@field keyboardType TouchScreenKeyboardType
---@field characterValidation InputField.CharacterValidation
---@field readOnly boolean
---@field multiLine boolean
---@field asteriskChar Char
---@field wasCanceled boolean
---@field caretPosition number
---@field selectionAnchorPosition number
---@field selectionFocusPosition number
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
InputField = {}
---@param input string
function InputField:SetTextWithoutNotify(input) end
---@param shift boolean
function InputField:MoveTextEnd(shift) end
---@param shift boolean
function InputField:MoveTextStart(shift) end
---@param screen Vector2
---@return Vector2
function InputField:ScreenToLocal(screen) end
---@param eventData PointerEventData
function InputField:OnBeginDrag(eventData) end
---@param eventData PointerEventData
function InputField:OnDrag(eventData) end
---@param eventData PointerEventData
function InputField:OnEndDrag(eventData) end
---@param eventData PointerEventData
function InputField:OnPointerDown(eventData) end
---@param e Event
function InputField:ProcessEvent(e) end
---@param eventData BaseEventData
function InputField:OnUpdateSelected(eventData) end
function InputField:ForceLabelUpdate() end
---@param update CanvasUpdate
function InputField:Rebuild(update) end
function InputField:LayoutComplete() end
function InputField:GraphicUpdateComplete() end
function InputField:ActivateInputField() end
---@param eventData BaseEventData
function InputField:OnSelect(eventData) end
---@param eventData PointerEventData
function InputField:OnPointerClick(eventData) end
function InputField:DeactivateInputField() end
---@param eventData BaseEventData
function InputField:OnDeselect(eventData) end
---@param eventData BaseEventData
function InputField:OnSubmit(eventData) end
function InputField:CalculateLayoutInputHorizontal() end
function InputField:CalculateLayoutInputVertical() end

---@class InputField.ContentType
---@field Standard InputField.ContentType
---@field Autocorrected InputField.ContentType
---@field IntegerNumber InputField.ContentType
---@field DecimalNumber InputField.ContentType
---@field Alphanumeric InputField.ContentType
---@field Name InputField.ContentType
---@field EmailAddress InputField.ContentType
---@field Password InputField.ContentType
---@field Pin InputField.ContentType
---@field Custom InputField.ContentType
InputField.ContentType = {}

---@class InputField.InputType
---@field Standard InputField.InputType
---@field AutoCorrect InputField.InputType
---@field Password InputField.InputType
InputField.InputType = {}

---@class InputField.CharacterValidation
---@field None InputField.CharacterValidation
---@field Integer InputField.CharacterValidation
---@field Decimal InputField.CharacterValidation
---@field Alphanumeric InputField.CharacterValidation
---@field Name InputField.CharacterValidation
---@field EmailAddress InputField.CharacterValidation
InputField.CharacterValidation = {}

---@class InputField.LineType
---@field SingleLine InputField.LineType
---@field MultiLineSubmit InputField.LineType
---@field MultiLineNewline InputField.LineType
InputField.LineType = {}

---@class InputField.OnValidateInput : MulticastDelegate
InputField.OnValidateInput = {}
---@param text string
---@param charIndex number
---@param addedChar Char
---@return Char
function InputField.OnValidateInput:Invoke(text, charIndex, addedChar) end
---@param text string
---@param charIndex number
---@param addedChar Char
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function InputField.OnValidateInput:BeginInvoke(text, charIndex, addedChar, callback, object) end
---@param result IAsyncResult
---@return Char
function InputField.OnValidateInput:EndInvoke(result) end

---@class InputField.SubmitEvent : UnityEvent_string_
InputField.SubmitEvent = {}

---@class InputField.OnChangeEvent : UnityEvent_string_
InputField.OnChangeEvent = {}

---@class IPointerClickHandler
IPointerClickHandler = {}
---@param eventData PointerEventData
function IPointerClickHandler:OnPointerClick(eventData) end

---@class IPointerDownHandler
IPointerDownHandler = {}
---@param eventData PointerEventData
function IPointerDownHandler:OnPointerDown(eventData) end

---@class IPointerEnterHandler
IPointerEnterHandler = {}
---@param eventData PointerEventData
function IPointerEnterHandler:OnPointerEnter(eventData) end

---@class IPointerExitHandler
IPointerExitHandler = {}
---@param eventData PointerEventData
function IPointerExitHandler:OnPointerExit(eventData) end

---@class IPointerUpHandler
IPointerUpHandler = {}
---@param eventData PointerEventData
function IPointerUpHandler:OnPointerUp(eventData) end

---@class IScrollHandler
IScrollHandler = {}
---@param eventData PointerEventData
function IScrollHandler:OnScroll(eventData) end

---@class ISelectHandler
ISelectHandler = {}
---@param eventData BaseEventData
function ISelectHandler:OnSelect(eventData) end

---@class ISubmitHandler
ISubmitHandler = {}
---@param eventData BaseEventData
function ISubmitHandler:OnSubmit(eventData) end

---@class IUpdateSelectedHandler
IUpdateSelectedHandler = {}
---@param eventData BaseEventData
function IUpdateSelectedHandler:OnUpdateSelected(eventData) end

---@class IVertexModifier
IVertexModifier = {}
---@param verts List_UIVertex_
function IVertexModifier:ModifyVertices(verts) end

---@class LayoutElement : UIBehaviour
---@field ignoreLayout boolean
---@field minWidth number
---@field minHeight number
---@field preferredWidth number
---@field preferredHeight number
---@field flexibleWidth number
---@field flexibleHeight number
---@field layoutPriority number
LayoutElement = {}
function LayoutElement:CalculateLayoutInputHorizontal() end
function LayoutElement:CalculateLayoutInputVertical() end

---@class LayoutGroup : UIBehaviour
---@field padding RectOffset
---@field childAlignment TextAnchor
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
LayoutGroup = {}
function LayoutGroup:CalculateLayoutInputHorizontal() end
function LayoutGroup:CalculateLayoutInputVertical() end
function LayoutGroup:SetLayoutHorizontal() end
function LayoutGroup:SetLayoutVertical() end

---@class LayoutRebuilder
---@field transform Transform
LayoutRebuilder = {}
---@return boolean
function LayoutRebuilder:IsDestroyed() end
---@param layoutRoot RectTransform
function LayoutRebuilder.ForceRebuildLayoutImmediate(layoutRoot) end
---@param executing CanvasUpdate
function LayoutRebuilder:Rebuild(executing) end
---@param rect RectTransform
function LayoutRebuilder.MarkLayoutForRebuild(rect) end
function LayoutRebuilder:LayoutComplete() end
function LayoutRebuilder:GraphicUpdateComplete() end
---@return number
function LayoutRebuilder:GetHashCode() end
---@param obj any
---@return boolean
function LayoutRebuilder:Equals(obj) end
---@return string
function LayoutRebuilder:ToString() end

---@class LayoutUtility
LayoutUtility = {}
---@param rect RectTransform
---@param axis number
---@return number
function LayoutUtility.GetMinSize(rect, axis) end
---@param rect RectTransform
---@param axis number
---@return number
function LayoutUtility.GetPreferredSize(rect, axis) end
---@param rect RectTransform
---@param axis number
---@return number
function LayoutUtility.GetFlexibleSize(rect, axis) end
---@param rect RectTransform
---@return number
function LayoutUtility.GetMinWidth(rect) end
---@param rect RectTransform
---@return number
function LayoutUtility.GetPreferredWidth(rect) end
---@param rect RectTransform
---@return number
function LayoutUtility.GetFlexibleWidth(rect) end
---@param rect RectTransform
---@return number
function LayoutUtility.GetMinHeight(rect) end
---@param rect RectTransform
---@return number
function LayoutUtility.GetPreferredHeight(rect) end
---@param rect RectTransform
---@return number
function LayoutUtility.GetFlexibleHeight(rect) end
---@param rect RectTransform
---@param property Func_ILayoutElement__number_
---@param defaultValue number
---@return number
function LayoutUtility.GetLayoutProperty(rect, property, defaultValue) end
---@param rect RectTransform
---@param property Func_ILayoutElement__number_
---@param defaultValue number
---@return number, ILayoutElement
function LayoutUtility.GetLayoutProperty(rect, property, defaultValue) end

---@class Mask : UIBehaviour
---@field rectTransform RectTransform
---@field showMaskGraphic boolean
---@field graphic Graphic
Mask = {}
---@return boolean
function Mask:MaskEnabled() end
function Mask:OnSiblingGraphicEnabledDisabled() end
---@param sp Vector2
---@param eventCamera Camera
---@return boolean
function Mask:IsRaycastLocationValid(sp, eventCamera) end
---@param baseMaterial Material
---@return Material
function Mask:GetModifiedMaterial(baseMaterial) end

---@class MaskableGraphic : Graphic
---@field onCullStateChanged MaskableGraphic.CullStateChangedEvent
---@field maskable boolean
---@field isMaskingGraphic boolean
MaskableGraphic = {}
---@param baseMaterial Material
---@return Material
function MaskableGraphic:GetModifiedMaterial(baseMaterial) end
---@param clipRect Rect
---@param validRect boolean
function MaskableGraphic:Cull(clipRect, validRect) end
---@param clipRect Rect
---@param validRect boolean
function MaskableGraphic:SetClipRect(clipRect, validRect) end
---@param clipSoftness Vector2
function MaskableGraphic:SetClipSoftness(clipSoftness) end
function MaskableGraphic:ParentMaskStateChanged() end
function MaskableGraphic:RecalculateClipping() end
function MaskableGraphic:RecalculateMasking() end

---@class MaskableGraphic.CullStateChangedEvent : UnityEvent_boolean_
MaskableGraphic.CullStateChangedEvent = {}

---@class MaskUtilities
MaskUtilities = {}
---@param mask Component
function MaskUtilities.Notify2DMaskStateChanged(mask) end
---@param mask Component
function MaskUtilities.NotifyStencilStateChanged(mask) end
---@param start Transform
---@return Transform
function MaskUtilities.FindRootSortOverrideCanvas(start) end
---@param transform Transform
---@param stopAfter Transform
---@return number
function MaskUtilities.GetStencilDepth(transform, stopAfter) end
---@param father Transform
---@param child Transform
---@return boolean
function MaskUtilities.IsDescendantOrSelf(father, child) end
---@param clippable IClippable
---@return RectMask2D
function MaskUtilities.GetRectMaskForClippable(clippable) end
---@param clipper RectMask2D
---@param masks List_RectMask2D_
function MaskUtilities.GetRectMasksForClip(clipper, masks) end

---@class MoveDirection
---@field Left MoveDirection
---@field Up MoveDirection
---@field Right MoveDirection
---@field Down MoveDirection
---@field None MoveDirection
MoveDirection = {}

---@class Navigation
---@field mode Navigation.Mode
---@field wrapAround boolean
---@field selectOnUp Selectable
---@field selectOnDown Selectable
---@field selectOnLeft Selectable
---@field selectOnRight Selectable
---@field defaultNavigation Navigation
Navigation = {}
---@param other Navigation
---@return boolean
function Navigation:Equals(other) end

---@class Navigation.Mode
---@field None Navigation.Mode
---@field Horizontal Navigation.Mode
---@field Vertical Navigation.Mode
---@field Automatic Navigation.Mode
---@field Explicit Navigation.Mode
Navigation.Mode = {}

---@class Outline : Shadow
Outline = {}
---@param vh VertexHelper
function Outline:ModifyMesh(vh) end

---@class Physics2DRaycaster : PhysicsRaycaster
Physics2DRaycaster = {}
---@param eventData PointerEventData
---@param resultAppendList List_RaycastResult_
function Physics2DRaycaster:Raycast(eventData, resultAppendList) end

---@class PhysicsRaycaster : BaseRaycaster
---@field eventCamera Camera
---@field depth number
---@field finalEventMask number
---@field eventMask LayerMask
---@field maxRayIntersections number
PhysicsRaycaster = {}
---@param eventData PointerEventData
---@param resultAppendList List_RaycastResult_
function PhysicsRaycaster:Raycast(eventData, resultAppendList) end

---@class PointerEventData : BaseEventData
---@field hovered List_GameObject_
---@field pointerEnter GameObject
---@field lastPress GameObject
---@field rawPointerPress GameObject
---@field pointerDrag GameObject
---@field pointerClick GameObject
---@field pointerCurrentRaycast RaycastResult
---@field pointerPressRaycast RaycastResult
---@field eligibleForClick boolean
---@field pointerId number
---@field position Vector2
---@field delta Vector2
---@field pressPosition Vector2
---@field worldPosition Vector3
---@field worldNormal Vector3
---@field clickTime number
---@field clickCount number
---@field scrollDelta Vector2
---@field useDragThreshold boolean
---@field dragging boolean
---@field button PointerEventData.InputButton
---@field enterEventCamera Camera
---@field pressEventCamera Camera
---@field pointerPress GameObject
PointerEventData = {}
---@return boolean
function PointerEventData:IsPointerMoving() end
---@return boolean
function PointerEventData:IsScrolling() end
---@return string
function PointerEventData:ToString() end

---@class PointerEventData.InputButton
---@field Left PointerEventData.InputButton
---@field Right PointerEventData.InputButton
---@field Middle PointerEventData.InputButton
PointerEventData.InputButton = {}

---@class PointerEventData.FramePressState
---@field Pressed PointerEventData.FramePressState
---@field Released PointerEventData.FramePressState
---@field PressedAndReleased PointerEventData.FramePressState
---@field NotChanged PointerEventData.FramePressState
PointerEventData.FramePressState = {}

---@class PointerInputModule : BaseInputModule
---@field kMouseLeftId number
---@field kMouseRightId number
---@field kMouseMiddleId number
---@field kFakeTouchesId number
PointerInputModule = {}
---@param pointerId number
---@return boolean
function PointerInputModule:IsPointerOverGameObject(pointerId) end
---@return string
function PointerInputModule:ToString() end

---@class PointerInputModule.MouseButtonEventData
---@field buttonState PointerEventData.FramePressState
---@field buttonData PointerEventData
PointerInputModule.MouseButtonEventData = {}
---@return boolean
function PointerInputModule.MouseButtonEventData:PressedThisFrame() end
---@return boolean
function PointerInputModule.MouseButtonEventData:ReleasedThisFrame() end

---@class PositionAsUV1 : BaseMeshEffect
PositionAsUV1 = {}
---@param vh VertexHelper
function PositionAsUV1:ModifyMesh(vh) end

---@class RawImage : MaskableGraphic
---@field mainTexture Texture
---@field texture Texture
---@field uvRect Rect
RawImage = {}
function RawImage:SetNativeSize() end

---@class RaycastResult
---@field module BaseRaycaster
---@field distance number
---@field index number
---@field depth number
---@field sortingLayer number
---@field sortingOrder number
---@field worldPosition Vector3
---@field worldNormal Vector3
---@field screenPosition Vector2
---@field displayIndex number
---@field gameObject GameObject
---@field isValid boolean
RaycastResult = {}
function RaycastResult:Clear() end
---@return string
function RaycastResult:ToString() end

---@class RectMask2D : UIBehaviour
---@field padding Vector4
---@field softness Vector2Int
---@field canvasRect Rect
---@field rectTransform RectTransform
RectMask2D = {}
---@param sp Vector2
---@param eventCamera Camera
---@return boolean
function RectMask2D:IsRaycastLocationValid(sp, eventCamera) end
function RectMask2D:PerformClipping() end
function RectMask2D:UpdateClipSoftness() end
---@param clippable IClippable
function RectMask2D:AddClippable(clippable) end
---@param clippable IClippable
function RectMask2D:RemoveClippable(clippable) end

---@class Scrollbar : Selectable
---@field handleRect RectTransform
---@field direction Scrollbar.Direction
---@field value number
---@field size number
---@field numberOfSteps number
---@field onValueChanged Scrollbar.ScrollEvent
Scrollbar = {}
---@param input number
function Scrollbar:SetValueWithoutNotify(input) end
---@param executing CanvasUpdate
function Scrollbar:Rebuild(executing) end
function Scrollbar:LayoutComplete() end
function Scrollbar:GraphicUpdateComplete() end
---@param eventData PointerEventData
function Scrollbar:OnBeginDrag(eventData) end
---@param eventData PointerEventData
function Scrollbar:OnDrag(eventData) end
---@param eventData PointerEventData
function Scrollbar:OnPointerDown(eventData) end
---@param eventData PointerEventData
function Scrollbar:OnPointerUp(eventData) end
---@param eventData AxisEventData
function Scrollbar:OnMove(eventData) end
---@return Selectable
function Scrollbar:FindSelectableOnLeft() end
---@return Selectable
function Scrollbar:FindSelectableOnRight() end
---@return Selectable
function Scrollbar:FindSelectableOnUp() end
---@return Selectable
function Scrollbar:FindSelectableOnDown() end
---@param eventData PointerEventData
function Scrollbar:OnInitializePotentialDrag(eventData) end
---@param direction Scrollbar.Direction
---@param includeRectLayouts boolean
function Scrollbar:SetDirection(direction, includeRectLayouts) end

---@class Scrollbar.Direction
---@field LeftToRight Scrollbar.Direction
---@field RightToLeft Scrollbar.Direction
---@field BottomToTop Scrollbar.Direction
---@field TopToBottom Scrollbar.Direction
Scrollbar.Direction = {}

---@class Scrollbar.ScrollEvent : UnityEvent_number_
Scrollbar.ScrollEvent = {}

---@class ScrollRect : UIBehaviour
---@field content RectTransform
---@field horizontal boolean
---@field vertical boolean
---@field movementType ScrollRect.MovementType
---@field elasticity number
---@field inertia boolean
---@field decelerationRate number
---@field scrollSensitivity number
---@field viewport RectTransform
---@field horizontalScrollbar Scrollbar
---@field verticalScrollbar Scrollbar
---@field horizontalScrollbarVisibility ScrollRect.ScrollbarVisibility
---@field verticalScrollbarVisibility ScrollRect.ScrollbarVisibility
---@field horizontalScrollbarSpacing number
---@field verticalScrollbarSpacing number
---@field onValueChanged ScrollRect.ScrollRectEvent
---@field velocity Vector2
---@field normalizedPosition Vector2
---@field horizontalNormalizedPosition number
---@field verticalNormalizedPosition number
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
ScrollRect = {}
---@param executing CanvasUpdate
function ScrollRect:Rebuild(executing) end
function ScrollRect:LayoutComplete() end
function ScrollRect:GraphicUpdateComplete() end
---@return boolean
function ScrollRect:IsActive() end
function ScrollRect:StopMovement() end
---@param data PointerEventData
function ScrollRect:OnScroll(data) end
---@param eventData PointerEventData
function ScrollRect:OnInitializePotentialDrag(eventData) end
---@param eventData PointerEventData
function ScrollRect:OnBeginDrag(eventData) end
---@param eventData PointerEventData
function ScrollRect:OnEndDrag(eventData) end
---@param eventData PointerEventData
function ScrollRect:OnDrag(eventData) end
function ScrollRect:CalculateLayoutInputHorizontal() end
function ScrollRect:CalculateLayoutInputVertical() end
function ScrollRect:SetLayoutHorizontal() end
function ScrollRect:SetLayoutVertical() end

---@class ScrollRect.MovementType
---@field Unrestricted ScrollRect.MovementType
---@field Elastic ScrollRect.MovementType
---@field Clamped ScrollRect.MovementType
ScrollRect.MovementType = {}

---@class ScrollRect.ScrollbarVisibility
---@field Permanent ScrollRect.ScrollbarVisibility
---@field AutoHide ScrollRect.ScrollbarVisibility
---@field AutoHideAndExpandViewport ScrollRect.ScrollbarVisibility
ScrollRect.ScrollbarVisibility = {}

---@class ScrollRect.ScrollRectEvent : UnityEvent_Vector2_
ScrollRect.ScrollRectEvent = {}

---@class Selectable : UIBehaviour
---@field allSelectablesArray Selectable[]
---@field allSelectableCount number
---@field allSelectables List_Selectable_
---@field navigation Navigation
---@field transition Selectable.Transition
---@field colors ColorBlock
---@field spriteState SpriteState
---@field animationTriggers AnimationTriggers
---@field targetGraphic Graphic
---@field interactable boolean
---@field image Image
---@field animator Animator
Selectable = {}
---@param selectables Selectable[]
---@return number
function Selectable.AllSelectablesNoAlloc(selectables) end
---@return boolean
function Selectable:IsInteractable() end
---@param dir Vector3
---@return Selectable
function Selectable:FindSelectable(dir) end
---@return Selectable
function Selectable:FindSelectableOnLeft() end
---@return Selectable
function Selectable:FindSelectableOnRight() end
---@return Selectable
function Selectable:FindSelectableOnUp() end
---@return Selectable
function Selectable:FindSelectableOnDown() end
---@param eventData AxisEventData
function Selectable:OnMove(eventData) end
---@param eventData PointerEventData
function Selectable:OnPointerDown(eventData) end
---@param eventData PointerEventData
function Selectable:OnPointerUp(eventData) end
---@param eventData PointerEventData
function Selectable:OnPointerEnter(eventData) end
---@param eventData PointerEventData
function Selectable:OnPointerExit(eventData) end
---@param eventData BaseEventData
function Selectable:OnSelect(eventData) end
---@param eventData BaseEventData
function Selectable:OnDeselect(eventData) end
function Selectable:Select() end

---@class Selectable.Transition
---@field None Selectable.Transition
---@field ColorTint Selectable.Transition
---@field SpriteSwap Selectable.Transition
---@field Animation Selectable.Transition
Selectable.Transition = {}

---@class Shadow : BaseMeshEffect
---@field effectColor Color
---@field effectDistance Vector2
---@field useGraphicAlpha boolean
Shadow = {}
---@param vh VertexHelper
function Shadow:ModifyMesh(vh) end

---@class Slider : Selectable
---@field fillRect RectTransform
---@field handleRect RectTransform
---@field direction Slider.Direction
---@field minValue number
---@field maxValue number
---@field wholeNumbers boolean
---@field value number
---@field normalizedValue number
---@field onValueChanged Slider.SliderEvent
Slider = {}
---@param input number
function Slider:SetValueWithoutNotify(input) end
---@param executing CanvasUpdate
function Slider:Rebuild(executing) end
function Slider:LayoutComplete() end
function Slider:GraphicUpdateComplete() end
---@param eventData PointerEventData
function Slider:OnPointerDown(eventData) end
---@param eventData PointerEventData
function Slider:OnDrag(eventData) end
---@param eventData AxisEventData
function Slider:OnMove(eventData) end
---@return Selectable
function Slider:FindSelectableOnLeft() end
---@return Selectable
function Slider:FindSelectableOnRight() end
---@return Selectable
function Slider:FindSelectableOnUp() end
---@return Selectable
function Slider:FindSelectableOnDown() end
---@param eventData PointerEventData
function Slider:OnInitializePotentialDrag(eventData) end
---@param direction Slider.Direction
---@param includeRectLayouts boolean
function Slider:SetDirection(direction, includeRectLayouts) end

---@class Slider.Direction
---@field LeftToRight Slider.Direction
---@field RightToLeft Slider.Direction
---@field BottomToTop Slider.Direction
---@field TopToBottom Slider.Direction
Slider.Direction = {}

---@class Slider.SliderEvent : UnityEvent_number_
Slider.SliderEvent = {}

---@class SpriteState
---@field highlightedSprite Sprite
---@field pressedSprite Sprite
---@field selectedSprite Sprite
---@field disabledSprite Sprite
SpriteState = {}
---@param other SpriteState
---@return boolean
function SpriteState:Equals(other) end

---@class StandaloneInputModule : PointerInputModule
---@field inputMode StandaloneInputModule.InputMode
---@field allowActivationOnMobileDevice boolean
---@field forceModuleActive boolean
---@field inputActionsPerSecond number
---@field repeatDelay number
---@field horizontalAxis string
---@field verticalAxis string
---@field submitButton string
---@field cancelButton string
StandaloneInputModule = {}
function StandaloneInputModule:UpdateModule() end
---@return boolean
function StandaloneInputModule:IsModuleSupported() end
---@return boolean
function StandaloneInputModule:ShouldActivateModule() end
function StandaloneInputModule:ActivateModule() end
function StandaloneInputModule:DeactivateModule() end
function StandaloneInputModule:Process() end

---@class StandaloneInputModule.InputMode
---@field Mouse StandaloneInputModule.InputMode
---@field Buttons StandaloneInputModule.InputMode
StandaloneInputModule.InputMode = {}

---@class StencilMaterial
StencilMaterial = {}
---@param baseMat Material
---@param stencilID number
---@return Material
function StencilMaterial.Add(baseMat, stencilID) end
---@param baseMat Material
---@param stencilID number
---@param operation StencilOp
---@param compareFunction CompareFunction
---@param colorWriteMask ColorWriteMask
---@return Material
function StencilMaterial.Add(baseMat, stencilID, operation, compareFunction, colorWriteMask) end
---@param baseMat Material
---@param stencilID number
---@param operation StencilOp
---@param compareFunction CompareFunction
---@param colorWriteMask ColorWriteMask
---@param readMask number
---@param writeMask number
---@return Material
function StencilMaterial.Add(baseMat, stencilID, operation, compareFunction, colorWriteMask, readMask, writeMask) end
---@param customMat Material
function StencilMaterial.Remove(customMat) end
function StencilMaterial.ClearAll() end

---@class Text : MaskableGraphic
---@field cachedTextGenerator TextGenerator
---@field cachedTextGeneratorForLayout TextGenerator
---@field mainTexture Texture
---@field font Font
---@field text string
---@field supportRichText boolean
---@field resizeTextForBestFit boolean
---@field resizeTextMinSize number
---@field resizeTextMaxSize number
---@field alignment TextAnchor
---@field alignByGeometry boolean
---@field fontSize number
---@field horizontalOverflow HorizontalWrapMode
---@field verticalOverflow VerticalWrapMode
---@field lineSpacing number
---@field fontStyle FontStyle
---@field pixelsPerUnit number
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
Text = {}
function Text:FontTextureChanged() end
---@param extents Vector2
---@return TextGenerationSettings
function Text:GetGenerationSettings(extents) end
---@param anchor TextAnchor
---@return Vector2
function Text.GetTextAnchorPivot(anchor) end
function Text:CalculateLayoutInputHorizontal() end
function Text:CalculateLayoutInputVertical() end

---@class Toggle : Selectable
---@field toggleTransition Toggle.ToggleTransition
---@field graphic Graphic
---@field onValueChanged Toggle.ToggleEvent
---@field group ToggleGroup
---@field isOn boolean
Toggle = {}
---@param executing CanvasUpdate
function Toggle:Rebuild(executing) end
function Toggle:LayoutComplete() end
function Toggle:GraphicUpdateComplete() end
---@param value boolean
function Toggle:SetIsOnWithoutNotify(value) end
---@param eventData PointerEventData
function Toggle:OnPointerClick(eventData) end
---@param eventData BaseEventData
function Toggle:OnSubmit(eventData) end

---@class Toggle.ToggleTransition
---@field None Toggle.ToggleTransition
---@field Fade Toggle.ToggleTransition
Toggle.ToggleTransition = {}

---@class Toggle.ToggleEvent : UnityEvent_boolean_
Toggle.ToggleEvent = {}

---@class ToggleGroup : UIBehaviour
---@field allowSwitchOff boolean
ToggleGroup = {}
---@param toggle Toggle
---@param sendCallback boolean
function ToggleGroup:NotifyToggleOn(toggle, sendCallback) end
---@param toggle Toggle
function ToggleGroup:UnregisterToggle(toggle) end
---@param toggle Toggle
function ToggleGroup:RegisterToggle(toggle) end
function ToggleGroup:EnsureValidState() end
---@return boolean
function ToggleGroup:AnyTogglesOn() end
---@return IEnumerable_Toggle_
function ToggleGroup:ActiveToggles() end
---@return Toggle
function ToggleGroup:GetFirstActiveToggle() end
---@param sendCallback boolean
function ToggleGroup:SetAllTogglesOff(sendCallback) end

---@class TouchInputModule : PointerInputModule
---@field allowActivationOnStandalone boolean
---@field forceModuleActive boolean
TouchInputModule = {}
function TouchInputModule:UpdateModule() end
---@return boolean
function TouchInputModule:IsModuleSupported() end
---@return boolean
function TouchInputModule:ShouldActivateModule() end
function TouchInputModule:Process() end
function TouchInputModule:DeactivateModule() end
---@return string
function TouchInputModule:ToString() end

---@class UIBehaviour : MonoBehaviour
UIBehaviour = {}
---@return boolean
function UIBehaviour:IsActive() end
---@return boolean
function UIBehaviour:IsDestroyed() end

---@class VertexHelper
---@field currentVertCount number
---@field currentIndexCount number
VertexHelper = {}
function VertexHelper:Dispose() end
function VertexHelper:Clear() end
---@param vertex UIVertex
---@param i number
function VertexHelper:PopulateUIVertex(vertex, i) end
---@param vertex UIVertex
---@param i number
function VertexHelper:SetUIVertex(vertex, i) end
---@param mesh Mesh
function VertexHelper:FillMesh(mesh) end
---@param position Vector3
---@param color Color32
---@param uv0 Vector4
---@param uv1 Vector4
---@param uv2 Vector4
---@param uv3 Vector4
---@param normal Vector3
---@param tangent Vector4
function VertexHelper:AddVert(position, color, uv0, uv1, uv2, uv3, normal, tangent) end
---@param position Vector3
---@param color Color32
---@param uv0 Vector4
---@param uv1 Vector4
---@param normal Vector3
---@param tangent Vector4
function VertexHelper:AddVert(position, color, uv0, uv1, normal, tangent) end
---@param position Vector3
---@param color Color32
---@param uv0 Vector4
function VertexHelper:AddVert(position, color, uv0) end
---@param v UIVertex
function VertexHelper:AddVert(v) end
---@param idx0 number
---@param idx1 number
---@param idx2 number
function VertexHelper:AddTriangle(idx0, idx1, idx2) end
---@param verts UIVertex[]
function VertexHelper:AddUIVertexQuad(verts) end
---@param verts List_UIVertex_
---@param indices List_number_
function VertexHelper:AddUIVertexStream(verts, indices) end
---@param verts List_UIVertex_
function VertexHelper:AddUIVertexTriangleStream(verts) end
---@param stream List_UIVertex_
function VertexHelper:GetUIVertexStream(stream) end

---@class VerticalLayoutGroup : HorizontalOrVerticalLayoutGroup
VerticalLayoutGroup = {}
function VerticalLayoutGroup:CalculateLayoutInputHorizontal() end
function VerticalLayoutGroup:CalculateLayoutInputVertical() end
function VerticalLayoutGroup:SetLayoutHorizontal() end
function VerticalLayoutGroup:SetLayoutVertical() end

---@class AdditionalCanvasShaderChannels
---@field None AdditionalCanvasShaderChannels
---@field TexCoord1 AdditionalCanvasShaderChannels
---@field TexCoord2 AdditionalCanvasShaderChannels
---@field TexCoord3 AdditionalCanvasShaderChannels
---@field Normal AdditionalCanvasShaderChannels
---@field Tangent AdditionalCanvasShaderChannels
AdditionalCanvasShaderChannels = {}

---@class Canvas : Behaviour
---@field renderMode RenderMode
---@field isRootCanvas boolean
---@field pixelRect Rect
---@field scaleFactor number
---@field referencePixelsPerUnit number
---@field overridePixelPerfect boolean
---@field pixelPerfect boolean
---@field planeDistance number
---@field renderOrder number
---@field overrideSorting boolean
---@field sortingOrder number
---@field targetDisplay number
---@field sortingLayerID number
---@field cachedSortingLayerValue number
---@field additionalShaderChannels AdditionalCanvasShaderChannels
---@field sortingLayerName string
---@field rootCanvas Canvas
---@field renderingDisplaySize Vector2
---@field worldCamera Camera
---@field normalizedSortingGridSize number
---@field sortingGridNormalizedSize number
Canvas = {}
---@return Material
function Canvas.GetDefaultCanvasTextMaterial() end
---@return Material
function Canvas.GetDefaultCanvasMaterial() end
---@return Material
function Canvas.GetETC1SupportedCanvasMaterial() end
function Canvas.ForceUpdateCanvases() end

---@class Canvas.WillRenderCanvases : MulticastDelegate
Canvas.WillRenderCanvases = {}
function Canvas.WillRenderCanvases:Invoke() end
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function Canvas.WillRenderCanvases:BeginInvoke(callback, object) end
---@param result IAsyncResult
function Canvas.WillRenderCanvases:EndInvoke(result) end

---@class CanvasGroup : Behaviour
---@field alpha number
---@field interactable boolean
---@field blocksRaycasts boolean
---@field ignoreParentGroups boolean
CanvasGroup = {}
---@param sp Vector2
---@param eventCamera Camera
---@return boolean
function CanvasGroup:IsRaycastLocationValid(sp, eventCamera) end

---@class CanvasRenderer : Component
---@field hasPopInstruction boolean
---@field materialCount number
---@field popMaterialCount number
---@field absoluteDepth number
---@field hasMoved boolean
---@field cullTransparentMesh boolean
---@field hasRectClipping boolean
---@field relativeDepth number
---@field cull boolean
---@field isMask boolean
---@field clippingSoftness Vector2
CanvasRenderer = {}
---@param color Color
function CanvasRenderer:SetColor(color) end
---@return Color
function CanvasRenderer:GetColor() end
---@param rect Rect
function CanvasRenderer:EnableRectClipping(rect) end
function CanvasRenderer:DisableRectClipping() end
---@param material Material
---@param index number
function CanvasRenderer:SetMaterial(material, index) end
---@param index number
---@return Material
function CanvasRenderer:GetMaterial(index) end
---@param material Material
---@param index number
function CanvasRenderer:SetPopMaterial(material, index) end
---@param index number
---@return Material
function CanvasRenderer:GetPopMaterial(index) end
---@param texture Texture
function CanvasRenderer:SetTexture(texture) end
---@param texture Texture
function CanvasRenderer:SetAlphaTexture(texture) end
---@param mesh Mesh
function CanvasRenderer:SetMesh(mesh) end
function CanvasRenderer:Clear() end
---@return number
function CanvasRenderer:GetAlpha() end
---@param alpha number
function CanvasRenderer:SetAlpha(alpha) end
---@return number
function CanvasRenderer:GetInheritedAlpha() end
---@param material Material
---@param texture Texture
function CanvasRenderer:SetMaterial(material, texture) end
---@return Material
function CanvasRenderer:GetMaterial() end
---@param verts List_UIVertex_
---@param positions List_Vector3_
---@param colors List_Color32_
---@param uv0S List_Vector4_
---@param uv1S List_Vector4_
---@param normals List_Vector3_
---@param tangents List_Vector4_
---@param indices List_number_
function CanvasRenderer.SplitUIVertexStreams(verts, positions, colors, uv0S, uv1S, normals, tangents, indices) end
---@param verts List_UIVertex_
---@param positions List_Vector3_
---@param colors List_Color32_
---@param uv0S List_Vector4_
---@param uv1S List_Vector4_
---@param uv2S List_Vector4_
---@param uv3S List_Vector4_
---@param normals List_Vector3_
---@param tangents List_Vector4_
---@param indices List_number_
function CanvasRenderer.SplitUIVertexStreams(verts, positions, colors, uv0S, uv1S, uv2S, uv3S, normals, tangents, indices) end
---@param verts List_UIVertex_
---@param positions List_Vector3_
---@param colors List_Color32_
---@param uv0S List_Vector4_
---@param uv1S List_Vector4_
---@param normals List_Vector3_
---@param tangents List_Vector4_
---@param indices List_number_
function CanvasRenderer.CreateUIVertexStream(verts, positions, colors, uv0S, uv1S, normals, tangents, indices) end
---@param verts List_UIVertex_
---@param positions List_Vector3_
---@param colors List_Color32_
---@param uv0S List_Vector4_
---@param uv1S List_Vector4_
---@param uv2S List_Vector4_
---@param uv3S List_Vector4_
---@param normals List_Vector3_
---@param tangents List_Vector4_
---@param indices List_number_
function CanvasRenderer.CreateUIVertexStream(verts, positions, colors, uv0S, uv1S, uv2S, uv3S, normals, tangents, indices) end
---@param verts List_UIVertex_
---@param positions List_Vector3_
---@param colors List_Color32_
---@param uv0S List_Vector4_
---@param uv1S List_Vector4_
---@param normals List_Vector3_
---@param tangents List_Vector4_
function CanvasRenderer.AddUIVertexStream(verts, positions, colors, uv0S, uv1S, normals, tangents) end
---@param verts List_UIVertex_
---@param positions List_Vector3_
---@param colors List_Color32_
---@param uv0S List_Vector4_
---@param uv1S List_Vector4_
---@param uv2S List_Vector4_
---@param uv3S List_Vector4_
---@param normals List_Vector3_
---@param tangents List_Vector4_
function CanvasRenderer.AddUIVertexStream(verts, positions, colors, uv0S, uv1S, uv2S, uv3S, normals, tangents) end
---@param vertices List_UIVertex_
function CanvasRenderer:SetVertices(vertices) end
---@param vertices UIVertex[]
---@param size number
function CanvasRenderer:SetVertices(vertices, size) end

---@class ICanvasRaycastFilter
ICanvasRaycastFilter = {}
---@param sp Vector2
---@param eventCamera Camera
---@return boolean
function ICanvasRaycastFilter:IsRaycastLocationValid(sp, eventCamera) end

---@class RectTransformUtility
RectTransformUtility = {}
---@param point Vector2
---@param elementTransform Transform
---@param canvas Canvas
---@return Vector2
function RectTransformUtility.PixelAdjustPoint(point, elementTransform, canvas) end
---@param rectTransform RectTransform
---@param canvas Canvas
---@return Rect
function RectTransformUtility.PixelAdjustRect(rectTransform, canvas) end
---@param rect RectTransform
---@param screenPoint Vector2
---@return boolean
function RectTransformUtility.RectangleContainsScreenPoint(rect, screenPoint) end
---@param rect RectTransform
---@param screenPoint Vector2
---@param cam Camera
---@return boolean
function RectTransformUtility.RectangleContainsScreenPoint(rect, screenPoint, cam) end
---@param rect RectTransform
---@param screenPoint Vector2
---@param cam Camera
---@param offset Vector4
---@return boolean
function RectTransformUtility.RectangleContainsScreenPoint(rect, screenPoint, cam, offset) end
---@param rect RectTransform
---@param screenPoint Vector2
---@param cam Camera
---@return boolean, Vector3
function RectTransformUtility.ScreenPointToWorldPointInRectangle(rect, screenPoint, cam) end
---@param rect RectTransform
---@param screenPoint Vector2
---@param cam Camera
---@return boolean, Vector2
function RectTransformUtility.ScreenPointToLocalPointInRectangle(rect, screenPoint, cam) end
---@param cam Camera
---@param screenPos Vector2
---@return Ray
function RectTransformUtility.ScreenPointToRay(cam, screenPos) end
---@param cam Camera
---@param worldPoint Vector3
---@return Vector2
function RectTransformUtility.WorldToScreenPoint(cam, worldPoint) end
---@param root Transform
---@param child Transform
---@return Bounds
function RectTransformUtility.CalculateRelativeRectTransformBounds(root, child) end
---@param trans Transform
---@return Bounds
function RectTransformUtility.CalculateRelativeRectTransformBounds(trans) end
---@param rect RectTransform
---@param axis number
---@param keepPositioning boolean
---@param recursive boolean
function RectTransformUtility.FlipLayoutOnAxis(rect, axis, keepPositioning, recursive) end
---@param rect RectTransform
---@param keepPositioning boolean
---@param recursive boolean
function RectTransformUtility.FlipLayoutAxes(rect, keepPositioning, recursive) end

---@class RenderMode
---@field ScreenSpaceOverlay RenderMode
---@field ScreenSpaceCamera RenderMode
---@field WorldSpace RenderMode
RenderMode = {}

---@class UISystemProfilerApi
UISystemProfilerApi = {}
---@param type UISystemProfilerApi.SampleType
function UISystemProfilerApi.BeginSample(type) end
---@param type UISystemProfilerApi.SampleType
function UISystemProfilerApi.EndSample(type) end
---@param name string
---@param obj Object
function UISystemProfilerApi.AddMarker(name, obj) end

---@class UISystemProfilerApi.SampleType
---@field Layout UISystemProfilerApi.SampleType
---@field Render UISystemProfilerApi.SampleType
UISystemProfilerApi.SampleType = {}

---@class AssetBundle : Object
---@field mainAsset Object
---@field isStreamedSceneAssetBundle boolean
AssetBundle = {}
---@param unloadAllObjects boolean
function AssetBundle.UnloadAllAssetBundles(unloadAllObjects) end
---@return IEnumerable_AssetBundle_
function AssetBundle.GetAllLoadedAssetBundles() end
---@param path string
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromFileAsync(path) end
---@param path string
---@param crc number
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromFileAsync(path, crc) end
---@param path string
---@param crc number
---@param offset UInt64
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromFileAsync(path, crc, offset) end
---@param path string
---@return AssetBundle
function AssetBundle.LoadFromFile(path) end
---@param path string
---@param crc number
---@return AssetBundle
function AssetBundle.LoadFromFile(path, crc) end
---@param path string
---@param crc number
---@param offset UInt64
---@return AssetBundle
function AssetBundle.LoadFromFile(path, crc, offset) end
---@param binary number[]
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromMemoryAsync(binary) end
---@param binary number[]
---@param crc number
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromMemoryAsync(binary, crc) end
---@param binary number[]
---@return AssetBundle
function AssetBundle.LoadFromMemory(binary) end
---@param binary number[]
---@param crc number
---@return AssetBundle
function AssetBundle.LoadFromMemory(binary, crc) end
---@param stream Stream
---@param crc number
---@param managedReadBufferSize number
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromStreamAsync(stream, crc, managedReadBufferSize) end
---@param stream Stream
---@param crc number
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromStreamAsync(stream, crc) end
---@param stream Stream
---@return AssetBundleCreateRequest
function AssetBundle.LoadFromStreamAsync(stream) end
---@param stream Stream
---@param crc number
---@param managedReadBufferSize number
---@return AssetBundle
function AssetBundle.LoadFromStream(stream, crc, managedReadBufferSize) end
---@param stream Stream
---@param crc number
---@return AssetBundle
function AssetBundle.LoadFromStream(stream, crc) end
---@param stream Stream
---@return AssetBundle
function AssetBundle.LoadFromStream(stream) end
---@param name string
---@return boolean
function AssetBundle:Contains(name) end
---@param name string
---@return Object
function AssetBundle:Load(name) end
---@return Object[]
function AssetBundle:LoadAll() end
---@return T[]
function AssetBundle:LoadAll() end
---@param name string
---@return Object
function AssetBundle:LoadAsset(name) end
---@param name string
---@return T
function AssetBundle:LoadAsset(name) end
---@param name string
---@param type Type
---@return Object
function AssetBundle:LoadAsset(name, type) end
---@param name string
---@return AssetBundleRequest
function AssetBundle:LoadAssetAsync(name) end
---@param name string
---@param type Type
---@return AssetBundleRequest
function AssetBundle:LoadAssetAsync(name, type) end
---@param name string
---@return Object[]
function AssetBundle:LoadAssetWithSubAssets(name) end
---@param name string
---@return T[]
function AssetBundle:LoadAssetWithSubAssets(name) end
---@param name string
---@param type Type
---@return Object[]
function AssetBundle:LoadAssetWithSubAssets(name, type) end
---@param name string
---@return AssetBundleRequest
function AssetBundle:LoadAssetWithSubAssetsAsync(name) end
---@param name string
---@param type Type
---@return AssetBundleRequest
function AssetBundle:LoadAssetWithSubAssetsAsync(name, type) end
---@return Object[]
function AssetBundle:LoadAllAssets() end
---@return T[]
function AssetBundle:LoadAllAssets() end
---@param type Type
---@return Object[]
function AssetBundle:LoadAllAssets(type) end
---@return AssetBundleRequest
function AssetBundle:LoadAllAssetsAsync() end
---@param type Type
---@return AssetBundleRequest
function AssetBundle:LoadAllAssetsAsync(type) end
---@return string[]
function AssetBundle:AllAssetNames() end
---@param unloadAllLoadedObjects boolean
function AssetBundle:Unload(unloadAllLoadedObjects) end
---@return string[]
function AssetBundle:GetAllAssetNames() end
---@return string[]
function AssetBundle:GetAllScenePaths() end
---@param inputPath string
---@param outputPath string
---@param method BuildCompression
---@param expectedCRC number
---@param priority ThreadPriority
---@return AssetBundleRecompressOperation
function AssetBundle.RecompressAssetBundleAsync(inputPath, outputPath, method, expectedCRC, priority) end

---@class AssetBundleCreateRequest : AsyncOperation
---@field assetBundle AssetBundle
AssetBundleCreateRequest = {}

---@class AssetBundleLoadResult
---@field Success AssetBundleLoadResult
---@field Cancelled AssetBundleLoadResult
---@field NotMatchingCrc AssetBundleLoadResult
---@field FailedCache AssetBundleLoadResult
---@field NotValidAssetBundle AssetBundleLoadResult
---@field NoSerializedData AssetBundleLoadResult
---@field NotCompatible AssetBundleLoadResult
---@field AlreadyLoaded AssetBundleLoadResult
---@field FailedRead AssetBundleLoadResult
---@field FailedDecompression AssetBundleLoadResult
---@field FailedWrite AssetBundleLoadResult
---@field FailedDeleteRecompressionTarget AssetBundleLoadResult
---@field RecompressionTargetIsLoaded AssetBundleLoadResult
---@field RecompressionTargetExistsButNotArchive AssetBundleLoadResult
AssetBundleLoadResult = {}

---@class AssetBundleManifest : Object
AssetBundleManifest = {}
---@return string[]
function AssetBundleManifest:GetAllAssetBundles() end
---@return string[]
function AssetBundleManifest:GetAllAssetBundlesWithVariant() end
---@param assetBundleName string
---@return Hash128
function AssetBundleManifest:GetAssetBundleHash(assetBundleName) end
---@param assetBundleName string
---@return string[]
function AssetBundleManifest:GetDirectDependencies(assetBundleName) end
---@param assetBundleName string
---@return string[]
function AssetBundleManifest:GetAllDependencies(assetBundleName) end

---@class AssetBundleRecompressOperation : AsyncOperation
---@field humanReadableResult string
---@field inputPath string
---@field outputPath string
---@field result AssetBundleLoadResult
---@field success boolean
AssetBundleRecompressOperation = {}

---@class AssetBundleRequest : ResourceRequest
---@field asset Object
---@field allAssets Object[]
AssetBundleRequest = {}

---@class BuildCompression
---@field Uncompressed BuildCompression
---@field LZ4 BuildCompression
---@field LZMA BuildCompression
---@field UncompressedRuntime BuildCompression
---@field LZ4Runtime BuildCompression
---@field compression CompressionType
---@field level CompressionLevel
---@field blockSize number
BuildCompression = {}

---@class CompressionLevel
---@field None CompressionLevel
---@field Fastest CompressionLevel
---@field Fast CompressionLevel
---@field Normal CompressionLevel
---@field High CompressionLevel
---@field Maximum CompressionLevel
CompressionLevel = {}

---@class CompressionType
---@field None CompressionType
---@field Lzma CompressionType
---@field Lz4 CompressionType
---@field Lz4HC CompressionType
CompressionType = {}

---@class AccelerationEvent
---@field acceleration Vector3
---@field deltaTime number
AccelerationEvent = {}

---@class Compass
---@field magneticHeading number
---@field trueHeading number
---@field headingAccuracy number
---@field rawVector Vector3
---@field timestamp number
---@field enabled boolean
Compass = {}

---@class DeviceOrientation
---@field Unknown DeviceOrientation
---@field Portrait DeviceOrientation
---@field PortraitUpsideDown DeviceOrientation
---@field LandscapeLeft DeviceOrientation
---@field LandscapeRight DeviceOrientation
---@field FaceUp DeviceOrientation
---@field FaceDown DeviceOrientation
DeviceOrientation = {}

---@class Gyroscope
---@field rotationRate Vector3
---@field rotationRateUnbiased Vector3
---@field gravity Vector3
---@field userAcceleration Vector3
---@field attitude Quaternion
---@field enabled boolean
---@field updateInterval number
Gyroscope = {}

---@class IMECompositionMode
---@field Auto IMECompositionMode
---@field On IMECompositionMode
---@field Off IMECompositionMode
IMECompositionMode = {}

---@class Input
---@field simulateMouseWithTouches boolean
---@field anyKey boolean
---@field anyKeyDown boolean
---@field inputString string
---@field mousePosition Vector3
---@field mouseScrollDelta Vector2
---@field imeCompositionMode IMECompositionMode
---@field compositionString string
---@field imeIsSelected boolean
---@field compositionCursorPos Vector2
---@field eatKeyPressOnTextFieldFocus boolean
---@field mousePresent boolean
---@field touchCount number
---@field touchPressureSupported boolean
---@field stylusTouchSupported boolean
---@field touchSupported boolean
---@field multiTouchEnabled boolean
---@field isGyroAvailable boolean
---@field deviceOrientation DeviceOrientation
---@field acceleration Vector3
---@field compensateSensors boolean
---@field accelerationEventCount number
---@field backButtonLeavesApp boolean
---@field location LocationService
---@field compass Compass
---@field gyro Gyroscope
---@field touches Touch[]
---@field accelerationEvents AccelerationEvent[]
Input = {}
---@param axisName string
---@return number
function Input.GetAxis(axisName) end
---@param axisName string
---@return number
function Input.GetAxisRaw(axisName) end
---@param buttonName string
---@return boolean
function Input.GetButton(buttonName) end
---@param buttonName string
---@return boolean
function Input.GetButtonDown(buttonName) end
---@param buttonName string
---@return boolean
function Input.GetButtonUp(buttonName) end
---@param button number
---@return boolean
function Input.GetMouseButton(button) end
---@param button number
---@return boolean
function Input.GetMouseButtonDown(button) end
---@param button number
---@return boolean
function Input.GetMouseButtonUp(button) end
function Input.ResetInputAxes() end
---@return string[]
function Input.GetJoystickNames() end
---@param index number
---@return Touch
function Input.GetTouch(index) end
---@param index number
---@return AccelerationEvent
function Input.GetAccelerationEvent(index) end
---@param key KeyCode
---@return boolean
function Input.GetKey(key) end
---@param name string
---@return boolean
function Input.GetKey(name) end
---@param key KeyCode
---@return boolean
function Input.GetKeyUp(key) end
---@param name string
---@return boolean
function Input.GetKeyUp(name) end
---@param key KeyCode
---@return boolean
function Input.GetKeyDown(key) end
---@param name string
---@return boolean
function Input.GetKeyDown(name) end

---@class LocationInfo
---@field latitude number
---@field longitude number
---@field altitude number
---@field horizontalAccuracy number
---@field verticalAccuracy number
---@field timestamp number
LocationInfo = {}

---@class LocationService
---@field isEnabledByUser boolean
---@field status LocationServiceStatus
---@field lastData LocationInfo
LocationService = {}
---@param desiredAccuracyInMeters number
---@param updateDistanceInMeters number
function LocationService:Start(desiredAccuracyInMeters, updateDistanceInMeters) end
---@param desiredAccuracyInMeters number
function LocationService:Start(desiredAccuracyInMeters) end
function LocationService:Start() end
function LocationService:Stop() end

---@class LocationServiceStatus
---@field Stopped LocationServiceStatus
---@field Initializing LocationServiceStatus
---@field Running LocationServiceStatus
---@field Failed LocationServiceStatus
LocationServiceStatus = {}

---@class Touch
---@field fingerId number
---@field position Vector2
---@field rawPosition Vector2
---@field deltaPosition Vector2
---@field deltaTime number
---@field tapCount number
---@field phase TouchPhase
---@field pressure number
---@field maximumPossiblePressure number
---@field type TouchType
---@field altitudeAngle number
---@field azimuthAngle number
---@field radius number
---@field radiusVariance number
Touch = {}

---@class TouchPhase
---@field Began TouchPhase
---@field Moved TouchPhase
---@field Stationary TouchPhase
---@field Ended TouchPhase
---@field Canceled TouchPhase
TouchPhase = {}

---@class TouchType
---@field Direct TouchType
---@field Indirect TouchType
---@field Stylus TouchType
TouchType = {}

---@class AtlasPopulationMode
---@field Static AtlasPopulationMode
---@field Dynamic AtlasPopulationMode
AtlasPopulationMode = {}

---@class CaretInfo
---@field index number
---@field position CaretPosition
CaretInfo = {}

---@class CaretPosition
---@field None CaretPosition
---@field Left CaretPosition
---@field Right CaretPosition
CaretPosition = {}

---@class ColorMode
---@field Single ColorMode
---@field HorizontalGradient ColorMode
---@field VerticalGradient ColorMode
---@field FourCornersGradient ColorMode
ColorMode = {}

---@class Compute_DistanceTransform_EventTypes
---@field Processing Compute_DistanceTransform_EventTypes
---@field Completed Compute_DistanceTransform_EventTypes
Compute_DistanceTransform_EventTypes = {}

---@class Compute_DT_EventArgs
---@field EventType Compute_DistanceTransform_EventTypes
---@field ProgressPercentage number
---@field Colors Color[]
Compute_DT_EventArgs = {}

---@class Extents
---@field min Vector2
---@field max Vector2
Extents = {}
---@return string
function Extents:ToString() end

---@class FaceInfo_Legacy
---@field Name string
---@field PointSize number
---@field Scale number
---@field CharacterCount number
---@field LineHeight number
---@field Baseline number
---@field Ascender number
---@field CapHeight number
---@field Descender number
---@field CenterLine number
---@field SuperscriptOffset number
---@field SubscriptOffset number
---@field SubSize number
---@field Underline number
---@field UnderlineThickness number
---@field strikethrough number
---@field strikethroughThickness number
---@field TabWidth number
---@field Padding number
---@field AtlasWidth number
---@field AtlasHeight number
FaceInfo_Legacy = {}

---@class FastAction
FastAction = {}
---@param rhs Action
function FastAction:Add(rhs) end
---@param rhs Action
function FastAction:Remove(rhs) end
function FastAction:Call() end

---@class FontAssetCreationSettings
---@field sourceFontFileName string
---@field sourceFontFileGUID string
---@field pointSizeSamplingMode number
---@field pointSize number
---@field padding number
---@field packingMode number
---@field atlasWidth number
---@field atlasHeight number
---@field characterSetSelectionMode number
---@field characterSequence string
---@field referencedFontAssetGUID string
---@field referencedTextAssetGUID string
---@field fontStyle number
---@field fontStyleModifier number
---@field renderMode number
---@field includeFontFeatures boolean
FontAssetCreationSettings = {}

---@class FontFeatureLookupFlags
---@field None FontFeatureLookupFlags
---@field IgnoreLigatures FontFeatureLookupFlags
---@field IgnoreSpacingAdjustments FontFeatureLookupFlags
FontFeatureLookupFlags = {}

---@class FontStyles
---@field Normal FontStyles
---@field Bold FontStyles
---@field Italic FontStyles
---@field Underline FontStyles
---@field LowerCase FontStyles
---@field UpperCase FontStyles
---@field SmallCaps FontStyles
---@field Strikethrough FontStyles
---@field Superscript FontStyles
---@field Subscript FontStyles
---@field Highlight FontStyles
FontStyles = {}

---@class FontWeight
---@field Thin FontWeight
---@field ExtraLight FontWeight
---@field Light FontWeight
---@field Regular FontWeight
---@field Medium FontWeight
---@field SemiBold FontWeight
---@field Bold FontWeight
---@field Heavy FontWeight
---@field Black FontWeight
FontWeight = {}

---@class GlyphPairKey
---@field firstGlyphIndex number
---@field secondGlyphIndex number
---@field key number
GlyphPairKey = {}

---@class GlyphValueRecord_Legacy
---@field xPlacement number
---@field yPlacement number
---@field xAdvance number
---@field yAdvance number
GlyphValueRecord_Legacy = {}

---@class HighlightState
---@field color Color32
---@field padding TMP_Offset
HighlightState = {}
---@return number
function HighlightState:GetHashCode() end
---@param obj any
---@return boolean
function HighlightState:Equals(obj) end
---@param other HighlightState
---@return boolean
function HighlightState:Equals(other) end

---@class HorizontalAlignmentOptions
---@field Left HorizontalAlignmentOptions
---@field Center HorizontalAlignmentOptions
---@field Right HorizontalAlignmentOptions
---@field Justified HorizontalAlignmentOptions
---@field Flush HorizontalAlignmentOptions
---@field Geometry HorizontalAlignmentOptions
HorizontalAlignmentOptions = {}

---@class ITextElement
---@field sharedMaterial Material
ITextElement = {}
---@param update CanvasUpdate
function ITextElement:Rebuild(update) end
---@return number
function ITextElement:GetInstanceID() end

---@class ITextPreprocessor
ITextPreprocessor = {}
---@param text string
---@return string
function ITextPreprocessor:PreprocessText(text) end

---@class KerningPair
---@field xOffset number
---@field firstGlyph number
---@field firstGlyphAdjustments GlyphValueRecord_Legacy
---@field secondGlyph number
---@field secondGlyphAdjustments GlyphValueRecord_Legacy
---@field ignoreSpacingAdjustments boolean
KerningPair = {}

---@class KerningPairKey
---@field ascii_Left number
---@field ascii_Right number
---@field key number
KerningPairKey = {}

---@class KerningTable
---@field kerningPairs List_KerningPair_
KerningTable = {}
function KerningTable:AddKerningPair() end
---@param first number
---@param second number
---@param offset number
---@return number
function KerningTable:AddKerningPair(first, second, offset) end
---@param first number
---@param firstAdjustments GlyphValueRecord_Legacy
---@param second number
---@param secondAdjustments GlyphValueRecord_Legacy
---@return number
function KerningTable:AddGlyphPairAdjustmentRecord(first, firstAdjustments, second, secondAdjustments) end
---@param left number
---@param right number
function KerningTable:RemoveKerningPair(left, right) end
---@param index number
function KerningTable:RemoveKerningPair(index) end
function KerningTable:SortKerningPairs() end

---@class MaskingOffsetMode
---@field Percentage MaskingOffsetMode
---@field Pixel MaskingOffsetMode
MaskingOffsetMode = {}

---@class MaskingTypes
---@field MaskOff MaskingTypes
---@field MaskHard MaskingTypes
---@field MaskSoft MaskingTypes
MaskingTypes = {}

---@class MaterialReference
---@field index number
---@field fontAsset TMP_FontAsset
---@field spriteAsset TMP_SpriteAsset
---@field material Material
---@field isDefaultMaterial boolean
---@field isFallbackMaterial boolean
---@field fallbackMaterial Material
---@field padding number
---@field referenceCount number
MaterialReference = {}
---@param materialReferences MaterialReference[]
---@param fontAsset TMP_FontAsset
---@return boolean
function MaterialReference.Contains(materialReferences, fontAsset) end
---@param material Material
---@param fontAsset TMP_FontAsset
---@param materialReferences MaterialReference[]
---@param materialReferenceIndexLookup Dictionary_number__number_
---@return number
function MaterialReference.AddMaterialReference(material, fontAsset, materialReferences, materialReferenceIndexLookup) end
---@param material Material
---@param spriteAsset TMP_SpriteAsset
---@param materialReferences MaterialReference[]
---@param materialReferenceIndexLookup Dictionary_number__number_
---@return number
function MaterialReference.AddMaterialReference(material, spriteAsset, materialReferences, materialReferenceIndexLookup) end

---@class MaterialReferenceManager
---@field instance MaterialReferenceManager
MaterialReferenceManager = {}
---@param fontAsset TMP_FontAsset
function MaterialReferenceManager.AddFontAsset(fontAsset) end
---@param spriteAsset TMP_SpriteAsset
function MaterialReferenceManager.AddSpriteAsset(spriteAsset) end
---@param hashCode number
---@param spriteAsset TMP_SpriteAsset
function MaterialReferenceManager.AddSpriteAsset(hashCode, spriteAsset) end
---@param hashCode number
---@param material Material
function MaterialReferenceManager.AddFontMaterial(hashCode, material) end
---@param hashCode number
---@param spriteAsset TMP_ColorGradient
function MaterialReferenceManager.AddColorGradientPreset(hashCode, spriteAsset) end
---@param font TMP_FontAsset
---@return boolean
function MaterialReferenceManager:Contains(font) end
---@param sprite TMP_SpriteAsset
---@return boolean
function MaterialReferenceManager:Contains(sprite) end
---@param hashCode number
---@return boolean, TMP_FontAsset
function MaterialReferenceManager.TryGetFontAsset(hashCode) end
---@param hashCode number
---@return boolean, TMP_SpriteAsset
function MaterialReferenceManager.TryGetSpriteAsset(hashCode) end
---@param hashCode number
---@return boolean, TMP_ColorGradient
function MaterialReferenceManager.TryGetColorGradientPreset(hashCode) end
---@param hashCode number
---@return boolean, Material
function MaterialReferenceManager.TryGetMaterial(hashCode) end

---@class Mesh_Extents
---@field min Vector2
---@field max Vector2
Mesh_Extents = {}
---@return string
function Mesh_Extents:ToString() end

---@class ShaderUtilities
---@field ID_MainTex number
---@field ID_FaceTex number
---@field ID_FaceColor number
---@field ID_FaceDilate number
---@field ID_Shininess number
---@field ID_UnderlayColor number
---@field ID_UnderlayOffsetX number
---@field ID_UnderlayOffsetY number
---@field ID_UnderlayDilate number
---@field ID_UnderlaySoftness number
---@field ID_WeightNormal number
---@field ID_WeightBold number
---@field ID_OutlineTex number
---@field ID_OutlineWidth number
---@field ID_OutlineSoftness number
---@field ID_OutlineColor number
---@field ID_Outline2Color number
---@field ID_Outline2Width number
---@field ID_Padding number
---@field ID_GradientScale number
---@field ID_ScaleX number
---@field ID_ScaleY number
---@field ID_PerspectiveFilter number
---@field ID_Sharpness number
---@field ID_TextureWidth number
---@field ID_TextureHeight number
---@field ID_BevelAmount number
---@field ID_GlowColor number
---@field ID_GlowOffset number
---@field ID_GlowPower number
---@field ID_GlowOuter number
---@field ID_GlowInner number
---@field ID_LightAngle number
---@field ID_EnvMap number
---@field ID_EnvMatrix number
---@field ID_EnvMatrixRotation number
---@field ID_MaskCoord number
---@field ID_ClipRect number
---@field ID_MaskSoftnessX number
---@field ID_MaskSoftnessY number
---@field ID_VertexOffsetX number
---@field ID_VertexOffsetY number
---@field ID_UseClipRect number
---@field ID_StencilID number
---@field ID_StencilOp number
---@field ID_StencilComp number
---@field ID_StencilReadMask number
---@field ID_StencilWriteMask number
---@field ID_ShaderFlags number
---@field ID_ScaleRatio_A number
---@field ID_ScaleRatio_B number
---@field ID_ScaleRatio_C number
---@field Keyword_Bevel string
---@field Keyword_Glow string
---@field Keyword_Underlay string
---@field Keyword_Ratios string
---@field Keyword_MASK_SOFT string
---@field Keyword_MASK_HARD string
---@field Keyword_MASK_TEX string
---@field Keyword_Outline string
---@field ShaderTag_ZTestMode string
---@field ShaderTag_CullMode string
---@field isInitialized boolean
ShaderUtilities = {}
function ShaderUtilities.GetShaderPropertyIDs() end
---@param mat Material
function ShaderUtilities.UpdateShaderRatios(mat) end
---@param material Material
---@return Vector4
function ShaderUtilities.GetFontExtent(material) end
---@param material Material
---@return boolean
function ShaderUtilities.IsMaskingEnabled(material) end
---@param material Material
---@param enableExtraPadding boolean
---@param isBold boolean
---@return number
function ShaderUtilities.GetPadding(material, enableExtraPadding, isBold) end
---@param materials Material[]
---@param enableExtraPadding boolean
---@param isBold boolean
---@return number
function ShaderUtilities.GetPadding(materials, enableExtraPadding, isBold) end

---@class SpriteAssetImportFormats
---@field None SpriteAssetImportFormats
---@field TexturePackerJsonArray SpriteAssetImportFormats
SpriteAssetImportFormats = {}

---@class TagUnitType
---@field Pixels TagUnitType
---@field FontUnits TagUnitType
---@field Percentage TagUnitType
TagUnitType = {}

---@class TagValueType
---@field None TagValueType
---@field NumericalValue TagValueType
---@field StringValue TagValueType
---@field ColorValue TagValueType
TagValueType = {}

---@class TextAlignmentOptions
---@field TopLeft TextAlignmentOptions
---@field Top TextAlignmentOptions
---@field TopRight TextAlignmentOptions
---@field TopJustified TextAlignmentOptions
---@field TopFlush TextAlignmentOptions
---@field TopGeoAligned TextAlignmentOptions
---@field Left TextAlignmentOptions
---@field Center TextAlignmentOptions
---@field Right TextAlignmentOptions
---@field Justified TextAlignmentOptions
---@field Flush TextAlignmentOptions
---@field CenterGeoAligned TextAlignmentOptions
---@field BottomLeft TextAlignmentOptions
---@field Bottom TextAlignmentOptions
---@field BottomRight TextAlignmentOptions
---@field BottomJustified TextAlignmentOptions
---@field BottomFlush TextAlignmentOptions
---@field BottomGeoAligned TextAlignmentOptions
---@field BaselineLeft TextAlignmentOptions
---@field Baseline TextAlignmentOptions
---@field BaselineRight TextAlignmentOptions
---@field BaselineJustified TextAlignmentOptions
---@field BaselineFlush TextAlignmentOptions
---@field BaselineGeoAligned TextAlignmentOptions
---@field MidlineLeft TextAlignmentOptions
---@field Midline TextAlignmentOptions
---@field MidlineRight TextAlignmentOptions
---@field MidlineJustified TextAlignmentOptions
---@field MidlineFlush TextAlignmentOptions
---@field MidlineGeoAligned TextAlignmentOptions
---@field CaplineLeft TextAlignmentOptions
---@field Capline TextAlignmentOptions
---@field CaplineRight TextAlignmentOptions
---@field CaplineJustified TextAlignmentOptions
---@field CaplineFlush TextAlignmentOptions
---@field CaplineGeoAligned TextAlignmentOptions
---@field Converted TextAlignmentOptions
TextAlignmentOptions = {}

---@class TextContainer : UIBehaviour
---@field hasChanged boolean
---@field pivot Vector2
---@field anchorPosition TextContainerAnchors
---@field rect Rect
---@field size Vector2
---@field width number
---@field height number
---@field isDefaultWidth boolean
---@field isDefaultHeight boolean
---@field isAutoFitting boolean
---@field corners Vector3[]
---@field worldCorners Vector3[]
---@field margins Vector4
---@field rectTransform RectTransform
---@field textMeshPro TextMeshPro
TextContainer = {}

---@class TextContainerAnchors
---@field TopLeft TextContainerAnchors
---@field Top TextContainerAnchors
---@field TopRight TextContainerAnchors
---@field Left TextContainerAnchors
---@field Middle TextContainerAnchors
---@field Right TextContainerAnchors
---@field BottomLeft TextContainerAnchors
---@field Bottom TextContainerAnchors
---@field BottomRight TextContainerAnchors
---@field Custom TextContainerAnchors
TextContainerAnchors = {}

---@class TextElementType
---@field Character TextElementType
---@field Sprite TextElementType
TextElementType = {}

---@class TextMeshPro : TMP_Text
---@field sortingLayerID number
---@field sortingOrder number
---@field autoSizeTextContainer boolean
---@field textContainer TextContainer
---@field transform Transform
---@field renderer Renderer
---@field mesh Mesh
---@field meshFilter MeshFilter
---@field maskType MaskingTypes
TextMeshPro = {}
function TextMeshPro:ComputeMarginSize() end
---@param type MaskingTypes
---@param maskCoords Vector4
function TextMeshPro:SetMask(type, maskCoords) end
---@param type MaskingTypes
---@param maskCoords Vector4
---@param softnessX number
---@param softnessY number
function TextMeshPro:SetMask(type, maskCoords, softnessX, softnessY) end
function TextMeshPro:SetVerticesDirty() end
function TextMeshPro:SetLayoutDirty() end
function TextMeshPro:SetMaterialDirty() end
function TextMeshPro:SetAllDirty() end
---@param update CanvasUpdate
function TextMeshPro:Rebuild(update) end
function TextMeshPro:UpdateMeshPadding() end
---@param ignoreActiveState boolean
---@param forceTextReparsing boolean
function TextMeshPro:ForceMeshUpdate(ignoreActiveState, forceTextReparsing) end
---@param text string
---@return TMP_TextInfo
function TextMeshPro:GetTextInfo(text) end
---@param updateMesh boolean
function TextMeshPro:ClearMesh(updateMesh) end
---@param mesh Mesh
---@param index number
function TextMeshPro:UpdateGeometry(mesh, index) end
---@param flags TMP_VertexDataUpdateFlags
function TextMeshPro:UpdateVertexData(flags) end
function TextMeshPro:UpdateVertexData() end
function TextMeshPro:UpdateFontAsset() end
function TextMeshPro:CalculateLayoutInputHorizontal() end
function TextMeshPro:CalculateLayoutInputVertical() end

---@class TextMeshProUGUI : TMP_Text
---@field materialForRendering Material
---@field autoSizeTextContainer boolean
---@field mesh Mesh
---@field canvasRenderer CanvasRenderer
---@field maskOffset Vector4
TextMeshProUGUI = {}
function TextMeshProUGUI:ComputeMarginSize() end
function TextMeshProUGUI:CalculateLayoutInputHorizontal() end
function TextMeshProUGUI:CalculateLayoutInputVertical() end
function TextMeshProUGUI:SetVerticesDirty() end
function TextMeshProUGUI:SetLayoutDirty() end
function TextMeshProUGUI:SetMaterialDirty() end
function TextMeshProUGUI:SetAllDirty() end
---@param update CanvasUpdate
function TextMeshProUGUI:Rebuild(update) end
---@param baseMaterial Material
---@return Material
function TextMeshProUGUI:GetModifiedMaterial(baseMaterial) end
function TextMeshProUGUI:RecalculateClipping() end
---@param clipRect Rect
---@param validRect boolean
function TextMeshProUGUI:Cull(clipRect, validRect) end
function TextMeshProUGUI:UpdateMeshPadding() end
---@param ignoreActiveState boolean
---@param forceTextReparsing boolean
function TextMeshProUGUI:ForceMeshUpdate(ignoreActiveState, forceTextReparsing) end
---@param text string
---@return TMP_TextInfo
function TextMeshProUGUI:GetTextInfo(text) end
function TextMeshProUGUI:ClearMesh() end
---@param mesh Mesh
---@param index number
function TextMeshProUGUI:UpdateGeometry(mesh, index) end
---@param flags TMP_VertexDataUpdateFlags
function TextMeshProUGUI:UpdateVertexData(flags) end
function TextMeshProUGUI:UpdateVertexData() end
function TextMeshProUGUI:UpdateFontAsset() end

---@class TextOverflowModes
---@field Overflow TextOverflowModes
---@field Ellipsis TextOverflowModes
---@field Masking TextOverflowModes
---@field Truncate TextOverflowModes
---@field ScrollRect TextOverflowModes
---@field Page TextOverflowModes
---@field Linked TextOverflowModes
TextOverflowModes = {}

---@class TextRenderFlags
---@field DontRender TextRenderFlags
---@field Render TextRenderFlags
TextRenderFlags = {}

---@class TextureMappingOptions
---@field Character TextureMappingOptions
---@field Line TextureMappingOptions
---@field Paragraph TextureMappingOptions
---@field MatchAspect TextureMappingOptions
TextureMappingOptions = {}

---@class TexturePacker_JsonArray
TexturePacker_JsonArray = {}

---@class TexturePacker_JsonArray.SpriteFrame
---@field x number
---@field y number
---@field w number
---@field h number
TexturePacker_JsonArray.SpriteFrame = {}
---@return string
function TexturePacker_JsonArray.SpriteFrame:ToString() end

---@class TexturePacker_JsonArray.SpriteSize
---@field w number
---@field h number
TexturePacker_JsonArray.SpriteSize = {}
---@return string
function TexturePacker_JsonArray.SpriteSize:ToString() end

---@class TexturePacker_JsonArray.Frame
---@field filename string
---@field frame TexturePacker_JsonArray.SpriteFrame
---@field rotated boolean
---@field trimmed boolean
---@field spriteSourceSize TexturePacker_JsonArray.SpriteFrame
---@field sourceSize TexturePacker_JsonArray.SpriteSize
---@field pivot Vector2
TexturePacker_JsonArray.Frame = {}

---@class TexturePacker_JsonArray.Meta
---@field app string
---@field version string
---@field image string
---@field format string
---@field size TexturePacker_JsonArray.SpriteSize
---@field scale number
---@field smartupdate string
TexturePacker_JsonArray.Meta = {}

---@class TexturePacker_JsonArray.SpriteDataObject
---@field frames List_TexturePacker_JsonArray.Frame_
---@field meta TexturePacker_JsonArray.Meta
TexturePacker_JsonArray.SpriteDataObject = {}

---@class TMP_Asset : ScriptableObject
---@field hashCode number
---@field material Material
---@field materialHashCode number
---@field instanceID number
TMP_Asset = {}

---@class TMP_Character : TMP_TextElement
TMP_Character = {}

---@class TMP_CharacterInfo
---@field character Char
---@field index number
---@field stringLength number
---@field elementType TMP_TextElementType
---@field textElement TMP_TextElement
---@field fontAsset TMP_FontAsset
---@field spriteAsset TMP_SpriteAsset
---@field spriteIndex number
---@field material Material
---@field materialReferenceIndex number
---@field isUsingAlternateTypeface boolean
---@field pointSize number
---@field lineNumber number
---@field pageNumber number
---@field vertexIndex number
---@field vertex_BL TMP_Vertex
---@field vertex_TL TMP_Vertex
---@field vertex_TR TMP_Vertex
---@field vertex_BR TMP_Vertex
---@field topLeft Vector3
---@field bottomLeft Vector3
---@field topRight Vector3
---@field bottomRight Vector3
---@field origin number
---@field xAdvance number
---@field ascender number
---@field baseLine number
---@field descender number
---@field aspectRatio number
---@field scale number
---@field color Color32
---@field underlineColor Color32
---@field underlineVertexIndex number
---@field strikethroughColor Color32
---@field strikethroughVertexIndex number
---@field highlightColor Color32
---@field highlightState HighlightState
---@field style FontStyles
---@field isVisible boolean
TMP_CharacterInfo = {}

---@class TMP_ColorGradient : ScriptableObject
---@field colorMode ColorMode
---@field topLeft Color
---@field topRight Color
---@field bottomLeft Color
---@field bottomRight Color
TMP_ColorGradient = {}

---@class TMP_Compatibility
TMP_Compatibility = {}
---@param oldValue TextAlignmentOptions
---@return TextAlignmentOptions
function TMP_Compatibility.ConvertTextAlignmentEnumValues(oldValue) end

---@class TMP_Compatibility.AnchorPositions
---@field TopLeft TMP_Compatibility.AnchorPositions
---@field Top TMP_Compatibility.AnchorPositions
---@field TopRight TMP_Compatibility.AnchorPositions
---@field Left TMP_Compatibility.AnchorPositions
---@field Center TMP_Compatibility.AnchorPositions
---@field Right TMP_Compatibility.AnchorPositions
---@field BottomLeft TMP_Compatibility.AnchorPositions
---@field Bottom TMP_Compatibility.AnchorPositions
---@field BottomRight TMP_Compatibility.AnchorPositions
---@field BaseLine TMP_Compatibility.AnchorPositions
---@field None TMP_Compatibility.AnchorPositions
TMP_Compatibility.AnchorPositions = {}

---@class TMP_DefaultControls
TMP_DefaultControls = {}
---@param resources TMP_DefaultControls.Resources
---@return GameObject
function TMP_DefaultControls.CreateScrollbar(resources) end
---@param resources TMP_DefaultControls.Resources
---@return GameObject
function TMP_DefaultControls.CreateButton(resources) end
---@param resources TMP_DefaultControls.Resources
---@return GameObject
function TMP_DefaultControls.CreateText(resources) end
---@param resources TMP_DefaultControls.Resources
---@return GameObject
function TMP_DefaultControls.CreateInputField(resources) end
---@param resources TMP_DefaultControls.Resources
---@return GameObject
function TMP_DefaultControls.CreateDropdown(resources) end

---@class TMP_DefaultControls.Resources
---@field standard Sprite
---@field background Sprite
---@field inputField Sprite
---@field knob Sprite
---@field checkmark Sprite
---@field dropdown Sprite
---@field mask Sprite
TMP_DefaultControls.Resources = {}

---@class TMP_Dropdown : Selectable
---@field template RectTransform
---@field captionText TMP_Text
---@field captionImage Image
---@field placeholder Graphic
---@field itemText TMP_Text
---@field itemImage Image
---@field options List_TMP_Dropdown.OptionData_
---@field onValueChanged TMP_Dropdown.DropdownEvent
---@field alphaFadeSpeed number
---@field value number
---@field IsExpanded boolean
TMP_Dropdown = {}
---@param input number
function TMP_Dropdown:SetValueWithoutNotify(input) end
function TMP_Dropdown:RefreshShownValue() end
---@param options List_TMP_Dropdown.OptionData_
function TMP_Dropdown:AddOptions(options) end
---@param options List_string_
function TMP_Dropdown:AddOptions(options) end
---@param options List_Sprite_
function TMP_Dropdown:AddOptions(options) end
function TMP_Dropdown:ClearOptions() end
---@param eventData PointerEventData
function TMP_Dropdown:OnPointerClick(eventData) end
---@param eventData BaseEventData
function TMP_Dropdown:OnSubmit(eventData) end
---@param eventData BaseEventData
function TMP_Dropdown:OnCancel(eventData) end
function TMP_Dropdown:Show() end
function TMP_Dropdown:Hide() end

---@class TMP_Dropdown.OptionData
---@field text string
---@field image Sprite
TMP_Dropdown.OptionData = {}

---@class TMP_Dropdown.OptionDataList
---@field options List_TMP_Dropdown.OptionData_
TMP_Dropdown.OptionDataList = {}

---@class TMP_Dropdown.DropdownEvent : UnityEvent_number_
TMP_Dropdown.DropdownEvent = {}

---@class TMP_FontAsset : TMP_Asset
---@field atlas Texture2D
---@field normalStyle number
---@field normalSpacingOffset number
---@field boldStyle number
---@field boldSpacing number
---@field italicStyle number
---@field tabSize number
---@field version string
---@field sourceFontFile Font
---@field atlasPopulationMode AtlasPopulationMode
---@field faceInfo FaceInfo
---@field glyphTable List_Glyph_
---@field glyphLookupTable Dictionary_number__Glyph_
---@field characterTable List_TMP_Character_
---@field characterLookupTable Dictionary_number__TMP_Character_
---@field atlasTexture Texture2D
---@field atlasTextures Texture2D[]
---@field atlasTextureCount number
---@field isMultiAtlasTexturesEnabled boolean
---@field fontInfo FaceInfo_Legacy
---@field atlasWidth number
---@field atlasHeight number
---@field atlasPadding number
---@field atlasRenderMode GlyphRenderMode
---@field fontFeatureTable TMP_FontFeatureTable
---@field fallbackFontAssetTable List_TMP_FontAsset_
---@field creationSettings FontAssetCreationSettings
---@field fontWeightTable TMP_FontWeightPair[]
TMP_FontAsset = {}
---@param font Font
---@return TMP_FontAsset
function TMP_FontAsset.CreateFontAsset(font) end
---@param font Font
---@param samplingPointSize number
---@param atlasPadding number
---@param renderMode GlyphRenderMode
---@param atlasWidth number
---@param atlasHeight number
---@param atlasPopulationMode AtlasPopulationMode
---@param enableMultiAtlasSupport boolean
---@return TMP_FontAsset
function TMP_FontAsset.CreateFontAsset(font, samplingPointSize, atlasPadding, renderMode, atlasWidth, atlasHeight, atlasPopulationMode, enableMultiAtlasSupport) end
function TMP_FontAsset:ReadFontAssetDefinition() end
---@param character number
---@return boolean
function TMP_FontAsset:HasCharacter(character) end
---@param character Char
---@param searchFallbacks boolean
---@param tryAddCharacter boolean
---@return boolean
function TMP_FontAsset:HasCharacter(character, searchFallbacks, tryAddCharacter) end
---@param text string
---@return boolean, List_Char_
function TMP_FontAsset:HasCharacters(text) end
---@param text string
---@param searchFallbacks boolean
---@param tryAddCharacter boolean
---@return boolean, number[]
function TMP_FontAsset:HasCharacters(text, searchFallbacks, tryAddCharacter) end
---@param text string
---@return boolean
function TMP_FontAsset:HasCharacters(text) end
---@param fontAsset TMP_FontAsset
---@return string
function TMP_FontAsset.GetCharacters(fontAsset) end
---@param fontAsset TMP_FontAsset
---@return number[]
function TMP_FontAsset.GetCharactersArray(fontAsset) end
---@param unicodes number[]
---@param includeFontFeatures boolean
---@return boolean
function TMP_FontAsset:TryAddCharacters(unicodes, includeFontFeatures) end
---@param unicodes number[]
---@param includeFontFeatures boolean
---@return boolean, number[]
function TMP_FontAsset:TryAddCharacters(unicodes, includeFontFeatures) end
---@param characters string
---@param includeFontFeatures boolean
---@return boolean
function TMP_FontAsset:TryAddCharacters(characters, includeFontFeatures) end
---@param characters string
---@param includeFontFeatures boolean
---@return boolean, string
function TMP_FontAsset:TryAddCharacters(characters, includeFontFeatures) end
---@param setAtlasSizeToZero boolean
function TMP_FontAsset:ClearFontAssetData(setAtlasSizeToZero) end

---@class TMP_FontAssetUtilities
---@field instance TMP_FontAssetUtilities
TMP_FontAssetUtilities = {}
---@param unicode number
---@param sourceFontAsset TMP_FontAsset
---@param includeFallbacks boolean
---@param fontStyle FontStyles
---@param fontWeight FontWeight
---@return TMP_Character, boolean
function TMP_FontAssetUtilities.GetCharacterFromFontAsset(unicode, sourceFontAsset, includeFallbacks, fontStyle, fontWeight) end
---@param unicode number
---@param sourceFontAsset TMP_FontAsset
---@param fontAssets List_TMP_FontAsset_
---@param includeFallbacks boolean
---@param fontStyle FontStyles
---@param fontWeight FontWeight
---@return TMP_Character, boolean
function TMP_FontAssetUtilities.GetCharacterFromFontAssets(unicode, sourceFontAsset, fontAssets, includeFallbacks, fontStyle, fontWeight) end
---@param unicode number
---@param spriteAsset TMP_SpriteAsset
---@param includeFallbacks boolean
---@return TMP_SpriteCharacter
function TMP_FontAssetUtilities.GetSpriteCharacterFromSpriteAsset(unicode, spriteAsset, includeFallbacks) end

---@class TMP_FontFeatureTable
---@field glyphPairAdjustmentRecords List_TMP_GlyphPairAdjustmentRecord_
TMP_FontFeatureTable = {}
function TMP_FontFeatureTable:SortGlyphPairAdjustmentRecords() end

---@class TMP_FontStyleStack
---@field bold number
---@field italic number
---@field underline number
---@field strikethrough number
---@field highlight number
---@field superscript number
---@field subscript number
---@field uppercase number
---@field lowercase number
---@field smallcaps number
TMP_FontStyleStack = {}
function TMP_FontStyleStack:Clear() end
---@param style FontStyles
---@return number
function TMP_FontStyleStack:Add(style) end
---@param style FontStyles
---@return number
function TMP_FontStyleStack:Remove(style) end

---@class TMP_FontUtilities
TMP_FontUtilities = {}
---@param font TMP_FontAsset
---@param unicode number
---@return TMP_FontAsset, TMP_Character
function TMP_FontUtilities.SearchForCharacter(font, unicode) end
---@param fonts List_TMP_FontAsset_
---@param unicode number
---@return TMP_FontAsset, TMP_Character
function TMP_FontUtilities.SearchForCharacter(fonts, unicode) end

---@class TMP_FontWeightPair
---@field regularTypeface TMP_FontAsset
---@field italicTypeface TMP_FontAsset
TMP_FontWeightPair = {}

---@class TMP_Glyph : TMP_TextElement_Legacy
TMP_Glyph = {}
---@param source TMP_Glyph
---@return TMP_Glyph
function TMP_Glyph.Clone(source) end

---@class TMP_GlyphAdjustmentRecord
---@field glyphIndex number
---@field glyphValueRecord TMP_GlyphValueRecord
TMP_GlyphAdjustmentRecord = {}

---@class TMP_GlyphPairAdjustmentRecord
---@field firstAdjustmentRecord TMP_GlyphAdjustmentRecord
---@field secondAdjustmentRecord TMP_GlyphAdjustmentRecord
---@field featureLookupFlags FontFeatureLookupFlags
TMP_GlyphPairAdjustmentRecord = {}

---@class TMP_GlyphValueRecord
---@field xPlacement number
---@field yPlacement number
---@field xAdvance number
---@field yAdvance number
TMP_GlyphValueRecord = {}

---@class TMP_InputField : Selectable
---@field shouldHideMobileInput boolean
---@field shouldHideSoftKeyboard boolean
---@field text string
---@field isFocused boolean
---@field caretBlinkRate number
---@field caretWidth number
---@field textViewport RectTransform
---@field textComponent TMP_Text
---@field placeholder Graphic
---@field verticalScrollbar Scrollbar
---@field scrollSensitivity number
---@field caretColor Color
---@field customCaretColor boolean
---@field selectionColor Color
---@field onEndEdit TMP_InputField.SubmitEvent
---@field onSubmit TMP_InputField.SubmitEvent
---@field onSelect TMP_InputField.SelectionEvent
---@field onDeselect TMP_InputField.SelectionEvent
---@field onTextSelection TMP_InputField.TextSelectionEvent
---@field onEndTextSelection TMP_InputField.TextSelectionEvent
---@field onValueChanged TMP_InputField.OnChangeEvent
---@field onTouchScreenKeyboardStatusChanged TMP_InputField.TouchScreenKeyboardEvent
---@field onValidateInput TMP_InputField.OnValidateInput
---@field characterLimit number
---@field pointSize number
---@field fontAsset TMP_FontAsset
---@field onFocusSelectAll boolean
---@field resetOnDeActivation boolean
---@field restoreOriginalTextOnEscape boolean
---@field isRichTextEditingAllowed boolean
---@field contentType TMP_InputField.ContentType
---@field lineType TMP_InputField.LineType
---@field lineLimit number
---@field inputType TMP_InputField.InputType
---@field keyboardType TouchScreenKeyboardType
---@field characterValidation TMP_InputField.CharacterValidation
---@field inputValidator TMP_InputValidator
---@field readOnly boolean
---@field richText boolean
---@field multiLine boolean
---@field asteriskChar Char
---@field wasCanceled boolean
---@field caretPosition number
---@field selectionAnchorPosition number
---@field selectionFocusPosition number
---@field stringPosition number
---@field selectionStringAnchorPosition number
---@field selectionStringFocusPosition number
---@field minWidth number
---@field preferredWidth number
---@field flexibleWidth number
---@field minHeight number
---@field preferredHeight number
---@field flexibleHeight number
---@field layoutPriority number
TMP_InputField = {}
---@param input string
function TMP_InputField:SetTextWithoutNotify(input) end
---@param shift boolean
function TMP_InputField:MoveTextEnd(shift) end
---@param shift boolean
function TMP_InputField:MoveTextStart(shift) end
---@param shift boolean
---@param ctrl boolean
function TMP_InputField:MoveToEndOfLine(shift, ctrl) end
---@param shift boolean
---@param ctrl boolean
function TMP_InputField:MoveToStartOfLine(shift, ctrl) end
---@param eventData PointerEventData
function TMP_InputField:OnBeginDrag(eventData) end
---@param eventData PointerEventData
function TMP_InputField:OnDrag(eventData) end
---@param eventData PointerEventData
function TMP_InputField:OnEndDrag(eventData) end
---@param eventData PointerEventData
function TMP_InputField:OnPointerDown(eventData) end
---@param e Event
function TMP_InputField:ProcessEvent(e) end
---@param eventData BaseEventData
function TMP_InputField:OnUpdateSelected(eventData) end
---@param eventData PointerEventData
function TMP_InputField:OnScroll(eventData) end
function TMP_InputField:ForceLabelUpdate() end
---@param update CanvasUpdate
function TMP_InputField:Rebuild(update) end
function TMP_InputField:LayoutComplete() end
function TMP_InputField:GraphicUpdateComplete() end
function TMP_InputField:ActivateInputField() end
---@param eventData BaseEventData
function TMP_InputField:OnSelect(eventData) end
---@param eventData PointerEventData
function TMP_InputField:OnPointerClick(eventData) end
function TMP_InputField:OnControlClick() end
function TMP_InputField:ReleaseSelection() end
---@param clearSelection boolean
function TMP_InputField:DeactivateInputField(clearSelection) end
---@param eventData BaseEventData
function TMP_InputField:OnDeselect(eventData) end
---@param eventData BaseEventData
function TMP_InputField:OnSubmit(eventData) end
function TMP_InputField:CalculateLayoutInputHorizontal() end
function TMP_InputField:CalculateLayoutInputVertical() end
---@param pointSize number
function TMP_InputField:SetGlobalPointSize(pointSize) end
---@param fontAsset TMP_FontAsset
function TMP_InputField:SetGlobalFontAsset(fontAsset) end

---@class TMP_InputField.ContentType
---@field Standard TMP_InputField.ContentType
---@field Autocorrected TMP_InputField.ContentType
---@field IntegerNumber TMP_InputField.ContentType
---@field DecimalNumber TMP_InputField.ContentType
---@field Alphanumeric TMP_InputField.ContentType
---@field Name TMP_InputField.ContentType
---@field EmailAddress TMP_InputField.ContentType
---@field Password TMP_InputField.ContentType
---@field Pin TMP_InputField.ContentType
---@field Custom TMP_InputField.ContentType
TMP_InputField.ContentType = {}

---@class TMP_InputField.InputType
---@field Standard TMP_InputField.InputType
---@field AutoCorrect TMP_InputField.InputType
---@field Password TMP_InputField.InputType
TMP_InputField.InputType = {}

---@class TMP_InputField.CharacterValidation
---@field None TMP_InputField.CharacterValidation
---@field Digit TMP_InputField.CharacterValidation
---@field Integer TMP_InputField.CharacterValidation
---@field Decimal TMP_InputField.CharacterValidation
---@field Alphanumeric TMP_InputField.CharacterValidation
---@field Name TMP_InputField.CharacterValidation
---@field Regex TMP_InputField.CharacterValidation
---@field EmailAddress TMP_InputField.CharacterValidation
---@field CustomValidator TMP_InputField.CharacterValidation
TMP_InputField.CharacterValidation = {}

---@class TMP_InputField.LineType
---@field SingleLine TMP_InputField.LineType
---@field MultiLineSubmit TMP_InputField.LineType
---@field MultiLineNewline TMP_InputField.LineType
TMP_InputField.LineType = {}

---@class TMP_InputField.OnValidateInput : MulticastDelegate
TMP_InputField.OnValidateInput = {}
---@param text string
---@param charIndex number
---@param addedChar Char
---@return Char
function TMP_InputField.OnValidateInput:Invoke(text, charIndex, addedChar) end
---@param text string
---@param charIndex number
---@param addedChar Char
---@param callback AsyncCallback
---@param object any
---@return IAsyncResult
function TMP_InputField.OnValidateInput:BeginInvoke(text, charIndex, addedChar, callback, object) end
---@param result IAsyncResult
---@return Char
function TMP_InputField.OnValidateInput:EndInvoke(result) end

---@class TMP_InputField.SubmitEvent : UnityEvent_string_
TMP_InputField.SubmitEvent = {}

---@class TMP_InputField.OnChangeEvent : UnityEvent_string_
TMP_InputField.OnChangeEvent = {}

---@class TMP_InputField.SelectionEvent : UnityEvent_string_
TMP_InputField.SelectionEvent = {}

---@class TMP_InputField.TextSelectionEvent : UnityEvent_string__number__number_
TMP_InputField.TextSelectionEvent = {}

---@class TMP_InputField.TouchScreenKeyboardEvent : UnityEvent_TouchScreenKeyboard.Status_
TMP_InputField.TouchScreenKeyboardEvent = {}

---@class TMP_InputValidator : ScriptableObject
TMP_InputValidator = {}
---@param text string
---@param pos number
---@param ch Char
---@return Char
function TMP_InputValidator:Validate(text, pos, ch) end

---@class TMP_LineInfo
---@field characterCount number
---@field visibleCharacterCount number
---@field spaceCount number
---@field wordCount number
---@field firstCharacterIndex number
---@field firstVisibleCharacterIndex number
---@field lastCharacterIndex number
---@field lastVisibleCharacterIndex number
---@field length number
---@field lineHeight number
---@field ascender number
---@field baseline number
---@field descender number
---@field maxAdvance number
---@field width number
---@field marginLeft number
---@field marginRight number
---@field alignment HorizontalAlignmentOptions
---@field lineExtents Extents
TMP_LineInfo = {}

---@class TMP_LinkInfo
---@field textComponent TMP_Text
---@field hashCode number
---@field linkIdFirstCharacterIndex number
---@field linkIdLength number
---@field linkTextfirstCharacterIndex number
---@field linkTextLength number
TMP_LinkInfo = {}
---@return string
function TMP_LinkInfo:GetLinkText() end
---@return string
function TMP_LinkInfo:GetLinkID() end

---@class TMP_MaterialManager
TMP_MaterialManager = {}
---@param baseMaterial Material
---@param stencilID number
---@return Material
function TMP_MaterialManager.GetStencilMaterial(baseMaterial, stencilID) end
---@param stencilMaterial Material
function TMP_MaterialManager.ReleaseStencilMaterial(stencilMaterial) end
---@param stencilMaterial Material
---@return Material
function TMP_MaterialManager.GetBaseMaterial(stencilMaterial) end
---@param material Material
---@param stencilID number
---@return Material
function TMP_MaterialManager.SetStencil(material, stencilID) end
---@param baseMaterial Material
---@param stencilMaterial Material
---@param stencilID number
function TMP_MaterialManager.AddMaskingMaterial(baseMaterial, stencilMaterial, stencilID) end
---@param stencilMaterial Material
function TMP_MaterialManager.RemoveStencilMaterial(stencilMaterial) end
---@param baseMaterial Material
function TMP_MaterialManager.ReleaseBaseMaterial(baseMaterial) end
function TMP_MaterialManager.ClearMaterials() end
---@param obj GameObject
---@return number
function TMP_MaterialManager.GetStencilID(obj) end
---@param graphic MaskableGraphic
---@param baseMaterial Material
---@return Material
function TMP_MaterialManager.GetMaterialForRendering(graphic, baseMaterial) end
---@param sourceMaterial Material
---@param targetMaterial Material
---@return Material
function TMP_MaterialManager.GetFallbackMaterial(sourceMaterial, targetMaterial) end
---@param targetMaterial Material
function TMP_MaterialManager.AddFallbackMaterialReference(targetMaterial) end
---@param targetMaterial Material
function TMP_MaterialManager.RemoveFallbackMaterialReference(targetMaterial) end
function TMP_MaterialManager.CleanupFallbackMaterials() end
---@param fallackMaterial Material
function TMP_MaterialManager.ReleaseFallbackMaterial(fallackMaterial) end
---@param source Material
---@param destination Material
function TMP_MaterialManager.CopyMaterialPresetProperties(source, destination) end

---@class TMP_MaterialReference
---@field material Material
---@field referenceCount number
TMP_MaterialReference = {}

---@class TMP_Math
---@field FLOAT_MAX number
---@field FLOAT_MIN number
---@field INT_MAX number
---@field INT_MIN number
---@field FLOAT_UNSET number
---@field INT_UNSET number
---@field MAX_16BIT Vector2
---@field MIN_16BIT Vector2
TMP_Math = {}
---@param a number
---@param b number
---@return boolean
function TMP_Math.Approximately(a, b) end
---@param a number
---@param b number
---@return number
function TMP_Math.Mod(a, b) end

---@class TMP_MeshInfo
---@field mesh Mesh
---@field vertexCount number
---@field vertices Vector3[]
---@field normals Vector3[]
---@field tangents Vector4[]
---@field uvs0 Vector2[]
---@field uvs2 Vector2[]
---@field colors32 Color32[]
---@field triangles number[]
---@field material Material
TMP_MeshInfo = {}
---@param size number
function TMP_MeshInfo:ResizeMeshInfo(size) end
---@param size number
---@param isVolumetric boolean
function TMP_MeshInfo:ResizeMeshInfo(size, isVolumetric) end
function TMP_MeshInfo:Clear() end
---@param uploadChanges boolean
function TMP_MeshInfo:Clear(uploadChanges) end
function TMP_MeshInfo:ClearUnusedVertices() end
---@param startIndex number
function TMP_MeshInfo:ClearUnusedVertices(startIndex) end
---@param startIndex number
---@param updateMesh boolean
function TMP_MeshInfo:ClearUnusedVertices(startIndex, updateMesh) end
---@param order VertexSortingOrder
function TMP_MeshInfo:SortGeometry(order) end
---@param sortingOrder IList_number_
function TMP_MeshInfo:SortGeometry(sortingOrder) end
---@param src number
---@param dst number
function TMP_MeshInfo:SwapVertexData(src, dst) end

---@class TMP_Offset
---@field left number
---@field right number
---@field top number
---@field bottom number
---@field horizontal number
---@field vertical number
---@field zero TMP_Offset
TMP_Offset = {}
---@return number
function TMP_Offset:GetHashCode() end
---@param obj any
---@return boolean
function TMP_Offset:Equals(obj) end
---@param other TMP_Offset
---@return boolean
function TMP_Offset:Equals(other) end

---@class TMP_PageInfo
---@field firstCharacterIndex number
---@field lastCharacterIndex number
---@field ascender number
---@field baseLine number
---@field descender number
TMP_PageInfo = {}

---@class TMP_ResourceManager
TMP_ResourceManager = {}
---@param fontAsset TMP_FontAsset
function TMP_ResourceManager.AddFontAsset(fontAsset) end
---@param hashcode number
---@return boolean, TMP_FontAsset
function TMP_ResourceManager.TryGetFontAsset(hashcode) end

---@class TMP_ScrollbarEventHandler : MonoBehaviour
---@field isSelected boolean
TMP_ScrollbarEventHandler = {}
---@param eventData PointerEventData
function TMP_ScrollbarEventHandler:OnPointerClick(eventData) end
---@param eventData BaseEventData
function TMP_ScrollbarEventHandler:OnSelect(eventData) end
---@param eventData BaseEventData
function TMP_ScrollbarEventHandler:OnDeselect(eventData) end

---@class TMP_SelectionCaret : MaskableGraphic
TMP_SelectionCaret = {}
---@param clipRect Rect
---@param validRect boolean
function TMP_SelectionCaret:Cull(clipRect, validRect) end

---@class TMP_Settings : ScriptableObject
---@field version string
---@field enableWordWrapping boolean
---@field enableKerning boolean
---@field enableExtraPadding boolean
---@field enableTintAllSprites boolean
---@field enableParseEscapeCharacters boolean
---@field enableRaycastTarget boolean
---@field getFontFeaturesAtRuntime boolean
---@field missingGlyphCharacter number
---@field warningsDisabled boolean
---@field defaultFontAsset TMP_FontAsset
---@field defaultFontAssetPath string
---@field defaultFontSize number
---@field defaultTextAutoSizingMinRatio number
---@field defaultTextAutoSizingMaxRatio number
---@field defaultTextMeshProTextContainerSize Vector2
---@field defaultTextMeshProUITextContainerSize Vector2
---@field autoSizeTextContainer boolean
---@field isTextObjectScaleStatic boolean
---@field fallbackFontAssets List_TMP_FontAsset_
---@field matchMaterialPreset boolean
---@field defaultSpriteAsset TMP_SpriteAsset
---@field defaultSpriteAssetPath string
---@field enableEmojiSupport boolean
---@field missingCharacterSpriteUnicode number
---@field defaultColorGradientPresetsPath string
---@field defaultStyleSheet TMP_StyleSheet
---@field styleSheetsResourcePath string
---@field leadingCharacters TextAsset
---@field followingCharacters TextAsset
---@field linebreakingRules TMP_Settings.LineBreakingTable
---@field useModernHangulLineBreakingRules boolean
---@field instance TMP_Settings
TMP_Settings = {}
---@return TMP_Settings
function TMP_Settings.LoadDefaultSettings() end
---@return TMP_Settings
function TMP_Settings.GetSettings() end
---@return TMP_FontAsset
function TMP_Settings.GetFontAsset() end
---@return TMP_SpriteAsset
function TMP_Settings.GetSpriteAsset() end
---@return TMP_StyleSheet
function TMP_Settings.GetStyleSheet() end
function TMP_Settings.LoadLinebreakingRules() end

---@class TMP_Settings.LineBreakingTable
---@field leadingCharacters Dictionary_number__Char_
---@field followingCharacters Dictionary_number__Char_
TMP_Settings.LineBreakingTable = {}

---@class TMP_Sprite : TMP_TextElement_Legacy
---@field name string
---@field hashCode number
---@field unicode number
---@field pivot Vector2
---@field sprite Sprite
TMP_Sprite = {}

---@class TMP_SpriteAnimator : MonoBehaviour
TMP_SpriteAnimator = {}
function TMP_SpriteAnimator:StopAllAnimations() end
---@param currentCharacter number
---@param spriteAsset TMP_SpriteAsset
---@param start number
---@param end_ number
---@param framerate number
function TMP_SpriteAnimator:DoSpriteAnimation(currentCharacter, spriteAsset, start, end_, framerate) end

---@class TMP_SpriteAsset : TMP_Asset
---@field spriteSheet Texture
---@field spriteInfoList List_TMP_Sprite_
---@field fallbackSpriteAssets List_TMP_SpriteAsset_
---@field version string
---@field faceInfo FaceInfo
---@field spriteCharacterTable List_TMP_SpriteCharacter_
---@field spriteCharacterLookupTable Dictionary_number__TMP_SpriteCharacter_
---@field spriteGlyphTable List_TMP_SpriteGlyph_
TMP_SpriteAsset = {}
function TMP_SpriteAsset:UpdateLookupTables() end
---@param hashCode number
---@return number
function TMP_SpriteAsset:GetSpriteIndexFromHashcode(hashCode) end
---@param unicode number
---@return number
function TMP_SpriteAsset:GetSpriteIndexFromUnicode(unicode) end
---@param name string
---@return number
function TMP_SpriteAsset:GetSpriteIndexFromName(name) end
---@param spriteAsset TMP_SpriteAsset
---@param unicode number
---@param includeFallbacks boolean
---@return TMP_SpriteAsset, number
function TMP_SpriteAsset.SearchForSpriteByUnicode(spriteAsset, unicode, includeFallbacks) end
---@param spriteAsset TMP_SpriteAsset
---@param hashCode number
---@param includeFallbacks boolean
---@return TMP_SpriteAsset, number
function TMP_SpriteAsset.SearchForSpriteByHashCode(spriteAsset, hashCode, includeFallbacks) end
function TMP_SpriteAsset:SortGlyphTable() end

---@class TMP_SpriteCharacter : TMP_TextElement
---@field name string
---@field hashCode number
TMP_SpriteCharacter = {}

---@class TMP_SpriteGlyph : Glyph
---@field sprite Sprite
TMP_SpriteGlyph = {}

---@class TMP_SpriteInfo
---@field spriteIndex number
---@field characterIndex number
---@field vertexIndex number
TMP_SpriteInfo = {}

---@class TMP_Style
---@field NormalStyle TMP_Style
---@field name string
---@field hashCode number
---@field styleOpeningDefinition string
---@field styleClosingDefinition string
---@field styleOpeningTagArray number[]
---@field styleClosingTagArray number[]
TMP_Style = {}
function TMP_Style:RefreshStyle() end

---@class TMP_StyleSheet : ScriptableObject
TMP_StyleSheet = {}
---@param hashCode number
---@return TMP_Style
function TMP_StyleSheet:GetStyle(hashCode) end
---@param name string
---@return TMP_Style
function TMP_StyleSheet:GetStyle(name) end
function TMP_StyleSheet:RefreshStyles() end

---@class TMP_SubMesh : MonoBehaviour
---@field fontAsset TMP_FontAsset
---@field spriteAsset TMP_SpriteAsset
---@field material Material
---@field sharedMaterial Material
---@field fallbackMaterial Material
---@field fallbackSourceMaterial Material
---@field isDefaultMaterial boolean
---@field padding number
---@field renderer Renderer
---@field meshFilter MeshFilter
---@field mesh Mesh
---@field textComponent TMP_Text
TMP_SubMesh = {}
---@param textComponent TextMeshPro
---@param materialReference MaterialReference
---@return TMP_SubMesh
function TMP_SubMesh.AddSubTextObject(textComponent, materialReference) end
function TMP_SubMesh:DestroySelf() end
---@return number
function TMP_SubMesh:GetPaddingForMaterial() end
---@param isExtraPadding boolean
---@param isUsingBold boolean
function TMP_SubMesh:UpdateMeshPadding(isExtraPadding, isUsingBold) end
function TMP_SubMesh:SetVerticesDirty() end
function TMP_SubMesh:SetMaterialDirty() end

---@class TMP_SubMeshUI : MaskableGraphic
---@field fontAsset TMP_FontAsset
---@field spriteAsset TMP_SpriteAsset
---@field mainTexture Texture
---@field material Material
---@field sharedMaterial Material
---@field fallbackMaterial Material
---@field fallbackSourceMaterial Material
---@field materialForRendering Material
---@field isDefaultMaterial boolean
---@field padding number
---@field mesh Mesh
---@field textComponent TMP_Text
TMP_SubMeshUI = {}
---@param textComponent TextMeshProUGUI
---@param materialReference MaterialReference
---@return TMP_SubMeshUI
function TMP_SubMeshUI.AddSubTextObject(textComponent, materialReference) end
---@param baseMaterial Material
---@return Material
function TMP_SubMeshUI:GetModifiedMaterial(baseMaterial) end
---@return number
function TMP_SubMeshUI:GetPaddingForMaterial() end
---@param mat Material
---@return number
function TMP_SubMeshUI:GetPaddingForMaterial(mat) end
---@param isExtraPadding boolean
---@param isUsingBold boolean
function TMP_SubMeshUI:UpdateMeshPadding(isExtraPadding, isUsingBold) end
function TMP_SubMeshUI:SetAllDirty() end
function TMP_SubMeshUI:SetVerticesDirty() end
function TMP_SubMeshUI:SetLayoutDirty() end
function TMP_SubMeshUI:SetMaterialDirty() end
function TMP_SubMeshUI:SetPivotDirty() end
---@param clipRect Rect
---@param validRect boolean
function TMP_SubMeshUI:Cull(clipRect, validRect) end
---@param update CanvasUpdate
function TMP_SubMeshUI:Rebuild(update) end
function TMP_SubMeshUI:RefreshMaterial() end
function TMP_SubMeshUI:RecalculateClipping() end

---@class TMP_Text : MaskableGraphic
---@field text string
---@field textPreprocessor ITextPreprocessor
---@field isRightToLeftText boolean
---@field font TMP_FontAsset
---@field fontSharedMaterial Material
---@field fontSharedMaterials Material[]
---@field fontMaterial Material
---@field fontMaterials Material[]
---@field color Color
---@field alpha number
---@field enableVertexGradient boolean
---@field colorGradient VertexGradient
---@field colorGradientPreset TMP_ColorGradient
---@field spriteAsset TMP_SpriteAsset
---@field tintAllSprites boolean
---@field styleSheet TMP_StyleSheet
---@field textStyle TMP_Style
---@field overrideColorTags boolean
---@field faceColor Color32
---@field outlineColor Color32
---@field outlineWidth number
---@field fontSize number
---@field fontScale number
---@field fontWeight FontWeight
---@field pixelsPerUnit number
---@field enableAutoSizing boolean
---@field fontSizeMin number
---@field fontSizeMax number
---@field fontStyle FontStyles
---@field isUsingBold boolean
---@field horizontalAlignment HorizontalAlignmentOptions
---@field verticalAlignment VerticalAlignmentOptions
---@field alignment TextAlignmentOptions
---@field characterSpacing number
---@field wordSpacing number
---@field lineSpacing number
---@field lineSpacingAdjustment number
---@field paragraphSpacing number
---@field characterWidthAdjustment number
---@field enableWordWrapping boolean
---@field wordWrappingRatios number
---@field overflowMode TextOverflowModes
---@field isTextOverflowing boolean
---@field firstOverflowCharacterIndex number
---@field linkedTextComponent TMP_Text
---@field isTextTruncated boolean
---@field enableKerning boolean
---@field extraPadding boolean
---@field richText boolean
---@field parseCtrlCharacters boolean
---@field isOverlay boolean
---@field isOrthographic boolean
---@field enableCulling boolean
---@field ignoreVisibility boolean
---@field horizontalMapping TextureMappingOptions
---@field verticalMapping TextureMappingOptions
---@field mappingUvLineOffset number
---@field renderMode TextRenderFlags
---@field geometrySortingOrder VertexSortingOrder
---@field isTextObjectScaleStatic boolean
---@field vertexBufferAutoSizeReduction boolean
---@field firstVisibleCharacter number
---@field maxVisibleCharacters number
---@field maxVisibleWords number
---@field maxVisibleLines number
---@field useMaxVisibleDescender boolean
---@field pageToDisplay number
---@field margin Vector4
---@field textInfo TMP_TextInfo
---@field havePropertiesChanged boolean
---@field isUsingLegacyAnimationComponent boolean
---@field transform Transform
---@field rectTransform RectTransform
---@field autoSizeTextContainer boolean
---@field mesh Mesh
---@field isVolumetricText boolean
---@field bounds Bounds
---@field textBounds Bounds
---@field flexibleHeight number
---@field flexibleWidth number
---@field minWidth number
---@field minHeight number
---@field maxWidth number
---@field maxHeight number
---@field preferredWidth number
---@field preferredHeight number
---@field renderedWidth number
---@field renderedHeight number
---@field layoutPriority number
TMP_Text = {}
---@param ignoreActiveState boolean
---@param forceTextReparsing boolean
function TMP_Text:ForceMeshUpdate(ignoreActiveState, forceTextReparsing) end
---@param mesh Mesh
---@param index number
function TMP_Text:UpdateGeometry(mesh, index) end
---@param flags TMP_VertexDataUpdateFlags
function TMP_Text:UpdateVertexData(flags) end
function TMP_Text:UpdateVertexData() end
---@param vertices Vector3[]
function TMP_Text:SetVertices(vertices) end
function TMP_Text:UpdateMeshPadding() end
---@param targetColor Color
---@param duration number
---@param ignoreTimeScale boolean
---@param useAlpha boolean
function TMP_Text:CrossFadeColor(targetColor, duration, ignoreTimeScale, useAlpha) end
---@param alpha number
---@param duration number
---@param ignoreTimeScale boolean
function TMP_Text:CrossFadeAlpha(alpha, duration, ignoreTimeScale) end
---@param text string
---@param syncTextInputBox boolean
function TMP_Text:SetText(text, syncTextInputBox) end
---@param text string
---@param arg0 number
function TMP_Text:SetText(text, arg0) end
---@param text string
---@param arg0 number
---@param arg1 number
function TMP_Text:SetText(text, arg0, arg1) end
---@param text string
---@param arg0 number
---@param arg1 number
---@param arg2 number
function TMP_Text:SetText(text, arg0, arg1, arg2) end
---@param text string
---@param arg0 number
---@param arg1 number
---@param arg2 number
---@param arg3 number
function TMP_Text:SetText(text, arg0, arg1, arg2, arg3) end
---@param text string
---@param arg0 number
---@param arg1 number
---@param arg2 number
---@param arg3 number
---@param arg4 number
function TMP_Text:SetText(text, arg0, arg1, arg2, arg3, arg4) end
---@param text string
---@param arg0 number
---@param arg1 number
---@param arg2 number
---@param arg3 number
---@param arg4 number
---@param arg5 number
function TMP_Text:SetText(text, arg0, arg1, arg2, arg3, arg4, arg5) end
---@param text string
---@param arg0 number
---@param arg1 number
---@param arg2 number
---@param arg3 number
---@param arg4 number
---@param arg5 number
---@param arg6 number
function TMP_Text:SetText(text, arg0, arg1, arg2, arg3, arg4, arg5, arg6) end
---@param text string
---@param arg0 number
---@param arg1 number
---@param arg2 number
---@param arg3 number
---@param arg4 number
---@param arg5 number
---@param arg6 number
---@param arg7 number
function TMP_Text:SetText(text, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7) end
---@param text StringBuilder
function TMP_Text:SetText(text) end
---@param text Char[]
function TMP_Text:SetText(text) end
---@param text Char[]
---@param start number
---@param length number
function TMP_Text:SetText(text, start, length) end
---@param sourceText Char[]
function TMP_Text:SetCharArray(sourceText) end
---@param sourceText Char[]
---@param start number
---@param length number
function TMP_Text:SetCharArray(sourceText, start, length) end
---@param sourceText number[]
---@param start number
---@param length number
function TMP_Text:SetCharArray(sourceText, start, length) end
---@return Vector2
function TMP_Text:GetPreferredValues() end
---@param width number
---@param height number
---@return Vector2
function TMP_Text:GetPreferredValues(width, height) end
---@param text string
---@return Vector2
function TMP_Text:GetPreferredValues(text) end
---@param text string
---@param width number
---@param height number
---@return Vector2
function TMP_Text:GetPreferredValues(text, width, height) end
---@return Vector2
function TMP_Text:GetRenderedValues() end
---@param onlyVisibleCharacters boolean
---@return Vector2
function TMP_Text:GetRenderedValues(onlyVisibleCharacters) end
---@param text string
---@return TMP_TextInfo
function TMP_Text:GetTextInfo(text) end
function TMP_Text:ComputeMarginSize() end
function TMP_Text:ClearMesh() end
---@param uploadGeometry boolean
function TMP_Text:ClearMesh(uploadGeometry) end
---@return string
function TMP_Text:GetParsedText() end

---@class TMP_TextElement
---@field elementType TextElementType
---@field unicode number
---@field textAsset TMP_Asset
---@field glyph Glyph
---@field glyphIndex number
---@field scale number
TMP_TextElement = {}

---@class TMP_TextElement_Legacy
---@field id number
---@field x number
---@field y number
---@field width number
---@field height number
---@field xOffset number
---@field yOffset number
---@field xAdvance number
---@field scale number
TMP_TextElement_Legacy = {}

---@class TMP_TextElementType
---@field Character TMP_TextElementType
---@field Sprite TMP_TextElementType
TMP_TextElementType = {}

---@class TMP_TextInfo
---@field textComponent TMP_Text
---@field characterCount number
---@field spriteCount number
---@field spaceCount number
---@field wordCount number
---@field linkCount number
---@field lineCount number
---@field pageCount number
---@field materialCount number
---@field characterInfo TMP_CharacterInfo[]
---@field wordInfo TMP_WordInfo[]
---@field linkInfo TMP_LinkInfo[]
---@field lineInfo TMP_LineInfo[]
---@field pageInfo TMP_PageInfo[]
---@field meshInfo TMP_MeshInfo[]
TMP_TextInfo = {}
function TMP_TextInfo:Clear() end
---@param updateMesh boolean
function TMP_TextInfo:ClearMeshInfo(updateMesh) end
function TMP_TextInfo:ClearAllMeshInfo() end
---@param isVolumetric boolean
function TMP_TextInfo:ResetVertexLayout(isVolumetric) end
---@param materials MaterialReference[]
function TMP_TextInfo:ClearUnusedVertices(materials) end
function TMP_TextInfo:ClearLineInfo() end
---@return TMP_MeshInfo[]
function TMP_TextInfo:CopyMeshInfoVertexData() end
---@param array T[]
---@param size number
function TMP_TextInfo.Resize(array, size) end
---@param array T[]
---@param size number
---@param isBlockAllocated boolean
function TMP_TextInfo.Resize(array, size, isBlockAllocated) end

---@class TMP_TextParsingUtilities
---@field instance TMP_TextParsingUtilities
TMP_TextParsingUtilities = {}
---@param s string
---@return number
function TMP_TextParsingUtilities.GetHashCode(s) end
---@param s string
---@return number
function TMP_TextParsingUtilities.GetHashCodeCaseSensitive(s) end
---@param c Char
---@return Char
function TMP_TextParsingUtilities.ToLowerASCIIFast(c) end
---@param c Char
---@return Char
function TMP_TextParsingUtilities.ToUpperASCIIFast(c) end
---@param c number
---@return number
function TMP_TextParsingUtilities.ToUpperASCIIFast(c) end
---@param c number
---@return number
function TMP_TextParsingUtilities.ToLowerASCIIFast(c) end
---@param c number
---@return boolean
function TMP_TextParsingUtilities.IsHighSurrogate(c) end
---@param c number
---@return boolean
function TMP_TextParsingUtilities.IsLowSurrogate(c) end

---@class TMP_TextUtilities
TMP_TextUtilities = {}
---@param textComponent TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.GetCursorIndexFromPosition(textComponent, position, camera) end
---@param textComponent TMP_Text
---@param position Vector3
---@param camera Camera
---@return number, CaretPosition
function TMP_TextUtilities.GetCursorIndexFromPosition(textComponent, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.FindNearestLine(text, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param line number
---@param camera Camera
---@param visibleOnly boolean
---@return number
function TMP_TextUtilities.FindNearestCharacterOnLine(text, position, line, camera, visibleOnly) end
---@param rectTransform RectTransform
---@param position Vector3
---@param camera Camera
---@return boolean
function TMP_TextUtilities.IsIntersectingRectTransform(rectTransform, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@param visibleOnly boolean
---@return number
function TMP_TextUtilities.FindIntersectingCharacter(text, position, camera, visibleOnly) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@param visibleOnly boolean
---@return number
function TMP_TextUtilities.FindNearestCharacter(text, position, camera, visibleOnly) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.FindIntersectingWord(text, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.FindNearestWord(text, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.FindIntersectingLine(text, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.FindIntersectingLink(text, position, camera) end
---@param text TMP_Text
---@param position Vector3
---@param camera Camera
---@return number
function TMP_TextUtilities.FindNearestLink(text, position, camera) end
---@param transform Transform
---@param screenPoint Vector2
---@param cam Camera
---@return boolean, Vector3
function TMP_TextUtilities.ScreenPointToWorldPointInRectangle(transform, screenPoint, cam) end
---@param a Vector3
---@param b Vector3
---@param point Vector3
---@return number
function TMP_TextUtilities.DistanceToLine(a, b, point) end
---@param c Char
---@return Char
function TMP_TextUtilities.ToLowerFast(c) end
---@param c Char
---@return Char
function TMP_TextUtilities.ToUpperFast(c) end
---@param s string
---@return number
function TMP_TextUtilities.GetHashCode(s) end
---@param s string
---@return number
function TMP_TextUtilities.GetSimpleHashCode(s) end
---@param s string
---@return number
function TMP_TextUtilities.GetSimpleHashCodeLowercase(s) end
---@param hex Char
---@return number
function TMP_TextUtilities.HexToInt(hex) end
---@param s string
---@return number
function TMP_TextUtilities.StringHexToInt(s) end

---@class TMP_UpdateManager
TMP_UpdateManager = {}
---@param element TMP_Text
function TMP_UpdateManager.RegisterTextElementForLayoutRebuild(element) end
---@param element TMP_Text
function TMP_UpdateManager.RegisterTextElementForGraphicRebuild(element) end
---@param element TMP_Text
function TMP_UpdateManager.RegisterTextElementForCullingUpdate(element) end
---@param element TMP_Text
function TMP_UpdateManager.UnRegisterTextElementForRebuild(element) end

---@class TMP_UpdateRegistry
---@field instance TMP_UpdateRegistry
TMP_UpdateRegistry = {}
---@param element ICanvasElement
function TMP_UpdateRegistry.RegisterCanvasElementForLayoutRebuild(element) end
---@param element ICanvasElement
function TMP_UpdateRegistry.RegisterCanvasElementForGraphicRebuild(element) end
---@param element ICanvasElement
function TMP_UpdateRegistry.UnRegisterCanvasElementForRebuild(element) end

---@class TMP_Vertex
---@field position Vector3
---@field uv Vector2
---@field uv2 Vector2
---@field uv4 Vector2
---@field color Color32
---@field zero TMP_Vertex
TMP_Vertex = {}

---@class TMP_VertexDataUpdateFlags
---@field None TMP_VertexDataUpdateFlags
---@field Vertices TMP_VertexDataUpdateFlags
---@field Uv0 TMP_VertexDataUpdateFlags
---@field Uv2 TMP_VertexDataUpdateFlags
---@field Uv4 TMP_VertexDataUpdateFlags
---@field Colors32 TMP_VertexDataUpdateFlags
---@field All TMP_VertexDataUpdateFlags
TMP_VertexDataUpdateFlags = {}

---@class TMP_WordInfo
---@field textComponent TMP_Text
---@field firstCharacterIndex number
---@field lastCharacterIndex number
---@field characterCount number
TMP_WordInfo = {}
---@return string
function TMP_WordInfo:GetWord() end

---@class TMPro_EventManager
---@field COMPUTE_DT_EVENT FastAction_any__Compute_DT_EventArgs_
---@field MATERIAL_PROPERTY_EVENT FastAction_boolean__Material_
---@field FONT_PROPERTY_EVENT FastAction_boolean__Object_
---@field SPRITE_ASSET_PROPERTY_EVENT FastAction_boolean__Object_
---@field TEXTMESHPRO_PROPERTY_EVENT FastAction_boolean__Object_
---@field DRAG_AND_DROP_MATERIAL_EVENT FastAction_GameObject__Material__Material_
---@field TEXT_STYLE_PROPERTY_EVENT FastAction_boolean_
---@field COLOR_GRADIENT_PROPERTY_EVENT FastAction_Object_
---@field TMP_SETTINGS_PROPERTY_EVENT FastAction
---@field RESOURCE_LOAD_EVENT FastAction
---@field TEXTMESHPRO_UGUI_PROPERTY_EVENT FastAction_boolean__Object_
---@field TEXT_CHANGED_EVENT FastAction_Object_
TMPro_EventManager = {}
---@param isChanged boolean
---@param mat Material
function TMPro_EventManager.ON_MATERIAL_PROPERTY_CHANGED(isChanged, mat) end
---@param isChanged boolean
---@param obj Object
function TMPro_EventManager.ON_FONT_PROPERTY_CHANGED(isChanged, obj) end
---@param isChanged boolean
---@param obj Object
function TMPro_EventManager.ON_SPRITE_ASSET_PROPERTY_CHANGED(isChanged, obj) end
---@param isChanged boolean
---@param obj Object
function TMPro_EventManager.ON_TEXTMESHPRO_PROPERTY_CHANGED(isChanged, obj) end
---@param sender GameObject
---@param currentMaterial Material
---@param newMaterial Material
function TMPro_EventManager.ON_DRAG_AND_DROP_MATERIAL_CHANGED(sender, currentMaterial, newMaterial) end
---@param isChanged boolean
function TMPro_EventManager.ON_TEXT_STYLE_PROPERTY_CHANGED(isChanged) end
---@param obj Object
function TMPro_EventManager.ON_COLOR_GRADIENT_PROPERTY_CHANGED(obj) end
---@param obj Object
function TMPro_EventManager.ON_TEXT_CHANGED(obj) end
function TMPro_EventManager.ON_TMP_SETTINGS_CHANGED() end
function TMPro_EventManager.ON_RESOURCES_LOADED() end
---@param isChanged boolean
---@param obj Object
function TMPro_EventManager.ON_TEXTMESHPRO_UGUI_PROPERTY_CHANGED(isChanged, obj) end
---@param Sender any
---@param e Compute_DT_EventArgs
function TMPro_EventManager.ON_COMPUTE_DT_EVENT(Sender, e) end

---@class TMPro_ExtensionMethods
TMPro_ExtensionMethods = {}
---@param chars Char[]
---@return string
function TMPro_ExtensionMethods.ArrayToString(chars) end
---@param unicodes number[]
---@return string
function TMPro_ExtensionMethods.IntToString(unicodes) end
---@param unicodes number[]
---@param start number
---@param length number
---@return string
function TMPro_ExtensionMethods.IntToString(unicodes, start, length) end
---@param list List_T_
---@param target T
---@return number
function TMPro_ExtensionMethods.FindInstanceID(list, target) end
---@param a Color32
---@param b Color32
---@return boolean
function TMPro_ExtensionMethods.Compare(a, b) end
---@param a Color32
---@param b Color32
---@return boolean
function TMPro_ExtensionMethods.CompareRGB(a, b) end
---@param a Color
---@param b Color
---@return boolean
function TMPro_ExtensionMethods.Compare(a, b) end
---@param a Color
---@param b Color
---@return boolean
function TMPro_ExtensionMethods.CompareRGB(a, b) end
---@param c1 Color32
---@param c2 Color32
---@return Color32
function TMPro_ExtensionMethods.Multiply(c1, c2) end
---@param c1 Color32
---@param c2 Color32
---@return Color32
function TMPro_ExtensionMethods.Tint(c1, c2) end
---@param c1 Color32
---@param tint number
---@return Color32
function TMPro_ExtensionMethods.Tint(c1, tint) end
---@param c1 Color
---@param c2 Color
---@return Color
function TMPro_ExtensionMethods.MinAlpha(c1, c2) end
---@param v1 Vector3
---@param v2 Vector3
---@param accuracy number
---@return boolean
function TMPro_ExtensionMethods.Compare(v1, v2, accuracy) end
---@param q1 Quaternion
---@param q2 Quaternion
---@param accuracy number
---@return boolean
function TMPro_ExtensionMethods.Compare(q1, q2, accuracy) end

---@class VertexGradient
---@field topLeft Color
---@field topRight Color
---@field bottomLeft Color
---@field bottomRight Color
VertexGradient = {}

---@class VertexSortingOrder
---@field Normal VertexSortingOrder
---@field Reverse VertexSortingOrder
VertexSortingOrder = {}

---@class VerticalAlignmentOptions
---@field Top VerticalAlignmentOptions
---@field Middle VerticalAlignmentOptions
---@field Bottom VerticalAlignmentOptions
---@field Baseline VerticalAlignmentOptions
---@field Geometry VerticalAlignmentOptions
---@field Capline VerticalAlignmentOptions
VerticalAlignmentOptions = {}

---@class WordWrapState
---@field previous_WordBreak number
---@field total_CharacterCount number
---@field visible_CharacterCount number
---@field visible_SpriteCount number
---@field visible_LinkCount number
---@field firstCharacterIndex number
---@field firstVisibleCharacterIndex number
---@field lastCharacterIndex number
---@field lastVisibleCharIndex number
---@field lineNumber number
---@field maxCapHeight number
---@field maxAscender number
---@field maxDescender number
---@field startOfLineAscender number
---@field maxLineAscender number
---@field maxLineDescender number
---@field pageAscender number
---@field horizontalAlignment HorizontalAlignmentOptions
---@field marginLeft number
---@field marginRight number
---@field xAdvance number
---@field preferredWidth number
---@field preferredHeight number
---@field previousLineScale number
---@field wordCount number
---@field fontStyle FontStyles
---@field italicAngle number
---@field fontScale number
---@field fontScaleMultiplier number
---@field currentFontSize number
---@field baselineOffset number
---@field lineOffset number
---@field isDrivenLineSpacing boolean
---@field glyphHorizontalAdvanceAdjustment number
---@field cSpace number
---@field mSpace number
---@field textInfo TMP_TextInfo
---@field lineInfo TMP_LineInfo
---@field vertexColor Color32
---@field underlineColor Color32
---@field strikethroughColor Color32
---@field highlightColor Color32
---@field basicStyleStack TMP_FontStyleStack
---@field italicAngleStack TMP_TextProcessingStack_number_
---@field colorStack TMP_TextProcessingStack_Color32_
---@field underlineColorStack TMP_TextProcessingStack_Color32_
---@field strikethroughColorStack TMP_TextProcessingStack_Color32_
---@field highlightColorStack TMP_TextProcessingStack_Color32_
---@field highlightStateStack TMP_TextProcessingStack_HighlightState_
---@field colorGradientStack TMP_TextProcessingStack_TMP_ColorGradient_
---@field sizeStack TMP_TextProcessingStack_number_
---@field indentStack TMP_TextProcessingStack_number_
---@field fontWeightStack TMP_TextProcessingStack_FontWeight_
---@field styleStack TMP_TextProcessingStack_number_
---@field baselineStack TMP_TextProcessingStack_number_
---@field actionStack TMP_TextProcessingStack_number_
---@field materialReferenceStack TMP_TextProcessingStack_MaterialReference_
---@field lineJustificationStack TMP_TextProcessingStack_HorizontalAlignmentOptions_
---@field spriteAnimationID number
---@field currentFontAsset TMP_FontAsset
---@field currentSpriteAsset TMP_SpriteAsset
---@field currentMaterial Material
---@field currentMaterialIndex number
---@field meshExtents Extents
---@field tagNoParsing boolean
---@field isNonBreakingSpace boolean
WordWrapState = {}
