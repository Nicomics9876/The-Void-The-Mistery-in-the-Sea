if (muerto)
{
    sprite_index = smuerte;
    x_speed = 0;
    y_speed = 0;

    death_timer -= 1;

    if (death_timer <= 0)
    {
        room_restart();
    }

    exit; // detiene el resto del código
}

x_speed = 0; // reset horizontal speed 

y_speed += grav; // add gravity to y_speed


// si toca el suelo → reset saltos
if (place_meeting(x, y + 1, oSolido))
{
    saltos_restantes = max_saltos;
}


// salto
if (keyboard_check_pressed(vk_up) && saltos_restantes > 0)
{
    y_speed = -10;
    saltos_restantes--;

    // si es el segundo salto → cambiar animación
    if (saltos_restantes == 0)
    {
        sprite_index = salto;
        image_index = 0;
        image_speed = 0.3;
    }
}
if keyboard_check(vk_right) { // if the right arrow key is pressed

    x_speed = movement_speed; // set the horizontal speed to heidi's movement_speed

} else if keyboard_check(vk_left) { // otherwise, if the left arrow key is pressed

    x_speed = -movement_speed; // set the horizontal speed to negative heidi's movement_speed, making her move left

}
move_and_collide(x_speed, y_speed, oSolido);
if (place_meeting(x,y,oalcantarilla))
{
	room_goto_next()
}
if (place_meeting(x,y,opuerta_2))
{
	room_goto_next()()
}



move_and_collide(x_speed, y_speed, oSolido);
if (place_meeting(x,y,opuerta_1))
{
	room_goto_next()
}


if (place_meeting(x,y,oenemigo_1) && !muerto)
{
    muerto = true;
    death_timer = 60; // 60 frames = 1 segundo
}
if (place_meeting(x, y, oataquejefe) && !muerto)
{
    muerto = true;
    death_timer = 60; // 1 segundo antes de reiniciar
    
    sprite_index = smuerte;
    image_index = 0;
    image_speed = 0.3;
}
// Movimiento
var mover = keyboard_check(vk_right) - keyboard_check(vk_left);
x += mover * 4;

// Voltear sprite
if (mover != 0) {
    image_xscale = sign(mover);
}

// Cambiar sprite
if (muerto) {
   sprite_index = smuerte;
}


if (keyboard_check_pressed(vk_up)) { // and the up arrow key is pressed

   sprite_index = salto;
	}

 if (mover != 0) {

    timer_correr += 1;

    if (timer_correr > 15) { // velocidad de animación (puedes cambiar 10)
        timer_correr = 0;

        if (sprite_correr_actual == Sanimacioncorrer_1) {
            sprite_correr_actual = Sanimacioncorrer_2;
        }
        else {
            sprite_correr_actual = Sanimacioncorrer_1;
        }
    }

    sprite_index = sprite_correr_actual;
}
else {
    sprite_index = splayer;
}
if (place_meeting(x, y, oenemigo_1) && !muerto)
{
    muerto = true;
    death_timer = 60; // 1 segundo
}

    
if (place_meeting(x, y, Osuelo_d) && !muerto)
{
    muerto = true;
    death_timer = 60; // 1 segundo
}

// presionar SPACE → iniciar animación
if (keyboard_check_pressed(vk_space) && !atacando && !muerto)
{
    atacando = true;
    ataque_timer = room_speed * 2; // 2 segundos
    
    sprite_index = sataque;
    image_index = 0;
    image_speed = 0.5;
}


// mientras ataca
if (atacando)
{
    ataque_timer--;
    
    sprite_index = sataque;
    
    // cuando termina → volver normal
    if (ataque_timer <= 0)
    {
        atacando = false;
        sprite_index = splayer;
    }
}
else
{
    // animaciones normales
    var mover = keyboard_check(vk_right) - keyboard_check(vk_left);

    if (mover != 0)
    {
        sprite_index = sprite_correr_actual;
        image_xscale = sign(mover);
    }
    else
    {
        sprite_index = splayer;
    }
}

// Obtener tamaño de la cámara de la vista 0
var cam_w = view_wview[0];
var cam_h = view_hview[0];

// Calcular posición para centrar al jugador
var cam_x = x - cam_w / 2;
var cam_y = y - cam_h / 2;

// Limitar cámara a los bordes de la room
cam_x = clamp(cam_x, 0, room_width - cam_w);
cam_y = clamp(cam_y, 0, room_height - cam_h);

// Mover la cámara de la room actual
view_xview[0] = cam_x;
view_yview[0] = cam_y;
