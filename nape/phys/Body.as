package nape.phys
{
   import cx.Allocator;
   import cx.CxFastList_Arbiter;
   import cx.CxFastList_UniformSleepCell;
   import cx.CxFastNode_Arbiter;
   import cx.CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
   import cx.CxFastNode_Arbiter_false_false_true_true_Shape_Shape;
   import cx.CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
   import cx.CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
   import flash.Boot;
   import nape.dynamics.Arbiter_false_false_true_false_Shape_Particle;
   import nape.dynamics.Arbiter_false_false_true_true_Shape_Shape;
   import nape.dynamics.Arbiter_true_true_true_false_Shape_Particle;
   import nape.dynamics.Arbiter_true_true_true_true_Shape_Shape;
   import nape.dynamics.ObjArb;
   import nape.geom.AABB;
   import nape.geom.Axis;
   import nape.geom.Vec2;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   
   public class Body extends PhysObj
   {
      
      public var uniformsleepcells:CxFastList_UniformSleepCell;
      
      public var shapes:Shape;
      
      public var gpy:Number;
      
      public var gpx:Number;
      
      public var gly:Number;
      
      public var glx:Number;
      
      public var bw:Number;
      
      public function Body(param1:Number = 0, param2:Number = 0, param3:Properties = undefined)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2,true,param3);
            body = this;
            a = w = Number(t = Number(bw = 0));
            shapes = new Shape();
            rotx = 0;
            roty = 1;
         }
      }
      
      public function updateVelocity(param1:Number) : void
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
         if(smoment != 0)
         {
            w = w * properties.afdt + t * param1 * imoment;
         }
         t = 0;
      }
      
      public function updatePosition(param1:Number) : void
      {
         aabb.minx = aabb.miny = Number(Math.POSITIVE_INFINITY);
         aabb.maxx = aabb.maxy = -Number(Math.POSITIVE_INFINITY);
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
         pre_a = a;
         if(smoment != 0)
         {
            a += w * param1 + bw;
            bw = 0;
         }
         rotx = Math.sin(a);
         roty = Math.cos(a);
         gpx = glx * roty - gly * rotx;
         gpy = glx * rotx + gly * roty;
         if(hasGraphic && rotateGraphic)
         {
            graphic.rotation = a * (180 / Math.PI) % 360;
         }
      }
      
      override public function update() : void
      {
         var _loc1_:Number = NaN;
         var _loc3_:* = null as Shape;
         var _loc4_:* = null as Circle;
         var _loc5_:* = null as Vec2;
         var _loc6_:* = null as Vec2;
         var _loc7_:* = null as Body;
         var _loc8_:* = null as AABB;
         var _loc9_:Number = NaN;
         var _loc10_:* = null as AABB;
         aabb.minx = aabb.miny = Number(Math.POSITIVE_INFINITY);
         aabb.maxx = aabb.maxy = -Number(Math.POSITIVE_INFINITY);
         pre_px = px;
         pre_py = py;
         if(smass != 0)
         {
            px += vx * 0;
            py += vy * 0;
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
         pre_a = a;
         if(smoment != 0)
         {
            a += w * 0 + bw;
            bw = 0;
         }
         rotx = Math.sin(a);
         roty = Math.cos(a);
         gpx = glx * roty - gly * rotx;
         gpy = glx * rotx + gly * roty;
         if(hasGraphic && rotateGraphic)
         {
            graphic.rotation = a * (180 / Math.PI) % 360;
         }
         var _loc2_:Shape = shapes.next;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            if(_loc3_.type == 0)
            {
               _loc4_ = _loc3_.circle;
               _loc5_ = _loc4_.offset;
               _loc6_ = _loc4_.centre;
               var _temp_8:* = _loc6_;
               var _temp_7:* = _loc4_.body.px;
               _loc7_ = _loc4_.body;
               _temp_8.px = _temp_7 + (_loc5_.px * _loc7_.roty - _loc5_.py * _loc7_.rotx);
               var _temp_10:* = _loc6_;
               var _temp_9:* = _loc4_.body.py;
               _loc7_ = _loc4_.body;
               _temp_10.py = _temp_9 + (_loc5_.px * _loc7_.rotx + _loc5_.py * _loc7_.roty);
               _loc8_ = _loc4_.aabb;
               _loc5_ = _loc4_.centre;
               _loc1_ = _loc4_.r;
               _loc9_ = _loc4_.r;
               _loc8_.minx = _loc5_.px - _loc1_;
               _loc8_.miny = _loc5_.py - _loc9_;
               _loc8_.maxx = _loc5_.px + _loc1_;
               _loc8_.maxy = _loc5_.py + _loc9_;
               _loc8_ = _loc4_.body.aabb;
               _loc10_ = _loc4_.aabb;
               if(_loc10_.minx < _loc8_.minx)
               {
                  _loc8_.minx = _loc10_.minx;
               }
               if(_loc10_.maxx > _loc8_.maxx)
               {
                  _loc8_.maxx = _loc10_.maxx;
               }
               if(_loc10_.miny < _loc8_.miny)
               {
                  _loc8_.miny = _loc10_.miny;
               }
               if(_loc10_.maxy > _loc8_.maxy)
               {
                  _loc8_.maxy = _loc10_.maxy;
               }
            }
            else
            {
               _loc3_.polygon.update();
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      public function stopRotation() : void
      {
         moment = Number(Math.POSITIVE_INFINITY);
         w = t = Number(bw = 0);
         imoment = smoment = 0;
         if(hasGraphic)
         {
            graphic.cacheAsBitmap = true;
         }
      }
      
      public function shift(param1:Vec2) : void
      {
         var _loc3_:* = null as Shape;
         var _loc4_:* = null as Circle;
         var _loc5_:* = null as Vec2;
         var _loc6_:* = null as Vec2;
         var _loc7_:* = null as Body;
         var _loc8_:* = null as AABB;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as AABB;
         var _loc12_:* = null as Polygon;
         var _loc13_:* = null as Axis;
         var _loc14_:* = null as Axis;
         var _loc2_:Shape = shapes.next;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            if(_loc3_.type == 0)
            {
               _loc4_ = _loc3_.circle;
               var _temp_2:* = _loc4_.offset;
               _temp_2.px = _temp_2.px + param1.px;
               _loc4_.offset.py += param1.py;
               _loc5_ = _loc4_.offset;
               _loc6_ = _loc4_.centre;
               var _temp_6:* = _loc6_;
               var _temp_5:* = _loc4_.body.px;
               _loc7_ = _loc4_.body;
               _temp_6.px = _temp_5 + (_loc5_.px * _loc7_.roty - _loc5_.py * _loc7_.rotx);
               var _temp_8:* = _loc6_;
               var _temp_7:* = _loc4_.body.py;
               _loc7_ = _loc4_.body;
               _temp_8.py = _temp_7 + (_loc5_.px * _loc7_.rotx + _loc5_.py * _loc7_.roty);
               _loc8_ = _loc4_.aabb;
               _loc5_ = _loc4_.centre;
               _loc9_ = _loc4_.r;
               _loc10_ = _loc4_.r;
               _loc8_.minx = _loc5_.px - _loc9_;
               _loc8_.miny = _loc5_.py - _loc10_;
               _loc8_.maxx = _loc5_.px + _loc9_;
               _loc8_.maxy = _loc5_.py + _loc10_;
               _loc8_ = _loc4_.body.aabb;
               _loc11_ = _loc4_.aabb;
               if(_loc11_.minx < _loc8_.minx)
               {
                  _loc8_.minx = _loc11_.minx;
               }
               if(_loc11_.maxx > _loc8_.maxx)
               {
                  _loc8_.maxx = _loc11_.maxx;
               }
               if(_loc11_.miny < _loc8_.miny)
               {
                  _loc8_.miny = _loc11_.miny;
               }
               if(_loc11_.maxy > _loc8_.maxy)
               {
                  _loc8_.maxy = _loc11_.maxy;
               }
            }
            else
            {
               _loc12_ = _loc3_.polygon;
               _loc13_ = _loc12_.laxi.next;
               _loc5_ = _loc12_.lverts.next;
               while(_loc5_ != null)
               {
                  _loc6_ = _loc5_;
                  _loc6_.px += param1.px;
                  _loc6_.py += param1.py;
                  _loc14_ = _loc13_;
                  _loc14_.d = _loc14_.nx * _loc6_.px + _loc14_.ny * _loc6_.py;
                  _loc13_ = _loc13_.next;
                  _loc5_ = _loc5_.next;
               }
               _loc12_.update();
            }
            _loc2_ = _loc2_.next;
         }
         glx += param1.px;
         gly += param1.py;
      }
      
      public function setAngle(param1:Number) : void
      {
         a = param1;
         rotx = Math.sin(a);
         roty = Math.cos(a);
         gpx = glx * roty - gly * rotx;
         gpy = glx * rotx + gly * roty;
      }
      
      public function removeShape(param1:Shape) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:* = null as Shape;
         var _loc7_:* = null as Shape;
         var _loc8_:* = null as CxFastNode_Arbiter_false_false_true_true_Shape_Shape;
         var _loc9_:* = null as Arbiter_false_false_true_true_Shape_Shape;
         var _loc10_:* = null as ObjArb;
         var _loc11_:* = null as CxFastList_Arbiter;
         var _loc12_:* = null as CxFastNode_Arbiter;
         var _loc13_:* = null as CxFastNode_Arbiter;
         var _loc14_:* = null as CxFastNode_Arbiter;
         var _loc15_:* = null as CxFastNode_Arbiter;
         var _loc16_:* = null as Allocator;
         var _loc17_:int = 0;
         var _loc18_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc19_:* = null as Arbiter_false_false_true_false_Shape_Particle;
         var _loc20_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         var _loc21_:* = null as Arbiter_true_true_true_true_Shape_Shape;
         var _loc22_:* = null as CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
         var _loc23_:* = null as Arbiter_true_true_true_false_Shape_Particle;
         var _loc2_:Shape = shapes;
         var _loc3_:Shape = null;
         var _loc4_:Shape = _loc2_.next;
         _loc5_ = false;
         while(_loc4_ != null)
         {
            if(_loc4_ == param1)
            {
               _loc7_ = _loc4_;
               _loc6_ = _loc7_.next;
               if(_loc3_ == null)
               {
                  _loc2_.next = _loc6_;
               }
               else
               {
                  _loc3_.next = _loc6_;
               }
               _loc4_ = _loc6_;
               _loc5_ = true;
               break;
            }
            _loc3_ = _loc4_;
            _loc4_ = _loc4_.next;
         }
         if(_loc5_)
         {
            param1.body = null;
            _loc8_ = p_arbiters_false_false_true_true_Shape_Shape.head;
            while(_loc8_ != null)
            {
               _loc9_ = _loc8_.elt;
               _loc10_ = _loc9_.obj_arb;
               if(_loc10_ != null && (_loc10_.p1 == this || _loc10_.p2 == this))
               {
                  _loc11_ = _loc10_.arbiters;
                  _loc12_ = null;
                  _loc13_ = _loc11_.head;
                  _loc5_ = false;
                  while(_loc13_ != null)
                  {
                     if(_loc13_.elt == _loc9_)
                     {
                        _loc15_ = _loc13_;
                        _loc14_ = _loc15_.next;
                        if(_loc12_ == null)
                        {
                           _loc11_.head = _loc14_;
                        }
                        else
                        {
                           _loc12_.next = _loc14_;
                        }
                        _loc16_ = _loc11_.alloc;
                        _loc15_.next = _loc16_.pool_CxFastNode_Arbiter;
                        _loc16_.pool_CxFastNode_Arbiter = _loc15_;
                        _loc13_ = _loc14_;
                        _loc5_ = true;
                        break;
                     }
                     _loc12_ = _loc13_;
                     _loc13_ = _loc13_.next;
                  }
                  _loc5_;
                  (_loc10_.count = int(_loc10_.count - 1)) == 0;
                  _loc9_.obj_arb = null;
               }
               _loc8_ = _loc8_.next;
            }
            _loc18_ = p_arbiters_false_false_true_false_Shape_Particle.head;
            while(_loc18_ != null)
            {
               _loc19_ = _loc18_.elt;
               _loc10_ = _loc19_.obj_arb;
               if(_loc10_ != null && (_loc10_.p1 == this || _loc10_.p2 == this))
               {
                  _loc11_ = _loc10_.arbiters;
                  _loc12_ = null;
                  _loc13_ = _loc11_.head;
                  _loc5_ = false;
                  while(_loc13_ != null)
                  {
                     if(_loc13_.elt == _loc19_)
                     {
                        _loc15_ = _loc13_;
                        _loc14_ = _loc15_.next;
                        if(_loc12_ == null)
                        {
                           _loc11_.head = _loc14_;
                        }
                        else
                        {
                           _loc12_.next = _loc14_;
                        }
                        _loc16_ = _loc11_.alloc;
                        _loc15_.next = _loc16_.pool_CxFastNode_Arbiter;
                        _loc16_.pool_CxFastNode_Arbiter = _loc15_;
                        _loc13_ = _loc14_;
                        _loc5_ = true;
                        break;
                     }
                     _loc12_ = _loc13_;
                     _loc13_ = _loc13_.next;
                  }
                  _loc5_;
                  (_loc10_.count = int(_loc10_.count - 1)) == 0;
                  _loc19_.obj_arb = null;
               }
               _loc18_ = _loc18_.next;
            }
            _loc20_ = p_arbiters_true_true_true_true_Shape_Shape.head;
            while(_loc20_ != null)
            {
               _loc21_ = _loc20_.elt;
               _loc10_ = _loc21_.obj_arb;
               if(_loc10_ != null && (_loc10_.p1 == this || _loc10_.p2 == this))
               {
                  _loc11_ = _loc10_.arbiters;
                  _loc12_ = null;
                  _loc13_ = _loc11_.head;
                  _loc5_ = false;
                  while(_loc13_ != null)
                  {
                     if(_loc13_.elt == _loc21_)
                     {
                        _loc15_ = _loc13_;
                        _loc14_ = _loc15_.next;
                        if(_loc12_ == null)
                        {
                           _loc11_.head = _loc14_;
                        }
                        else
                        {
                           _loc12_.next = _loc14_;
                        }
                        _loc16_ = _loc11_.alloc;
                        _loc15_.next = _loc16_.pool_CxFastNode_Arbiter;
                        _loc16_.pool_CxFastNode_Arbiter = _loc15_;
                        _loc13_ = _loc14_;
                        _loc5_ = true;
                        break;
                     }
                     _loc12_ = _loc13_;
                     _loc13_ = _loc13_.next;
                  }
                  _loc5_;
                  (_loc10_.count = int(_loc10_.count - 1)) == 0;
                  _loc21_.obj_arb = null;
               }
               _loc20_ = _loc20_.next;
            }
            _loc22_ = p_arbiters_true_true_true_false_Shape_Particle.head;
            while(_loc22_ != null)
            {
               _loc23_ = _loc22_.elt;
               _loc10_ = _loc23_.obj_arb;
               if(_loc10_ != null && (_loc10_.p1 == this || _loc10_.p2 == this))
               {
                  _loc11_ = _loc10_.arbiters;
                  _loc12_ = null;
                  _loc13_ = _loc11_.head;
                  _loc5_ = false;
                  while(_loc13_ != null)
                  {
                     if(_loc13_.elt == _loc23_)
                     {
                        _loc15_ = _loc13_;
                        _loc14_ = _loc15_.next;
                        if(_loc12_ == null)
                        {
                           _loc11_.head = _loc14_;
                        }
                        else
                        {
                           _loc12_.next = _loc14_;
                        }
                        _loc16_ = _loc11_.alloc;
                        _loc15_.next = _loc16_.pool_CxFastNode_Arbiter;
                        _loc16_.pool_CxFastNode_Arbiter = _loc15_;
                        _loc13_ = _loc14_;
                        _loc5_ = true;
                        break;
                     }
                     _loc12_ = _loc13_;
                     _loc13_ = _loc13_.next;
                  }
                  _loc5_;
                  (_loc10_.count = int(_loc10_.count - 1)) == 0;
                  _loc23_.obj_arb = null;
               }
               _loc22_ = _loc22_.next;
            }
            return true;
         }
         return false;
      }
      
      public function calcProperties() : void
      {
         var _loc4_:* = null as Shape;
         var _loc5_:Number = NaN;
         var _loc6_:* = null as Circle;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as Polygon;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Vec2;
         var _loc16_:* = null as Vec2;
         var _loc17_:* = null as Vec2;
         var _loc18_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         evrad = 0;
         var _loc3_:Shape = shapes.next;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_;
            _loc5_ = _loc4_.area * _loc4_.material.density;
            _loc1_ += _loc5_;
            if(_loc4_.type == 0)
            {
               _loc2_ += ((_loc6_ = _loc4_.circle).r * _loc6_.r * 0.5 + ((_loc7_ = _loc6_.offset).px * _loc7_.px + _loc7_.py * _loc7_.py)) * _loc5_;
            }
            else
            {
               §§push(_loc2_);
               _loc8_ = _loc4_.polygon;
               _loc9_ = 0;
               _loc10_ = 0;
               _loc7_ = _loc8_.lverts.next;
               while(_loc7_ != null)
               {
                  _loc11_ = _loc7_;
                  _loc12_ = _loc7_.next == null ? _loc8_.lverts.next : _loc7_.next;
                  _loc13_ = _loc11_.px * _loc12_.py - _loc11_.py * _loc12_.px;
                  _loc14_ = _loc12_.px * _loc12_.px + _loc12_.py * _loc12_.py + (_loc12_.px * _loc11_.px + _loc12_.py * _loc11_.py) + (_loc11_.px * _loc11_.px + _loc11_.py * _loc11_.py);
                  _loc9_ += _loc13_ * _loc14_;
                  _loc10_ += _loc13_;
                  _loc7_ = _loc7_.next;
               }
               _loc2_ = §§pop() + _loc9_ / (6 * _loc10_) * _loc5_;
            }
            if(_loc4_.type == 0)
            {
               evrad += (_loc6_ = _loc4_.circle).r * _loc6_.r * 0.5 + ((_loc7_ = _loc6_.offset).px * _loc7_.px + _loc7_.py * _loc7_.py);
            }
            else
            {
               §§push(§§findproperty(evrad));
               §§push(evrad);
               _loc8_ = _loc4_.polygon;
               _loc9_ = 0;
               _loc10_ = 0;
               _loc7_ = _loc8_.lverts.next;
               while(_loc7_ != null)
               {
                  _loc11_ = _loc7_;
                  _loc12_ = _loc7_.next == null ? _loc8_.lverts.next : _loc7_.next;
                  _loc13_ = _loc11_.px * _loc12_.py - _loc11_.py * _loc12_.px;
                  _loc14_ = _loc12_.px * _loc12_.px + _loc12_.py * _loc12_.py + (_loc12_.px * _loc11_.px + _loc12_.py * _loc11_.py) + (_loc11_.px * _loc11_.px + _loc11_.py * _loc11_.py);
                  _loc9_ += _loc13_ * _loc14_;
                  _loc10_ += _loc13_;
                  _loc7_ = _loc7_.next;
               }
               §§pop().evrad = §§pop() + _loc9_ / (6 * _loc10_);
            }
            _loc3_ = _loc3_.next;
         }
         if(_loc1_ > 0)
         {
            mass = _loc1_;
            imass = 1 / _loc1_;
         }
         else
         {
            mass = 1.0e+99;
            imass = 0;
         }
         if(_loc2_ > 0)
         {
            moment = _loc2_;
            imoment = 1 / _loc2_;
         }
         else
         {
            moment = 1.0e+99;
            imoment = 0;
         }
         cmass = smass = imass;
         cmoment = smoment = imoment;
         gmass = mass;
         _loc11_ = new Vec2(0,0);
         _loc5_ = 0;
         _loc3_ = shapes.next;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_;
            _loc9_ = _loc4_.area * _loc4_.material.density;
            if(_loc4_.type == 0)
            {
               _loc11_.px += _loc4_.circle.offset.px * _loc9_;
               _loc11_.py += _loc4_.circle.offset.py * _loc9_;
            }
            else
            {
               §§push(_loc11_);
               §§push(_loc11_.px);
               _loc8_ = _loc4_.polygon;
               _loc10_ = 0;
               _loc13_ = 0;
               _loc14_ = 0;
               _loc12_ = null;
               _loc15_ = null;
               _loc16_ = _loc8_.lverts.next;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_;
                  if(_loc12_ != null && _loc15_ != null)
                  {
                     _loc10_ += _loc15_.px * (_loc17_.py - _loc12_.py);
                  }
                  if(_loc15_ != null)
                  {
                     _loc18_ = _loc15_.px * _loc17_.py - _loc15_.py * _loc17_.px;
                     _loc13_ += (_loc15_.px + _loc17_.px) * _loc18_;
                     _loc14_ += (_loc15_.py + _loc17_.py) * _loc18_;
                  }
                  _loc12_ = _loc15_;
                  _loc15_ = _loc17_;
                  _loc16_ = _loc16_.next;
               }
               _loc16_ = _loc8_.lverts.next;
               _loc10_ += _loc15_.px * (_loc16_.py - _loc12_.py);
               _loc18_ = _loc15_.px * _loc16_.py - _loc15_.py * _loc16_.px;
               _loc13_ += (_loc15_.px + _loc16_.px) * _loc18_;
               _loc14_ += (_loc15_.py + _loc16_.py) * _loc18_;
               _loc12_ = _loc15_;
               _loc15_ = _loc16_;
               _loc16_ = _loc8_.lverts.next.next;
               _loc10_ += _loc15_.px * (_loc16_.py - _loc12_.py);
               _loc10_ = 1 / (3 * _loc10_);
               §§pop().px = §§pop() + new Vec2(_loc10_ * _loc13_,_loc10_ * _loc14_).px * _loc9_;
               §§push(_loc11_);
               §§push(_loc11_.py);
               _loc8_ = _loc4_.polygon;
               _loc10_ = 0;
               _loc13_ = 0;
               _loc14_ = 0;
               _loc12_ = null;
               _loc15_ = null;
               _loc16_ = _loc8_.lverts.next;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_;
                  if(_loc12_ != null && _loc15_ != null)
                  {
                     _loc10_ += _loc15_.px * (_loc17_.py - _loc12_.py);
                  }
                  if(_loc15_ != null)
                  {
                     _loc18_ = _loc15_.px * _loc17_.py - _loc15_.py * _loc17_.px;
                     _loc13_ += (_loc15_.px + _loc17_.px) * _loc18_;
                     _loc14_ += (_loc15_.py + _loc17_.py) * _loc18_;
                  }
                  _loc12_ = _loc15_;
                  _loc15_ = _loc17_;
                  _loc16_ = _loc16_.next;
               }
               _loc16_ = _loc8_.lverts.next;
               _loc10_ += _loc15_.px * (_loc16_.py - _loc12_.py);
               _loc18_ = _loc15_.px * _loc16_.py - _loc15_.py * _loc16_.px;
               _loc13_ += (_loc15_.px + _loc16_.px) * _loc18_;
               _loc14_ += (_loc15_.py + _loc16_.py) * _loc18_;
               _loc12_ = _loc15_;
               _loc15_ = _loc16_;
               _loc16_ = _loc8_.lverts.next.next;
               _loc10_ += _loc15_.px * (_loc16_.py - _loc12_.py);
               _loc10_ = 1 / (3 * _loc10_);
               §§pop().py = §§pop() + new Vec2(_loc10_ * _loc13_,_loc10_ * _loc14_).py * _loc9_;
            }
            _loc5_ += _loc9_;
            _loc3_ = _loc3_.next;
         }
         _loc11_.px *= 1 / _loc5_;
         _loc11_.py *= 1 / _loc5_;
         _loc7_ = _loc11_;
         glx = _loc7_.px;
         gly = _loc7_.py;
         gpx = glx;
         gpy = gly;
      }
      
      public function allowRotation() : void
      {
         moment = 1 / cmoment;
         imoment = smoment = cmoment;
         if(hasGraphic && rotateGraphic)
         {
            graphic.cacheAsBitmap = false;
         }
      }
      
      public function align() : void
      {
         var _loc2_:* = null as Vec2;
         var _loc3_:Number = NaN;
         var _loc5_:* = null as Shape;
         var _loc6_:Number = NaN;
         var _loc7_:* = null as Polygon;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as Vec2;
         var _loc15_:Number = NaN;
         var _loc16_:* = null as Circle;
         var _loc17_:* = null as Body;
         var _loc18_:* = null as AABB;
         var _loc19_:* = null as AABB;
         var _loc20_:* = null as Axis;
         var _loc21_:* = null as Axis;
         _loc2_ = new Vec2(0,0);
         _loc3_ = 0;
         var _loc4_:Shape = shapes.next;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_;
            _loc6_ = _loc5_.area * _loc5_.material.density;
            if(_loc5_.type == 0)
            {
               _loc2_.px += _loc5_.circle.offset.px * _loc6_;
               _loc2_.py += _loc5_.circle.offset.py * _loc6_;
            }
            else
            {
               §§push(_loc2_);
               §§push(_loc2_.px);
               _loc7_ = _loc5_.polygon;
               _loc8_ = 0;
               _loc9_ = 0;
               _loc10_ = 0;
               _loc11_ = null;
               _loc12_ = null;
               _loc13_ = _loc7_.lverts.next;
               while(_loc13_ != null)
               {
                  _loc14_ = _loc13_;
                  if(_loc11_ != null && _loc12_ != null)
                  {
                     _loc8_ += _loc12_.px * (_loc14_.py - _loc11_.py);
                  }
                  if(_loc12_ != null)
                  {
                     _loc15_ = _loc12_.px * _loc14_.py - _loc12_.py * _loc14_.px;
                     _loc9_ += (_loc12_.px + _loc14_.px) * _loc15_;
                     _loc10_ += (_loc12_.py + _loc14_.py) * _loc15_;
                  }
                  _loc11_ = _loc12_;
                  _loc12_ = _loc14_;
                  _loc13_ = _loc13_.next;
               }
               _loc13_ = _loc7_.lverts.next;
               _loc8_ += _loc12_.px * (_loc13_.py - _loc11_.py);
               _loc15_ = _loc12_.px * _loc13_.py - _loc12_.py * _loc13_.px;
               _loc9_ += (_loc12_.px + _loc13_.px) * _loc15_;
               _loc10_ += (_loc12_.py + _loc13_.py) * _loc15_;
               _loc11_ = _loc12_;
               _loc12_ = _loc13_;
               _loc13_ = _loc7_.lverts.next.next;
               _loc8_ += _loc12_.px * (_loc13_.py - _loc11_.py);
               _loc8_ = 1 / (3 * _loc8_);
               §§pop().px = §§pop() + new Vec2(_loc8_ * _loc9_,_loc8_ * _loc10_).px * _loc6_;
               §§push(_loc2_);
               §§push(_loc2_.py);
               _loc7_ = _loc5_.polygon;
               _loc8_ = 0;
               _loc9_ = 0;
               _loc10_ = 0;
               _loc11_ = null;
               _loc12_ = null;
               _loc13_ = _loc7_.lverts.next;
               while(_loc13_ != null)
               {
                  _loc14_ = _loc13_;
                  if(_loc11_ != null && _loc12_ != null)
                  {
                     _loc8_ += _loc12_.px * (_loc14_.py - _loc11_.py);
                  }
                  if(_loc12_ != null)
                  {
                     _loc15_ = _loc12_.px * _loc14_.py - _loc12_.py * _loc14_.px;
                     _loc9_ += (_loc12_.px + _loc14_.px) * _loc15_;
                     _loc10_ += (_loc12_.py + _loc14_.py) * _loc15_;
                  }
                  _loc11_ = _loc12_;
                  _loc12_ = _loc14_;
                  _loc13_ = _loc13_.next;
               }
               _loc13_ = _loc7_.lverts.next;
               _loc8_ += _loc12_.px * (_loc13_.py - _loc11_.py);
               _loc15_ = _loc12_.px * _loc13_.py - _loc12_.py * _loc13_.px;
               _loc9_ += (_loc12_.px + _loc13_.px) * _loc15_;
               _loc10_ += (_loc12_.py + _loc13_.py) * _loc15_;
               _loc11_ = _loc12_;
               _loc12_ = _loc13_;
               _loc13_ = _loc7_.lverts.next.next;
               _loc8_ += _loc12_.px * (_loc13_.py - _loc11_.py);
               _loc8_ = 1 / (3 * _loc8_);
               §§pop().py = §§pop() + new Vec2(_loc8_ * _loc9_,_loc8_ * _loc10_).py * _loc6_;
            }
            _loc3_ += _loc6_;
            _loc4_ = _loc4_.next;
         }
         _loc2_.px *= 1 / _loc3_;
         _loc2_.py *= 1 / _loc3_;
         var _loc1_:Vec2 = _loc2_;
         _loc1_.px = -_loc1_.px;
         _loc1_.py = -_loc1_.py;
         _loc4_ = shapes.next;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_;
            if(_loc5_.type == 0)
            {
               _loc16_ = _loc5_.circle;
               var _temp_4:* = _loc16_.offset;
               _temp_4.px = _temp_4.px + _loc1_.px;
               _loc16_.offset.py += _loc1_.py;
               _loc2_ = _loc16_.offset;
               _loc11_ = _loc16_.centre;
               var _temp_8:* = _loc11_;
               var _temp_7:* = _loc16_.body.px;
               _loc17_ = _loc16_.body;
               _temp_8.px = _temp_7 + (_loc2_.px * _loc17_.roty - _loc2_.py * _loc17_.rotx);
               var _temp_10:* = _loc11_;
               var _temp_9:* = _loc16_.body.py;
               _loc17_ = _loc16_.body;
               _temp_10.py = _temp_9 + (_loc2_.px * _loc17_.rotx + _loc2_.py * _loc17_.roty);
               _loc18_ = _loc16_.aabb;
               _loc2_ = _loc16_.centre;
               _loc3_ = _loc16_.r;
               _loc6_ = _loc16_.r;
               _loc18_.minx = _loc2_.px - _loc3_;
               _loc18_.miny = _loc2_.py - _loc6_;
               _loc18_.maxx = _loc2_.px + _loc3_;
               _loc18_.maxy = _loc2_.py + _loc6_;
               _loc18_ = _loc16_.body.aabb;
               _loc19_ = _loc16_.aabb;
               if(_loc19_.minx < _loc18_.minx)
               {
                  _loc18_.minx = _loc19_.minx;
               }
               if(_loc19_.maxx > _loc18_.maxx)
               {
                  _loc18_.maxx = _loc19_.maxx;
               }
               if(_loc19_.miny < _loc18_.miny)
               {
                  _loc18_.miny = _loc19_.miny;
               }
               if(_loc19_.maxy > _loc18_.maxy)
               {
                  _loc18_.maxy = _loc19_.maxy;
               }
            }
            else
            {
               _loc7_ = _loc5_.polygon;
               _loc20_ = _loc7_.laxi.next;
               _loc2_ = _loc7_.lverts.next;
               while(_loc2_ != null)
               {
                  _loc11_ = _loc2_;
                  _loc11_.px += _loc1_.px;
                  _loc11_.py += _loc1_.py;
                  _loc21_ = _loc20_;
                  _loc21_.d = _loc21_.nx * _loc11_.px + _loc21_.ny * _loc11_.py;
                  _loc20_ = _loc20_.next;
                  _loc2_ = _loc2_.next;
               }
               _loc7_.update();
            }
            _loc4_ = _loc4_.next;
         }
         glx += _loc1_.px;
         gly += _loc1_.py;
      }
      
      public function addShape(param1:Shape) : Boolean
      {
         var _loc2_:* = null as Shape;
         var _loc3_:* = null as Shape;
         if(param1.body != this)
         {
            if(param1.body != null)
            {
               param1.body.removeShape(param1);
            }
            param1.body = this;
            _loc2_ = shapes;
            _loc3_ = param1;
            _loc3_.next = _loc2_.next;
            _loc2_.next = _loc3_;
            return true;
         }
         return false;
      }
      
      public function ROTYs(param1:Number, param2:Number) : Number
      {
         return param1 * rotx + param2 * roty;
      }
      
      public function ROTY(param1:Vec2) : Number
      {
         return param1.px * rotx + param1.py * roty;
      }
      
      public function ROTXs(param1:Number, param2:Number) : Number
      {
         return param1 * roty - param2 * rotx;
      }
      
      public function ROTX(param1:Vec2) : Number
      {
         return param1.px * roty - param1.py * rotx;
      }
      
      public function COM() : Vec2
      {
         var _loc4_:* = null as Shape;
         var _loc5_:Number = NaN;
         var _loc6_:* = null as Polygon;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:* = null as Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:Number = NaN;
         var _loc1_:Vec2 = new Vec2(0,0);
         var _loc2_:Number = 0;
         var _loc3_:Shape = shapes.next;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_;
            _loc5_ = _loc4_.area * _loc4_.material.density;
            if(_loc4_.type == 0)
            {
               _loc1_.px += _loc4_.circle.offset.px * _loc5_;
               _loc1_.py += _loc4_.circle.offset.py * _loc5_;
            }
            else
            {
               §§push(_loc1_);
               §§push(_loc1_.px);
               _loc6_ = _loc4_.polygon;
               _loc7_ = 0;
               _loc8_ = 0;
               _loc9_ = 0;
               _loc10_ = null;
               _loc11_ = null;
               _loc12_ = _loc6_.lverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  if(_loc10_ != null && _loc11_ != null)
                  {
                     _loc7_ += _loc11_.px * (_loc13_.py - _loc10_.py);
                  }
                  if(_loc11_ != null)
                  {
                     _loc14_ = _loc11_.px * _loc13_.py - _loc11_.py * _loc13_.px;
                     _loc8_ += (_loc11_.px + _loc13_.px) * _loc14_;
                     _loc9_ += (_loc11_.py + _loc13_.py) * _loc14_;
                  }
                  _loc10_ = _loc11_;
                  _loc11_ = _loc13_;
                  _loc12_ = _loc12_.next;
               }
               _loc12_ = _loc6_.lverts.next;
               _loc7_ += _loc11_.px * (_loc12_.py - _loc10_.py);
               _loc14_ = _loc11_.px * _loc12_.py - _loc11_.py * _loc12_.px;
               _loc8_ += (_loc11_.px + _loc12_.px) * _loc14_;
               _loc9_ += (_loc11_.py + _loc12_.py) * _loc14_;
               _loc10_ = _loc11_;
               _loc11_ = _loc12_;
               _loc12_ = _loc6_.lverts.next.next;
               _loc7_ += _loc11_.px * (_loc12_.py - _loc10_.py);
               _loc7_ = 1 / (3 * _loc7_);
               §§pop().px = §§pop() + new Vec2(_loc7_ * _loc8_,_loc7_ * _loc9_).px * _loc5_;
               §§push(_loc1_);
               §§push(_loc1_.py);
               _loc6_ = _loc4_.polygon;
               _loc7_ = 0;
               _loc8_ = 0;
               _loc9_ = 0;
               _loc10_ = null;
               _loc11_ = null;
               _loc12_ = _loc6_.lverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  if(_loc10_ != null && _loc11_ != null)
                  {
                     _loc7_ += _loc11_.px * (_loc13_.py - _loc10_.py);
                  }
                  if(_loc11_ != null)
                  {
                     _loc14_ = _loc11_.px * _loc13_.py - _loc11_.py * _loc13_.px;
                     _loc8_ += (_loc11_.px + _loc13_.px) * _loc14_;
                     _loc9_ += (_loc11_.py + _loc13_.py) * _loc14_;
                  }
                  _loc10_ = _loc11_;
                  _loc11_ = _loc13_;
                  _loc12_ = _loc12_.next;
               }
               _loc12_ = _loc6_.lverts.next;
               _loc7_ += _loc11_.px * (_loc12_.py - _loc10_.py);
               _loc14_ = _loc11_.px * _loc12_.py - _loc11_.py * _loc12_.px;
               _loc8_ += (_loc11_.px + _loc12_.px) * _loc14_;
               _loc9_ += (_loc11_.py + _loc12_.py) * _loc14_;
               _loc10_ = _loc11_;
               _loc11_ = _loc12_;
               _loc12_ = _loc6_.lverts.next.next;
               _loc7_ += _loc11_.px * (_loc12_.py - _loc10_.py);
               _loc7_ = 1 / (3 * _loc7_);
               §§pop().py = §§pop() + new Vec2(_loc7_ * _loc8_,_loc7_ * _loc9_).py * _loc5_;
            }
            _loc2_ += _loc5_;
            _loc3_ = _loc3_.next;
         }
         _loc1_.px *= 1 / _loc2_;
         _loc1_.py *= 1 / _loc2_;
         return _loc1_;
      }
   }
}

