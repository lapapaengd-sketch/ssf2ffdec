package chibirobo_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol107")]
   public dynamic class ChargeSpark_33 extends MovieClip
   {
      
      public function ChargeSpark_33()
      {
         super();
         addFrameScript(4,this.frame5);
      }
      
      internal function frame5() : *
      {
         stop();
         parent.removeChild(this);
      }
   }
}

