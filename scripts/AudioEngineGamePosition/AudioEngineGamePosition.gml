/// @desc Change the position of an emitter
/// @module Game
/// @see https://turlututu-games.github.io/AudioEngineGML/#/Functions-Game?id=AudioEngineGamePosition
/// @param {Id.Sound,Struct.__AESystemPlaying,Undefined} _ref Sound reference. Does nothing if undefined
/// @param {Real} _x X position
/// @param {Real} _y Y position
/// @param {Real} [_z] Z position. Default to 0
/// @return {Undefined}
function AudioEngineGamePosition(_ref, _x, _y, _z = 0){
		
    if(is_undefined(_ref)) {
        return;
    }		
		
    if(is_struct(_ref)) {
        __AEGamePositionFound(_ref, _x, _y, _z);		

    } else {
        var _sound = __AESystemFindSound(_ref);

        if(_sound != undefined) {
            __AEGamePositionFound(_sound, _x, _y, _z);
        }
    }
}

/// @desc Change the position of an emitter to match an object
/// @module Game
/// @see https://turlututu-games.github.io/AudioEngineGML/#/Functions-Game?id=AudioEngineGamePositionAtObject
/// @param {Id.Sound,Struct.__AESystemPlaying,Undefined} _ref Sound reference. Does nothing if undefined
/// @param {Id.Instance,Asset.GMObject} _instance Object instance used to get the position
/// @param {Real} [_z] Z position. Default to 0
/// @return {Undefined}
function AudioEngineGamePositionAtObject(_ref, _instance, _z = 0) {
    AudioEngineGamePosition(_ref, _instance.x, _instance.y, _z);
}
