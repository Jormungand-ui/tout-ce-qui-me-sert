package nape.phys
{
   import cx.CxFastList_Arbiter_false_false_true_false_Shape_Particle;
   import cx.CxFastList_Arbiter_false_false_true_true_Shape_Shape;
   import cx.CxFastList_Arbiter_true_true_true_false_Shape_Particle;
   import cx.CxFastList_Arbiter_true_true_true_true_Shape_Shape;
   import cx.CxFastList_Constraint;
   import cx.CxFastList_ObjArb;
   import flash.Boot;
   import flash.display.DisplayObject;
   import nape.Config;
   import nape.callbacks.Callbackable;
   import nape.geom.AABB;
   import nape.space.Space;
   
   public class PhysObj extends Callbackable
   {
      
      public static var nextId:int = 0;
      
      public var woken:Boolean;
      
      public var w:Number;
      
      public var vy:Number;
      
      public var vx:Number;
      
      public var visible:Boolean;
      
      public var t:Number;
      
      public var stamp:int;
      
      public var space:Space;
      
      public var smoment:Number;
      
      public var smass:Number;
      
      public var sleep:Boolean;
      
      public var roty:Number;
      
      public var rotx:Number;
      
      public var rotateGraphic:Boolean;
      
      public var py:Number;
      
      public var px:Number;
      
      public var pvisible:Boolean;
      
      public var properties:Properties;
      
      public var pre_py:Number;
      
      public var pre_px:Number;
      
      public var pre_a:Number;
      
      public var plive:Boolean;
      
      public var particle:Particle;
      
      public var p_objarb:CxFastList_ObjArb;
      
      public var p_constraints:CxFastList_Constraint;
      
      public var p_arbiters_true_true_true_true_Shape_Shape:CxFastList_Arbiter_true_true_true_true_Shape_Shape;
      
      public var p_arbiters_true_true_true_false_Shape_Particle:CxFastList_Arbiter_true_true_true_false_Shape_Particle;
      
      public var p_arbiters_false_false_true_true_Shape_Shape:CxFastList_Arbiter_false_false_true_true_Shape_Shape;
      
      public var p_arbiters_false_false_true_false_Shape_Particle:CxFastList_Arbiter_false_false_true_false_Shape_Particle;
      
      public var ogmass:Number;
      
      public var moment:Number;
      
      public var mass:Number;
      
      public var live:Boolean;
      
      public var kinetic:Number;
      
      public var isStatic:Boolean;
      
      public var isBody:Boolean;
      
      public var imoment:Number;
      
      public var imass:Number;
      
      public var id:int;
      
      public var hasGraphic:Boolean;
      
      public var group_obj:Group;
      
      public var graphic_deltay:Number;
      
      public var graphic_deltax:Number;
      
      public var graphic:DisplayObject;
      
      public var gmass:Number;
      
      public var fy:Number;
      
      public var fx:Number;
      
      public var evslp:int;
      
      public var evrad:Number;
      
      public var data:*;
      
      public var cmoment:Number;
      
      public var cmass:Number;
      
      public var cbWakeDef:Boolean;
      
      public var cbWake:Boolean;
      
      public var cbSleepDef:Boolean;
      
      public var cbSleep:Boolean;
      
      public var cbShowDef:Boolean;
      
      public var cbShow:Boolean;
      
      public var cbOutOfBoundsDef:Boolean;
      
      public var cbOutOfBounds:Boolean;
      
      public var cbHideDef:Boolean;
      
      public var cbHide:Boolean;
      
      public var bvy:Number;
      
      public var bvx:Number;
      
      public var body:Body;
      
      public var added_to_space:Boolean;
      
      public var aabb:AABB;
      
      public var a:Number;
      
      public function PhysObj(param1:Number = 0, param2:Number = 0, param3:Boolean = false, param4:Properties = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         px = param1;
         py = param2;
         pre_px = px;
         pre_py = py;
         vx = 0;
         vy = 0;
         fx = 0;
         fy = 0;
         bvx = 0;
         bvy = 0;
         aabb = new AABB();
         properties = param4 == null ? Config.DEFAULT_PROPERTIES : param4;
         isBody = param3;
         stamp = 0;
         hasGraphic = false;
         rotateGraphic = true;
         graphic_deltax = 0;
         graphic_deltay = 0;
         var _temp_1:* = PhysObj;
         var _loc5_:int;
         _temp_1.nextId = int((_loc5_ = int(_temp_1.nextId)) + 1);
         id = _loc5_;
         kinetic = 0;
         evslp = 1;
         cbType = 0;
         cbSleepDef = cbWakeDef = Boolean(cbOutOfBoundsDef = Boolean(cbShowDef = Boolean(cbHideDef = true)));
         p_arbiters_false_false_true_true_Shape_Shape = new CxFastList_Arbiter_false_false_true_true_Shape_Shape();
         p_arbiters_false_false_true_false_Shape_Particle = new CxFastList_Arbiter_false_false_true_false_Shape_Particle();
         p_arbiters_true_true_true_true_Shape_Shape = new CxFastList_Arbiter_true_true_true_true_Shape_Shape();
         p_arbiters_true_true_true_false_Shape_Particle = new CxFastList_Arbiter_true_true_true_false_Shape_Particle();
         p_objarb = new CxFastList_ObjArb();
         p_constraints = new CxFastList_Constraint();
      }
      
      public function wake_base() : void
      {
         sleep = false;
         imass = smass;
      }
      
      public function updateVelocity_linear(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         evslp = -1;
         if(smass != 0)
         {
            _loc2_ = param1 * imass;
            vx *= properties.lfdt;
            vy *= properties.lfdt;
            vx += fx * _loc2_;
            vy += fy * _loc2_;
         }
         fx = 0;
         fy = 0;
      }
      
      public function updatePosition_linear(param1:Number) : void
      {
         pre_px = px;
         pre_py = py;
         if(smass != 0)
         {
            px += vx * param1;
            py += vy * param1;
            px += bvx;
            py += bvy;
            bvx = 0;
            bvy = 0;
         }
         if(hasGraphic)
         {
            if(isBody)
            {
               graphic.x = px + (graphic_deltax * roty - graphic_deltay * rotx);
               graphic.y = py + (graphic_deltax * rotx + graphic_deltay * roty);
            }
            else
            {
               graphic.x = px;
               graphic.y = py;
               graphic.x += graphic_deltax;
               graphic.y += graphic_deltay;
            }
         }
      }
      
      public function update() : void
      {
      }
      
      public function stopMovement() : void
      {
         mass = 1.0e+99;
         smass = 0;
         imass = 0;
         vx = 0;
         vy = 0;
         fx = 0;
         fy = 0;
         bvx = 0;
         bvy = 0;
      }
      
      public function stopAll() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:* = null as Body;
         mass = 1.0e+99;
         imass = smass = 0;
         vx = 0;
         vy = 0;
         fx = 0;
         fy = 0;
         bvx = 0;
         bvy = 0;
         if(isBody)
         {
            _loc2_ = Body(this);
            _loc2_.moment = Number(Math.POSITIVE_INFINITY);
            _loc2_.w = _loc2_.t = Number(_loc2_.bw = 0);
            _loc2_.imoment = _loc2_.smoment = 0;
            if(_loc2_.hasGraphic)
            {
               _loc2_.graphic.cacheAsBitmap = true;
            }
         }
      }
      
      public function sleep_base() : void
      {
         vx = 0;
         vy = 0;
         imass = 0;
         sleep = true;
         woken = false;
      }
      
      public function setVel(param1:Number, param2:Number, param3:Object = undefined) : void
      {
         vx = param1;
         vy = param2;
         if(isBody && param3 != null)
         {
            w = param3;
         }
      }
      
      public function setPos(param1:Number, param2:Number, param3:Object = undefined) : void
      {
         var _loc4_:* = null as Body;
         px = param1;
         py = param2;
         if(isBody && param3 != null)
         {
            _loc4_ = body;
            _loc4_.a = param3;
            _loc4_.rotx = Math.sin(_loc4_.a);
            _loc4_.roty = Math.cos(_loc4_.a);
            _loc4_.gpx = _loc4_.glx * _loc4_.roty - _loc4_.gly * _loc4_.rotx;
            _loc4_.gpy = _loc4_.glx * _loc4_.rotx + _loc4_.gly * _loc4_.roty;
         }
      }
      
      public function assignGraphic(param1:DisplayObject) : void
      {
         graphic = param1;
         hasGraphic = param1 != null;
      }
      
      public function applyRelativeForce(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         fx += param1;
         fy += param2;
         if(isBody)
         {
            t += param3 * param2 - param4 * param1;
         }
      }
      
      public function applyGlobalForce(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         fx += param1;
         fy += param2;
         if(isBody)
         {
            _loc5_ = param3 - px;
            _loc6_ = param4 - py;
            t += _loc5_ * param2 - _loc6_ * param1;
         }
      }
      
      public function allowMovement() : void
      {
         mass = 1 / cmass;
         imass = smass = cmass;
      }
      
      public function allowAll() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:* = null as Body;
         mass = 1 / cmass;
         imass = smass = cmass;
         if(isBody)
         {
            _loc2_ = Body(this);
            _loc2_.moment = 1 / _loc2_.cmoment;
            _loc2_.imoment = _loc2_.smoment = _loc2_.cmoment;
            if(_loc2_.hasGraphic && _loc2_.rotateGraphic)
            {
               _loc2_.graphic.cacheAsBitmap = false;
            }
         }
      }
      
      public function activeMotion() : Boolean
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(evslp == -1)
         {
            evslp = 1;
            if(vx * vx + vy * vy >= 0.35)
            {
               evslp = 0;
            }
            if(evslp != 0 && w * w * evrad >= 0.35)
            {
               evslp = 0;
            }
            if(space != null)
            {
               if(evslp != 0)
               {
                  _loc1_ = (a - pre_a) / space._dt;
                  if(_loc1_ * _loc1_ * evrad > 1)
                  {
                     evslp = 0;
                  }
               }
               if(evslp != 0)
               {
                  _loc1_ = px;
                  _loc2_ = py;
                  _loc1_ -= pre_px;
                  _loc2_ -= pre_py;
                  _loc1_ *= 1 / space._dt;
                  _loc2_ *= 1 / space._dt;
                  if(_loc1_ * _loc1_ + _loc2_ * _loc2_ > 1)
                  {
                     evslp = 0;
                  }
               }
            }
         }
         return evslp == 0;
      }
   }
}

