float courtX = 50;     // left edge of court
float courtY = 75;     // top edge 
float courtW = 800;
float courtH = 700;
float centreX;         // middle of the court, left to right

void setup() {
  size(900, 900);
  centreX = courtX + courtW/2;   
}

void draw() {
  background(255);

  stroke(255);                    // white lines, visually aesthetic 
  strokeWeight(3);

  fill(205, 145, 85);             // wood colour
  rect(courtX, courtY, courtW, courtH);           // court floor

  rect(centreX - 100, courtY, 200, 250);          // key, centred

  noFill();                                       // arcs as lines only
  arc(centreX, courtY, 760, 760, 0, PI);          // three point line

   noFill();                                       
  arc(centreX, courtY, centreX , 260, 0, PI); 
     
  

  line(courtX, courtY + courtH, 
       courtX + courtW, courtY + courtH);         // halfway line

  arc(centreX, courtY + courtH, 240, 240, PI, TWO_PI);  // half of the centre circle
}
