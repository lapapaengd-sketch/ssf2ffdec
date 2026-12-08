package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol165")]
   public dynamic class chibi_nair_proj extends MovieClip
   {
      
      public var stance:MovieClip;
      
      public function chibi_nair_proj()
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

