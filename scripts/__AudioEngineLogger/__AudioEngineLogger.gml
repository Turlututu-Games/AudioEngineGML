enum AE_LOGGER_TARGET {
    NONE = 0,
    INTERNAL = 1,
    SNITCH = 2,
    TURLUTUTU = 3,
    CUSTOM = 4
}

enum AE_LOGGER_LEVEL {
    NONE = 0,
    ERROR = 1,
    WARNING = 2,
    VERBOSE = 3
}

#region Static Getter

/// @desc Get the Logger Instance
/// @private
/// @return {Struct.__AELoggerInstance} _logger
function __AELogger(){
    static _logger = undefined;

    if(_logger != undefined) {
        return _logger;
    }

    _logger = new __AELoggerInstance();
    __AELoggerInit(_logger);

    return _logger;
}
#endregion

#region Public Functions

/// @desc Set Logger Level
/// @module Configuration
/// @see https://turlututu-games.github.io/AudioEngineGML/#/Functions-Configuration?id=AudioEngineLoggerSetLogLevel
/// @example AudioEngineLoggerSetLogLevel(AE_LOGGER_LEVEL.ERROR);
/// @param {Enum.AE_LOGGER_LEVEL} _level Logger level
/// @return {Undefined}
function AudioEngineLoggerSetLogLevel(_level) {

    if(!is_numeric(_level) ||  _level < 0 || _level > 3) {
        throw ("AudioEngine Logger: Invalid Level");
    }

    static _logger = __AELogger();

    _logger.level = _level;
}

/// @desc Set Logger Target
/// @module Configuration
/// @see https://turlututu-games.github.io/AudioEngineGML/#/Functions-Configuration?id=AudioEngineLoggerSetTarget
/// @example AudioEngineLoggerSetTarget(AE_LOGGER_TARGET.SNITCH);
/// @param {Enum.AE_LOGGER_TARGET} _target Logger target
/// @param {Function,Undefined} _errorCallback Error callback
/// @param {Function,Undefined} _warningCallback Warning callback
/// @param {Function,Undefined} _verboseCallback Verbose callback
/// @return {Undefined}
function AudioEngineLoggerSetTarget(_target, _errorCallback, _warningCallback, _verboseCallback) {

    if(!is_numeric(_target) ||  _target < 0 || _target > 4) {
        throw ("AudioEngine Logger: Invalid Target");
    }

    if(_target != AE_LOGGER_TARGET.CUSTOM &&
        (!is_undefined(_errorCallback) || !is_undefined(_warningCallback) || !is_undefined(_verboseCallback)
    )) {
        throw ("AudioEngine Logger: Custom Callback can only be used with Custom target");
    }

    if(_target == AE_LOGGER_TARGET.CUSTOM &&
        (!is_callable(_errorCallback) || !is_callable(_warningCallback) || !is_callable(_verboseCallback)
    )) {
        throw ("AudioEngine Logger: Custom Callback are not callable");
    }

    static _logger = __AELogger();

    switch(_target) {
        case AE_LOGGER_TARGET.NONE:
            __AELoggerTargetNone(_logger);
            break;
        case AE_LOGGER_TARGET.SNITCH:
            __AELoggerTargetSnitch(_logger);
            break;
        case AE_LOGGER_TARGET.TURLUTUTU:
            __AELoggerTargetTurlututu(_logger);
            break;
        case AE_LOGGER_TARGET.CUSTOM:
            __AELoggerTargetCustom(_logger, _errorCallback, _warningCallback, _verboseCallback);
            break;
        case AE_LOGGER_TARGET.INTERNAL:
        default:
            __AELoggerTargetInternal(_logger);
            break;
    }
}

#endregion

#region Private Functions
/// @desc Log an error message
/// @private
/// @param {Any} [arg1] arguments to log
/// @param {Any} [arg2] arguments to log
/// @param {Any} [arg3] arguments to log
/// @param {Any} [arg4] arguments to log
/// @param {Any} [arg5] arguments to log
/// @param {Any} [...values] arguments to log
/// @return {Undefined}
function __AELogError(){
    static _logger = __AELogger();

    if(_logger.callback.error == undefined) {
        return;
    }

    if(_logger.level == AE_LOGGER_LEVEL.NONE) {
        return;
    }

    var _args = [];

    var _i = 0;

    repeat(argument_count)
    {
        array_push(_args, argument[_i]);
        ++_i;
    }

    var _method = _logger.callback.error;

    method_call(_method, _args);
}

/// @desc Log an warning message
/// @private
/// @param {Any} [arg1] arguments to log
/// @param {Any} [arg2] arguments to log
/// @param {Any} [arg3] arguments to log
/// @param {Any} [arg4] arguments to log
/// @param {Any} [arg5] arguments to log
/// @param {Any} [...values] arguments to log
/// @return {Undefined}
function __AELogWarning(){
    static _logger = __AELogger();

    if(_logger.callback.warning == undefined) {
        return;
    }

    if(_logger.level <= AE_LOGGER_LEVEL.ERROR) {
        return;
    }

    var _args = [];

    var _i = 0;

    repeat(argument_count)
    {
        array_push(_args, argument[_i]);
        ++_i;
    }

    var _method = _logger.callback.warning;

    method_call(_method, _args);
}

/// @desc Log an verbose message
/// @private
/// @param {Any} [arg1] arguments to log
/// @param {Any} [arg2] arguments to log
/// @param {Any} [arg3] arguments to log
/// @param {Any} [arg4] arguments to log
/// @param {Any} [arg5] arguments to log
/// @param {Any} [...values] arguments to log
/// @return {Undefined}
function __AELogVerbose(){
    static _logger = __AELogger();

    if(_logger.callback.verbose == undefined) {
        return;
    }

    if(_logger.level <= AE_LOGGER_LEVEL.WARNING) {
        return;
    }

    var _args = [];

    var _i = 0;

    repeat(argument_count)
    {
        array_push(_args, argument[_i]);
        ++_i;
    }

    var _method = _logger.callback.verbose;

    method_call(_method, _args);
}

/// @desc Internal Verbose message callback
/// @private
/// @param {Any} [arg1] arguments to log
/// @param {Any} [arg2] arguments to log
/// @param {Any} [arg3] arguments to log
/// @param {Any} [arg4] arguments to log
/// @param {Any} [arg5] arguments to log
/// @param {Any} [...values] arguments to log
/// @return {Undefined}
function __AELoggerInternalVerbose() {
    var _string = "";
    var _i = 0;

    repeat(argument_count)
    {
        if(_i != 0) {
            _string += " ";
        }
        _string += string(argument[_i]);
        ++_i;
    }

    show_debug_message($"AudioEngine Info: {_string}");
}

/// @desc Internal Warning message callback
/// @private
/// @param {Any} [arg1] arguments to log
/// @param {Any} [arg2] arguments to log
/// @param {Any} [arg3] arguments to log
/// @param {Any} [arg4] arguments to log
/// @param {Any} [arg5] arguments to log
/// @param {Any} [...values] arguments to log
/// @return {Undefined}
function __AELoggerInternalWarning() {
    var _string = "";
    var _i = 0;

    repeat(argument_count)
    {
        if(_i != 0) {
            _string += " ";
        }
        _string += string(argument[_i]);
        ++_i;
    }

    show_debug_message($"AudioEngine Warn: {_string}");
}

/// @desc Internal Error message callback
/// @private
/// @param {Any} [arg1] arguments to log
/// @param {Any} [arg2] arguments to log
/// @param {Any} [arg3] arguments to log
/// @param {Any} [arg4] arguments to log
/// @param {Any} [arg5] arguments to log
/// @param {Any} [...values] arguments to log
/// @return {Undefined}
function __AELoggerInternalError() {
    var _string = "";
    var _i = 0;

    repeat(argument_count)
    {
        if(_i != 0) {
            _string += " ";
        }
        _string += string(argument[_i]);
        ++_i;
    }

    show_debug_message($"AudioEngine Error: {_string}");
}

/// @desc Logger Instance
/// @private
/// @param {Struct.__AELoggerInstance} _logger Logger instance
/// @return {Undefined}
function __AELoggerInit(_logger){
    var _target = __AELoggerInitTarget();
    var _level = __AELoggerInitLevel();

    _logger.target = _target;
    _logger.level = _level;

    switch(_target) {
        case AE_LOGGER_TARGET.SNITCH:
            __AELoggerTargetSnitch(_logger);
            break;
        case AE_LOGGER_TARGET.TURLUTUTU:
            __AELoggerTargetTurlututu(_logger);
            break;
        default:
            __AELoggerTargetInternal(_logger);
    }
}

/// @desc Set No logging functions
/// @private
/// @param {Struct.__AELoggerInstance} _logger Logger instance
/// @return {Undefined}
function __AELoggerTargetNone(_logger) {
    _logger.callback.verbose = undefined;
    _logger.callback.warning = undefined;
    _logger.callback.error = undefined;
}

/// @desc Set Internal logging functions
/// @private
/// @param {Struct.__AELoggerInstance} _logger Logger instance
/// @return {Undefined}
function __AELoggerTargetInternal(_logger) {
    _logger.callback.verbose = __AELoggerInternalVerbose;
    _logger.callback.warning = __AELoggerInternalWarning;
    _logger.callback.error = __AELoggerInternalError;
}

/// @desc Set Snitch logging functions. Falls back to the internal logger if Snitch is not installed
/// @private
/// @param {Struct.__AELoggerInstance} _logger Logger instance
/// @return {Bool} True if Snitch was found and set, false if the internal logger was used instead
function __AELoggerTargetSnitch(_logger) {
    var _snitch = __AELoggerFindFunction("Snitch");
    var _snitchSoftError = __AELoggerFindFunction("SnitchSoftError");	
	
    if(_snitch == undefined || _snitchSoftError == undefined) {
        __AELoggerTargetInternal(_logger);
        _logger.target = AE_LOGGER_TARGET.INTERNAL;

        // Feather ignore once GM1019 Ignore invalid type error
        __AELogWarning("Snitch logger target requested but Snitch is not installed, using internal logger");
        return false;
    }	
		
    _logger.callback.verbose = show_debug_message;
    _logger.callback.warning = _snitchSoftError;
    _logger.callback.error = _snitch;
	
	_logger.target = AE_LOGGER_TARGET.SNITCH;
	
	return true;
}

/// @desc Set Turlututu logging functions. Falls back to the internal logger if Turlututu logging is not installed
/// @private
/// @param {Struct.__AELoggerInstance} _logger Logger instance
/// @return {Bool} True if Snitch was found and set, false if the internal logger was used instead
function __AELoggerTargetTurlututu(_logger) {
	
    var _turlututuDebug = __AELoggerFindFunction("writeDebugLog");
    var _turlututuInfo = __AELoggerFindFunction("writeInfoLog");
    var _turlututuError = __AELoggerFindFunction("writeErrorLog");
	
    if(_turlututuDebug == undefined || _turlututuInfo == undefined || _turlututuError == undefined) {
        __AELoggerTargetInternal(_logger);
        _logger.target = AE_LOGGER_TARGET.INTERNAL;

        // Feather ignore once GM1019 Ignore invalid type error
        __AELogWarning("Turlututu logger target requested but Turlututu Logging is not installed, using internal logger");
        return false;
    }	
		
    _logger.callback.verbose = _turlututuDebug;
    _logger.callback.warning = _turlututuInfo;
    _logger.callback.error = _turlututuError;
	
	_logger.target = AE_LOGGER_TARGET.TURLUTUTU;
		
	return true;
}

/// @desc Set custom callbacks for logging
/// @private
/// @param {Struct.__AELoggerInstance} _logger Logger instance
/// @param {Function,Undefined} [_errorCallback] Error callback
/// @param {Function,Undefined} [_warningCallback] Warning callback
/// @param {Function,Undefined} [_verboseCallback] Verbose callback
/// @return {Undefined}
function __AELoggerTargetCustom(_logger, _errorCallback = undefined, _warningCallback = undefined, _verboseCallback = undefined) {
    _logger.callback.verbose = _verboseCallback;
    _logger.callback.warning = _warningCallback;
    _logger.callback.error = _errorCallback;
}

/// @desc Find a script function by name. Returns a callable method, or undefined if it does not exist.
/// @private
/// @param {String} _name Function name
/// @return {Function,Undefined} Callable method, or undefined
function __AELoggerFindFunction(_name) {
    var _index = asset_get_index(_name);

    if(!script_exists(_index)) {
        return undefined;
    }

    return method(undefined, _index);
}

/// @desc Return the default target, checking if some functions exists
/// @private
/// @return {Enum.AE_LOGGER_TARGET} Default target for logger
function __AELoggerInitTarget(){
    if(__AELoggerFindFunction("Snitch") != undefined) {
        return AE_LOGGER_TARGET.SNITCH;
    }

    if(__AELoggerFindFunction("writeInfoLog") != undefined) {
        return AE_LOGGER_TARGET.TURLUTUTU;
    }

    return AE_LOGGER_TARGET.INTERNAL;
}

/// @desc Return the default log level using the build type and debug value
/// @private
/// @return {Undefined}
function __AELoggerInitLevel() {
    if(GM_build_type == "exe") {
        return AE_LOGGER_LEVEL.ERROR;
    }

    if(debug_mode) {
        return AE_LOGGER_LEVEL.VERBOSE;
    }

    return AE_LOGGER_LEVEL.WARNING;
}

#endregion

#region Type
/// @desc Logger Instance
/// @private
/// @param {Enum.AE_LOGGER_TARGET} [_target] Logger target
/// @param {Enum.AE_LOGGER_LEVEL} [_level] Logger level
/// @param {Function,Undefined} [_errorCallback] Error callback
/// @param {Function,Undefined} [_warningCallback] Warning callback
/// @param {Function,Undefined} [_verboseCallback] Verbose callback
function __AELoggerInstance(_target = 1, _level = 2, _errorCallback = undefined, _warningCallback = undefined, _verboseCallback = undefined) constructor {
        target = _target;
        level = _level;
        callback = {
            verbose: _verboseCallback,
            error: _errorCallback,
            warning: _warningCallback
        }
}
#endregion