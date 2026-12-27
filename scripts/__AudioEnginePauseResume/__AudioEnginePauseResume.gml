/// @desc Pause a sound currently playing
/// @private
/// @param {Struct.__AESystemPlaying} _sound Sound playing
/// @return {Undefined}
function __AEPause(_sound) {
    if(__AESystemSoundIsAlive(_sound.ref) && !audio_is_paused(_sound.ref)) {
        audio_pause_sound(_sound.ref);
    }
}

/// @desc Pause a sound currently playing by ref
/// @private
/// @param {Id.Sound,Struct.__AESystemPlaying,Undefined} _ref Sound reference. Does nothing if undefined
/// @return {Undefined}
function __AEPauseByRef(_ref) {

    if(is_undefined(_ref)) {
        return;
    }

    if(is_struct(_ref)) {
		__AEPause(_ref)
    } else {
		var _sound = __AESystemFindSound(_ref);

        if(_sound != undefined) {
            __AEPause(_sound)
        }
    }

}

/// @desc Resume a sound
/// @private
/// @param {Struct.__AESystemPlaying} _sound Sound playing
/// @return {Undefined}
function __AEResume(_sound) {
    if(__AESystemSoundIsAlive(_sound.ref) && audio_is_paused(_sound.ref)) {
        audio_resume_sound(_sound.ref);
    }
}

/// @desc Resume a sound by ref
/// @private
/// @param {Id.Sound,Struct.__AESystemPlaying,Undefined} _ref Sound reference. Does nothing if undefined
/// @return {Undefined}
function __AEResumeByRef(_ref) {

    if(is_undefined(_ref)) {
        return;
    }

    if(is_struct(_ref)) {
		__AEResume(_ref)
    } else {
        var _sound = __AESystemFindSound(_ref);

        if(_sound != undefined) {
            __AEResume(_sound)
        }
    }

}