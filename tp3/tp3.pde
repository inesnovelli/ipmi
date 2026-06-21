
// nombre: Ines Novelli, legajo 125646/5, comision 3, tp3, junio 2026.
// https://youtu.be/MfbZOiwfkyo?si=qdlE1fYpVSuqM5Qh

PImage img;

// Variables globales

float tamanoCentro = 72.0; 
float grosorAnillo = 10.5; 
int cantidadAnillos = 17;  
boolean rotando = false;    
float anguloActual = 0;     

void setup() {
  size(800, 400); 
  img = loadImage("obra.png"); 
  rectMode(CORNER); 
}

void draw() {
  background(255); 
  
  image(img, 0, 0, 400, 400); 
  stroke(0);
  line(400, 0, 400, height); 

  float velocidad = map(mouseX, 400, 800, 0.01, 0.1); 

  if (rotando) {
    anguloActual += velocidad; 
  } else {
    anguloActual = 0; 
  }

  pushMatrix(); 
  translate(600, 200); 
  rotate(anguloActual); 

  for (int i = cantidadAnillos - 1; i >= 0; i--) {
    float d = calcularDiametroIndependiente(i);
    int c = decidirColorAnillo(i);
    dibujarBloqueSólido(d, c);
  }
  popMatrix(); 
}

// Funciones Propias

float calcularDiametroIndependiente(int indice) {
  return tamanoCentro + (indice * 2 * grosorAnillo);
}

int decidirColorAnillo(int indice) {
  float dMouse = dist(mouseX, mouseY, 600, 200); 
  
  if (dMouse < 200) {
    return (indice % 2 == 0) ? color(255, 150, 200) : color(255, 0, 0);
  } else {
    return (indice % 2 == 0) ? 255 : 0; 
  }
}

void dibujarBloqueSólido(float tam, int colorBase) {
  float m = tam / 2.0;
  for (int q = 0; q < 4; q++) {
    int colFinal;
    float dMouse = dist(mouseX, mouseY, 600, 200);

    if (dMouse >= 200) {
      colFinal = (q == 1 || q == 3) ? (255 - colorBase) : colorBase;
    } else {
      int rosa = color(255, 150, 200);
      int rojo = color(255, 0, 0);
      colFinal = (q == 1 || q == 3) ? (colorBase == rosa ? rojo : rosa) : colorBase;
    }
    
    fill(colFinal);
    stroke(colFinal); 
    
    if (q == 0) rect(-m, -m, m, m); 
    if (q == 1) rect(0, -m, m, m);  
    if (q == 2) rect(0, 0, m, m);   
    if (q == 3) rect(-m, 0, m, m);  
  }
}

// Eventos 

void mousePressed() {
  rotando = !rotando; 
}


void keyPressed() {
  if (key == 'r' || key == 'R') {
    rotando = false;
    anguloActual = 0;
    tamanoCentro = random(60, 80); 
  }
  
}
