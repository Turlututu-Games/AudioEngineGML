/// @desc Resume the current paused music
/// @module Music
/// @see https://turlututu-games.github.io/AudioEngineGML/#/Functions-Music?id=AudioEngineMusicResume
/// @param {Enum.AE_CATEGORIES} [_category] Optional category. 0 by default
/// @return {Undefined}
// Feather ignore once GM1045
function AudioEngineMusicResume(_category = 0) {
    // Feather ignore once GM1041 The enum value is correct
    var _currentMusic = __AEMusicGetCurrentMusic(_category);

    if(_currentMusic.musicId != -1) {

        array_foreach(_currentMusic.tracks, __AEResume);

    }
}

/// @desc Resume all current music
/// @module Music
/// @see https://turlututu-games.github.io/AudioEngineGML/#/Functions-Music?id=AudioEngineMusicResumeAll
/// @return {Undefined}
function AudioEngineMusicResumeAll() {

    var _filtered = __AESystemFilterSoundByTypeAndCategory(__AUDIOENGINE_PREFIX_MUSIC);

    array_foreach(_filtered, __AEResume);

}