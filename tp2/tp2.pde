
PImage fondo, fabuloso; 

PImage img1;
PImage img2;
PImage img3;
PImage img4;
PImage img5;

PImage DiscoYTA;
PImage DiscoV5;
PImage DiscoLEON;
PImage DiscoLUZDR;
PImage DiscoLSSYJ;

PImage Rocola;
PImage Discos;
PImage CortinaDiscos;

PFont fuenteTitulo;
PFont fuenteTexto;
PFont fuenteInicio;

int pantalla = 0;
int tiempoEspera = 15000; 
int marcaTiempo = 0;

float imgY = -500;     
float imgY2 = 500;

float portadaY = -300;    
float anguloDisco = 0;     


float brilloAngulo = 0;  


void setup() {
  size(640, 480); 
  
  // CARGA DE TIPOGRAFÍA
  fuenteTitulo = loadFont("BaskOldFace-48.vlw");
  textFont(fuenteTitulo);
  fuenteTexto = loadFont("FuenteTexto.vlw");
  textFont(fuenteTexto);
  fuenteInicio = loadFont("FuenteInicio.vlw");
  textFont(fuenteInicio);
  
  // CARGA DE IMÁGENES 
  fondo = loadImage("FondoInicio.png");
  fabuloso = loadImage("FabulosoInicio.png");
  
  Rocola = loadImage("Rocola.png");
  Discos = loadImage("DiscosFinal.png");
  CortinaDiscos = loadImage("CortinaDiscos.png");
  
  img1 = loadImage("fabulosos1.jpg");
  img2 = loadImage("fabulosos2.jpg");
  img3 = loadImage("fabulosos3.jpg");
  img4 = loadImage("fabulosos4.jpg");
  img5 = loadImage("fabulosos5.jpg");
  
  DiscoYTA = loadImage("DiscoYTA.png");
  DiscoV5 = loadImage ("DiscoV5.png");
  DiscoLEON = loadImage("DiscoLEON.png");
  DiscoLUZDR = loadImage("DiscoLUZDR.png");
  DiscoLSSYJ = loadImage("DiscoLSSYJ.png");
  
  // INICIALIZO EL TIEMPO
  marcaTiempo = millis(); 
}

void draw() {
  background(0); 

  if (pantalla == 0) {
    mostrarPantallaInicio(); 
    
  } else if (pantalla == 1) { 
    mostrarPantallaYTA(); 
    if (millis() - marcaTiempo > tiempoEspera) {
      pantalla = 2;           
      marcaTiempo = millis(); 
    }
    
  } else if (pantalla == 2) {
    mostrarPantallaV5();
    
    if (millis() - marcaTiempo > tiempoEspera) {
      pantalla = 3;           
      marcaTiempo = millis(); 
    }
    
  } else if (pantalla == 3) {
    mostrarPantallaLeon();
    
    if (millis() - marcaTiempo > tiempoEspera) {
      pantalla = 4;           
      marcaTiempo = millis(); 
    }
    
  } else if (pantalla == 4) {
    mostrarPantallaLaLuzDelRitmo();
    
    if (millis() - marcaTiempo > tiempoEspera) {
      pantalla = 5;           
      marcaTiempo = millis(); 
    }
    
  } else if (pantalla == 5){
    mostrarPantallaLaSalvacionDeSoloYjuan();
    
    if (millis() - marcaTiempo > tiempoEspera) {
      pantalla = 6;           
      marcaTiempo = millis(); 
    } 
    
  } else if (pantalla == 6) {
    mostrarPantallaFinal();
  }
  
}

void mostrarPantallaInicio() {
  image(fondo, 0, 0, width, height); 

  if (imgY2 > -20) { 
    imgY2 -= 5; 
  }
  image(fabuloso, -50, imgY2, 670, 500); 

  // Título 
  textAlign(RIGHT); // [14]
  textFont(fuenteInicio); // [15]
  fill(255); // Color blanco [9]
  textSize(60); // [16]
  text("Los Fabulosos".toUpperCase(), 600, 100); 
  text("Cadillacs".toUpperCase(), 600, 150); 

  // botón comenzar 
  dibujarBotonInicio();
}

void dibujarBotonInicio() {
  fill(103, 152, 156); 
  rect(400, 180, 200, 50, 30);
  fill(255); 
  textFont(fuenteTexto);
  textSize(30);
  text("COMENZAR", 573, 216);
}


// Pantalla 1: Album YO TE AVISE
void mostrarPantallaYTA() {
  background(229, 197, 49);

  // Animación Portada 
  if (portadaY < 50) { 
    portadaY += 5;
  }
  image(img3, 50, portadaY, 180, 180);

  // Año de lanzamiento debajo de la foto
  textAlign(LEFT); 
  fill(0); 
  textSize(22);
  text("Año 1987".toUpperCase(), 100, portadaY + 210); 

  // Animación del disco
  pushMatrix(); 
  translate(140, portadaY + 320); 
  rotate(anguloDisco); 
  imageMode(CENTER); 
  image(DiscoYTA, 0, 0, 450, 350); 
  imageMode(CORNER); 
  popMatrix(); 
  
  anguloDisco += 0.05; 

  // Título y Texto 
  textAlign(LEFT);
  textLeading(10);
  textFont(fuenteTexto);
  textSize(23);
  String biografia = "Yo te avisé!! es el segundo álbum de estudio del grupo musical de Argentina Los Fabulosos Cadillacs, grabado y lanzado en 1987. \n  En este álbum se destacan canciones como «El genio del dub» , «Yo no me sentaría en tu mesa», «Yo te avisé» , «Estoy harto de verte con otros» y el hit «Mi novia se cayó en un pozo ciego».";
  text(biografia, 275, 140, 350, 280); 
  
  textAlign(RIGHT); 
  textFont(fuenteTitulo);
  textSize(50);
  
  // Animación titulo
  brilloAngulo += 0.05;
  float factorBrillo = map(sin(brilloAngulo), -1, 1, 130, 255); 
  fill(factorBrillo, factorBrillo, factorBrillo);
  
  text("YO TE AVISE!!".toUpperCase(), 600, 100); 
  
}



// Pantalla 2: Album VOLUMEN 5
void mostrarPantallaV5() {
  background(93, 154, 158);

  // Animación Portada 
  if (portadaY < 50) { 
    portadaY += 5;
  }
  image(img1, 50, portadaY, 180, 180);

  // Año de lanzamiento debajo de la foto
  textAlign(LEFT); 
  fill(0); 
  textSize(22);
  text("Año 1990".toUpperCase(), 100, portadaY + 210); 

  // Animación del disco
  pushMatrix(); 
  translate(140, portadaY + 320); 
  rotate(anguloDisco); 
  imageMode(CENTER); 
  image(DiscoV5, 0, 0, 450, 350); 
  imageMode(CORNER); 
  popMatrix(); 
  
  anguloDisco += 0.05; 

  // Título y Texto
  
  textAlign(LEFT);
  textLeading(10);
  textFont(fuenteTexto);
  textSize(22);
  String biografia = "Volumen 5 es el quinto álbum de estudio del grupo argentino Los Fabulosos Cadillacs grabado y editado en septiembre de 1990.\n Luego del fracaso de disco anterior, los Cadillacs buscaban reivindicarse en la escena argentina, e hicieron un disco mucho más preparado. De este disco se extraen canciones como: <<Radio Kriminal>> y <<Demasiada Presión>>.";
  text(biografia, 275, 140, 350, 280); 
  
  textAlign(RIGHT); 
  textFont(fuenteTitulo);
  textSize(50);
  
   // Animación titulo
  brilloAngulo += 0.05;
  float factorBrillo = map(sin(brilloAngulo), -1, 1, 130, 255); 
  fill(factorBrillo, factorBrillo, factorBrillo);
  
  text("VOLUMEN 5".toUpperCase(), 550, 100); 
}



// Pantalla 3: Album EL LEON
void mostrarPantallaLeon() {
  background(132, 185, 143);

  // Animación Portada 
  if (portadaY < 50) { 
    portadaY += 5;
  }
  image(img4, 50, portadaY, 180, 180);

  // Año de lanzamiento debajo de la foto
  textAlign(LEFT); 
  fill(0); 
  textSize(22);
  text("Año 1992".toUpperCase(), 100, portadaY + 210); 

  // Animación del disco
  pushMatrix(); 
  translate(140, portadaY + 320); 
  rotate(anguloDisco); 
  imageMode(CENTER); 
  image(DiscoLEON, 0, 0, 450, 350); 
  imageMode(CORNER); 
  popMatrix(); 
  
  anguloDisco += 0.05; 

  // Título y Texto
  textAlign(LEFT);
  textLeading(10);
  textFont(fuenteTexto);
  textSize(25);
  String biografia = "El León es el sexto álbum de estudio del grupo argentino Los Fabulosos Cadillacs grabado y editado en 1992.\n Está considerado el # 21 mejor álbum de la historia del rock argentino en la lista de la revista Rolling Stone.";
  text(biografia, 275, 140, 350, 280); 
  
  textAlign(RIGHT);
  textFont(fuenteTitulo);
  textSize(50);
  
  // Animación titulo
  brilloAngulo += 0.05;
  float factorBrillo = map(sin(brilloAngulo), -1, 1, 130, 255); 
  fill(factorBrillo, factorBrillo, factorBrillo);
  
  text("EL LEÓN".toUpperCase(), 490, 100); 
  
}



// Pantalla 4: Album LA LUZ DEL RITMO
void mostrarPantallaLaLuzDelRitmo() {
  background(184, 73, 18);

  // Animación Portada 
  if (portadaY < 50) { 
    portadaY += 5;
  }
  image(img2, 50, portadaY, 180, 180);

  // Año de lanzamiento debajo de la foto
  textAlign(LEFT); 
  fill(0); 
  textSize(22);
  text("Año 2008".toUpperCase(), 100, portadaY + 210); 

  // Animación del disco
  pushMatrix(); 
  translate(140, portadaY + 320); 
  rotate(anguloDisco); 
  imageMode(CENTER); 
  image(DiscoLUZDR, 0, 0, 450, 350); 
  imageMode(CORNER); 
  popMatrix(); 
  
  anguloDisco += 0.05; 

  // Título y Texto
  textAlign(LEFT);
  textLeading(10);
  textFont(fuenteTexto);
  textSize(16);
  String biografia = "La Luz del Ritmo es el decimoquinto álbum . Tras un paréntesis de siete años en el que algunos de sus miembros se dedicaron a sus propios proyectos, Los Fabulosos Cadillacs se reunieron para lanzar un disco muy esperado que incluye cinco canciones nuevas, seis remakes y dos versiones, todas ellas nuevas. \n\n El sencillo más importante fue la nueva versión de Padre Nuestro, con un tono cumbia muy diferente , y un video que marcó la pauta del nuevo estilo y del nuevo álbum. \n\n El tema principal aparece en el videojuego de fútbol FIFA 10 de EA Sports .";
  text(biografia, 275, 140, 350, 280); 
  
  textAlign(RIGHT);
  textFont(fuenteTitulo);
  textSize(35);
  
  // Animación titulo
  brilloAngulo += 0.05;
  float factorBrillo = map(sin(brilloAngulo), -1, 1, 130, 255); 
  fill(factorBrillo, factorBrillo, factorBrillo);
  
  text("La luz del ritmo".toUpperCase(), 600, 100); 
  
}



// Pantalla 5: Album LA LUZ DEL RITMO
void mostrarPantallaLaSalvacionDeSoloYjuan() {
  background(214, 154, 121);

  // Animación Portada 
  if (portadaY < 50) { 
    portadaY += 5;
  }
  image(img5, 50, portadaY, 180, 180);

  // Año de lanzamiento debajo de la foto
  textAlign(LEFT); 
  fill(0); 
  textSize(22);
  text("Año 2016".toUpperCase(), 100, portadaY + 210); 

  // Animación del disco
  pushMatrix(); 
  translate(140, portadaY + 320); 
  rotate(anguloDisco); 
  imageMode(CENTER);
  image(DiscoLSSYJ, 0, 0, 450, 350); 
  imageMode(CORNER); 
  popMatrix(); 
  
  anguloDisco += 0.05;

  //Título y Texto
  textAlign(LEFT);
  textLeading(10);
  textFont(fuenteTexto);
  textSize(16);
  String biografia = "La salvación de Solo y Juan es el duodécimo álbum de estudio del grupo argentino, lanzado en 2016 por el sello discográfico Columbia. El disco marca el regreso del popular conjunto que, aunque venían realizando algunas presentaciones en los últimos años, no publicaba un disco entero con canciones nuevas desde La marcha del golazo solitario, de 1999. \n\n El álbum se caracteriza por ser una ópera rock que cuenta la historia ficticia de los hermanos Solo y Juan Clementi, hijos de Averno Clementi, el cuidador del faro Artiglio, ubicado en los Acantilados de la Bestia, tal como se pudo ver en una serie de videoclips en blanco y negro que podían conformar parte de una película o cortometraje.";
  text(biografia, 275, 150, 350, 280); 
  
  textAlign(RIGHT); // [18]
  textFont(fuenteTitulo);
  textSize(36);
  
  
  // Animación titulo
  brilloAngulo += 0.05;
  float factorBrillo = map(sin(brilloAngulo), -1, 1, 130, 255); 
  fill(factorBrillo, factorBrillo, factorBrillo);
  
  text("La salvación de".toUpperCase(), 598, 100); 
  textAlign(CENTER);
  text("solo y juan".toUpperCase(), 448, 130); 
  
  
}


// Pantalla 6: Pantalla FINAL
void mostrarPantallaFinal(){
  background (255);
  image (CortinaDiscos, 0,0, width, height);

  if (imgY < -20) { 
    imgY += 5; 
  }
  
  if (imgY2 > 25) {
    imgY2 -= 5;
  }
  image(Rocola, 100, imgY2, 670, 500); 
  image(Discos, -200, imgY, 670, 500);

  // botón para volver al inicio 
  dibujarBotonFinal();
}

void dibujarBotonFinal() {
  fill(103, 152, 156); 
  rect(355, 20, 200, 50, 30); 

  fill(255); 
  textFont(fuenteTexto);
  textSize(22); 
  textAlign(CENTER, CENTER);
  text("VOLVER AL INICIO", 455, 41);
}


// Presiona los botones para dirigirse a ciertas páginas
void mousePressed() {
  if (pantalla == 0) {
    // x=400, y=180, w=200, h=50. X: (inicial | inicial + ancho ) Y: (inicial | inicial + alto)
    if (mouseX > 400 && mouseX < 600 && mouseY > 180 && mouseY < 230) {
      pantalla = 1; 
      marcaTiempo = millis(); 
    }
  } else if (pantalla == 6) {
    // x=355, y=20, w=200, h=50. X: (inicial | inicial + ancho ) Y: (inicial | inicial + alto)
    if (mouseX > 355 && mouseX < 555 && mouseY > 20 && mouseY < 70) {
      pantalla = 0;
      marcaTiempo = millis();
    }
  }
}
