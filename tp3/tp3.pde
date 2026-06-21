//Sofia Astrada
//comision 5- Legajo 126964/2
//link del video explicativo
//https://studio.youtube.com/video/8EopAj0M99s/edit




PImage imagen;

// VARIABLES
int cantidad = 16;
float rotacionBase = 7;
float escala = 18;

float rotacionAnterior = 0;
boolean moviendo = false;

void setup() {

  size(800, 400);

  imagen = loadImage("imagen.jpeg");

  imageMode(CENTER);
  rectMode(CENTER);
}

void draw() {

  background(220);

  
  // imagen de referencia
  

  image(imagen, 200, 200, 350, 350);

  
  //diseño interectivo
  

  pushMatrix();

  translate(600, 200);

  float distancia = dist(mouseX, mouseY, 600, 200);

  float giroGeneral = calcularRotacion(distancia);

  // Detectar movimiento

  if (abs(giroGeneral - rotacionAnterior) > 0.01) {

    moviendo = true;

  } else {

    moviendo = false;
  }

  rotacionAnterior = giroGeneral;

  rotate(giroGeneral);

  dibujarPatron(cantidad, moviendo);

  popMatrix();
}


// funcion que retorna valor

float calcularRotacion(float d) {

  return map(d, 0, 400, 0, PI/3);
}


// funcion que no retorna

void dibujarPatron(int cant, boolean colorMovimiento) {

  noStroke();

  for (int i = cant; i > 0; i--) {

    pushMatrix();

    rotate(radians(i * rotacionBase));

    float tam = i * escala;

    // SI SE MUEVE → AZUL

    if (colorMovimiento) {

      if (i % 2 == 0) {

        fill(0, 120, 255);

      } else {

        fill(255);
      }

    }

    // SI ESTA QUIETO → NEGRO

    else {

      if (i % 2 == 0) {

        fill(0);

      } else {

        fill(255);
      }
    }

    rect(0, 0, tam, tam);

    popMatrix();
  }
}


// evento mouse


void mousePressed() {

  cantidad = int(random(12, 20));
}


//evento teclado


void keyPressed() {

  if (key == '+') {
    cantidad++;
  }

  if (key == '-') {
    cantidad--;
  }

  if (key == 'r' || key == 'R') {
    cantidad = 16;
    rotacionBase = 7;
    escala = 18;
  }

  if (key == 'd' || key == 'D') {
    rotacionBase++;
  }

  if (key == 'a' || key == 'A') {
    rotacionBase--;
  }
}
