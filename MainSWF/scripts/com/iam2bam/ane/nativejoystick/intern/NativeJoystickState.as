package com.iam2bam.ane.nativejoystick.intern
{
   public class NativeJoystickState
   {
      
      public var plugged:Boolean;
      
      public var axesRaw:Vector.<uint>;
      
      public var axes:Vector.<Number>;
      
      public var buttons:uint;
      
      public var povAngle:Number;
      
      public var povPressed:Number;
      
      public function NativeJoystickState()
      {
         super();
         axesRaw = new Vector.<uint>(8,true);
         axes = new Vector.<Number>(8,true);
         reset(null,false);
      }
      
      public function reset(param1:NativeJoystickCaps, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 8)
         {
            axesRaw[_loc4_] = param1 == null ? 0 : param1.axesRange[_loc4_] / 2;
            axes[_loc4_] = 0;
            _loc4_++;
         }
         povAngle = 0;
         buttons = 0;
         plugged = param2;
      }
   }
}

