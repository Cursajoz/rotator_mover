Player mainPlayer = new Player(0, 0, 50, 50);
Rotator mainRotator;
Enemy[] enemies = new Enemy[20];

ButtonObject playButton;
ButtonObject incrementButton;
ButtonObject decrementButton;
static float screenCentreOffsetX;
static float screenCentreOffsetY;

boolean gameStarted = false;

JSONObject playerData;

int bulletSpeed = 1;
float[] normalizeVector(float _x, float _y)
{
   float magnitude = sqrt((_x * _x) + (_y * _y));
   float normalX = _x/magnitude;
   float normalY = _y/magnitude;
   return new float[] {normalX, normalY};
}

void setup()
{
   size(800, 600); 
   ellipseMode(CENTER);
   rectMode(CENTER);
   frameRate(60);
   textSize(50);
   textAlign(CENTER);
   screenCentreOffsetX = width/2;
   screenCentreOffsetY = height/2;
   playerData = loadJSONObject("data/saveData.json");
   mainRotator = new Rotator(mainPlayer, 20, 20);
   float xLimit = 50;
   float yLimit = 50;
   for(int i = 0; i < enemies.length; i++)
   {
      float chosenX = random(-screenCentreOffsetX, screenCentreOffsetX);
      float chosenY = random(-screenCentreOffsetY, screenCentreOffsetY);
      float xDistance = (chosenX + mainPlayer.x) * (chosenX + mainPlayer.x);
      float yDistance = (chosenY + mainPlayer.y) * (chosenY + mainPlayer.y);
      while(xDistance < xLimit * xLimit)
      {
          chosenX = random(-width/2, width/2);
          xDistance = (chosenX + mainPlayer.x) * (chosenX + mainPlayer.x);
      }
      while(yDistance < yLimit * yLimit)
      {
          chosenY = random(-height/2, height/2);
          yDistance = (chosenY + mainPlayer.y) * (chosenY + mainPlayer.y);
      }
      enemies[i] = new Enemy(chosenX, chosenY, 20, 20);
   }
   strokeWeight(5);
   
   playButton = new ButtonObject("Play", 0, 0, 100, 50);
   incrementButton = new ButtonObject("+", -40, 150, 50, 50);
   decrementButton = new ButtonObject("-", 40, 150, 50, 50);
}
void draw()
{
   translate(screenCentreOffsetX, screenCentreOffsetY);
   background(255);
   if(playButton != null)
   {
     playButton.drawButton();
     incrementButton.drawButton();
     decrementButton.drawButton();
     text("Bullet Speed: " + bulletSpeed, 0, 100);
   }
   if(gameStarted)
   {
      gameLoop(); 
   }
}
void gameLoop()
{
   textSize(50);
   fill(0, 255, 255);
   mainPlayer.createEllipse();
   fill(200, 0, 0);
   for(Enemy en : enemies)
   {
      en.createRect();
      // Start after 4 seconds
      if(frameCount > frameRate * 4)
      {
        en.fireBullet(mainPlayer, bulletSpeed);
      }
      
      en.enemyBullet.bulletVelocity();
      en.enemyBullet.playerCollision(mainPlayer);
      int speedConstant = floor(2477 * pow(0.35, bulletSpeed));
      if(bulletSpeed > 7)
      {
         speedConstant++;
      }
      en.resetBullets(speedConstant * bulletSpeed);
      en.registerPlayerCollision(mainPlayer);
   }
   fill(255, 0, 0);
   mainRotator.createRotatorAndRotate();
   mainRotator.incrementer += 0.1f * abs(bulletSpeed);
   fill(105);
   rect(0, -200, 220, 75);
   fill(0);
   textSize(25);
   text("Time Spent Alive: " + int(frameCount/frameRate), 0, -200);
   //println(playerData.getInt("highestTimeSurvived"));
   text("HighScore: " + playerData.getInt("highestTimeSurvived"), 0, -180);
}
void keyPressed()
{
   boolean outOfBounds = (mainRotator.xCoord > width/2 || mainRotator.xCoord < -width/2)
   || (mainRotator.yCoord > height/2 || mainRotator.yCoord < -height/2);
   if(keyCode == ENTER && !outOfBounds)
   {
     mainPlayer.x = mainRotator.xCoord;
     mainPlayer.y = mainRotator.yCoord;
   }
}
void mousePressed()
{
   if(playButton != null && playButton.checkIfPossibleClick() && bulletSpeed != 0)
   {
      gameStarted = true;
      playButton = null;
      incrementButton = null;
      decrementButton = null;
   }
   if(incrementButton != null && incrementButton.checkIfPossibleClick())
   {
      bulletSpeed++;
   }
   if(decrementButton != null && decrementButton.checkIfPossibleClick())
   {
      bulletSpeed--;
   } 
}
