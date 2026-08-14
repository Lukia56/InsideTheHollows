if (inst_lever.line = 0)
{
	instance_activate_object(slopeup0);
	instance_activate_object(slopeup1);
	instance_deactivate_object(slopedown0);
	instance_deactivate_object(slopedown1);
}
if (inst_lever.line = 1)
{
	instance_activate_object(slopedown0);
	instance_activate_object(slopedown1);
	instance_deactivate_object(slopeup0);
	instance_deactivate_object(slopeup1);
}