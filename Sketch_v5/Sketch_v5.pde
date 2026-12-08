
float courtX = 50;     // left edge of court
float courtY = 75;     // baseline
float courtW = 800;
float courtH = 700;
float centreX;         // middle of the court


float hoopX;           // set in setup
float hoopY;
float threeRadius = 360;   // distance from hoop to the three point line


float keyW = 200;
float keyH = 250;
float keyX;            // set in setup so its centred
float keyY;


ball[] shots;          // one ball per shot in my data
int ftPlaced = 0;      // how many free throws have been lined up so far


void setup() {
  size(900, 900);

  centreX = courtX + courtW/2;
  hoopX = centreX;
  hoopY = courtY + 40;
  keyX = centreX - keyW/2;
  keyY = courtY;



  shots = new ball[types.length];              // one slot per shot (163)

  // 1. free throws first: they line up in rows on the free-throw line
  for (int i = 0; i < types.length; i++) {
    if (types[i].equals("FT")) {
      shots[i] = new ball(types[i], points[i], dates[i]);
    }
  }

  // 2. every other shot random spot in its zone, avoiding balls already placed
  for (int i = 0; i < types.length; i++) {
    if (!types[i].equals("FT")) {
      shots[i] = new ball(types[i], points[i], dates[i]);

      int tries = 0;
      while (overlapsAny(i) && tries < 1000) {
        shots[i].placeOnCourt();               // try a new spot in the same zone
        tries++;
      }
    }
  }

  println("Loaded " + shots.length + " shots");
}


void draw() {
  background(255);

  noStroke();
  fill(205, 145, 85);
  rect(courtX, courtY, courtW, courtH);

  stroke(255);
  strokeWeight(3);
  noFill();

  rect(keyX, keyY, keyW, keyH);                                    // key
  arc(keyX + keyW/2, keyY + keyH, keyW, keyW, 0, PI);              // free-throw arc
  arc(hoopX, hoopY, threeRadius*2, threeRadius*2, 0, PI);          // three-point arc
  line(hoopX - threeRadius, courtY, hoopX - threeRadius, hoopY);   // left corner line
  line(hoopX + threeRadius, courtY, hoopX + threeRadius, hoopY);   // right corner line
  line(courtX, courtY + courtH, courtX + courtW, courtY + courtH); // halfway line
  arc(centreX, courtY + courtH, 240, 240, PI, TWO_PI);             // half centre circle

  pushStyle();
  stroke(255);
  strokeWeight(4);
  line(hoopX - 45, hoopY - 18, hoopX + 45, hoopY - 18);            // backboard
  noFill();
  stroke(255, 90, 0);
  strokeWeight(3);
  circle(hoopX, hoopY, 24);                                        // rim
  popStyle();

  for (int i = 0; i < shots.length; i++) {
    shots[i].display();
  }

  for (int i = 0; i < shots.length; i++) {
    if (shots[i].isMouseOver()) {
      shots[i].showInfo();
    }
  }
}


boolean overlapsAny(int i) {
  for (int j = 0; j < shots.length; j++) {
    if (j != i && shots[j] != null && shots[i].overlaps(shots[j])) {
      return true;
    }
  }
  return false;
}
