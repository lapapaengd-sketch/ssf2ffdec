package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol212")]
   public dynamic class chibi_fsmash_proj extends MovieClip
   {
      
      public var stance:MovieClip;
      
      public function chibi_fsmash_proj()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

