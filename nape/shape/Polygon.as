package nape.shape
{
   import flash.Boot;
   import nape.geom.AABB;
   import nape.geom.Axis;
   import nape.geom.GeomPoly;
   import nape.geom.GeomVert;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   
   public class Polygon extends Shape
   {
      
      public var pverts:Vec2;
      
      public var paxi:Axis;
      
      public var lverts:Vec2;
      
      public var laxi:Axis;
      
      public function Polygon(param1:* = undefined, param2:Vec2 = undefined, param3:Material = undefined, param4:int = 16777215, param5:int = 0)
      {
         var _loc6_:* = null as Array;
         var _loc7_:* = null as Vec2;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:* = null as Axis;
         var _loc19_:* = null as Vec2;
         var _loc20_:* = null as Vec2;
         var _loc21_:* = null as Axis;
         var _loc22_:* = null as Axis;
         var _loc23_:* = null as GeomPoly;
         var _loc24_:* = null as GeomVert;
         var _loc25_:* = null as GeomVert;
         var _loc26_:* = null as GeomVert;
         var _loc27_:* = null as GeomVert;
         var _loc28_:* = null as GeomVert;
         var _loc29_:* = null as GeomVert;
         var _loc30_:* = null as GeomVert;
         if(!Boot.skip_constructor)
         {
            super(1,param3,param4,param5);
            polygon = this;
            lverts = new Vec2();
            pverts = new Vec2();
            laxi = new Axis();
            paxi = new Axis();
            if(param2 == null)
            {
               param2 = new Vec2();
            }
            if(Std.§is§(param1,Array))
            {
               _loc6_ = param1;
               _loc7_ = null;
               _loc8_ = int(_loc6_.length);
               area = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc10_ = _loc9_++;
                  _loc12_ = _loc6_[_loc10_];
                  _loc11_ = new Vec2(_loc12_.px,_loc12_.py);
                  _loc12_ = _loc6_[int((_loc10_ + 1) % _loc8_)];
                  _loc13_ = _loc6_[int((_loc10_ + 2) % _loc8_)];
                  area += _loc12_.px * (_loc13_.py - _loc11_.py);
                  _loc14_ = _loc11_.px - _loc12_.px;
                  _loc15_ = _loc11_.py - _loc12_.py;
                  _loc16_ = _loc14_ * _loc14_ + _loc15_ * _loc15_;
                  _loc17_ = _loc16_ < 1e-99 ? 0 : 1 / Math.sqrt(_loc16_);
                  _loc14_ *= _loc17_;
                  _loc15_ *= _loc17_;
                  _loc16_ = _loc14_;
                  _loc14_ = -_loc15_;
                  _loc15_ = _loc16_;
                  _loc11_.px += param2.px;
                  _loc11_.py += param2.py;
                  _loc18_ = new Axis(_loc14_,_loc15_,_loc14_ * _loc11_.px + _loc15_ * _loc11_.py);
                  if(_loc10_ != 0)
                  {
                     _loc19_ = lverts;
                     _loc20_ = _loc11_;
                     _loc20_.next = _loc19_.next;
                     _loc19_.next = _loc20_;
                     _loc19_ = pverts;
                     _loc20_ = new Vec2(_loc11_.px,_loc11_.py);
                     _loc20_.next = _loc19_.next;
                     _loc19_.next = _loc20_;
                  }
                  else
                  {
                     _loc7_ = _loc11_;
                  }
                  _loc21_ = laxi;
                  _loc22_ = _loc18_;
                  _loc22_.next = _loc21_.next;
                  _loc21_.next = _loc22_;
                  _loc21_ = paxi;
                  _loc22_ = new Axis(_loc18_.nx,_loc18_.ny,_loc18_.d);
                  _loc22_.next = _loc21_.next;
                  _loc21_.next = _loc22_;
               }
               _loc11_ = lverts;
               _loc12_ = _loc7_;
               _loc12_.next = _loc11_.next;
               _loc11_.next = _loc12_;
               _loc11_ = pverts;
               _loc12_ = new Vec2(_loc7_.px,_loc7_.py);
               _loc12_.next = _loc11_.next;
               _loc11_.next = _loc12_;
               area *= 0.5;
            }
            else if(Std.§is§(param1,GeomPoly))
            {
               _loc23_ = param1;
               _loc7_ = null;
               area = 0;
               _loc24_ = _loc23_.points;
               _loc25_ = _loc24_.next;
               _loc26_ = null;
               _loc27_ = _loc25_;
               while(_loc27_ != _loc26_)
               {
                  _loc28_ = _loc27_.next;
                  _loc29_ = _loc28_ == _loc26_ ? _loc25_ : _loc28_;
                  _loc30_ = _loc29_.next == _loc26_ ? _loc25_ : _loc29_.next;
                  _loc12_ = _loc27_.p;
                  _loc11_ = new Vec2(_loc12_.px,_loc12_.py);
                  _loc12_ = _loc29_.p;
                  _loc13_ = _loc30_.p;
                  area += _loc12_.px * (_loc13_.py - _loc11_.py);
                  _loc14_ = _loc11_.px - _loc12_.px;
                  _loc15_ = _loc11_.py - _loc12_.py;
                  _loc16_ = _loc14_ * _loc14_ + _loc15_ * _loc15_;
                  _loc17_ = _loc16_ < 1e-99 ? 0 : 1 / Math.sqrt(_loc16_);
                  _loc14_ *= _loc17_;
                  _loc15_ *= _loc17_;
                  _loc16_ = _loc14_;
                  _loc14_ = -_loc15_;
                  _loc15_ = _loc16_;
                  _loc11_.px += param2.px;
                  _loc11_.py += param2.py;
                  _loc18_ = new Axis(_loc14_,_loc15_,_loc14_ * _loc11_.px + _loc15_ * _loc11_.py);
                  if(_loc27_ != _loc25_)
                  {
                     _loc19_ = lverts;
                     _loc20_ = _loc11_;
                     _loc20_.next = _loc19_.next;
                     _loc19_.next = _loc20_;
                     _loc19_ = pverts;
                     _loc20_ = new Vec2(_loc11_.px,_loc11_.py);
                     _loc20_.next = _loc19_.next;
                     _loc19_.next = _loc20_;
                  }
                  else
                  {
                     _loc7_ = _loc11_;
                  }
                  _loc21_ = laxi;
                  _loc22_ = _loc18_;
                  _loc22_.next = _loc21_.next;
                  _loc21_.next = _loc22_;
                  _loc21_ = paxi;
                  _loc22_ = new Axis(_loc18_.nx,_loc18_.ny,_loc18_.d);
                  _loc22_.next = _loc21_.next;
                  _loc21_.next = _loc22_;
                  _loc27_ = _loc28_;
               }
               _loc11_ = lverts;
               _loc12_ = _loc7_;
               _loc12_.next = _loc11_.next;
               _loc11_.next = _loc12_;
               _loc11_ = pverts;
               _loc12_ = new Vec2(_loc7_.px,_loc7_.py);
               _loc12_.next = _loc11_.next;
               _loc11_.next = _loc12_;
               area *= 0.5;
            }
         }
      }
      
      public function update() : void
      {
         var _loc5_:* = null as Body;
         var _loc8_:* = null as Vec2;
         var _loc9_:* = null as Vec2;
         var _loc12_:* = null as Axis;
         var _loc13_:* = null as Axis;
         var _loc1_:Body = body;
         var _loc2_:AABB = aabb;
         var _loc3_:Vec2 = lverts.next;
         var _loc4_:Vec2 = pverts.next;
         var _temp_3:* = _loc4_;
         var _temp_2:* = body.px;
         _loc5_ = body;
         _temp_3.px = _temp_2 + (_loc3_.px * _loc5_.roty - _loc3_.py * _loc5_.rotx);
         var _temp_5:* = _loc4_;
         var _temp_4:* = body.py;
         _loc5_ = body;
         _temp_5.py = _temp_4 + (_loc3_.px * _loc5_.rotx + _loc3_.py * _loc5_.roty);
         _loc2_.minx = _loc2_.maxx = _loc4_.px;
         _loc2_.miny = _loc2_.maxy = _loc4_.py;
         _loc4_ = _loc4_.next;
         var _loc7_:Vec2 = _loc3_.next;
         while(_loc7_ != null)
         {
            _loc8_ = _loc7_;
            _loc9_ = _loc4_;
            var _temp_10:* = _loc9_;
            var _temp_9:* = body.px;
            _loc5_ = body;
            _temp_10.px = _temp_9 + (_loc8_.px * _loc5_.roty - _loc8_.py * _loc5_.rotx);
            var _temp_12:* = _loc9_;
            var _temp_11:* = body.py;
            _loc5_ = body;
            _temp_12.py = _temp_11 + (_loc8_.px * _loc5_.rotx + _loc8_.py * _loc5_.roty);
            if(_loc9_.px < _loc2_.minx)
            {
               _loc2_.minx = _loc9_.px;
            }
            if(_loc9_.px > _loc2_.maxx)
            {
               _loc2_.maxx = _loc9_.px;
            }
            if(_loc9_.py < _loc2_.miny)
            {
               _loc2_.miny = _loc9_.py;
            }
            if(_loc9_.py > _loc2_.maxy)
            {
               _loc2_.maxy = _loc9_.py;
            }
            _loc4_ = _loc4_.next;
            _loc7_ = _loc7_.next;
         }
         var _loc10_:Axis = paxi.next;
         var _loc11_:Axis = laxi.next;
         while(_loc11_ != null)
         {
            _loc12_ = _loc11_;
            _loc13_ = _loc10_;
            _loc13_.nx = _loc12_.nx * _loc1_.roty - _loc12_.ny * _loc1_.rotx;
            _loc13_.ny = _loc12_.nx * _loc1_.rotx + _loc12_.ny * _loc1_.roty;
            _loc13_.d = _loc1_.px * _loc13_.nx + _loc1_.py * _loc13_.ny + _loc12_.d;
            _loc10_ = _loc10_.next;
            _loc11_ = _loc11_.next;
         }
         var _loc14_:AABB = _loc1_.aabb;
         if(_loc2_.minx < _loc14_.minx)
         {
            _loc14_.minx = _loc2_.minx;
         }
         if(_loc2_.maxx > _loc14_.maxx)
         {
            _loc14_.maxx = _loc2_.maxx;
         }
         if(_loc2_.miny < _loc14_.miny)
         {
            _loc14_.miny = _loc2_.miny;
         }
         if(_loc2_.maxy > _loc14_.maxy)
         {
            _loc14_.maxy = _loc2_.maxy;
         }
      }
      
      public function shift(param1:Vec2) : void
      {
         var _loc4_:* = null as Vec2;
         var _loc5_:* = null as Axis;
         var _loc2_:Axis = laxi.next;
         var _loc3_:Vec2 = lverts.next;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_;
            _loc4_.px += param1.px;
            _loc4_.py += param1.py;
            _loc5_ = _loc2_;
            _loc5_.d = _loc5_.nx * _loc4_.px + _loc5_.ny * _loc4_.py;
            _loc2_ = _loc2_.next;
            _loc3_ = _loc3_.next;
         }
         update();
      }
      
      public function inertia() : Number
      {
         var _loc4_:* = null as Vec2;
         var _loc5_:* = null as Vec2;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Vec2 = lverts.next;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_;
            _loc5_ = _loc3_.next == null ? lverts.next : _loc3_.next;
            _loc6_ = _loc4_.px * _loc5_.py - _loc4_.py * _loc5_.px;
            _loc7_ = _loc5_.px * _loc5_.px + _loc5_.py * _loc5_.py + (_loc5_.px * _loc4_.px + _loc5_.py * _loc4_.py) + (_loc4_.px * _loc4_.px + _loc4_.py * _loc4_.py);
            _loc1_ += _loc6_ * _loc7_;
            _loc2_ += _loc6_;
            _loc3_ = _loc3_.next;
         }
         return _loc1_ / (6 * _loc2_);
      }
      
      public function COM() : Vec2
      {
         var _loc7_:* = null as Vec2;
         var _loc8_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Vec2 = null;
         var _loc5_:Vec2 = null;
         var _loc6_:Vec2 = lverts.next;
         while(_loc6_ != null)
         {
            _loc7_ = _loc6_;
            if(_loc4_ != null && _loc5_ != null)
            {
               _loc1_ += _loc5_.px * (_loc7_.py - _loc4_.py);
            }
            if(_loc5_ != null)
            {
               _loc8_ = _loc5_.px * _loc7_.py - _loc5_.py * _loc7_.px;
               _loc2_ += (_loc5_.px + _loc7_.px) * _loc8_;
               _loc3_ += (_loc5_.py + _loc7_.py) * _loc8_;
            }
            _loc4_ = _loc5_;
            _loc5_ = _loc7_;
            _loc6_ = _loc6_.next;
         }
         _loc6_ = lverts.next;
         _loc1_ += _loc5_.px * (_loc6_.py - _loc4_.py);
         _loc8_ = _loc5_.px * _loc6_.py - _loc5_.py * _loc6_.px;
         _loc2_ += (_loc5_.px + _loc6_.px) * _loc8_;
         _loc3_ += (_loc5_.py + _loc6_.py) * _loc8_;
         _loc4_ = _loc5_;
         _loc5_ = _loc6_;
         _loc6_ = lverts.next.next;
         _loc1_ += _loc5_.px * (_loc6_.py - _loc4_.py);
         _loc1_ = 1 / (3 * _loc1_);
         return new Vec2(_loc1_ * _loc2_,_loc1_ * _loc3_);
      }
   }
}

