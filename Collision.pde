final static class COLLISION
{
    final static boolean checkForCollisions(float firstX, float firstY, float firstW, float firstH, float secondX, float secondY, float secondW, float secondH){  
      //Operations to compensate for centered objects and coordinates
      firstX -= firstW/2;
      firstX += screenCentreOffsetX;
      firstY -= firstH/2;
      firstY += screenCentreOffsetY;

      secondX -= secondW/2;
      secondX += screenCentreOffsetX;
      secondY -= secondH/2;
      secondY += screenCentreOffsetY;
      
      return (firstX + firstW > secondX) && (firstX < secondX + secondW) && (firstY + firstH > secondY) && (firstY < secondY + secondH);
    }
}
