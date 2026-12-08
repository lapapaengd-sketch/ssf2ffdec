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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol859")]
   public dynamic class DoubleJump_21 extends MovieClip
   {
      
      public var hand:MovieClip;
      
      public var hitBox:MovieClip;
      
      public var hitBox2:MovieClip;
      
      public var itemBox:MovieClip;
      
      public var self:ChibiExt;
      
      public var done:Boolean;
      
      public var xframe:*;
      
      public function DoubleJump_21()
      {
         super();
         addFrameScript(0,this.frame1,15,this.frame16,32,this.frame33);
      }
      
      internal function frame1() : *
      {
         this.self = SSF2API.getCharacter(this) as ChibiExt;
         if(SSF2API.isReady() && Boolean(this.self))
         {
            this.done = false;
            this.xframe = "midair";
            if(Boolean(this.self.getGlobalVariable("screwAttackOn")) && this.self.getMidairJumpCount() < 2)
            {
               this.self.forceAttack("item_screw");
            }
            else if(Boolean(this.self.getGlobalVariable("sonicShieldFiredash")) && (Boolean(this.self.getControls().LEFT) || Boolean(this.self.getControls().RIGHT)))
            {
               this.self.forceAttack("item_firedash");
            }
            else if(Boolean(this.self.getGlobalVariable("sonicShieldBubbleBounce")) && Boolean(this.self.getControls().DOWN))
            {
               this.self.forceAttack("item_bubblebounce");
            }
            else if(Boolean(this.self.isFacingRight()) && Boolean(this.self.getControls().LEFT) || Boolean(!this.self.isFacingRight()) && Boolean(this.self.getControls().RIGHT))
            {
               this.self.stancePlayFrame("backflip");
            }
         }
      }
      
      internal function frame16() : *
      {
         this.self.endAttack();
      }
      
      internal function frame33() : *
      {
         this.self.endAttack();
      }
   }
}

