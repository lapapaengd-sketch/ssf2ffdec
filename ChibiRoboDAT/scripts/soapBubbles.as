package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol288")]
   public dynamic class soapBubbles extends MovieClip
   {
      
      public var loop:*;
      
      public function soapBubbles()
      {
         super();
         addFrameScript(0,this.frame1,48,this.frame49);
      }
      
      internal function frame1() : *
      {
         this.loop = false;
      }
      
      internal function frame49() : *
      {
         stop();
         parent.removeChild(this);
      }
   }
}

