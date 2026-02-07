class Bullet
{
   public float x, y, w, h, vX, vY;
   private float hitboxModifier = 0.8f;
   public Bullet(float _x, float _y, float _w, float _h)
   {
     x = _x;
     y = _y;
     w = _w;
     h = _h;
     vX = 0;
     vY = 0;
   }
   void drawBullet()
   {
      ellipse(x, y, w, h); 
   }
   void bulletVelocity()
   {
       x += vX;
       y += vY;
   }
   void playerCollision(Player plr)
   {
      if(COLLISION.checkForCollisions(x, y, w, h, plr.x, plr.y, plr.w * hitboxModifier, plr.h * hitboxModifier))
      { 
         plr.killPlayer();
      } 
   }
}
