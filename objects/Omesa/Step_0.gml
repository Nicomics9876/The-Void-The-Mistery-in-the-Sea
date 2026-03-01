if (vida <= 0 && !muerto)
{
    muerto = true;
    sprite_index = smuerte;
    image_index = 0;
    image_speed = 0.2;
}

if (muerto)
{
    death_timer--;

    if (death_timer <= 0)
    {
        instance_destroy();
    }

    exit;
}