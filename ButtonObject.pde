class ButtonObject
{
   private String buttonText;
   private float x, y, w, h;
   public ButtonObject(String _buttonText, float _x, float _y, float _w, float _h)
   {
      x = _x;
      y = _y;
      w = _w;
      h = _h;
      buttonText = _buttonText;
   }
   void drawButton()
   {
      fill(255);
      rect(x, y, w, h);
      fill(0);
      text(buttonText, x, y, w, h);
   }
   boolean checkIfPossibleClick()
   {
     float mouseXOffset = mouseX - screenCentreOffsetX;
     float mouseYOffset = mouseY - screenCentreOffsetY;
     return (COLLISION.checkForCollisions(mouseXOffset, mouseYOffset, 1, 1, x, y, w, h));
   }
}
