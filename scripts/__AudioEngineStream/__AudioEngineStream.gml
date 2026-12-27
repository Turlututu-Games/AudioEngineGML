/// @desc Return the sound asset
/// @private
/// @param {Struct.__AESystemLibraryMusicTrack,Struct.__AESystemLibraryMusicSingle,Struct.__AESystemLibraryMusicSingle,Struct.__AESystemLibrarySound} _asset Sound asset
/// @return {Asset.GMSound} Sound asset
function __AEStreamReturnAsset(_asset) {
    if(_asset.isStream) {

        static _system = __AudioEngineSystem();

        if(_system.streams[$ _asset.asset] != undefined) {
            return _system.streams[$ _asset.asset]
        }

        var _audio = audio_create_stream(_asset.asset);

        // Store the stream for the moment
		if(is_handle(_audio) && audio_exists(_audio)) {
		    _system.streams[$ _asset.asset] = _audio;
		}

        return _audio;
    }

    return _asset.asset;

}

/// @desc Destroy the sound stream and clean the cache
/// @private
/// @param {String} _assetName Asset name
/// @param {Asset.GMSound} _assetId Asset Id
/// @return {Real} 1 if successfull, -1 otherwise
function __AEStreamCleanup(_assetName, _assetId) {

    static _system = __AudioEngineSystem();

    // Feather ignore once GM1019 Ignore invalid type error
    __AELogVerbose($"destroying stream {_assetId} for asset {_assetName}");

    if(_system.streams[$ _assetName] != undefined) {
        struct_remove(_system.streams, _assetName);
    }
	
	if(is_handle(_assetId) && audio_exists(_assetId)) {
	    return audio_destroy_stream(_assetId);
	}
	return -1;	
}

/// @desc Destroy all the streams
/// @private
/// @return {Undefined}
function __AEStreamCleanupAll() {
    static _system = __AudioEngineSystem();

    var _streamNames = struct_get_names(_system.streams);

    for(var _i = 0; _i < array_length(_streamNames); _i++) {
        var _name = _streamNames[_i];
		var _stream = _system.streams[$ _name];

		if(is_handle(_stream) && audio_exists(_stream)) {
		    audio_destroy_stream(_stream);
		}
    }

    _system.streams = {};
}

/// @desc Destroy a stream created for a failed play, if nothing else uses it
/// @private
/// @param {Struct} _libraryAsset Library entry passed to __AEStreamReturnAsset
/// @param {Asset.GMSound} _stream Value returned by __AEStreamReturnAsset
/// @return {Undefined}
function __AEStreamReleaseIfUnused(_libraryAsset, _stream) {
    static _system = __AudioEngineSystem();

    if(!_libraryAsset.isStream) {
        return;
    }

    for(var _i = 0; _i < array_length(_system.playing); _i++) {
        if(_system.playing[_i].asset == _libraryAsset.asset) {
            return; // Another playback still uses this stream
        }
    }

    __AEStreamCleanup(_libraryAsset.asset, _stream);
}