package nape.constraint
{
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   
   public class PivotJoint extends ClassicCons
   {
      
      public var kt22:Number;
      
      public var kt21:Number;
      
      public var kt12:Number;
      
      public var kt11:Number;
      
      public var jMax:Number;
      
      public var jAccy:Number;
      
      public var jAccx:Number;
      
      public var biasy:Number;
      
      public var biasx:Number;
      
      public function PivotJoint(param1:PhysObj = undefined, param2:PhysObj = undefined, param3:Vec2 = undefined)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2,param3,param3);
            jAccx = 0;
            jAccy = 0;
         }
      }
      
      override public function preStep(param1:Number) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         r1x = a1x * b1.roty - a1y * b1.rotx;
         r1y = a1x * b1.rotx + a1y * b1.roty;
         r2x = a2x * b2.roty - a2y * b2.rotx;
         r2y = a2x * b2.rotx + a2y * b2.roty;
         biasx = b2.px + r2x - (b1.px + r1x);
         biasy = b2.py + r2y - (b1.py + r1y);
         var _loc2_:Number = b1.cmass + b2.cmass;
         kt11 = _loc2_;
         kt12 = 0;
         kt21 = 0;
         kt22 = _loc2_;
         if(b1.smoment != 0)
         {
            _loc3_ = r1x * r1x * b1.smoment;
            _loc4_ = r1y * r1y * b1.smoment;
            _loc5_ = -r1x * r1y * b1.smoment;
            kt11 += _loc4_;
            kt12 += _loc5_;
            kt21 += _loc5_;
            kt22 += _loc3_;
         }
         if(b2.smoment != 0)
         {
            _loc3_ = r2x * r2x * b2.smoment;
            _loc4_ = r2y * r2y * b2.smoment;
            _loc5_ = -r2x * r2y * b2.smoment;
            kt11 += _loc4_;
            kt12 += _loc5_;
            kt21 += _loc5_;
            kt22 += _loc3_;
         }
         _loc3_ = kt11 * kt22 - kt12 * kt21;
         if(_loc3_ * _loc3_ < 1e-99)
         {
            kt11 = kt22 = 0;
            kt12 = kt21 = 0;
            Boot.lastError = new Error();
            throw "singular";
         }
         _loc4_ = 1 / _loc3_;
         kt12 = -kt12 * _loc4_;
         kt21 = -kt21 * _loc4_;
         _loc5_ = kt11 * _loc4_;
         kt11 = kt22 * _loc4_;
         kt22 = _loc5_;
         biasx *= -biasCoef / param1;
         biasy *= -biasCoef / param1;
         _loc2_ = biasx * biasx + biasy * biasy;
         if(_loc2_ > maxBias * maxBias)
         {
            _loc2_ = maxBias * (_loc2_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc2_));
            biasx *= _loc2_;
            biasy *= _loc2_;
         }
         jMax = maxForce * param1;
         b1.vx -= jAccx * b1.imass;
         b1.vy -= jAccy * b1.imass;
         b2.vx += jAccx * b2.imass;
         b2.vy += jAccy * b2.imass;
         b1.w -= b1.imoment * (r1x * jAccy - r1y * jAccx);
         b2.w += b2.imoment * (r2x * jAccy - r2y * jAccx);
         return false;
      }
      
      override public function impulse(param1:PhysObj, param2:Vec2) : void
      {
         if(param1 == b1)
         {
            param2.px = -jAccx;
            param2.py = -jAccy;
         }
         else
         {
            param2.px = jAccx;
            param2.py = jAccy;
         }
      }
      
      override public function applyImpulse() : Boolean
      {
         var _loc1_:Number = r1y * b1.w + b2.vx - (r2y * b2.w + b1.vx);
         var _loc2_:Number = r2x * b2.w + b2.vy - (r1x * b1.w + b1.vy);
         var _loc3_:Number = biasx - _loc1_;
         var _loc4_:Number = biasy - _loc2_;
         var _loc5_:Number = kt11 * _loc3_ + kt12 * _loc4_;
         _loc4_ = kt21 * _loc3_ + kt22 * _loc4_;
         _loc3_ = _loc5_;
         _loc5_ = jAccx;
         var _loc6_:Number = jAccy;
         jAccx += _loc3_;
         jAccy += _loc4_;
         if(breakable)
         {
            if(jAccx * jAccx + jAccy * jAccy > jMax * jMax)
            {
               return true;
            }
         }
         var _loc7_:Number = jAccx * jAccx + jAccy * jAccy;
         if(_loc7_ > jMax * jMax)
         {
            _loc7_ = jMax * (_loc7_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc7_));
            jAccx *= _loc7_;
            jAccy *= _loc7_;
         }
         _loc3_ = jAccx - _loc5_;
         _loc4_ = jAccy - _loc6_;
         b1.vx -= _loc3_ * b1.imass;
         b1.vy -= _loc4_ * b1.imass;
         b2.vx += _loc3_ * b2.imass;
         b2.vy += _loc4_ * b2.imass;
         b1.w -= b1.imoment * (r1x * _loc4_ - r1y * _loc3_);
         b2.w += b2.imoment * (r2x * _loc4_ - r2y * _loc3_);
         return false;
      }
   }
}

