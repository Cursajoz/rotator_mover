class Rotator
{
   public ELLIPSE2D objectToRotateAround;
   public float w, h;
   public float incrementer = 0;
   
   public float xCoord, yCoord;
   
   public Rotator(ELLIPSE2D _obj, float _w, float _h)
   {
     objectToRotateAround = _obj;
     w = _w;
     h = _h;
   } 
   public void createRotatorAndRotate()
   {
      float rotatorX = objectToRotateAround.x;
      float rotatorY = objectToRotateAround.y;
      
      float rotatorW = objectToRotateAround.w;
      float rotatorH = objectToRotateAround.h;
      
      xCoord = rotatorW * cos(incrementer) + rotatorX;
      yCoord = rotatorH * sin(incrementer) + rotatorY;
      
      ellipse(xCoord,  yCoord, w, h);
   }
}
