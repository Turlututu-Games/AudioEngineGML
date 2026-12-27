/// @desc Stop a sound currently playing
/// @private
/// @param {Struct.__AESystemPlaying} _sound Sound playing
/// @return {Undefined}
function __AEStop(_sound) {
    if(__AESystemSoundIsAlive(_sound.ref))  {
		audio_stop_sound(_sound.ref);
	}
}

/// @desc Stop a sound by ref
/// @private
/// @param {Id.Sound,Struct.__AESystemPlaying,Undefined} _ref Sound reference. Does nothing if undefined
/// @return {Undefined}
function __AEStopByRef(_ref) {
	
    if(is_undefined(_ref)) {
        return;
    }	
	
	if (is_struct(_ref)) { 
		__AEStop(_ref); 
	} else {
		var _sound = __AESystemFindSound(_ref);
		
		if (_sound != undefined) { 
			__AEStop(_sound);
		} 
	}

}