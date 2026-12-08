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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol135")]
   public dynamic class uairEffect2_147 extends MovieClip
   {
      
      public var self:*;
      
      public var character:*;
      
      public function uairEffect2_147()
      {
         super();
         addFrameScript(0,this.frame1,8,this.frame9);
      }
      
      public function lock() : void
      {
         if(this.character.getMC().currentFrameLabel == "a_air_up")
         {
            this.self.setX(this.character.getX());
            this.self.setY(this.character.getY());
         }
         else
         {
            this.character.removeEventListener(SSF2Event.GROUND_TOUCH,this.remove);
            this.self.destroy();
         }
      }
      
      public function remove(param1:*) : void
      {
         if(!this.self.isDisposed())
         {
            this.self.destroyTimer(this.lock);
            this.character.removeEventListener(SSF2Event.CHAR_HURT,this.remove);
            this.character.removeEventListener(SSF2Event.GROUND_TOUCH,this.remove);
            this.self.destroy();
         }
      }
      
      internal function frame1() : *
      {
         this.self = SSF2API.getProjectile(this);
         if(SSF2API.isReady() && Boolean(this.self))
         {
            this.character = this.self.getOwner();
            this.character.addEventListener(SSF2Event.GROUND_TOUCH,this.remove);
            this.self.createTimer(1,-1,this.lock);
         }
      }
      
      internal function frame9() : *
      {
         this.self.destroyTimer(this.lock);
         this.self.destroy();
      }
   }
}

