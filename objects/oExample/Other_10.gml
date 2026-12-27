// Small constructors for the panel description
function DemoSection(_label, _open = true) constructor {
	type = "section";
	label = _label;
	open = _open;
}

function DemoText(_label) constructor {
	type = "text";
	label = _label;
}

function DemoCheckbox(_var, _label) constructor {
	type = "checkbox";
	variable = _var;
	label = _label;
}

function DemoSlider(_var, _min, _max, _label, _step = 0) constructor {
    type = "slider";
	variable = _var;
	minValue = _min;
	maxValue = _max;
	label = _label;
	step = _step;
}

function DemoDropDown(_var, _labels, _label) constructor {
	type = "dropdown";
	variable = _var;
	labels = _labels;
	label = _label;
}

function DemoButton(_label, _action, _sameLine = false, _width = 0) constructor {
    type = "button";
	label = _label;
	action = _action;
	sameLine = _sameLine;
	width = _width;
}

function DemoWatch(_var, _label) constructor {
	type = "watch";
	variable = _var;
	label = _label;
}

function __DemoBuildDebugView(_panel) {
    dbg_view("AudioEngineGML Demo", true, -1, -1, 800, 600);

    for(var _i = 0; _i < array_length(_panel); _i++) {
        var _c = _panel[_i];

        switch(_c.type) {
            case "section":  dbg_section(_c.label, _c.open); break;
            case "text":     dbg_text(_c.label); break;
            case "checkbox": dbg_checkbox(ref_create(self, _c.variable), _c.label); break;
            case "slider":
                if(_c.step > 0) dbg_slider(ref_create(self, _c.variable), _c.minValue, _c.maxValue, _c.label, _c.step);
                else            dbg_slider(ref_create(self, _c.variable), _c.minValue, _c.maxValue, _c.label);
                break;
            case "dropdown": {
                var _spec = "";
                for(var _j = 0; _j < array_length(_c.labels); _j++) {
                    _spec += (_j > 0 ? "," : "") + $"{_c.labels[_j]}:{_j}";
                }
                dbg_drop_down(ref_create(self, _c.variable), _spec, _c.label);
                break;
            }
            case "button":
                if(_c.sameLine) dbg_same_line();
                if(_c.width > 0) dbg_button(_c.label, _c.action, _c.width);
                else             dbg_button(_c.label, _c.action);
                break;
            case "watch":    dbg_watch(ref_create(self, _c.variable), _c.label); break;
        }
    }
}

panel = [
    #region General
    new DemoSection("General"),
    new DemoCheckbox("crusherEnabled", "Crusher Effect"),
    new DemoCheckbox("reverbEnabled", "Reverb Effect"),
    new DemoWatch("debugEffectsCount", "Effects Count"),
    #endregion

    #region Music
    new DemoSection("Music", false),
    new DemoDropDown("musicIndex", ["Solo", "Multi", "Stream"], "Music"),
    new DemoCheckbox("crossfade", "Crossfade Music"),
    new DemoSlider("crossfadeValue", 0, 10_000, "Crossfade Time (ms)"),

    new DemoSlider("musicVolume", 0, 1, "Music Volumes", 0.1),
    new DemoSlider("musicMainVolume", 0, 1, "Music Main Volume", 0.1),
    new DemoSlider("musicSecondaryVolume", 0, 1, "Music Secondary Volume", 0.1),

    new DemoButton("[ ]", function() {
        AudioEngineMusicStop(AE_CATEGORIES_MAIN, oExample.getCrossfade());
    }, false, 40),
    new DemoButton(">", function() {
        AudioEngineMusicPlay(oExample.musicIndex, AE_CATEGORIES_MAIN, oExample.musicMainVolume, oExample.getCrossfade());
    }, true, 40),
    new DemoButton("||", function() {
        AudioEngineMusicPause(AE_CATEGORIES_MAIN);
    }, true, 40),
    new DemoButton(">||", function() {
        AudioEngineMusicResume(AE_CATEGORIES_MAIN);
    }, true, 40),

    new DemoButton("Mood : Cute", function() {
        AudioEngineMusicMoodSet(AE_MULTITRACK_MOOD_CUTE, AE_CATEGORIES_MAIN, oExample.getCrossfade());
    }),
    new DemoButton("Mood : Festive", function() {
        AudioEngineMusicMoodSet(AE_MULTITRACK_MOOD_FESTIVE, AE_CATEGORIES_MAIN, oExample.getCrossfade());
    }, true),
    new DemoButton("Mood : Silly", function() {
        AudioEngineMusicMoodSet(AE_MULTITRACK_MOOD_SILLY, AE_CATEGORIES_MAIN, oExample.getCrossfade());
    }, true),

    new DemoText("River (Secondary channel)"),
    new DemoButton(">", function() {
        AudioEngineMusicPlay(AE_MUSIC_RIVER_SOUNDSCAPE, AE_CATEGORIES_ALTERNATE, oExample.musicSecondaryVolume);
    }),
    new DemoButton("[ ]", function() {
        AudioEngineMusicStop(AE_CATEGORIES_ALTERNATE);
    }, true),

    new DemoWatch("debugMusicPlayed", "Music Played"),
    #endregion

    #region UI Sound
    new DemoSection("UI Sound", true),
    new DemoSlider("uiVolumeOffset", -1, 1, "Volume Offset"),
    new DemoSlider("uiPitchOffset", -1, 1, "Pitch Offset"),

    new DemoSlider("uiVolume", 0, 1, "UI Volumes", 0.1),
    new DemoSlider("uiMainVolume", 0, 1, "UI Main Volume", 0.1),
    new DemoSlider("uiSecondaryVolume", 0, 1, "UI Secondary Volume", 0.1),

    new DemoButton("Play 'Click'", function() {
        AudioEngineUIPlay(AE_UI_SOUND_CLICK, AE_CATEGORIES_MAIN, oExample.uiVolumeOffset, oExample.uiPitchOffset);
    }),
    new DemoButton("Play 'Attack' (random 8)", function() {
        AudioEngineUIPlay(AE_UI_SOUND_ATTACK, AE_CATEGORIES_MAIN, oExample.uiVolumeOffset, oExample.uiPitchOffset);
    }),
    new DemoButton("Play 'Cough' (stream)", function() {
        AudioEngineUIPlay(AE_UI_SOUND_COUGH, AE_CATEGORIES_MAIN, oExample.uiVolumeOffset, oExample.uiPitchOffset);
    }),
    new DemoButton("'Click' with pitch/volume variance", function() {
        AudioEngineUIPlay(AE_UI_SOUND_CLICK_VARIANCE, AE_CATEGORIES_MAIN, oExample.uiVolumeOffset, oExample.uiPitchOffset);
    }),
    new DemoButton("Play 'River'", function() {
        AudioEngineUIPlay(AE_UI_SOUND_RIVER_SOUNDSCAPE, AE_CATEGORIES_MAIN, oExample.uiVolumeOffset, oExample.uiPitchOffset);
    }),
    #endregion

    #region Game Sound
    new DemoSection("Game Sound", false),
    new DemoCheckbox("listenerAtCursor", "Listener at cursor"),

    new DemoSlider("gameVolume", 0, 1, "Game Volumes", 0.1),
    new DemoSlider("gameMainVolume", 0, 1, "Game Main Volume", 0.1),
    new DemoSlider("gameSpatializedVolume", 0, 1, "Game Spatialized Volume", 0.1),

    new DemoButton("Room End", function() {
        room_restart();
    }),

    new DemoText("Wiper sound (loop, no auto-clean)"),
    new DemoButton(">", function() {
        if(wiperSound != undefined) {
            // Restart sound
            AudioEngineGameStop(wiperSound);
        }

        wiperSound = AudioEngineGamePlay(AE_GAME_SOUND_WIPER, AE_CATEGORIES_MAIN, oExample.gameVolumeOffset, oExample.gamePitchOffset);
    }),
    new DemoButton("[ ]", function() {
        if(wiperSound != undefined) {
            AudioEngineGameStop(wiperSound);
        }
        wiperSound = undefined;
    }, true),

    new DemoText("Engine sound (loop, spatialized)"),
    new DemoButton(">", function() {
        if(engineSound != undefined) {
            // Restart sound
            AudioEngineGameStop(engineSound);
        }

        var _engineSound = AudioEngineGamePlayAtObject(AE_GAME_SOUND_ENGINE, oEmitterTop, 0, oExample.gameVolumeOffset, oExample.gamePitchOffset);
        // Check with direct ref instead of playing instance. The play returns undefined if the sound could not start
        engineSound = _engineSound != undefined ? _engineSound.ref : undefined;
    }),
    new DemoButton("[ ]", function() {
        if(engineSound != undefined) {
            AudioEngineGameStop(engineSound);
        }
        engineSound = undefined;
    }, true),

    new DemoText("Start Engine (random 2, stream)"),
    new DemoButton(">", function() {
        AudioEngineGamePlay(AE_GAME_SOUND_START_ENGINE, AE_CATEGORIES_MAIN, oExample.gameVolumeOffset, oExample.gamePitchOffset);
    }),

    new DemoText("Warning (spatialized)"),
    new DemoButton("Left", function() {
        AudioEngineGamePlayAt(AE_GAME_SOUND_WARNING, oEmitterLeft.x, oEmitterLeft.y, 0, oExample.gameVolumeOffset, oExample.gamePitchOffset);
    }),
    new DemoButton("Right", function() {
        AudioEngineGamePlayAt(AE_GAME_SOUND_WARNING, oEmitterRight.x, oEmitterRight.y, 0, oExample.gameVolumeOffset, oExample.gamePitchOffset);
    }, true),

    new DemoText("River (circling object)"),
    new DemoButton(">", function() {
        if(riverSound != undefined) {
            // Restart sound
            AudioEngineGameStop(riverSound);
        }

        riverSound = AudioEngineGamePlayAtObject(AE_GAME_SOUND_RIVER, oEmitterCircle, 0, oExample.gameVolumeOffset, oExample.gamePitchOffset);
    }),
    new DemoButton("[ ]", function() {
        if(riverSound != undefined) {
            AudioEngineGameStop(riverSound);
        }
        riverSound = undefined;
    }, true),
    #endregion

    #region Info
    new DemoSection("Info", true),
    new DemoWatch("playing", "Playing"),
    new DemoWatch("listener_x", "Listener X"),
    new DemoWatch("listener_y", "Listener Y"),
    new DemoWatch("listener_z", "Listener Z"),
    new DemoWatch("busCount", "Bus Count"),
    new DemoWatch("cachedStreamCount", "Cached Stream Count"),
    new DemoWatch("defaultVolumes", "Default volumes"),
    new DemoWatch("buses", "Buses"),
    #endregion
];

if(os_browser == browser_not_a_browser) {
    __DemoBuildDebugView(panel);
}
