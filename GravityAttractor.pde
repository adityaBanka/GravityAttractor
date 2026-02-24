int num = 100;
float constant = 1;
Object[] ball;
float maxd = 0;
void setup()
{
  size(800, 800);
  //fullScreen();

  ball = new Object[num];
  for (int i = 0; i<num; i++)
  {
    ball[i] = new Object();
  }
  background(0);
}
void draw()
{
  background(0);
  stroke(255);
  noFill();
  float lmaxd = 0;
  for (int i = 0; i<num; i++)
  {
    ball[i].acc.setMag(0);
    for (int j = 0; j<num; j++)
    {
      if (i==j)
        continue;
        
      float dis = dist(ball[j].pos.x, ball[j].pos.y, ball[i].pos.x, ball[i].pos.y);
      if(dis>lmaxd)
      lmaxd = dis;
      if(dis>maxd)
      maxd = dis;
      if (dis>(ball[i].radius+ball[j].radius)) //not colliding
      {
        float acc = (ball[j].mass)/(dis*dis);
        acc = acc * constant;
        PVector value = new PVector();
        value.x = ball[j].pos.x - ball[i].pos.x;
        value.y = ball[j].pos.y - ball[i].pos.y;
        value.setMag(acc);
        ball[i].acc.add(value);
      }
    }
    ball[i].update();
    println(maxd +" "+ lmaxd);
  }
}
