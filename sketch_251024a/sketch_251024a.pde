boolean init = false;
int cooldown = 0;
int count = 0;

ArrayList<String> categoryQ = new ArrayList<>();
ArrayList<Core> cores = new ArrayList<Core>();
ArrayList<Object> objects = new ArrayList<Object>();
ArrayList<UI> UIs = new ArrayList<UI>();

//example data structure
int[] data1 ={1,2,3,4,5,6,7,8,9,1,2,3,4,5,6,7,8,9,0,1,2,33,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,5};
int[] data2 = {1,2,3,4,3,3,4,4,4,4,4,4,4,4,4,4};


int Xoffset = 0;
int Yoffset = 0;
float zoom = 1;

// forced objects
Core C1;
Object O1;
Crd coordinate = new Crd(0,0);
UI U = new UI(10,500,200,90);

void setup() {
  //textSize(30);
  text("LOADING",0,0);
  spawnObjects();
  fill(255);
  noStroke();
  background(20,90);
  fullScreen();
  startUp();
}

void draw() {
  if (cooldown > 0) { cooldown--; }
  pushMatrix();
  translate(Xoffset,Yoffset);                           //movement
  translate(width/2 - Xoffset, height/2 - Yoffset);     //scale
  scale(zoom);
  translate(-width/2 + Xoffset, -height/2 + Yoffset);

  pass();

  if (init) {
    background(20);
    C1.create(data1);
    C1.category = "ADVERTISMENTS";
    C1.information = "This core shows all of the categories of all advertisments";
    
    for ( Core C : cores) { C.create(data2); }
    for ( Object O : objects) { O.display(); }
    
  }
  popMatrix();
  
  if (init) {
    
    for (int i = UIs.size() - 1; i >= 0; i--) {
      UI u = UIs.get(i);
      u.displayTextBox();
      if (u.detectClick()) {
        UIs.remove(i);
      }
    }
    //U.txt = str(cooldown) + str(count);
    //U.displayTextBox();
    //if (U.detectClick()) {
    //  U = null; 
    //}
  }
}


void keyPressed() {
  if (key == '=') { zoom += 0.1;
    if (zoom > 30) { zoom -= 0.1; }
  }
  
  if (key == '-') { zoom -= 0.1;
    if (zoom < 0.1) { zoom += 0.1; }
  }
  
  if (keyCode == UP) { Yoffset += 10 / zoom; }
  if (keyCode == DOWN) { Yoffset -= 10 / zoom; }
  if (keyCode == LEFT) { Xoffset += 10 / zoom; }
  if (keyCode == RIGHT) { Xoffset -= 10 / zoom; }
  
}
  
