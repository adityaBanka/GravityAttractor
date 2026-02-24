class Object
{
  PVector pos = new PVector(0, 0);
  PVector vel = new PVector(0, 0);
  PVector acc = new PVector(0 ,0);
  int radius;
  int  mass;

  Object()
  {
    radius = (int)random(5, 20);
    mass = radius;
    pos.x = random(radius, width-radius);
    //pos.x = mass*30;
    pos.y = random(radius, height-radius);
    //pos.y = height/2;
  }

  void update()
  {
    vel.add(acc);
    vel.limit(4.5);
    pos.add(vel);
    posCheck();
    show();
  }
  void posCheck()
  {
    if (pos.x<radius)  //leftWall
    {
      //pos.x = pos.x + wide + radius;
      pos.x = radius;
      vel.x = -vel.x;
    }
    if (pos.x>width-radius)  //rightWall
    {
      //pos.x = pos.x - wide - radius;
      pos.x = width - radius;
      vel.x = -vel.x;
    }
    if (pos.y<radius)  //topWall
    {
      //pos.y = pos.y + high + radius;
      pos.y = radius;
      vel.y = -vel.y;
    }
    if (pos.y>height - radius)  //bottomWall
    {
      //pos.y = pos.y - high - radius;
      pos.y = height - radius;
      vel.y = -vel.y;
    }
  }  
  void show()
  {
    circle(pos.x, pos.y, radius);
  }
}
