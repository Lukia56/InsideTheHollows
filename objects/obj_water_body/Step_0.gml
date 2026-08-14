for (var i = 0; i <= spring_count; i++)
{
    var _a = (-k) * springs[i] - d * springs_vel[i]
    springs_vel[i] += _a
    springs[i] += springs_vel[i]
}
for (var i = 0; i <= spring_count; i++)
{
    if (i > 0)
    {
        spring_delta_l[i] = spread * (springs[i] - (springs[(i - 1)]))
        springs_vel[(i - 1)] += spring_delta_l[i]
    }
    if (i < spring_count)
    {
        spring_delta_r[i] = spread * (springs[i] - (springs[(i + 1)]))
        springs_vel[(i + 1)] += spring_delta_r[i]
    }
}
for (var i = 0; i <= spring_count; i++)
{
    if (i > 0)
        springs[(i - 1)] += spring_delta_l[i]
    if (i < spring_count)
        springs[(i + 1)] += spring_delta_r[i]
}
