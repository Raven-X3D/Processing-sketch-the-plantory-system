class Object extends Orbiter {
  
  String category, information, extra;
  color c1 = color(0,255,255);
  int size = 20;
  boolean isClickable = true;
  
  
  Object(String category, String information) {
    this.category = category;
    this.information = information;
  }
  
  void display(int x, int y) {
    rect(x-(size/2),y-(size/2),size,size);
  }
  
  void display() {
    fill(c1);
    rect(this.x-(size/2),this.y-(size/2),size,size);
    if (isClickable) { displayInformation(category, information, extra, this.x, this.y, this.size); }
  } 
}

void displayInformation(String category, String information, String extra, float xPos, float yPos, int size) {
  if (cooldown == 0) {
    float tl = (xPos-(size/2)+Xoffset);          // top left
    float tr = (xPos-(size/2)+Xoffset + size);    // top right
    float bl = (yPos-(size/2)+Yoffset) ;
    float br = (yPos-(size/2)+Yoffset + size); 
    
    //rect (tl,tr,bl,br);
    
    if (mouseX > tl && mouseX < tr &&
    mouseY > bl && mouseY < br &&
    mousePressed) { 
      UI Info = new UI(10,height/3,300,300);
      String text = category + "\n\n" + information + "\n\n" + extra;
      Info.txt = text;
      UIs.add(Info);
      cooldown += 20; //this is to prevent many objects being placed as a result of this being called every frame
  
    }
  }
}


class Orbiter {
  float x, y;

  void moveTo(float x, float y) {
    this.x = x;
    this.y = y;
  }
}


class Crd extends Orbiter {
  float x, y;
  
  Crd(float x, float y) {
    this.x = x;
    this.y = y;
  }
}
