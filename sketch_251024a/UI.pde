class UI {
  float x, y, sizeX, sizeY;
  color c1 = color(255,255,255,225);
  color c2 = color(0,0,0);
  float padding = 5;
  String txt = "Something should be here";
  int tSize = 20;
  boolean closable = false;
  float redX, redY;
  
  UI(float x, float y, float sizeX, float sizeY) {
    this.x = x;
    this.y = y;
    this.sizeX = sizeX;
    this.sizeY = sizeY;
  }
  
  void displayTextBox() {
    closable = true;
    stroke(1);
    fill(c1);
    rect(x,y,sizeX,sizeY);
    fill(c2);
    textSize(tSize);
    text(txt,x+padding,y+padding,sizeX-(padding*2),sizeY-(padding*2));
    
    fill(255,0,0);
    if (this.x < width/2) {redX = this.x+sizeX; redY = this.y; }
    else if (this.x > width/2) {redX = this.x-tSize; redY = this.y;}
    
    rect(redX,redY,tSize,tSize);                       // red box
    noStroke();
  }
  
  void display() {
    stroke(1);
    fill(c1);
    rect(x,y,sizeX,sizeY);
    noStroke();
  }
  
  boolean detectClick() {
    if (mouseX > redX && mouseX < redX + tSize &&
    mouseY > redY && mouseY < redY + tSize &&
    mousePressed) { 
      rect(mouseX, mouseY, tSize, tSize);
      return true; }
    return false;
  }
}
