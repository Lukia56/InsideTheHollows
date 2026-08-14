branch_id = -1;

alpha = 1;
siner = 0;

inst_lever = instance_nearest(x, y, obj_trigger_lever_rail);

slopeup0 = instance_create_depth(x, y - 40, 9999, obj_rail_slopeup);
slopeup1 = instance_create_depth(x + 20, y - 60, 9999, obj_rail_slopeup);
slopeup2 = instance_create_depth(x + 40, y - 80, 9999, obj_rail_slopeup);
slopeup3 = instance_create_depth(x + 60, y - 100, 9999, obj_rail_slopeup);
slopedown0 = instance_create_depth(x, y - 20, 9999, obj_rail_slopedown);
slopedown1 = instance_create_depth(x + 20, y, 9999, obj_rail_slopedown);
slopedown1 = instance_create_depth(x + 40, y + 20, 9999, obj_rail_slopedown);
slopedown1 = instance_create_depth(x + 60, y + 40, 9999, obj_rail_slopedown);