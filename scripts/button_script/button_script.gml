/// @arg button
function button_script(){
	var _bt = argument[0];
	
	switch _bt
	{
		case gp_face1:	return "<sprite spr_button 0>"
		case gp_face2:	return "<sprite spr_button 1>"
		case gp_face3:	return "<sprite spr_button 2>"
		case gp_face4:	return "<sprite spr_button 3>"
		case gp_shoulderl:	return "<sprite spr_button 8>"
		case gp_shoulderlb:	return "<sprite spr_button 9>"
		case gp_shoulderr:	return "<sprite spr_button 10>"
		case gp_shoulderrb:	return "<sprite spr_button 11>"
		case gp_select:	return "<sprite spr_button 13>"
		case gp_start:	return "<sprite spr_button 12>"
		case gp_stickl:	return "L Stick"
		case gp_stickr:	return "R Stick"
		case gp_padu:	return "<sprite spr_button 4>"
		case gp_padd:	return "<sprite spr_button 5>"
		case gp_padl:	return "<sprite spr_button 6>"
		case gp_padr:	return "<sprite spr_button 7>"

		default:		return "Error";
	}
}