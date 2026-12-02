package nape.constraint
{
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   
   public class DampedSpring extends ClassicCons
   {
      
      public var targ_vrn:Number;
      
      public var stiffness:Number;
      
      public var restLength:Number;
      
      public var ny:Number;
      
      public var nx:Number;
      
      public var nMass:Number;
      
      public var fy:Number;
      
      public var fx:Number;
      
      public var damping:Number;
      
      public var damp_val:Number;
      
      public function DampedSpring(param1:PhysObj = undefined, param2:PhysObj = undefined, param3:Vec2 = undefined, param4:Vec2 = undefined, param5:Number = 0, param6:Number = 0, param7:Number = 0)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2,param3,param4);
            restLength = param5;
            stiffness = param6;
            damping = param7;
         }
      }
      
      override public function preStep(param1:Number) : Boolean
      {
         var _loc3_:Number = NaN;
         r1x = a1x * b1.roty - a1y * b1.rotx;
         r1y = a1x * b1.rotx + a1y * b1.roty;
         r2x = a2x * b2.roty - a2y * b2.rotx;
         r2y = a2x * b2.rotx + a2y * b2.roty;
         nx = b2.px + r2x - (b1.px + r1x);
         ny = b2.py + r2y - (b1.py + r1y);
         var _loc2_:Number = nx * nx + ny * ny;
         if(_loc2_ > 1e-99)
         {
            _loc3_ = _loc2_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc2_);
            _loc2_ = 1 / _loc3_;
         }
         else
         {
            _loc3_ = 0;
         }
         nx *= _loc3_;
         ny *= _loc3_;
         §§push(§§findproperty(nMass));
         §§push(1);
         var _temp_3:* = b1.smass + b2.smass;
         var _temp_2:* = b1.smoment;
         var _loc4_:Number = r1x * ny - r1y * nx;
         var _temp_6:* = _temp_3 + _temp_2 * (_loc4_ * _loc4_);
         var _temp_5:* = b2.smoment;
         _loc4_ = r2x * ny - r2y * nx;
         _loc3_ = _temp_6 + _temp_5 * (_loc4_ * _loc4_);
         if(_loc3_ < 1e-99)
         {
            _loc3_ = 1.0e+99;
         }
         §§pop().nMass = §§pop() / _loc3_;
         _loc3_ = (restLength - _loc2_) * stiffness;
         fx = nx * _loc3_;
         fy = ny * _loc3_;
         if(breakable)
         {
            if(fx * fx + fy * fy > maxForce * maxForce)
            {
               return true;
            }
         }
         _loc4_ = fx * fx + fy * fy;
         if(_loc4_ > maxForce * maxForce)
         {
            _loc4_ = maxForce * (_loc4_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc4_));
            fx *= _loc4_;
            fy *= _loc4_;
         }
         b1.fx -= fx;
         b1.fy -= fy;
         b2.fx += fx;
         b2.fy += fy;
         if(b1.imoment != 0)
         {
            b1.t -= r1x * fy - r1y * fx;
         }
         if(b2.imoment != 0)
         {
            b2.t += r2x * fy - r2y * fx;
         }
         targ_vrn = 0;
         damp_val = 1 - Math.exp(-damping * param1 / nMass);
         dt = param1;
         return false;
      }
      
      override public function impulse(param1:PhysObj, param2:Vec2) : void
      {
         var _loc3_:Number = r1y * b1.w + b2.vx - (r2y * b2.w + b1.vx);
         var _loc4_:Number = r2x * b2.w + b2.vy - (r1x * b1.w + b1.vy);
         var _loc5_:Number = _loc3_ * nx + _loc4_ * ny - targ_vrn;
         var _loc6_:Number = -_loc5_ * damp_val;
         targ_vrn = _loc5_ + _loc6_;
         var _loc7_:Number = nx * (_loc6_ * nMass);
         var _loc8_:Number = ny * (_loc6_ * nMass);
         if(param1 == b1)
         {
            param2.px = fx * -dt;
            param2.py = fy * -dt;
            param2.px -= _loc7_;
            param2.py -= _loc8_;
         }
         else
         {
            param2.px = fx * dt;
            param2.py = fy * dt;
            param2.px += _loc7_;
            param2.py += _loc8_;
         }
      }
      
      override public function applyImpulse() : Boolean
      {
         var _loc1_:Number = r1y * b1.w + b2.vx - (r2y * b2.w + b1.vx);
         var _loc2_:Number = r2x * b2.w + b2.vy - (r1x * b1.w + b1.vy);
         var _loc3_:Number = _loc1_ * nx + _loc2_ * ny - targ_vrn;
         var _loc4_:Number = -_loc3_ * damp_val;
         targ_vrn = _loc3_ + _loc4_;
         var _loc5_:Number = nx * (_loc4_ * nMass);
         var _loc6_:Number = ny * (_loc4_ * nMass);
         b1.vx -= _loc5_ * b1.imass;
         b1.vy -= _loc6_ * b1.imass;
         b2.vx += _loc5_ * b2.imass;
         b2.vy += _loc6_ * b2.imass;
         b1.w -= b1.imoment * (r1x * _loc6_ - r1y * _loc5_);
         b2.w += b2.imoment * (r2x * _loc6_ - r2y * _loc5_);
         return false;
      }
   }
}

