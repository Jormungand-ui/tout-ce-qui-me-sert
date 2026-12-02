package nape.constraint
{
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   
   public class GrooveJoint extends TwoConstraint
   {
      
      public var tny:Number;
      
      public var tnx:Number;
      
      public var tby:Number;
      
      public var tbx:Number;
      
      public var tay:Number;
      
      public var tax:Number;
      
      public var r2y:Number;
      
      public var r2x:Number;
      
      public var r1y:Number;
      
      public var r1x:Number;
      
      public var kt22:Number;
      
      public var kt21:Number;
      
      public var kt12:Number;
      
      public var kt11:Number;
      
      public var jMax:Number;
      
      public var jAccy:Number;
      
      public var jAccx:Number;
      
      public var gny:Number;
      
      public var gnx:Number;
      
      public var gby:Number;
      
      public var gbx:Number;
      
      public var gay:Number;
      
      public var gax:Number;
      
      public var clamp:Number;
      
      public var biasy:Number;
      
      public var biasx:Number;
      
      public var a2y:Number;
      
      public var a2x:Number;
      
      public function GrooveJoint(param1:PhysObj = undefined, param2:PhysObj = undefined, param3:Vec2 = undefined, param4:Vec2 = undefined, param5:Vec2 = undefined)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2);
            var _loc8_:Number = param3.px - param1.px;
            var _loc9_:Number = param3.py - param1.py;
            gax = _loc8_ * param1.roty + _loc9_ * param1.rotx;
            gay = _loc9_ * param1.roty - _loc8_ * param1.rotx;
            _loc8_ = param4.px - param1.px;
            _loc9_ = param4.py - param1.py;
            gbx = _loc8_ * param1.roty + _loc9_ * param1.rotx;
            gby = _loc9_ * param1.roty - _loc8_ * param1.rotx;
            _loc8_ = param5.px - param2.px;
            _loc9_ = param5.py - param2.py;
            a2x = _loc8_ * param2.roty + _loc9_ * param2.rotx;
            a2y = _loc9_ * param2.roty - _loc8_ * param2.rotx;
            gnx = gbx - gax;
            gny = gby - gay;
            _loc8_ = gnx * gnx + gny * gny;
            _loc9_ = _loc8_ < 1e-99 ? 0 : (_loc8_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc8_));
            gnx *= _loc9_;
            gny *= _loc9_;
            _loc8_ = gnx;
            gnx = -gny;
            gny = _loc8_;
            jAccx = 0;
            jAccy = 0;
         }
      }
      
      override public function preStep(param1:Number) : Boolean
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         tax = gax * b1.roty - gay * b1.rotx;
         tay = gax * b1.rotx + gay * b1.roty;
         tax += b1.px;
         tay += b1.py;
         tbx = gbx * b1.roty - gby * b1.rotx;
         tby = gbx * b1.rotx + gby * b1.roty;
         tbx += b1.px;
         tby += b1.py;
         tnx = gnx * b1.roty - gny * b1.rotx;
         tny = gnx * b1.rotx + gny * b1.roty;
         r2x = a2x * b2.roty - a2y * b2.rotx;
         r2y = a2x * b2.rotx + a2y * b2.roty;
         var _loc2_:Number = b2.px + r2x;
         var _loc3_:Number = b2.py + r2y;
         var _loc4_:Number = _loc2_ * tny - _loc3_ * tnx;
         if(_loc4_ <= tax * tny - tay * tnx)
         {
            clamp = 1;
            r1x = tax - b1.px;
            r1y = tay - b1.py;
         }
         else if(_loc4_ >= tbx * tny - tby * tnx)
         {
            clamp = -1;
            r1x = tbx - b1.px;
            r1y = tby - b1.py;
         }
         else
         {
            clamp = 0;
            _loc5_ = tax * tnx + tay * tny;
            r1x = tnx * _loc5_ + tny * _loc4_ - b1.px;
            r1y = tny * _loc5_ - tnx * _loc4_ - b1.py;
         }
         _loc5_ = b1.cmass + b2.cmass;
         kt11 = _loc5_;
         kt12 = 0;
         kt21 = 0;
         kt22 = _loc5_;
         if(b1.smoment != 0)
         {
            _loc6_ = r1x * r1x * b1.smoment;
            _loc7_ = r1y * r1y * b1.smoment;
            _loc8_ = -r1x * r1y * b1.smoment;
            kt11 += _loc7_;
            kt12 += _loc8_;
            kt21 += _loc8_;
            kt22 += _loc6_;
         }
         if(b2.smoment != 0)
         {
            _loc6_ = r2x * r2x * b2.smoment;
            _loc7_ = r2y * r2y * b2.smoment;
            _loc8_ = -r2x * r2y * b2.smoment;
            kt11 += _loc7_;
            kt12 += _loc8_;
            kt21 += _loc8_;
            kt22 += _loc6_;
         }
         _loc6_ = kt11 * kt22 - kt12 * kt21;
         if(_loc6_ * _loc6_ < 1e-99)
         {
            kt11 = kt22 = 0;
            kt12 = kt21 = 0;
            Boot.lastError = new Error();
            throw "singular";
         }
         _loc7_ = 1 / _loc6_;
         kt12 = -kt12 * _loc7_;
         kt21 = -kt21 * _loc7_;
         _loc8_ = kt11 * _loc7_;
         kt11 = kt22 * _loc7_;
         kt22 = _loc8_;
         jMax = maxForce * param1;
         _loc5_ = b2.px + r2x - (b1.px + r1x);
         _loc6_ = b2.py + r2y - (b1.py + r1y);
         biasx = _loc5_ * (-biasCoef / param1);
         biasy = _loc6_ * (-biasCoef / param1);
         _loc7_ = biasx * biasx + biasy * biasy;
         if(_loc7_ > maxBias * maxBias)
         {
            _loc7_ = maxBias * (_loc7_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc7_));
            biasx *= _loc7_;
            biasy *= _loc7_;
         }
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
      
      public function calcNorm() : void
      {
         gnx = gbx - gax;
         gny = gby - gay;
         var _loc1_:Number = gnx * gnx + gny * gny;
         var _loc2_:Number = _loc1_ < 1e-99 ? 0 : (_loc1_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc1_));
         gnx *= _loc2_;
         gny *= _loc2_;
         _loc1_ = gnx;
         gnx = -gny;
         gny = _loc1_;
      }
      
      override public function applyImpulse() : Boolean
      {
         var _loc7_:Number = NaN;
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
         if(clamp * (jAccx * tny - jAccy * tnx) <= 0)
         {
            _loc7_ = jAccx * tnx + jAccy * tny;
            jAccx = tnx * _loc7_;
            jAccy = tny * _loc7_;
         }
         if(breakable)
         {
            if(jAccx * jAccx + jAccy * jAccy > jMax * jMax)
            {
               return true;
            }
         }
         _loc7_ = jAccx * jAccx + jAccy * jAccy;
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

