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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol280")]
   public dynamic class TellyVision_127 extends MovieClip
   {
      
      public var self:*;
      
      public var changeAnimationReady:*;
      
      public var shouldMove:Boolean;
      
      public var hasProjectile:Boolean;
      
      public var currentAnimation:*;
      
      public var character:*;
      
      public var targetCoors:Point;
      
      public function TellyVision_127()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2,9,this.frame10,10,this.frame11,58,this.frame59,59,this.frame60,69,this.frame70,70,this.frame71,114,this.frame115,115,this.frame116,151,this.frame152);
      }
      
      public function sendToEnd(param1:* = null) : void
      {
         if(!this.character.isDisposed())
         {
            this.character.setGlobalVariable("telly",null);
         }
         this.self.destroyTimer(this.moveTelly);
         this.self.removeEventListener(SSF2Event.PROJ_DESTROYED,this.sendToEnd);
         this.self.removeEventListener(SSF2Event.CHAR_KO_POINT,this.sendToKoPoint);
         this.self.removeEventListener(SSF2Event.CHAR_KO_DEATH,this.sendToDeath);
         this.self.removeEventListener(SSF2Event.CHAR_HURT,this.sendToHurt);
         this.self.destroy();
      }
      
      public function sendToKoPoint(param1:* = null) : void
      {
         if(Boolean(this.changeAnimationReady) && !this.self.isDisposed())
         {
            this.self.stancePlayFrame("ko_point");
         }
      }
      
      public function sendToHurt(param1:* = null) : void
      {
         if(Boolean(this.changeAnimationReady) && !this.self.isDisposed())
         {
            this.self.stancePlayFrame("hurt");
         }
      }
      
      public function sendToDeath(param1:* = null) : void
      {
         if(Boolean(this.changeAnimationReady) && !this.self.isDisposed())
         {
            this.self.stancePlayFrame("death");
         }
      }
      
      public function sendToProjectile(param1:* = null) : void
      {
         if(Boolean(this.changeAnimationReady) && Boolean(this.currentAnimation != "projectile") && !this.self.isDisposed())
         {
            this.self.stancePlayFrame("projectile");
         }
      }
      
      public function moveTelly() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(Boolean(this.character.isDisposed()) || Boolean(this.character.getLives() == 0) || Boolean(this.character.isStandby()))
         {
            this.sendToEnd();
         }
         else
         {
            this.targetCoors = new Point(this.character.getX(),this.character.getY());
            this.targetCoors.y -= this.character.getHeight() * 1.5;
            if(this.character.isFacingRight())
            {
               this.targetCoors.x -= this.character.getWidth();
            }
            else
            {
               this.targetCoors.x += this.character.getWidth();
            }
            _loc1_ = (this.targetCoors.x - this.self.getX()) / 10;
            _loc2_ = (this.targetCoors.y - this.self.getY()) / 10;
            if(this.shouldMove)
            {
               this.self.setXSpeed(_loc1_);
               this.self.setYSpeed(_loc2_);
               this.self.setRotation(_loc1_);
            }
            else
            {
               this.self.setYSpeed(0);
               this.self.setYSpeed(0);
               this.self.setRotation(0);
            }
            if(_loc1_ > 0.1)
            {
               this.self.faceRight();
            }
            else if(_loc1_ < -0.1)
            {
               this.self.faceLeft();
            }
            else if(this.character.isFacingRight())
            {
               this.self.faceRight();
            }
            else
            {
               this.self.faceLeft();
            }
            if(this.hasProjectile)
            {
               this.sendToProjectile();
            }
         }
      }
      
      internal function frame1() : *
      {
         this.self = SSF2API.getProjectile(this);
         this.changeAnimationReady = true;
         this.shouldMove = true;
         this.hasProjectile = false;
         this.currentAnimation = "idle";
         if(SSF2API.isReady() && Boolean(this.self))
         {
            this.character = this.self.getOwner();
            if(this.character)
            {
               this.targetCoors = new Point(this.character.getX(),this.character.getY());
               this.self.createTimer(1,-1,this.moveTelly,{"persistent":true});
               this.self.addEventListener(SSF2Event.PROJ_DESTROYED,this.sendToEnd);
               this.character.addEventListener(SSF2Event.CHAR_KO_POINT,this.sendToKoPoint,{"persistent":true});
               this.character.addEventListener(SSF2Event.CHAR_HURT,this.sendToHurt,{"persistent":true});
               this.character.addEventListener(SSF2Event.CHAR_KO_DEATH,this.sendToDeath,{"persistent":true});
               this.self.swapDepths(this.character);
            }
         }
      }
      
      internal function frame2() : *
      {
         this.changeAnimationReady = true;
         this.shouldMove = true;
         this.currentAnimation = "idle";
      }
      
      internal function frame10() : *
      {
         this.self.stancePlayFrame("idle");
      }
      
      internal function frame11() : *
      {
         this.changeAnimationReady = false;
         this.shouldMove = false;
         this.currentAnimation = "ko_point";
      }
      
      internal function frame59() : *
      {
         this.self.stancePlayFrame("idle");
      }
      
      internal function frame60() : *
      {
         this.changeAnimationReady = false;
         this.shouldMove = true;
         this.currentAnimation = "hurt";
      }
      
      internal function frame70() : *
      {
         this.self.stancePlayFrame("idle");
      }
      
      internal function frame71() : *
      {
         this.changeAnimationReady = false;
         this.shouldMove = false;
         this.currentAnimation = "death";
      }
      
      internal function frame115() : *
      {
         this.self.stancePlayFrame("idle");
      }
      
      internal function frame116() : *
      {
         this.changeAnimationReady = true;
         this.shouldMove = true;
         this.currentAnimation = "projectile";
      }
      
      internal function frame152() : *
      {
         this.self.stancePlayFrame("idle");
      }
   }
}

