int textBoxWidth = 600;
int textBoxHeight = 500;
String text = "Press = to zoom in\nPress - to zoom out\nUse the arrow keys to move around\nClick on anything to see more information\n\nThis is a visualisation of how many ads were shown to me with the intent of seeing if my adblocking has worked as intended.\n\nWhat counts as an ad? advertisments, billboards, targeted notifications and emails, etc\n\nClick the green box to continue";
import java.util.Iterator;

void startUp() {
  int textBoxX = (width/2)-(textBoxWidth/2);
  
  rect(textBoxX, 100, textBoxWidth, textBoxHeight);
  textSize(30);
  fill(1);
  text(text, textBoxX+5, 105, textBoxWidth-10, textBoxHeight-10);
}


void pass() {
  int tBWright = (width/2)+(textBoxWidth/2);
  fill(0,255,0);
  rect(tBWright, 100, 20, 20);
  
  if (mouseX > tBWright && mouseX < tBWright + 20 &&
    mouseY > 100 && mouseY < 120 &&
    mousePressed) { 
    init = true;
  }
}

void spawnObjects() {
  
  C1 = new Core(width/2,height/2);
  C1.orbitRadius = 500;
  C1.create(data1);
  
  spawnCoresFromJSON();
  populateObjectsToCores();
}


// IMPORTANT
// I HAVE NOT CREATED THE CODE BELOW THIS SECTION, IT WAS MOSTLY MADE BY CHATGPT WITH ME EDITING THE ERRORS TO MAKE IT WORK
// I HAVENT LEARNED HOW TO USE JSON OBJECTS IN PROCESSING YET SO I WILL EDIT IT IN THE FUTURE TO FIX IT
// NO OTHER CODE WAS CREATED USING CHATGPT


void spawnCoresFromJSON() {
  JSONObject adsJSON = loadJSONObject("Data.json"); 
  JSONObject advertisments = adsJSON.getJSONObject("advertisments");
  if (advertisments == null) return;

  // Iterate top-level categories
  Iterator<?> catIter = advertisments.keyIterator();
  while (catIter.hasNext()) {
    String cat = catIter.next().toString();   // top-level category name

    // Create a Core for this category
    Core C = new Core();
    C.category = cat;     // store the category name in Core
    cores.add(C);         // add to global cores list

    // Optionally, make it orbit the main core (C1)
    C1.joinQ(C);
  }
}

void populateObjectsToCores() {
  JSONObject adsJSON = loadJSONObject("Data.json"); 
  JSONObject advertisments = adsJSON.getJSONObject("advertisments"); 
  if (advertisments == null) return;

  for (int i = 0; i < cores.size(); i++) {
    Core categoryCore = cores.get(i);
    String catName = categoryCore.category;

    JSONArray adArray = advertisments.getJSONArray(catName);
    if (adArray == null) continue;

    // Adjust the core's orbit radius dynamically based on number of objects
    categoryCore.orbitRadius = adArray.size() * 7 ; // tweak multiplier as needed

    for (int j = 0; j < adArray.size(); j++) {
      JSONObject ad = adArray.getJSONObject(j);
      String info  = ad.hasKey("information") ? ad.getString("information") : " ";
      String extra = ad.hasKey("extra")       ? ad.getString("extra")       : " ";

      Object obj = new Object(catName, info);
      obj.extra = extra;

      objects.add(obj);                 // global list
      categoryCore.joinQ(obj);          // add to core's orbit queue
    }

    // Immediately update positions for all objects in this core
    categoryCore.create(new int[0]);   // passes an empty array since we just want positions updated
    categoryCore.speed += 0.2;
  }
}
