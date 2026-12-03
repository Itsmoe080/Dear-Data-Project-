class ball {

  float x;          // x position of the ball
  float y;          // y position of the ball
  float speed;      // speed of ball (Slower when closer, faster when further)
  String type;      // " Type of Shot "
  color ballColour; // decided based on types
  int points;
  
  
  ball(float p, float s, color c, int v, float o) {


    x = p;
    ballColour = c;
    speed = s;
    points = v;
    y = o;

    if (type.equals("THREE")  || type.equals("CORNER")  || type.equals("WING")) {
      speed = 3.0;
    } else { 
     
      speed = 1.5;
      
  }
  
  if (points == 3 ){
      
      ballColour = color(216,9,16);
      
  } else if (points == 2) {
   
    ballColour = color(5,53,240);
  
  } else {
    
    ballColour = color(0,180,28);
  }



  }
}
