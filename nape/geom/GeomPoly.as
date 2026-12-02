package nape.geom
{
   import cx.Allocator;
   import cx.CxFastList_GeomPoly;
   import cx.CxFastNode_GeomPoly;
   import flash.Boot;
   
   public class GeomPoly
   {
      
      public var self_intersecting:Boolean;
      
      public var points:GeomVert;
      
      public var length:int;
      
      public var degenerate_edge:Boolean;
      
      public var degenerate:Boolean;
      
      public var concave:Boolean;
      
      public var ccw_winding:Boolean;
      
      public function GeomPoly(param1:Array = undefined)
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = null as GeomVert;
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as Vec2;
         if(Boot.skip_constructor)
         {
            return;
         }
         var _loc2_:Array = param1;
         points = new GeomVert();
         if(_loc2_ == null)
         {
            length = 0;
         }
         else
         {
            length = int(_loc2_.length);
            _loc3_ = 0;
            _loc4_ = length;
            while(_loc3_ < _loc4_)
            {
               _loc5_ = _loc3_++;
               _loc6_ = points;
               _loc8_ = _loc2_[int(length - 1) - _loc5_];
               _loc7_ = new GeomVert(new Vec2(_loc8_.px,_loc8_.py),false);
               _loc7_.next = _loc6_.next;
               _loc6_.next = _loc7_;
            }
         }
      }
      
      public function verify() : Boolean
      {
         degenerate_edge = degenerateEdges();
         var _loc1_:Number = area();
         ccw_winding = _loc1_ < 0;
         if(_loc1_ * _loc1_ < 1e-99)
         {
            degenerate = true;
         }
         concave = !convex();
         self_intersecting = selfIntersecting();
         return !(degenerate_edge || degenerate || ccw_winding || concave || self_intersecting);
      }
      
      public function toString() : String
      {
         var _loc1_:String = "";
         if(degenerate_edge)
         {
            _loc1_ += "Degenerate edge. ";
         }
         if(ccw_winding)
         {
            _loc1_ += "CCW winding. ";
         }
         if(self_intersecting)
         {
            _loc1_ += "Self-intersecting. ";
         }
         else if(concave)
         {
            _loc1_ += "Concave. ";
         }
         else if(degenerate)
         {
            _loc1_ += "Degenerate. ";
         }
         if(_loc1_ == "")
         {
            _loc1_ = "Okay/Not-Verified";
         }
         return _loc1_;
      }
      
      public function simplify(param1:Number = 400, param2:Number = 10) : void
      {
         var _loc4_:* = null as GeomVert;
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as GeomVert;
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as GeomVert;
         var _loc9_:* = null as GeomVert;
         var _loc10_:* = null as GeomVert;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:* = null as GeomVert;
         var _loc17_:* = null as GeomVert;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         if(length <= 3)
         {
            return;
         }
         var _loc3_:Boolean = true;
         while(_loc3_ && length > 3)
         {
            _loc3_ = false;
            _loc4_ = points.next;
            _loc5_ = null;
            _loc6_ = _loc4_;
            _loc7_ = null;
            while(_loc6_ != _loc5_)
            {
               _loc8_ = _loc6_.next;
               _loc9_ = _loc8_ == _loc5_ ? _loc4_ : _loc8_;
               _loc10_ = _loc9_.next == _loc5_ ? _loc4_ : _loc9_.next;
               _loc11_ = _loc6_.p;
               _loc12_ = _loc9_.p;
               _loc13_ = _loc10_.p;
               _loc14_ = _loc12_.px - _loc11_.px;
               _loc15_ = _loc12_.py - _loc11_.py;
               if(!_loc6_.strict && _loc14_ * _loc14_ + _loc15_ * _loc15_ < param2)
               {
                  _loc17_ = _loc6_;
                  _loc16_ = _loc17_.next;
                  if(_loc7_ == null)
                  {
                     points.next = _loc16_;
                  }
                  else
                  {
                     _loc7_.next = _loc16_;
                  }
                  _loc16_;
                  --length;
                  _loc3_ = true;
                  break;
               }
               _loc18_ = _loc12_.px - _loc13_.px;
               _loc19_ = _loc12_.py - _loc13_.py;
               _loc20_ = _loc18_ * _loc15_ - _loc19_ * _loc14_;
               if(!_loc9_.strict && _loc20_ * _loc20_ < param1)
               {
                  if(_loc9_ == _loc4_)
                  {
                     _loc17_ = _loc9_;
                     _loc16_ = _loc17_.next;
                     points.next = _loc16_;
                     _loc16_;
                  }
                  else
                  {
                     _loc17_ = _loc9_;
                     _loc16_ = _loc17_.next;
                     if(_loc6_ == null)
                     {
                        points.next = _loc16_;
                     }
                     else
                     {
                        _loc6_.next = _loc16_;
                     }
                     _loc16_;
                  }
                  --length;
                  _loc3_ = true;
                  break;
               }
               _loc7_ = _loc6_;
               _loc6_ = _loc8_;
            }
         }
      }
      
      public function selfIntersecting() : Boolean
      {
         var _loc4_:* = null as GeomVert;
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as GeomVert;
         var _loc9_:* = null as GeomVert;
         var _loc10_:* = null as GeomVert;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc1_:GeomVert = points.next;
         var _loc3_:GeomVert = _loc1_;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.next;
            _loc5_ = _loc4_ == null ? _loc1_ : _loc4_;
            _loc6_ = _loc3_.p;
            _loc7_ = _loc5_.p;
            _loc8_ = _loc1_;
            while(_loc8_ != null)
            {
               _loc9_ = _loc8_.next;
               _loc10_ = _loc9_ == null ? _loc1_ : _loc9_;
               if(!(_loc8_ == _loc3_ || _loc8_ == _loc5_ || _loc10_ == _loc3_ || _loc10_ == _loc5_))
               {
                  _loc11_ = _loc8_.p;
                  _loc12_ = _loc10_.p;
                  _loc13_ = _loc6_.px - _loc11_.px;
                  _loc14_ = _loc6_.py - _loc11_.py;
                  _loc15_ = _loc7_.px - _loc6_.px;
                  _loc16_ = _loc7_.py - _loc6_.py;
                  _loc17_ = _loc12_.px - _loc11_.px;
                  _loc18_ = _loc12_.py - _loc11_.py;
                  _loc19_ = _loc17_ * _loc16_ - _loc18_ * _loc15_;
                  if(_loc19_ * _loc19_ < 1e-99 ? false : (_loc19_ = 1 / _loc19_,_loc20_ = (_loc13_ * _loc18_ - _loc14_ * _loc17_) * _loc19_,_loc20_ < 1e-99 || _loc20_ > 1 - 1e-99 ? false : (_loc21_ = (_loc13_ * _loc16_ - _loc14_ * _loc15_) * _loc19_,_loc21_ < 1e-99 || _loc21_ > 1 - 1e-99 ? false : true)))
                  {
                     return true;
                  }
               }
               _loc8_ = _loc9_;
            }
            _loc3_ = _loc4_;
         }
         return false;
      }
      
      public function notch(param1:GeomVert, param2:GeomVert) : Boolean
      {
         var _loc3_:GeomVert = param2.next == null ? points.next : param2.next;
         var _loc4_:Vec2 = param1.p;
         var _loc5_:Vec2 = param2.p;
         var _loc6_:Vec2 = _loc3_.p;
         var _loc7_:Number = _loc6_.px - _loc5_.px;
         var _loc8_:Number = _loc6_.py - _loc5_.py;
         var _loc9_:Number = _loc4_.px - _loc5_.px;
         var _loc10_:Number = _loc4_.py - _loc5_.py;
         return _loc7_ * _loc10_ - _loc8_ * _loc9_ < 0;
      }
      
      public function diagonal(param1:GeomVert, param2:GeomVert) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc13_:* = null as GeomVert;
         var _loc14_:* = null as GeomVert;
         var _loc15_:* = null as GeomVert;
         var _loc16_:* = null as GeomVert;
         var _loc17_:* = null as Vec2;
         var _loc18_:* = null as Vec2;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:* = null as Vec2;
         var _loc25_:* = null as Vec2;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc3_:GeomVert = points.next;
         if(param1 == param2 || (param1.next == null ? _loc3_ : param1.next) == param2 || (param2.next == null ? _loc3_ : param2.next) == param1)
         {
            return false;
         }
         var _loc5_:GeomVert = param1;
         var _loc6_:GeomVert = param2;
         var _loc7_:Number = _loc6_.p.px - _loc5_.p.px;
         var _loc8_:Number = _loc6_.p.py - _loc5_.p.py;
         _loc9_ = _loc5_.p.px + _loc7_ * 0.02;
         _loc10_ = _loc5_.p.py + _loc8_ * 0.02;
         var _loc11_:Boolean = false;
         var _loc12_:GeomVert = points.next;
         _loc13_ = null;
         _loc14_ = _loc12_;
         while(_loc14_ != _loc13_)
         {
            _loc15_ = _loc14_.next;
            _loc16_ = _loc15_ == _loc13_ ? _loc12_ : _loc15_;
            _loc17_ = _loc14_.p;
            _loc18_ = _loc16_.p;
            _loc19_ = _loc18_.px - _loc17_.px;
            _loc20_ = _loc18_.py - _loc17_.py;
            _loc21_ = _loc9_ - _loc17_.px;
            _loc22_ = _loc10_ - _loc17_.py;
            _loc23_ = _loc19_ * _loc22_ - _loc20_ * _loc21_;
            if(_loc23_ * _loc23_ < 1e-99)
            {
               _loc23_ = _loc19_ * _loc21_ + _loc20_ * _loc22_;
               if(_loc23_ > 1e-99 && _loc23_ < Math.sqrt(_loc19_ * _loc19_ + _loc20_ * _loc20_) - 1e-99)
               {
                  _loc11_ = true;
                  break;
               }
            }
            if(_loc18_.py < _loc10_ && _loc17_.py >= _loc10_ || _loc17_.py < _loc10_ && _loc18_.py >= _loc10_)
            {
               if(_loc18_.px + (_loc10_ - _loc18_.py) / (_loc17_.py - _loc18_.py) * (_loc17_.px - _loc18_.px) < _loc9_)
               {
                  _loc11_ = !_loc11_;
               }
            }
            _loc14_ = _loc15_;
         }
         if(!_loc11_)
         {
            return false;
         }
         _loc9_ = _loc5_.p.px + _loc7_ * 0.04;
         _loc10_ = _loc5_.p.py + _loc8_ * 0.04;
         _loc11_ = false;
         _loc12_ = points.next;
         _loc13_ = null;
         _loc14_ = _loc12_;
         while(_loc14_ != _loc13_)
         {
            _loc15_ = _loc14_.next;
            _loc16_ = _loc15_ == _loc13_ ? _loc12_ : _loc15_;
            _loc17_ = _loc14_.p;
            _loc18_ = _loc16_.p;
            _loc19_ = _loc18_.px - _loc17_.px;
            _loc20_ = _loc18_.py - _loc17_.py;
            _loc21_ = _loc9_ - _loc17_.px;
            _loc22_ = _loc10_ - _loc17_.py;
            _loc23_ = _loc19_ * _loc22_ - _loc20_ * _loc21_;
            if(_loc23_ * _loc23_ < 1e-99)
            {
               _loc23_ = _loc19_ * _loc21_ + _loc20_ * _loc22_;
               if(_loc23_ > 1e-99 && _loc23_ < Math.sqrt(_loc19_ * _loc19_ + _loc20_ * _loc20_) - 1e-99)
               {
                  _loc11_ = true;
                  break;
               }
            }
            if(_loc18_.py < _loc10_ && _loc17_.py >= _loc10_ || _loc17_.py < _loc10_ && _loc18_.py >= _loc10_)
            {
               if(_loc18_.px + (_loc10_ - _loc18_.py) / (_loc17_.py - _loc18_.py) * (_loc17_.px - _loc18_.px) < _loc9_)
               {
                  _loc11_ = !_loc11_;
               }
            }
            _loc14_ = _loc15_;
         }
         if(!_loc11_)
         {
            return false;
         }
         _loc12_ = _loc3_;
         while(_loc12_ != null)
         {
            _loc13_ = _loc12_.next;
            _loc14_ = _loc13_ == null ? _loc3_ : _loc13_;
            if(!(_loc12_ == param1 || _loc12_ == param2 || _loc14_ == param1 || _loc14_ == param2))
            {
               _loc15_ = _loc12_;
               _loc16_ = _loc14_;
               _loc17_ = _loc5_.p;
               _loc18_ = _loc6_.p;
               _loc24_ = _loc15_.p;
               _loc25_ = _loc16_.p;
               _loc9_ = _loc17_.px - _loc24_.px;
               _loc10_ = _loc17_.py - _loc24_.py;
               _loc19_ = _loc18_.px - _loc17_.px;
               _loc20_ = _loc18_.py - _loc17_.py;
               _loc21_ = _loc25_.px - _loc24_.px;
               _loc22_ = _loc25_.py - _loc24_.py;
               _loc23_ = _loc21_ * _loc20_ - _loc22_ * _loc19_;
               if(_loc23_ * _loc23_ < 1e-99 ? false : (_loc23_ = 1 / _loc23_,_loc26_ = (_loc9_ * _loc22_ - _loc10_ * _loc21_) * _loc23_,_loc26_ < 1e-99 || _loc26_ > 1 - 1e-99 ? false : (_loc27_ = (_loc9_ * _loc20_ - _loc10_ * _loc19_) * _loc23_,_loc27_ < 1e-99 || _loc27_ > 1 - 1e-99 ? false : true)))
               {
                  return false;
               }
            }
            _loc12_ = _loc13_;
         }
         return true;
      }
      
      public function degenerateEdges() : Boolean
      {
         var _loc4_:* = null as GeomVert;
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc1_:GeomVert = points.next;
         var _loc3_:GeomVert = _loc1_;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.next;
            _loc5_ = _loc4_ == null ? _loc1_ : _loc4_;
            _loc6_ = _loc3_.p;
            _loc7_ = _loc5_.p;
            _loc8_ = _loc7_.px - _loc6_.px;
            _loc9_ = _loc7_.py - _loc6_.py;
            if(_loc8_ * _loc8_ + _loc9_ * _loc9_ < 1e-99)
            {
               return true;
            }
            _loc3_ = _loc4_;
         }
         return false;
      }
      
      public function decompose() : CxFastList_GeomPoly
      {
         var _loc3_:* = null as CxFastNode_GeomPoly;
         var _loc4_:* = null as CxFastNode_GeomPoly;
         var _loc5_:* = null as Allocator;
         var _loc6_:* = null as CxFastNode_GeomPoly;
         var _loc7_:* = null as GeomPoly;
         var _loc1_:CxFastList_GeomPoly = new CxFastList_GeomPoly();
         var _loc2_:CxFastList_GeomPoly = new CxFastList_GeomPoly();
         _loc5_ = _loc2_.alloc;
         _loc4_ = _loc5_.pool_CxFastNode_GeomPoly == null ? new CxFastNode_GeomPoly() : (_loc6_ = _loc5_.pool_CxFastNode_GeomPoly,_loc5_.pool_CxFastNode_GeomPoly = _loc6_.next,_loc6_);
         _loc4_.elt = this;
         _loc3_ = _loc4_;
         _loc3_.next = _loc2_.head;
         _loc2_.head = _loc3_;
         while(_loc2_.head != null)
         {
            _loc7_ = _loc2_.head.elt;
            if(_loc7_.convex())
            {
               _loc5_ = _loc1_.alloc;
               _loc4_ = _loc5_.pool_CxFastNode_GeomPoly == null ? new CxFastNode_GeomPoly() : (_loc6_ = _loc5_.pool_CxFastNode_GeomPoly,_loc5_.pool_CxFastNode_GeomPoly = _loc6_.next,_loc6_);
               _loc4_.elt = _loc7_;
               _loc3_ = _loc4_;
               _loc3_.next = _loc1_.head;
               _loc1_.head = _loc3_;
            }
            else
            {
               _loc7_.convexEar(_loc2_);
            }
            _loc3_ = _loc2_.head;
            _loc2_.head = _loc3_.next;
            _loc5_ = _loc2_.alloc;
            _loc3_.next = _loc5_.pool_CxFastNode_GeomPoly;
            _loc5_.pool_CxFastNode_GeomPoly = _loc3_;
         }
         return _loc1_;
      }
      
      public function cw() : Boolean
      {
         return area() > 0;
      }
      
      public function count() : Number
      {
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as GeomVert;
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as Vec2;
         var _loc9_:* = null as Vec2;
         var _loc10_:* = null as Vec2;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc1_:GeomVert = points.next;
         var _loc3_:GeomVert = _loc1_;
         var _loc4_:Number = 0;
         while(_loc3_ != null)
         {
            _loc5_ = _loc3_.next;
            _loc6_ = _loc5_ == null ? _loc1_ : _loc5_;
            _loc7_ = _loc6_.next == null ? _loc1_ : _loc6_.next;
            _loc8_ = _loc3_.p;
            _loc9_ = _loc6_.p;
            _loc10_ = _loc7_.p;
            _loc11_ = _loc10_.px - _loc9_.px;
            _loc12_ = _loc10_.py - _loc9_.py;
            _loc13_ = _loc9_.px - _loc8_.px;
            _loc14_ = _loc9_.py - _loc8_.py;
            _loc16_ = (_loc11_ * _loc11_ + _loc12_ * _loc12_) * (_loc13_ * _loc13_ + _loc14_ * _loc14_);
            _loc15_ = _loc16_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc16_);
            _loc16_ = (_loc11_ * _loc13_ + _loc12_ * _loc14_) * _loc15_;
            _loc16_ = 2 - _loc16_;
            _loc4_ += _loc16_ * _loc16_;
            _loc3_ = _loc5_;
         }
         return _loc4_;
      }
      
      public function convexEar(param1:CxFastList_GeomPoly) : void
      {
         var _loc2_:* = null as CxFastNode_GeomPoly;
         var _loc3_:* = null as CxFastNode_GeomPoly;
         var _loc4_:* = null as Allocator;
         var _loc5_:* = null as CxFastNode_GeomPoly;
         var _loc6_:Boolean = false;
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as GeomVert;
         var _loc9_:* = null as GeomVert;
         var _loc10_:Boolean = false;
         var _loc11_:* = null as GeomVert;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as Vec2;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:* = null as GeomPoly;
         var _loc20_:int = 0;
         var _loc21_:* = null as GeomVert;
         var _loc22_:int = 0;
         var _loc23_:* = null as GeomVert;
         var _loc24_:* = null as GeomVert;
         var _loc25_:* = null as GeomVert;
         var _loc26_:* = null as GeomPoly;
         var _loc27_:* = null as GeomVert;
         var _loc28_:* = null as GeomVert;
         var _loc29_:* = null as GeomVert;
         var _loc30_:* = null as GeomVert;
         var _loc31_:* = null as GeomVert;
         var _loc32_:* = null as GeomPoly;
         var _loc33_:* = null as GeomPoly;
         var _loc34_:* = null as GeomVert;
         var _loc35_:* = null as GeomVert;
         var _loc36_:* = 0;
         var _loc37_:int = 0;
         while(length != 3)
         {
            _loc6_ = true;
            _loc7_ = null;
            _loc8_ = points.next;
            while(_loc8_ != null)
            {
               _loc9_ = _loc8_;
               if(_loc7_ != null)
               {
                  _loc11_ = _loc8_.next == null ? points.next : _loc8_.next;
                  _loc12_ = _loc7_.p;
                  _loc13_ = _loc8_.p;
                  _loc14_ = _loc11_.p;
                  _loc15_ = _loc14_.px - _loc13_.px;
                  _loc16_ = _loc14_.py - _loc13_.py;
                  _loc17_ = _loc12_.px - _loc13_.px;
                  _loc18_ = _loc12_.py - _loc13_.py;
                  _loc10_ = _loc15_ * _loc18_ - _loc16_ * _loc17_ < 0;
                  if(_loc10_)
                  {
                     _loc6_ = false;
                  }
               }
               _loc7_ = _loc8_;
               _loc8_ = _loc8_.next;
            }
            _loc8_ = points.next;
            _loc9_ = _loc8_.next == null ? points.next : _loc8_.next;
            _loc12_ = _loc7_.p;
            _loc13_ = _loc8_.p;
            _loc14_ = _loc9_.p;
            _loc15_ = _loc14_.px - _loc13_.px;
            _loc16_ = _loc14_.py - _loc13_.py;
            _loc17_ = _loc12_.px - _loc13_.px;
            _loc18_ = _loc12_.py - _loc13_.py;
            _loc10_ = _loc15_ * _loc18_ - _loc16_ * _loc17_ < 0;
            if(_loc10_)
            {
               _loc6_ = false;
            }
            if(_loc6_)
            {
               _loc4_ = param1.alloc;
               _loc3_ = _loc4_.pool_CxFastNode_GeomPoly == null ? new CxFastNode_GeomPoly() : (_loc5_ = _loc4_.pool_CxFastNode_GeomPoly,_loc4_.pool_CxFastNode_GeomPoly = _loc5_.next,_loc5_);
               _loc3_.elt = this;
               _loc2_ = _loc3_;
               _loc2_.next = param1.head;
               param1.head = _loc2_;
               return;
            }
            _loc19_ = null;
            _loc8_ = null;
            _loc20_ = 0;
            _loc15_ = 1.0e+99;
            _loc9_ = points.next;
            _loc11_ = null;
            _loc21_ = _loc9_;
            _loc22_ = 0;
            while(_loc21_ != _loc11_)
            {
               _loc23_ = _loc21_.next;
               _loc24_ = _loc23_ == _loc11_ ? _loc9_ : _loc23_;
               _loc25_ = _loc24_.next == _loc11_ ? _loc9_ : _loc24_.next;
               if(!diagonal(_loc21_,_loc25_))
               {
                  _loc21_ = _loc23_;
                  _loc22_++;
               }
               else
               {
                  _loc26_ = new GeomPoly();
                  _loc26_.length = 3;
                  _loc27_ = _loc26_.points;
                  _loc29_ = _loc25_;
                  _loc12_ = _loc29_.p;
                  _loc28_ = new GeomVert(new Vec2(_loc12_.px,_loc12_.py),_loc29_.strict);
                  _loc28_.next = _loc27_.next;
                  _loc27_.next = _loc28_;
                  _loc27_ = _loc26_.points;
                  _loc29_ = _loc24_;
                  _loc12_ = _loc29_.p;
                  _loc28_ = new GeomVert(new Vec2(_loc12_.px,_loc12_.py),_loc29_.strict);
                  _loc28_.next = _loc27_.next;
                  _loc27_.next = _loc28_;
                  _loc27_ = _loc26_.points;
                  _loc29_ = _loc21_;
                  _loc12_ = _loc29_.p;
                  _loc28_ = new GeomVert(new Vec2(_loc12_.px,_loc12_.py),_loc29_.strict);
                  _loc28_.next = _loc27_.next;
                  _loc27_.next = _loc28_;
                  _loc27_ = null;
                  while(_loc25_ != _loc21_)
                  {
                     _loc25_ = _loc25_.next;
                     if(_loc25_ == _loc11_)
                     {
                        _loc25_ = _loc9_;
                     }
                     if(!diagonal(_loc21_,_loc25_))
                     {
                        break;
                     }
                     _loc28_ = _loc27_;
                     _loc29_ = _loc26_.points;
                     _loc31_ = _loc25_;
                     _loc12_ = _loc31_.p;
                     _loc30_ = new GeomVert(new Vec2(_loc12_.px,_loc12_.py),_loc31_.strict);
                     _loc31_ = _loc30_;
                     _loc27_ = _loc27_ == null ? (_loc31_.next = _loc29_.next,_loc29_.next = _loc31_,_loc29_.next) : ((_loc31_ = _loc30_).next = _loc27_.next,_loc27_.next = _loc31_,_loc31_);
                     if(!_loc26_.convex())
                     {
                        _loc30_ = _loc27_;
                        _loc29_ = _loc30_.next;
                        if(_loc28_ == null)
                        {
                           _loc26_.points.next = _loc29_;
                        }
                        else
                        {
                           _loc28_.next = _loc29_;
                        }
                        _loc29_;
                        _loc27_ = _loc28_;
                        break;
                     }
                     ++_loc26_.length;
                  }
                  _loc33_ = new GeomPoly();
                  _loc33_.length = length;
                  _loc28_ = _loc33_.points;
                  _loc29_ = null;
                  _loc30_ = points.next;
                  while(_loc30_ != null)
                  {
                     _loc31_ = _loc30_;
                     _loc12_ = _loc31_.p;
                     _loc34_ = new GeomVert(new Vec2(_loc12_.px,_loc12_.py),_loc31_.strict);
                     _loc35_ = _loc34_;
                     _loc29_ = _loc29_ == null ? (_loc35_.next = _loc28_.next,_loc28_.next = _loc35_,_loc28_.next) : ((_loc35_ = _loc34_).next = _loc29_.next,_loc29_.next = _loc35_,_loc35_);
                     _loc30_ = _loc30_.next;
                  }
                  _loc32_ = _loc33_;
                  _loc36_ = _loc26_.length - 2;
                  _loc37_ = _loc22_;
                  _loc29_ = _loc32_.points.next;
                  while(_loc37_-- > 0)
                  {
                     _loc29_ = _loc29_.next;
                  }
                  _loc28_ = _loc29_;
                  _loc32_.length -= _loc36_;
                  _loc29_ = _loc28_.next;
                  while(_loc36_-- > 0)
                  {
                     if(_loc29_ == null)
                     {
                        _loc29_ = _loc32_.points.next;
                        _loc28_ = null;
                     }
                     _loc31_ = _loc29_;
                     _loc30_ = _loc31_.next;
                     if(_loc28_ == null)
                     {
                        _loc32_.points.next = _loc30_;
                     }
                     else
                     {
                        _loc28_.next = _loc30_;
                     }
                     _loc29_ = _loc30_;
                  }
                  _loc16_ = _loc26_.count() + _loc32_.count();
                  if(_loc16_ < _loc15_)
                  {
                     _loc15_ = _loc16_;
                     _loc8_ = _loc21_;
                     _loc20_ = _loc22_;
                     _loc19_ = _loc26_;
                  }
                  _loc21_ = _loc23_;
                  _loc22_++;
               }
            }
            if(_loc19_ == null)
            {
               return;
            }
            _loc4_ = param1.alloc;
            _loc3_ = _loc4_.pool_CxFastNode_GeomPoly == null ? new CxFastNode_GeomPoly() : (_loc5_ = _loc4_.pool_CxFastNode_GeomPoly,_loc4_.pool_CxFastNode_GeomPoly = _loc5_.next,_loc5_);
            _loc3_.elt = _loc19_;
            _loc2_ = _loc3_;
            _loc2_.next = param1.head;
            param1.head = _loc2_;
            _loc36_ = _loc19_.length - 2;
            _loc37_ = _loc20_;
            _loc24_ = points.next;
            while(_loc37_-- > 0)
            {
               _loc24_ = _loc24_.next;
            }
            _loc23_ = _loc24_;
            _loc24_ = _loc23_.next;
            length -= _loc36_;
            while(_loc36_-- > 0)
            {
               if(_loc24_ == null)
               {
                  _loc24_ = points.next;
                  _loc23_ = null;
               }
               _loc27_ = _loc24_;
               _loc25_ = _loc27_.next;
               if(_loc23_ == null)
               {
                  points.next = _loc25_;
               }
               else
               {
                  _loc23_.next = _loc25_;
               }
               _loc24_ = _loc25_;
            }
         }
         _loc4_ = param1.alloc;
         _loc3_ = _loc4_.pool_CxFastNode_GeomPoly == null ? new CxFastNode_GeomPoly() : (_loc5_ = _loc4_.pool_CxFastNode_GeomPoly,_loc4_.pool_CxFastNode_GeomPoly = _loc5_.next,_loc5_);
         _loc3_.elt = this;
         _loc2_ = _loc3_;
         _loc2_.next = param1.head;
         param1.head = _loc2_;
      }
      
      public function convex() : Boolean
      {
         var _loc6_:* = null as GeomVert;
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as GeomVert;
         var _loc9_:* = null as Vec2;
         var _loc10_:* = null as Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:GeomVert = points.next;
         var _loc5_:GeomVert = _loc3_;
         while(_loc5_ != null)
         {
            _loc6_ = _loc5_.next;
            _loc7_ = _loc6_ == null ? _loc3_ : _loc6_;
            _loc8_ = _loc7_.next == null ? _loc3_ : _loc7_.next;
            _loc9_ = _loc5_.p;
            _loc10_ = _loc7_.p;
            _loc11_ = _loc8_.p;
            _loc12_ = _loc11_.px - _loc10_.px;
            _loc13_ = _loc11_.py - _loc10_.py;
            _loc14_ = _loc10_.px - _loc9_.px;
            _loc15_ = _loc10_.py - _loc9_.py;
            _loc16_ = _loc12_ * _loc15_ - _loc13_ * _loc14_;
            if(_loc16_ > 1e-99)
            {
               _loc2_ = true;
            }
            if(_loc16_ < -1e-99)
            {
               _loc1_ = true;
            }
            if(_loc2_ && _loc1_)
            {
               return false;
            }
            _loc5_ = _loc6_;
         }
         return true;
      }
      
      public function contains(param1:Number, param2:Number) : Boolean
      {
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as GeomVert;
         var _loc9_:* = null as Vec2;
         var _loc10_:* = null as Vec2;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc4_:GeomVert = points.next;
         var _loc6_:GeomVert = _loc4_;
         while(_loc6_ != null)
         {
            _loc7_ = _loc6_.next;
            _loc8_ = _loc7_ == null ? _loc4_ : _loc7_;
            _loc9_ = _loc6_.p;
            _loc10_ = _loc8_.p;
            _loc11_ = _loc10_.px - _loc9_.px;
            _loc12_ = _loc10_.py - _loc9_.py;
            _loc13_ = param1 - _loc9_.px;
            _loc14_ = param2 - _loc9_.py;
            _loc15_ = _loc11_ * _loc14_ - _loc12_ * _loc13_;
            if(_loc15_ * _loc15_ < 1e-99)
            {
               _loc15_ = _loc11_ * _loc13_ + _loc12_ * _loc14_;
               if(_loc15_ > 1e-99 && _loc15_ < Math.sqrt(_loc11_ * _loc11_ + _loc12_ * _loc12_) - 1e-99)
               {
                  _loc3_ = true;
                  break;
               }
            }
            if(_loc10_.py < param2 && _loc9_.py >= param2 || _loc9_.py < param2 && _loc10_.py >= param2)
            {
               if(_loc10_.px + (param2 - _loc10_.py) / (_loc9_.py - _loc10_.py) * (_loc9_.px - _loc10_.px) < param1)
               {
                  _loc3_ = !_loc3_;
               }
            }
            _loc6_ = _loc7_;
         }
         return _loc3_;
      }
      
      public function clone() : GeomPoly
      {
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as GeomVert;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as GeomVert;
         var _loc1_:GeomPoly = new GeomPoly();
         _loc1_.length = length;
         var _loc2_:GeomVert = _loc1_.points;
         var _loc3_:GeomVert = null;
         var _loc4_:GeomVert = points.next;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_;
            _loc7_ = _loc5_.p;
            _loc6_ = new GeomVert(new Vec2(_loc7_.px,_loc7_.py),_loc5_.strict);
            _loc8_ = _loc6_;
            _loc3_ = _loc3_ == null ? (_loc8_.next = _loc2_.next,_loc2_.next = _loc8_,_loc2_.next) : ((_loc8_ = _loc6_).next = _loc3_.next,_loc3_.next = _loc8_,_loc8_);
            _loc4_ = _loc4_.next;
         }
         return _loc1_;
      }
      
      public function area() : Number
      {
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as GeomVert;
         var _loc7_:* = null as GeomVert;
         var _loc8_:* = null as Vec2;
         var _loc9_:* = null as Vec2;
         var _loc10_:* = null as Vec2;
         var _loc1_:Number = 0;
         var _loc2_:GeomVert = points.next;
         var _loc4_:GeomVert = _loc2_;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_.next;
            _loc6_ = _loc5_ == null ? _loc2_ : _loc5_;
            _loc7_ = _loc6_.next == null ? _loc2_ : _loc6_.next;
            _loc8_ = _loc4_.p;
            _loc9_ = _loc6_.p;
            _loc10_ = _loc7_.p;
            _loc1_ += _loc9_.px * (_loc10_.py - _loc8_.py);
            _loc4_ = _loc5_;
         }
         return _loc1_ * 0.5;
      }
   }
}

