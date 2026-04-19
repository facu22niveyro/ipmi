PImage img;

void setup() {
  size(800, 400);

  img = loadImage("estatua123.jpg");

  if (img == null) {
    println("ERROR: falta la imagen");
    exit();
  }

  img.resize(width/2, height);
  noLoop();
}

void draw() {
  background(128, 0, 32); // bordó

  // ===== FOTO IZQUIERDA =====
  image(img, 0, 0);

  // ===== DIBUJO DERECHA =====
  pushMatrix();
  translate(width/2, 0);

  noStroke();
  

  
  
  // ===== CABEZA =====
  fill(240,230,200);
  ellipse(250, 120, 110, 130);
  
    // ===== PELO =====
  fill(240,230,200);
  ellipse(250, 70, 80, 80);

  
  //linea cabeza
  fill(100,90);
  rect(210, 70, 80, 5);
  
  
 

  // ===== NARIZ (rectángulo) =====
  fill(2);
  rect(240, 130, 10, 5);
  
  
  
  
  
  

  // ===== BOCA =====
  rect(235, 160, 25, 5);
  
  

  

  // ===== OJO =====
  fill(2);
  ellipse(230, 100, 10, 5);
  //ojo 2
  fill(2);
  ellipse(260, 100, 10, 5);
  
  
  
  
  
  

  // ===== OREJA =====
  fill(235, 225, 205);
  ellipse(300, 120, 30, 40);

  fill(200, 190, 170);
  ellipse(305, 120, 10, 25);

  

  
  

  // cuello
  fill(240,230,200);
  rect(235, 180, 30, 40);

  // ===== TORSO 
  fill(240,230,200);
  rect(180, 210, 140, 200); // pecho




  // ===== HOMBROS  =====
  fill(240,230,200);
  ellipse(240, 220, 40, 40);//musculo derecho
  ellipse(270, 220, 40, 40);//musculo izquierdo
  ellipse(170, 225, 40, 40); //hombro derecho
  ellipse(320, 220, 40, 40);//hombro izquierdo
  
  
  //PECTORALES DERECHO
  fill(100,90);
  ellipse(290, 270, 50, 50); // círculo
  
   fill(190,230);
   ellipse(210, 270, 5, 5); // PEZON
   
   
   
   
  
  //PECTORALES IZQUIERDO
  fill(100,90);
  ellipse(210, 270, 50, 50); // círculo
  
  
   fill(160,230);
   ellipse(290, 270, 5, 5); // PEZON
  
  //BRAZOS
  fill(220,220,200);
  // parte superior
  rect(150, 220,30, 120, 100);
  ellipse(150, 270, 20, 50);//musculo derecho
  
  //codo derecho
  ellipse(155, 330, 50, 40);
  
  //antebrazo

  translate(120, 230);
  rotate(-0.6);
  rect(-50, -5, 30, 120,100);
  ellipse(320, 200, 40, 40);
  fill(360,320,20);
  
  
  
 //brazo izquierdo
 
  fill(220,220,200);

  // parte superior
  rect(150, 100,30, 120, 100);
  ellipse(180, 150, 20, 50);//musculo derecho
  
  
  
  //antebrazo
   translate(120, 230);
  rotate(0.6);
  rect(20, -150, 30, 120,100);
  ellipse(320, 200, 40, 40);
  fill(360,320,20);
  
  
  
  
  



  



  


}
