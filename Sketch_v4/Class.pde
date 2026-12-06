// One ball = one shot I made. Each ball knows its shot type,
// works out its own colour, speed and position, and draws itself.
class ball {

  float x;           // position on x axis
  float y;           // position on y axis
  float speed;       // faster for 3s, slower for 2s (for animation later)
  String type;       // type of shot, e.g. "DUNK", "CORNER", "FT"
  color ballColour;  // decided by points
  int points;        // 1 = free throw, 2 = two, 3 = three


  // CONSTRUCTOR: runs once when each new ball is made
  ball(String t, int v) {
    type = t;
    points = v;

    // speed and colour depend on how many points the shot was worth
    if (points == 3) {
      speed = 3.0;
      ballColour = color(216, 9, 16);     // red for threes
    } else if (points == 2) {
      speed = 1.5;
      ballColour = color(30, 70, 200);    // blue for twos
    } else {
      speed = 1.0;
      ballColour = color(255, 255, 255);  // white for free throws
    }

    placeOnCourt();   // position comes from the shot type
  }


  // DISPLAY: the ball draws itself without changing anyone else's colours
  void display() {
    pushStyle();
    stroke(0);
    strokeWeight(1);
    fill(ballColour);
    circle(x, y, 15);
    popStyle();
  }


  // PLACE ON COURT: the shot type decides the zone,
  // and the ball gets a random spot inside that zone
  void placeOnCourt() {
    float angle;      // direction from the hoop (0 = right, HALF_PI = down, PI = left)
    float distance;   // how far from the hoop

    // free throws: spread inside the free-throw circle so they don't all overlap
    if (type.equals("FT")) {
      angle = random(0, PI);
      distance = random(10, 90);
      x = hoopX + distance * cos(angle);
      y = (keyY + keyH) + distance * sin(angle);
      return;
    }

    // corner threes: the strip between the corner line and the sideline
    if (type.equals("CORNER")) {
      if (random(1) < 0.5) {
        x = random(courtX + 10, hoopX - threeRadius - 10);            // left corner
      } else {
        x = random(hoopX + threeRadius + 10, courtX + courtW - 10);   // right corner
      }
      y = random(courtY + 10, hoopY + 40);
      return;
    }

    // every other type: pick an angle and distance from the hoop
    if (type.equals("LAYUP") || type.equals("DUNK") || type.equals("PUTBACK") || type.equals("TIPIN")) {
      angle = random(0.3, PI - 0.3);                     // right at the rim
      distance = random(20, 70);
    } else if (type.equals("FLOAT") || type.equals("HOOK")) {
      angle = random(0.5, PI - 0.5);                     // in the paint
      distance = random(70, 150);
    } else if (type.equals("WING")) {
      if (random(1) < 0.5) {
        angle = random(PI/4 - 0.25, PI/4 + 0.25);         // right wing
      } else {
        angle = random(3*PI/4 - 0.25, 3*PI/4 + 0.25);     // left wing
      }
      distance = random(threeRadius + 20, threeRadius + 70);
    } else if (type.equals("THREE") || points == 3) {
      angle = random(HALF_PI - 0.4, HALF_PI + 0.4);       // top of the arc
      distance = random(threeRadius + 20, threeRadius + 90);
    } else {
      angle = random(0.2, PI - 0.2);                     // JUMPER and OTHER: mid-range
      distance = random(160, threeRadius - 25);
    }

    x = hoopX + distance * cos(angle);
    y = hoopY + distance * sin(angle);

    // keep every ball on the court
    x = constrain(x, courtX + 8, courtX + courtW - 8);
    y = constrain(y, courtY + 8, courtY + courtH - 8);
  }
}
