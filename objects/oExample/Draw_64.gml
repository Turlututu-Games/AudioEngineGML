if(os_browser == browser_not_a_browser) {
	exit;
}

var _x = 16, _y = 16 - panelScroll;
var _w = 360, _h = 22, _gap = 4;
var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);
var _hold = mouse_check_button(mb_left);
var _lineX = _x;

// Mouse wheel scrolls the panel
panelScroll = max(0, panelScroll + (mouse_wheel_down() - mouse_wheel_up()) * 40);

draw_set_alpha(0.85); draw_set_colour(c_black);
draw_rectangle(0, 0, _w + 32, display_get_gui_height(), false);
draw_set_alpha(1); draw_set_colour(c_white);

for(var _i = 0; _i < array_length(panel); _i++) {
    var _c = panel[_i];

    // Buttons with sameLine stay on the previous row
    if(_c.type == "button" && _c.sameLine) {
        _y -= _h + _gap;
    } else {
        _lineX = _x;
    }

    var _hover = point_in_rectangle(_mx, _my, _lineX, _y, _lineX + _w, _y + _h);

    switch(_c.type) {
        case "section":
            draw_text(_x, _y + 4, "== " + _c.label + " ==");
            break;

        case "text":
            draw_text(_x, _y + 4, _c.label);
            break;

        case "checkbox": {
            var _v = variable_instance_get(id, _c.variable);
            if(_hover && _click) variable_instance_set(id, _c.variable, !_v);
            draw_rectangle(_x, _y + 3, _x + 16, _y + 19, !_v);
            draw_text(_x + 24, _y + 4, _c.label);
            break;
        }

        case "slider": {
            var _v = variable_instance_get(id, _c.variable);
            var _bx = _x + 180, _bw = 160;
            if(_hold && point_in_rectangle(_mx, _my, _bx, _y, _bx + _bw, _y + _h)) {
                var _t = clamp((_mx - _bx) / _bw, 0, 1);
                _v = lerp(_c.minValue, _c.maxValue, _t);
                if(_c.step > 0) _v = round(_v / _c.step) * _c.step;
                variable_instance_set(id, _c.variable, _v);
            }
            draw_text(_x, _y + 4, $"{_c.label}: {string_format(_v, 1, 2)}");
            draw_rectangle(_bx, _y + 9, _bx + _bw, _y + 13, true);
            var _knob = _bx + _bw * (_v - _c.minValue) / (_c.maxValue - _c.minValue);
            draw_rectangle(_knob - 4, _y + 3, _knob + 4, _y + 19, false);
            break;
        }

        case "dropdown": {
            // Cycles through the values on click
            var _v = variable_instance_get(id, _c.variable);
            if(_hover && _click) variable_instance_set(id, _c.variable, (_v + 1) mod array_length(_c.labels));
            draw_text(_x, _y + 4, $"{_c.label}: < {_c.labels[_v]} >");
            break;
        }

        case "button": {
            var _bw = string_width(_c.label) + 16;
            var _over = point_in_rectangle(_mx, _my, _lineX, _y, _lineX + _bw, _y + _h);
            if(_over && _click) method_call(_c.action, []);
            draw_rectangle(_lineX, _y, _lineX + _bw, _y + _h, !_over);
            draw_set_colour(_over ? c_black : c_white);
            draw_text(_lineX + 8, _y + 4, _c.label);
            draw_set_colour(c_white);
            _lineX += _bw + _gap;
            break;
        }

        case "watch":
            draw_text(_x, _y + 4, $"{_c.label}: {string(variable_instance_get(id, _c.variable))}");
            break;
    }

    _y += _h + _gap;
}