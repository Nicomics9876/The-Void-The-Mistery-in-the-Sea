// golpear enemigo normal
if (place_meeting(x, y, oenemigo_1))
{
    var e = instance_place(x, y, oenemigo_1);

    if (e != noone)
    {
        e.vida -= damage;
    }

    instance_destroy();
}

// golpear jefe
if (place_meeting(x, y, ojefe))
{
    var b = instance_place(x, y, ojefe);

    if (b != noone)
    {
        b.vida -= damage;
    }

    instance_destroy();
}