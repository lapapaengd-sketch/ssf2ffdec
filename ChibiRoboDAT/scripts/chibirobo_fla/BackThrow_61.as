package chibirobo_fla
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.globalization.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.sensors.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol925")]
   public dynamic class BackThrow_61 extends MovieClip
   {
      
      public var attackBox:MovieClip;
      
      public var hitBox:MovieClip;
      
      public var hitBox2:MovieClip;
      
      public var hitBox3:MovieClip;
      
      public var touchBox:MovieClip;
      
      public var self:ChibiExt;
      
      public function BackThrow_61()
      {
         super();
         addFrameScript(0,this.frame1,13,this.frame14,21,this.frame22);
      }
      
      internal function frame1() : *
      {
         this.self = SSF2API.getCharacter(this) as ChibiExt;
         if(Boolean(this.self) && SSF2API.isReady())
         {
            this.self.swapDepthsWithGrabbedOpponent(true);
         }
      }
      
      internal function frame14() : *
      {
         SSF2API.getCamera().shake(16);
         this.self.attachEffect("global_dust_cloud",{"x":this.self.flipX(-75)});
      }
      
      internal function frame22() : *
      {
         this.self.endAttack();
      }
   }
}

