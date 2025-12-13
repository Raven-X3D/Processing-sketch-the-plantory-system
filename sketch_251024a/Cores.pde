class Core extends Orbiter {
  boolean rotate;
  boolean rotateRight = true;
  int[] info;
  float orbitRadius = 0;
  float size;
  float speed = 0.1;
  float baseSpeed;
  ArrayList<Orbiter> orbitQ = new ArrayList<Orbiter>();
  boolean isClickable = true;
  String category = " ";
  String information = " ";
  
  Core(float x, float y) {
    this.x = x;
    this.y = y;
  }
  
  Core() {
  }
  
  void rotateSpeed(float velocity) {
    speed = velocity;
  }
  
  void create(int[] data) {
    int n = orbitQ.size();
    
    float bonus = baseSpeed += speed;

    for (int i = 0; i < n; i++) {
      Orbiter obj = orbitQ.get(i);

      float angle = radians(((360.0 / n ) * i) + bonus);
      float targetx = this.x + cos(angle) * orbitRadius;
      float targety = this.y + sin(angle) * orbitRadius;
      
      obj.moveTo(targetx, targety);
    }
    
    
    size = data.length;
    //if (size < 5) { size = 5; }
    //if (size > 175) { size = 175; }

    float radius = orbitRadius + size*2 + size*5;
    
    stroke(255,20);
    fill(20,100);
    circle(this.x,this.y,radius);
    noStroke();
    
    fill(75, 1, 80);
    circle(this.x,this.y,size*2);
    
    if (detectClick()) {
      UI coreInfo = new UI(10,height/3,300,300);
      coreInfo.txt = (this.category + "\n\n" + this.information);
      if (cooldown == 0) { 
        UIs.add(coreInfo); 
        cooldown += 20;
      }
    }
  }
  
  void joinQ(Orbiter o) {
    orbitQ.add(o);
    int n = orbitQ.size();

    for (int i = 0; i < n; i++) {
      Orbiter obj = orbitQ.get(i);

      float angle = radians((360.0 / n) * i);
      float targetx = this.x + cos(angle) * orbitRadius;
      float targety = this.y + sin(angle) * orbitRadius;
      
      obj.moveTo(targetx, targety);
    }
  }
  
  
  
  boolean detectClick() {
    float trueX = this.x + Xoffset;
    float trueY = this.y + Yoffset;
    if ((dist(mouseX, mouseY, trueX, trueY)) / zoom < size) {
      if (mousePressed) {
        return true; }
    }
    return false;
  }
}
  

  
    
  
  
