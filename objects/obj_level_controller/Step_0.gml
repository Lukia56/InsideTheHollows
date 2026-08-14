//fake tile alpha
var _alpha = flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.FAKETILE_ALPHA);
var _alpha_to = flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.FAKETILE_ALPHA_TO);

_alpha = lerp(_alpha, _alpha_to, 0.1);

flag_set(FLAG_TYPE.TEMP, FLAG_TEMP.FAKETILE_ALPHA, _alpha);
flag_set(FLAG_TYPE.TEMP, FLAG_TEMP.FAKETILE_ALPHA_TO, 1);