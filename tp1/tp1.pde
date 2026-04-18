//  nombre: Ines Novelli , legajo 125646/5, comision 3, tp1, abril 2026

PImage img;

void setup() {
  size(800, 400);
  img = loadImage("mural.jpeg");
}

void draw() {
  background(255);

  // IMAGEN ORIGINAL
  image(img, 0, 0, 400, 400);

  // FONDO
  fill(10);
  rect(400, 0, 400, 400);

  
  // PATRÓN DEL FONDO
  
  stroke(255, 100, 120);
  strokeWeight(1);
  noFill();

  for (int y = 10; y < 240; y += 30) {
    for (int x = 400; x < 800; x += 30) {
      line(x, y, x+6, y-10);
      line(x+6, y-10, x+12, y);
      line(x+2, y-5, x+10, y-5);
      line(x, y+10, x+6, y);
      line(x+6, y, x+12, y+10);
    }
  }

  // PISO 
  
  stroke(255, 70, 70);
  strokeWeight(2);

  quad(430,240, 770,240, 700,400, 510,400);

  // líneas verticales (PISO)
  
  line(430,240, 510,400);
  line(470,240, 530,400);
  line(510,240, 560,400);
  line(550,240, 580,400);
  line(590,240, 610,400);
  line(630,240, 630,400);
  line(670,240, 650,400);
  line(710,240, 680,400);
  line(750,240, 700,400);

  // líneas horizontales (PISO)
  line(430,240, 770,240);
  line(460,270, 750,270);
  line(480,300, 730,295);
  line(500,330, 710,325);
  line(520,360, 690,355);
  line(510,400, 700,400);

  noStroke();

  // BANCO

  fill(190, 150, 90);
  ellipse(600, 255, 170, 45);

  stroke(150, 110, 70);
  strokeWeight(6);
  line(600, 255, 600, 385);
  noStroke();

  noFill();
  stroke(190, 150, 90);
  ellipse(600, 295, 210, 65);
  noStroke();

  // PIERNAS 

  fill(110, 150, 100);
  quad(520, 200, 590, 205, 565, 340, 535, 340);
  quad(610, 200, 685, 205, 665, 340, 630, 340);

  // ZAPATILLAS

  fill(210, 160, 90);
  ellipse(545, 350, 80, 30);
  ellipse(655, 350, 80, 30);

  fill(240);
  rect(505, 350, 85, 6);
  rect(610, 350, 85, 6);

  // TORSO

  fill(70, 100, 140);
  rect(505, 85, 185, 120);

  fill(50, 80, 110);
  rect(505, 85, 30, 120);

  // MANOS

  fill(240, 200, 160);

  rect(540, 185, 65, 20);
  ellipse(575, 200, 55, 30);

  rect(600, 185, 65, 20);
  ellipse(635, 200, 55, 30);

  // RAMO 

  stroke(100, 80, 40);
  strokeWeight(2);

  line(580, 200, 575, 300);
  line(590, 200, 588, 300);
  line(600, 200, 600, 300);
  line(610, 200, 612, 300);
  line(620, 200, 625, 300);

  noStroke();

  // hojas
  fill(90, 140, 90);
  triangle(600, 160, 550, 230, 650, 230);
  triangle(600, 140, 560, 210, 640, 210);
  triangle(580, 170, 540, 240, 600, 240);
  triangle(620, 170, 580, 240, 660, 240);

  // flores
  fill(255, 0, 0);
  ellipse(600, 225, 14, 14);
  ellipse(580, 230, 14, 14);
  ellipse(620, 230, 14, 14);
  ellipse(590, 215, 14, 14);
  ellipse(610, 215, 14, 14);

  fill(255, 255, 0);
   ellipse(580, 270, 14, 14);
  ellipse(600, 245, 14, 14);
  ellipse(630, 250, 14, 14);
  ellipse(585, 255, 14, 14);

  fill(255);
 
  ellipse(610, 270, 14, 14);
  ellipse(595, 275, 14, 14);
  ellipse(565, 250, 14, 14);
}
