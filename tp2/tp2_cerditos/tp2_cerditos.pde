PImage portada;
PImage segunda;
PImage paja;
PImage madera;
PImage ladrillo;
PImage finalFoto;

PFont fuente;

int pantalla = 0;
int tiempo;

// VARIABLES MOVIMIENTO
float textoIzq = -300;
float textoDer = 700;
float textoAbajo = 600;

void setup() {

  size(640, 480);

  // imagenes

  portada = loadImage("portada.jpg");
  segunda = loadImage("segunda.jpg");
  paja = loadImage("paja.jpeg");
  madera = loadImage("madera.jpeg");
  ladrillo = loadImage("ladrillo.jpeg");
  finalFoto = loadImage("fin.jpeg");

  // fuente

  fuente = createFont("Arial", 24);

  textFont(fuente);

  tiempo = millis();
}

void draw() {

  background(0);


  // portada

  if (pantalla == 0) {

    image(portada, 0, 0, 640, 480);

    fill(0, 80);
    rect(40, 30, 560, 140);

    fill(255);

    textSize(28);

    // IZQUIERDA A DERECHA
    if (textoIzq < 70) {

      textoIzq += 2;
    }

    text("LOS TRES CERDITOS", textoIzq, 90);

    cambiarPantalla();
  }


  // segunda

  else if (pantalla == 1) {

    image(segunda, 0, 0, 640, 480);

    fill(0, 80);
    rect(40, 30, 560, 140);

    fill(255);

    textSize(22);

    // DERECHA A IZQUIERDA
    if (textoDer > 60) {

      textoDer -= 2;
    }

    text("Había una vez tres cerditos", textoDer, 70);

    text("que querían tener sus propias casas.", textoDer, 105);

    text("Cada uno eligió un material diferente", textoDer, 140);

    cambiarPantalla();
  }


  // casa paja

  else if (pantalla == 2) {

    image(paja, 0, 0, 640, 480);

    fill(0, 80);
    rect(40, 30, 560, 160);

    fill(255);

    textSize(22);

    // TEXTO DESDE ABAJO
    if (textoAbajo > 90) {

      textoAbajo -= 2;
    }

    text("El primer cerdito era muy\nperezoso y construyó una casa\nde paja para terminar rápido\ny ponerse a jugar.", 120, textoAbajo);

    cambiarPantalla();
  }


  // casa madera

  else if (pantalla == 3) {

    image(madera, 0, 0, 640, 480);

    fill(0, 80);
    rect(40, 30, 560, 160);

    fill(255);

    textSize(22);

    // DERECHA A IZQUIERDA
    if (textoDer > 80) {

      textoDer -= 2;
    }

    text("El segundo cerdito trabajó\nun poco más y construyó\nuna casa de madera,\naunque tampoco era muy fuerte.", textoDer, 70);

    cambiarPantalla();
  }


  // casa ladrillo
  else if (pantalla == 4) {

    image(ladrillo, 0, 0, 640, 480);

    fill(0, 80);
    rect(40, 30, 560, 160);

    fill(255);

    textSize(22);

    // TEXTO DESDE ABAJO
    if (textoAbajo > 90) {

      textoAbajo -= 2;
    }

    text("El tercer cerdito era muy\ntrabajador y pasó varios dias\nconstruyendo una resistente\ncasa de ladrillos.", 120, textoAbajo);

    cambiarPantalla();
  }


  // foto final

  else if (pantalla == 5) {

    image(finalFoto, 0, 0, 640, 480);

    // CUADRO MAS LARGO Y MENOS ANCHO
    fill(0, 80);
    rect(20, 20, 600, 410);

    fill(255);

    textSize(22);

    // IZQUIERDA A DERECHA
    if (textoIzq < 110) {

      textoIzq += 2;
    }

    text("Un lobo feroz apareció y sopló\nmuy fuerte para derribar\n cada una de las casas,\n ya que quería comerselos. \nLas únicas casas que pudo \ndemoler fueron las dos \n primeras, porque no eran \ntan resistentes como la de ladrillo .\nLos tres cerditos quedaron\na salvo y felices, protegiéndose en \nla última casa.\nFIN", textoIzq, 60);

    // BOTON
    fill(255);
    rect(220, 390, 200, 60);

    fill(0);

    textSize(24);

    text("REINICIAR", 245, 428);
  }
}

// cambiar pantalla

void cambiarPantalla() {

  // 12 SEGUNDOS

  if (millis() - tiempo > 10000) {

    pantalla++;

    tiempo = millis();

    // REINICIAR MOVIMIENTO

    textoIzq = -300;

    textoDer = 700;

    textoAbajo = 600;

    // LIMITE

    if (pantalla > 5) {

      pantalla = 5;
    }
  }
}

// =========================================
// BOTON REINICIAR
// =========================================

void mousePressed() {

  // CONDICIONAL AND

  if (pantalla == 5 &&
    mouseX > 220 &&
    mouseX < 420 &&
    mouseY > 390 &&
    mouseY < 450) {

    pantalla = 0;

    textoIzq = -300;

    textoDer = 700;

    textoAbajo = 600;

    tiempo = millis();
  }
}
