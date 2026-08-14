/*switch target
{
	case 0:
		target_init = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.MASTER_VOL);
	break;
	case 1:
		target_init = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.BGM_VOL);
	break;
	case 2:
		target_init = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.ENV_VOL);
	break;
	case 3:
		target_init = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.SE_VOL);
	break;
}*/

target_init = flag_get(FLAG_TYPE.SETTINGS, target);