// =====================
// MORIR
// =====================
if (vida <= 0 && !muerto)
{
    muerto = true;
    
    sprite_index = sjefe_muerte;
    image_index = 0;
    image_speed = 0.2;

    death_timer = room_speed * 5; // 5 segundos
}

// =====================
// SI ESTA MUERTO
// =====================
if (muerto)
{
    death_timer--;

    if (death_timer <= 0)
    {
        instance_destroy();
    }
    
    exit; // detiene el resto del código
}
if (muerto)
{
    death_timer--;

    if (death_timer == 0)
    {
        instance_create_layer(x, y, "Instances", ovaino);
        instance_destroy();
    }

    exit;
}

// =====================
// MOVIMIENTO
// =====================
x += velocidad * direccion;

// =====================
// CAMBIAR DIRECCION
// =====================
cambio_timer--;

if (cambio_timer <= 0)
{
    direccion *= -1;
    cambio_timer = room_speed * 5;
}

// =====================
// VOLTEAR SPRITE
// =====================
image_xscale = direccion;

// =====================
// ANIMACION NORMAL
// =====================
if (!muerto)
{
    sprite_index = sjefefinal;
    image_speed = 0.2;
}
