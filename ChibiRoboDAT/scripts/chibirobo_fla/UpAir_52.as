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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol905")]
   public dynamic class UpAir_52 extends MovieClip
   {
      
      public var attackBox:MovieClip;
      
      public var hitBox:MovieClip;
      
      public var hitBox2:MovieClip;
      
      public var hitBox3:MovieClip;
      
      public var itemBox:MovieClip;
      
      public var self:ChibiExt;
      
      public function UpAir_52()
      {
         super();
         addFrameScript(0,this.frame1,3,this.frame4,4,this.frame5,5,this.frame6,6,this.frame7,12,this.frame13,20,this.frame21,21,this.frame22,28,this.frame29);
      }
      
      public function flipX(param1:Number) : Number
      {
         if(this.self.isFacingRight())
         {
            return param1;
         }
         return param1 * -1;
      }
      
      internal function frame1() : *
      {
         this.self = SSF2API.getCharacter(this) as ChibiExt;
         if(Boolean(parent) && Boolean(SSF2API.isReady()) && Boolean(this.self))
         {
            this.self.attachEffect("global_spark",{"y":-22});
            this.self.setLandingLag(false);
         }
      }
      
      internal function frame4() : *
      {
         this.self.playSound("whoosh1");
      }
      
      internal function frame5() : *
      {
         this.self.attachEffect("global_spark",{
            "x":this.flipX(55),
            "y":-50
         });
         this.self.setLandingLag(true);
      }
      
      internal function frame6() : *
      {
      }
      
      internal function frame7() : *
      {
         this.self.updateAttackBoxStats(1,{
            "damage":6,
            "power":50,
            "kbConstant":65,
            "direction":60,
            "effectSound":"brawl_zap_s",
            "hitStun":2,
            "selfHitStun":1,
            "hitLag":-1.1
         });
      }
      
      internal function frame13() : *
      {
         this.self.setLandingLag(false);
      }
      
      internal function frame21() : *
      {
         this.self.endAttack();
      }
      
      internal function frame22() : *
      {
         SSF2API.print("continue");
         SSF2API.getCamera().shake(2);
         if(this.self.getMetalStatus())
         {
            this.self.playSound("metal_land_s");
         }
         else
         {
            this.self.playSound("chibi_DStep");
         }
      }
      
      internal function frame29() : *
      {
         this.self.endAttack();
      }
   }
}

