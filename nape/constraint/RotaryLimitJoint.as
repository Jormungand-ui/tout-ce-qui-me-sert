package nape.constraint
{
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   
   public class RotaryLimitJoint extends TwoConstraint
   {
      
      public var slack:Boolean;
      
      public var scale:Number;
      
      public var min:Number;
      
      public var max:Number;
      
      public var jMax:Number;
      
      public var jAcc:Number;
      
      public var iSum:Number;
      
      public var bias:Number;
      
      public function RotaryLimitJoint(param1:PhysObj = undefined, param2:PhysObj = undefined, param3:Number = 0, param4:Number = 0)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2);
            jAcc = 0;
            min = param3;
            max = param4;
         }
      }
      
      override public function preStep(param1:Number) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:Number = b2.a - b1.a;
         var _loc3_:Number = 0;
         if(_loc2_ > max)
         {
            _loc3_ = max - _loc2_;
            scale = 1;
            slack = false;
         }
         else if(_loc2_ < min)
         {
            _loc3_ = _loc2_ - min;
            scale = -1;
            slack = false;
         }
         else
         {
            jAcc = 0;
            slack = true;
         }
         if(!slack)
         {
            _loc4_ = b1.smoment + b2.smoment;
            iSum = _loc4_ < 1e-99 ? 0 : 1 / _loc4_;
            bias = biasCoef / param1 * _loc3_;
            §§push(§§findproperty(bias));
            _loc5_ = bias;
            _loc6_ = maxBias;
            §§pop().bias = _loc5_ < -_loc6_ ? -_loc6_ : (_loc5_ > _loc6_ ? _loc6_ : _loc5_);
            jMax = maxForce * param1;
            b1.w -= jAcc * b1.imoment * scale;
            b2.w += jAcc * b2.imoment * scale;
         }
         return false;
      }
      
      override public function impulse(param1:PhysObj, param2:Vec2) : void
      {
         if(slack)
         {
            param2.px = 0;
            param2.py = 0;
         }
         if(param1 == b1)
         {
            param2.px = -jAcc * scale;
            param2.py = 0;
         }
         else
         {
            param2.px = jAcc * scale;
            param2.py = 0;
         }
      }
      
      override public function applyImpulse() : Boolean
      {
         if(slack)
         {
            return false;
         }
         var _loc1_:Number = b2.w - b1.w;
         var _loc2_:Number = (bias - _loc1_ * scale) * iSum;
         var _loc3_:Number = jAcc;
         jAcc += _loc2_;
         if(breakable)
         {
            if(jAcc * jAcc > jMax * jMax)
            {
               return true;
            }
         }
         §§push(§§findproperty(jAcc));
         var _loc4_:Number = jAcc;
         var _loc5_:Number = -jMax;
         §§pop().jAcc = _loc4_ < _loc5_ ? _loc5_ : (_loc4_ > 0 ? 0 : _loc4_);
         _loc2_ = (jAcc - _loc3_) * scale;
         b1.w -= _loc2_ * b1.imoment;
         b2.w += _loc2_ * b2.imoment;
         return false;
      }
   }
}

