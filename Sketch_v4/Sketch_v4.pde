// ---------- COURT MEASUREMENTS ----------
float courtX = 50;     // left edge of court
float courtY = 75;     // top edge (baseline)
float courtW = 800;
float courtH = 700;
float centreX;         // middle of the court, left to right (set in setup)

// ---------- HOOP ----------
float hoopX;           // set in setup, AFTER centreX is known
float hoopY;
float threeRadius = 360;   // distance from hoop to the three-point line

// ---------- KEY ----------
float keyW = 200;
float keyH = 250;
float keyX;            // set in setup so it's centred
float keyY;

// ---------- BALLS ----------
ball[] testBalls = new ball[8];


void setup() {
  size(900, 900);

  centreX = courtX + courtW/2;
  hoopX = centreX;
  hoopY = courtY + 40;
  keyX = centreX - keyW/2;
  keyY = courtY;

  // balls are created LAST, because placeOnCourt() needs the hoop and key positions
  randomSeed(1);   // same layout every run
  testBalls[0] = new ball("DUNK", 2);
  testBalls[1] = new ball("FLOAT", 2);
  testBalls[2] = new ball("JUMPER", 2);
  testBalls[3] = new ball("FT", 1);
  testBalls[4] = new ball("CORNER", 3);
  testBalls[5] = new ball("WING", 3);
  testBalls[6] = new ball("THREE", 3);
  testBalls[7] = new ball("LAYUP", 2);
}


void draw() {
  background(255);

  // ----- floor -----
  noStroke();
  fill(205, 145, 85);
  rect(courtX, courtY, courtW, courtH);

  // ----- court lines: all white -----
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

  // ----- hoop -----
  pushStyle();
  stroke(255);
  strokeWeight(4);
  line(hoopX - 45, hoopY - 18, hoopX + 45, hoopY - 18);            // backboard
  noFill();
  stroke(255, 90, 0);
  strokeWeight(3);
  circle(hoopX, hoopY, 24);                                        // rim
  popStyle();

  // ----- balls: always last so they sit on top -----
  for (int i = 0; i < testBalls.length; i++) {
    testBalls[i].display();
  }
}
