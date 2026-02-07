class Player extends ELLIPSE2D
{
   public Player(float _x, float _y, float _w, float _h)
   {
     x = _x;
     y = _y;
     w = _w;
     h = _h;
   }
   public void killPlayer()
   {
      if(int(frameCount/frameRate) > playerData.getInt("highestTimeSurvived"))
      {
        playerData.setInt("highestTimeSurvived", int(frameCount/frameRate));
      }
      saveJSONObject(playerData, "data/saveData.json");
      stop(); 
   }
}
