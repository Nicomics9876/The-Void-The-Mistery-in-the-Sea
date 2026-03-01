// Si está muerto
if (muerto)
{
    sprite_index = senemigo_muerte;
    image_speed = 0.2;
    exit;
}

// Gravedad
y_speed += grav;

// Colisión con suelo
if (place_meeting(x, y+1, oSolido))
{
    y_speed = 0;

    jump_timer -= 1;

    if (jump_timer <= 0)
    {
        y_speed = -8; // salto
        jump_timer = irandom_range(60,120);
    }
}

// Movimiento horizontal simple
x += x_speed;

// Cambiar dirección si choca
if (place_meeting(x, y, oSolido))
{
    x_speed = -x_speed;
    image_xscale = sign(x_speed);
}

// Ataque
attack_timer -= 1;

if (attack_timer <= 0)
{
    instance_create_layer(x, y, "Instances", oataque_enemigo_1);
    attack_timer = 120;
}

// Aplicar movimiento vertical
y += y_speed;
if (place_meeting(x, y, oSolido))
{
    instance_destroy();
}

if (place_meeting(x, y, oplayer))
{
    with (oplayer)
    {
        muerto = true;
    }
}
if (vida <= 0 && !muerto)
{
    muerto = true;
    sprite_index = smuerte;
    image_index = 0;
    image_speed = 0.2;
}

// cuando muere
if (vida <= 0 && muerto == false)
{
    muerto = true;
    sprite_index = s_enemigo_muerte;
    image_speed = 0.2;
    
    tiempo_muerte = room_speed * 2; // 2 segundos
}


// si está muerto, contar el tiempo
if (muerto)
{
    tiempo_muerte -= 1;
    
    if (tiempo_muerte <= 0)
    {
        instance_destroy();
    }
}