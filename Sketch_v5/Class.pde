// One ball = one shot someone made.
// Each ball stores its own data (type, points, date),
// works out its colour, speed and position, and draws the ball.
class ball {

  float x;           // position on x axis
  float y;           // position on y axis
  
  String type;       // type of shot, e.g. "DUNK", "CORNER", "FT"
  int points;        // 1 = free throw, 2 = two, 3 = three
  String date;       // the day i saw this shot, e.g. "2026-10-28"
  color ballColour;  // decided by points
  float size = 13;   // diameter of the ball on screen


  ball(String t, int v, String d) {
    type = t;
    points = v;
    date = d;

    if (points == 3) {
      
      ballColour = color(216, 9, 16);     // red for threes
    } else if (points == 2) {
      
      ballColour = color(30, 70, 200);    // blue for twos
    } else {
      
      ballColour = color(255, 255, 255);  // white for free throws
    }

    placeOnCourt();   // position comes from the shot type
  }


  void display() {
    pushStyle();                // keep my colours to myself
    stroke(0);
    strokeWeight(1);
    fill(ballColour);
    circle(x, y, size);
    popStyle();
  }


  boolean overlaps(ball other) {
    return dist(x, y, other.x, other.y) < size + 2;   // +2 leaves a small gap
  }


  boolean isMouseOver() {
    return dist(mouseX, mouseY, x, y) < size / 2;
  }


  void showInfo() {
    pushStyle();
    String label = type + "  |  " + points + " pt  |  " + date;
    textSize(14);
    float w = textWidth(label) + 16;
    fill(0, 200);                        // dark see through box
    noStroke();
    rect(mouseX + 12, mouseY - 30, w, 24, 6);
    fill(255);
    textAlign(LEFT, CENTER);
    text(label, mouseX + 20, mouseY - 18);
    popStyle();
  }


  void placeOnCourt() {
    float angle;      // direction from the hoop (0 = right, HALF_PI = down, PI = left)
    float distance;   // how far from the hoop

    if (type.equals("FT")) {
      float spacing = size + 2;                        // ball width plus a small gap
      int perRow = int((keyW - 10) / spacing);         // how many fit across the key (12)
      int col = ftPlaced % perRow;                     // position along the row
      int row = ftPlaced / perRow;                     // which row: 0 = on the line
      x = keyX + (keyW - perRow * spacing) / 2 + spacing / 2 + col * spacing;
      y = (keyY + keyH) + row * spacing;               // row 0 on the line, the rest behind it
      ftPlaced++;                                      // next free throw takes the next spot
      return;
    }

    if (type.equals("CORNER")) {
      y = random(courtY + size/2 + 3, hoopY + 150);
      float dy = y - hoopY;
      float edge = threeRadius;                        // straight corner line
      if (dy > 0) {
        edge = sqrt(threeRadius*threeRadius - dy*dy);  // where the arc is at this height
      }
      float inner = hoopX - edge - size/2 - 4;         // just outside the line (left side)
      if (random(1) < 0.5) {
        x = random(courtX + size/2 + 3, inner);                    // left corner
      } else {
        x = random(2*hoopX - inner, courtX + courtW - size/2 - 3); // right corner (mirror)
      }
      return;
    }

    if (type.equals("LAYUP") || type.equals("DUNK") || type.equals("PUTBACK") || type.equals("TIPIN")) {
      angle = random(0.15, PI - 0.15);                   // around the rim
      distance = random(22, 130);
    } else if (type.equals("FLOAT") || type.equals("HOOK")) {
      angle = random(0.4, PI - 0.4);                     // just beyond the rim area
      distance = random(110, 200);
    } else if (type.equals("WING")) {
      if (random(1) < 0.5) {
        angle = random(PI/4 - 0.3, PI/4 + 0.3);           // right wing
      } else {
        angle = random(3*PI/4 - 0.3, 3*PI/4 + 0.3);       // left wing
      }
      distance = random(threeRadius + 15, threeRadius + 90);
    } else if (type.equals("THREE") || points == 3) {
      angle = random(HALF_PI - 0.45, HALF_PI + 0.45);     // top of the arc
      distance = random(threeRadius + 15, threeRadius + 110);
    } else {
      angle = random(0.2, PI - 0.2);                     // JUMPER and OTHER: mid-range
      distance = random(170, threeRadius - 20);
    }

    x = hoopX + distance * cos(angle);
    y = hoopY + distance * sin(angle);

    x = constrain(x, courtX + 8, courtX + courtW - 8);
    y = constrain(y, courtY + 8, courtY + courtH - 8);
  }
}
