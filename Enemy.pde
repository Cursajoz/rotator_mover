class Enemy extends RECT2D
{
   public Bullet enemyBullet;
   private boolean bulletFired;
   private float hitboxModifier = 0.8f;
   public Enemy(float _x, float _y, float _w, float _h)
   {
     x = _x;
     y = _y;
     w = _w;
     h = _h;
     bulletFired = false;
     enemyBullet = new Bullet(x, y, 5, 5);
     ellipse(x, y, w, h);
   }
   public void fireBullet(Player plr, float speed)
   {
     float distX = plr.x - x;
     float distY = plr.y - y;
     float[] velocityComponents = normalizeVector(distX, distY);
     
     //println(velocityComponents);
     if(!bulletFired)
     {
       enemyBullet.vX = speed * velocityComponents[0];
       enemyBullet.vY = speed * velocityComponents[1];
       bulletFired = true;
     }
     enemyBullet.drawBullet();
     //bullets.add(enemyBullet);
   }
   public void resetBullets(int frequency)
   {
      if(frameCount % frequency == 0)
      {
         enemyBullet = new Bullet(x, y, 5, 5);
         bulletFired = false;
      } 
   }
   public void registerPlayerCollision(Player plr)
   {
      if(COLLISION.checkForCollisions(x, y, w * hitboxModifier, h * hitboxModifier, plr.x, plr.y, plr.w, plr.h))
      {
        plr.killPlayer();
      }
   }
}
