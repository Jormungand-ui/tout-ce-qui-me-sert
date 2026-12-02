package nape.dynamics
{
   import cx.Allocator;
   import cx.CxFastList_Contact;
   import cx.CxFastNode_Contact;
   import flash.Boot;
   import nape.geom.AABB;
   import nape.geom.Axis;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Particle;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   
   public class Collide
   {
      
      public var alloc:Allocator;
      
      public function Collide(param1:Allocator = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         alloc = param1;
      }
      
      public function testCollide_Shape_Shape(param1:Shape, param2:Shape) : Boolean
      {
         var _loc3_:* = null as AABB;
         var _loc4_:* = null as AABB;
         var _loc5_:* = null as Polygon;
         var _loc6_:* = null as Polygon;
         var _loc7_:Boolean = false;
         var _loc8_:Number = NaN;
         var _loc9_:* = null as Axis;
         var _loc10_:* = null as Axis;
         var _loc11_:* = null as Axis;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = null as Vec2;
         var _loc15_:* = null as Vec2;
         var _loc16_:Number = NaN;
         var _loc17_:* = null as Axis;
         var _loc18_:Number = NaN;
         var _loc19_:* = null as Circle;
         var _loc20_:* = null as Vec2;
         var _loc21_:* = null as Vec2;
         var _loc22_:* = null as Vec2;
         var _loc23_:Number = NaN;
         var _loc24_:* = null as Circle;
         if(param2.type == 1)
         {
            _loc3_ = param1.aabb;
            _loc4_ = param2.aabb;
            if(_loc4_.miny > _loc3_.maxy || _loc3_.miny > _loc4_.maxy || _loc4_.minx > _loc3_.maxx || _loc3_.minx > _loc4_.maxx)
            {
               return false;
            }
            else if(param1.type == 1)
            {
               _loc5_ = param1.polygon;
               _loc6_ = param2.polygon;
               _loc7_ = true;
               _loc8_ = -1.0e+99;
               _loc9_ = null;
               _loc10_ = _loc5_.paxi.next;
               while(_loc10_ != null)
               {
                  _loc11_ = _loc10_;
                  _loc13_ = 1.0e+99;
                  _loc14_ = _loc6_.pverts.next;
                  while(_loc14_ != null)
                  {
                     _loc15_ = _loc14_;
                     _loc16_ = _loc11_.nx * _loc15_.px + _loc11_.ny * _loc15_.py;
                     if(_loc16_ < _loc13_)
                     {
                        _loc13_ = _loc16_;
                     }
                     _loc14_ = _loc14_.next;
                  }
                  _loc12_ = _loc13_ - _loc11_.d;
                  if(_loc12_ > 0)
                  {
                     _loc7_ = false;
                     break;
                  }
                  if(_loc12_ > _loc8_)
                  {
                     _loc8_ = _loc12_;
                     _loc9_ = _loc11_;
                  }
                  _loc10_ = _loc10_.next;
               }
               if(_loc7_)
               {
                  _loc12_ = -1.0e+99;
                  _loc10_ = null;
                  _loc11_ = _loc6_.paxi.next;
                  while(_loc11_ != null)
                  {
                     _loc17_ = _loc11_;
                     _loc16_ = 1.0e+99;
                     _loc14_ = _loc5_.pverts.next;
                     while(_loc14_ != null)
                     {
                        _loc15_ = _loc14_;
                        _loc18_ = _loc17_.nx * _loc15_.px + _loc17_.ny * _loc15_.py;
                        if(_loc18_ < _loc16_)
                        {
                           _loc16_ = _loc18_;
                        }
                        _loc14_ = _loc14_.next;
                     }
                     _loc13_ = _loc16_ - _loc17_.d;
                     if(_loc13_ > 0)
                     {
                        _loc7_ = false;
                        break;
                     }
                     if(_loc13_ > _loc12_)
                     {
                        _loc12_ = _loc13_;
                        _loc10_ = _loc17_;
                     }
                     _loc11_ = _loc11_.next;
                  }
                  return _loc7_;
               }
               else
               {
                  return false;
               }
            }
            else
            {
               _loc19_ = param1.circle;
               _loc5_ = param2.polygon;
               _loc9_ = null;
               _loc14_ = null;
               _loc7_ = true;
               _loc8_ = -1.0e+99;
               _loc15_ = _loc5_.pverts.next;
               _loc10_ = _loc5_.paxi.next;
               while(_loc10_ != null)
               {
                  _loc11_ = _loc10_;
                  _loc12_ = _loc11_.nx * _loc19_.centre.px + _loc11_.ny * _loc19_.centre.py - _loc11_.d - _loc19_.r;
                  if(_loc12_ > 0)
                  {
                     _loc7_ = false;
                     break;
                  }
                  if(_loc12_ > _loc8_)
                  {
                     _loc8_ = _loc12_;
                     _loc9_ = _loc11_;
                     _loc14_ = _loc15_;
                  }
                  _loc15_ = _loc15_.next;
                  _loc10_ = _loc10_.next;
               }
               _loc23_ = _loc16_ * _loc16_ + _loc18_ * _loc18_;
               _loc12_ = _loc9_.nx * _loc19_.centre.py - _loc9_.ny * _loc19_.centre.px;
               return _loc7_ ? (_loc20_ = _loc14_,_loc21_ = _loc14_.next == null ? _loc5_.pverts.next : _loc14_.next,_loc12_ < _loc9_.nx * _loc21_.py - _loc9_.ny * _loc21_.px ? (_loc22_ = _loc19_.centre,_loc13_ = _loc19_.r,_loc16_ = _loc21_.px - _loc22_.px,_loc18_ = _loc21_.py - _loc22_.py,_loc23_ < _loc13_ * _loc13_) : (_loc12_ >= _loc9_.nx * _loc20_.py - _loc9_.ny * _loc20_.px ? (_loc22_ = _loc19_.centre,_loc13_ = _loc19_.r,_loc16_ = _loc20_.px - _loc22_.px,_loc18_ = _loc20_.py - _loc22_.py,(_loc23_ = _loc16_ * _loc16_ + _loc18_ * _loc18_) < _loc13_ * _loc13_) : true)) : false;
            }
         }
         _loc19_ = param1.circle;
         _loc24_ = param2.circle;
         _loc14_ = _loc19_.centre;
         _loc15_ = _loc24_.centre;
         _loc8_ = _loc19_.r + _loc24_.r;
         _loc12_ = _loc15_.px - _loc14_.px;
         _loc13_ = _loc15_.py - _loc14_.py;
         _loc16_ = _loc12_ * _loc12_ + _loc13_ * _loc13_;
         return _loc16_ < _loc8_ * _loc8_;
      }
      
      public function testCollide_Shape_Particle(param1:Shape, param2:Particle) : Boolean
      {
         var _loc3_:* = null as AABB;
         var _loc4_:* = null as AABB;
         var _loc5_:Number = NaN;
         var _loc6_:* = null as Axis;
         var _loc7_:Boolean = false;
         var _loc8_:* = null as Axis;
         var _loc9_:* = null as Axis;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Circle;
         var _loc12_:* = null as Vec2;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         if(param1.type == 1)
         {
            _loc3_ = param1.aabb;
            _loc4_ = param2.aabb;
            if(_loc4_.miny > _loc3_.maxy || _loc3_.miny > _loc4_.maxy || _loc4_.minx > _loc3_.maxx || _loc3_.minx > _loc4_.maxx)
            {
               return false;
            }
            else
            {
               _loc5_ = -1.0e+99;
               _loc6_ = null;
               _loc7_ = true;
               _loc8_ = param1.polygon.paxi.next;
               while(_loc8_ != null)
               {
                  _loc9_ = _loc8_;
                  _loc10_ = _loc9_.nx * param2.px + _loc9_.ny * param2.py - _loc9_.d - 1.5;
                  if(_loc10_ > 0)
                  {
                     _loc7_ = false;
                     break;
                  }
                  if(_loc10_ > _loc5_)
                  {
                     _loc5_ = _loc10_;
                     _loc6_ = _loc9_;
                  }
                  _loc8_ = _loc8_.next;
               }
               return _loc7_;
            }
         }
         _loc11_ = param1.circle;
         _loc12_ = _loc11_.centre;
         _loc5_ = _loc11_.r + 1.5;
         _loc10_ = param2.px - _loc12_.px;
         _loc13_ = param2.py - _loc12_.py;
         _loc14_ = _loc10_ * _loc10_ + _loc13_ * _loc13_;
         return _loc14_ < _loc5_ * _loc5_;
      }
      
      public function polyPartContains(param1:Polygon, param2:Vec2, param3:Number, param4:Number) : Boolean
      {
         var _loc7_:* = null as Axis;
         var _loc5_:Boolean = true;
         var _loc6_:Axis = param1.paxi.next;
         while(_loc6_ != null)
         {
            _loc7_ = _loc6_;
            if(_loc7_.nx * param3 + _loc7_.ny * param4 < 0)
            {
               _loc6_ = _loc6_.next;
            }
            else
            {
               if(_loc7_.nx * param2.px + _loc7_.ny * param2.py > _loc7_.d)
               {
                  _loc5_ = false;
                  break;
               }
               _loc6_ = _loc6_.next;
            }
         }
         return _loc5_;
      }
      
      public function polyContains(param1:Polygon, param2:Vec2) : Boolean
      {
         var _loc5_:* = null as Axis;
         var _loc3_:Boolean = false;
         var _loc4_:Axis = param1.paxi.next;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_;
            if(_loc5_.nx * param2.px + _loc5_.ny * param2.py > _loc5_.d)
            {
               _loc3_ = true;
               break;
            }
            _loc4_ = _loc4_.next;
         }
         return !_loc3_;
      }
      
      public function polyAxisProject(param1:Axis, param2:Polygon) : Number
      {
         var _loc5_:* = null as Vec2;
         var _loc6_:Number = NaN;
         var _loc3_:Number = 1.0e+99;
         var _loc4_:Vec2 = param2.pverts.next;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_;
            _loc6_ = param1.nx * _loc5_.px + param1.ny * _loc5_.py;
            if(_loc6_ < _loc3_)
            {
               _loc3_ = _loc6_;
            }
            _loc4_ = _loc4_.next;
         }
         return _loc3_ - param1.d;
      }
      
      public function poly2poly_true_true_true_true(param1:Polygon, param2:Polygon, param3:Arbiter_true_true_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc8_:* = null as Axis;
         var _loc9_:* = null as Axis;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Axis;
         var _loc16_:Number = NaN;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = false;
         var _loc21_:* = null as Contact;
         var _loc22_:* = null as CxFastNode_Contact;
         var _loc23_:* = null as Contact;
         var _loc24_:* = null as Allocator;
         var _loc25_:* = null as CxFastList_Contact;
         var _loc26_:* = null as CxFastNode_Contact;
         var _loc27_:* = null as CxFastNode_Contact;
         var _loc5_:Boolean = true;
         var _loc6_:Number = -1.0e+99;
         var _loc7_:Axis = null;
         _loc8_ = param1.paxi.next;
         while(_loc8_ != null)
         {
            _loc9_ = _loc8_;
            _loc11_ = 1.0e+99;
            _loc12_ = param2.pverts.next;
            while(_loc12_ != null)
            {
               _loc13_ = _loc12_;
               _loc14_ = _loc9_.nx * _loc13_.px + _loc9_.ny * _loc13_.py;
               if(_loc14_ < _loc11_)
               {
                  _loc11_ = _loc14_;
               }
               _loc12_ = _loc12_.next;
            }
            _loc10_ = _loc11_ - _loc9_.d;
            if(_loc10_ > 0)
            {
               _loc5_ = false;
               break;
            }
            if(_loc10_ > _loc6_)
            {
               _loc6_ = _loc10_;
               _loc7_ = _loc9_;
            }
            _loc8_ = _loc8_.next;
         }
         if(_loc5_)
         {
            _loc10_ = -1.0e+99;
            _loc8_ = null;
            _loc9_ = param2.paxi.next;
            while(_loc9_ != null)
            {
               _loc15_ = _loc9_;
               _loc14_ = 1.0e+99;
               _loc12_ = param1.pverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc16_ = _loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py;
                  if(_loc16_ < _loc14_)
                  {
                     _loc14_ = _loc16_;
                  }
                  _loc12_ = _loc12_.next;
               }
               _loc11_ = _loc14_ - _loc15_.d;
               if(_loc11_ > 0)
               {
                  _loc5_ = false;
                  break;
               }
               if(_loc11_ > _loc10_)
               {
                  _loc10_ = _loc11_;
                  _loc8_ = _loc15_;
               }
               _loc9_ = _loc9_.next;
            }
            if(!_loc5_)
            {
               return false;
            }
            if(_loc6_ > _loc10_)
            {
               _loc17_ = 0;
               _loc18_ = 0;
               _loc11_ = _loc7_.nx;
               _loc14_ = _loc7_.ny;
               _loc19_ = true;
               _loc12_ = param1.pverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc20_ = false;
                  _loc9_ = param2.paxi.next;
                  while(_loc9_ != null)
                  {
                     _loc15_ = _loc9_;
                     if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                     {
                        _loc20_ = true;
                        break;
                     }
                     _loc9_ = _loc9_.next;
                  }
                  if(!_loc20_)
                  {
                     if(param4)
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = -_loc11_;
                        _loc21_.ny = -_loc14_;
                        _loc21_.dist = _loc6_;
                        _loc21_.updated = true;
                     }
                     else
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = _loc11_;
                        _loc21_.ny = _loc14_;
                        _loc21_.dist = _loc6_;
                        _loc21_.updated = true;
                     }
                     if(++_loc18_ > 2)
                     {
                        _loc19_ = false;
                        break;
                     }
                  }
                  _loc17_++;
                  _loc12_ = _loc12_.next;
               }
               if(_loc19_)
               {
                  _loc17_ = 1000;
                  _loc12_ = param2.pverts.next;
                  while(_loc12_ != null)
                  {
                     _loc13_ = _loc12_;
                     _loc20_ = false;
                     _loc9_ = param1.paxi.next;
                     while(_loc9_ != null)
                     {
                        _loc15_ = _loc9_;
                        if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                        {
                           _loc20_ = true;
                           break;
                        }
                        _loc9_ = _loc9_.next;
                     }
                     if(!_loc20_)
                     {
                        if(param4)
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = -_loc11_;
                           _loc21_.ny = -_loc14_;
                           _loc21_.dist = _loc6_;
                           _loc21_.updated = true;
                        }
                        else
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = _loc11_;
                           _loc21_.ny = _loc14_;
                           _loc21_.dist = _loc6_;
                           _loc21_.updated = true;
                        }
                        if(++_loc18_ > 2)
                        {
                           _loc19_ = false;
                           break;
                        }
                     }
                     _loc17_++;
                     _loc12_ = _loc12_.next;
                  }
                  if(_loc18_ == 0)
                  {
                     _loc17_ = 0;
                     _loc12_ = param1.pverts.next;
                     while(_loc12_ != null)
                     {
                        _loc13_ = _loc12_;
                        _loc20_ = true;
                        _loc9_ = param2.paxi.next;
                        while(_loc9_ != null)
                        {
                           _loc15_ = _loc9_;
                           if(_loc15_.nx * -_loc11_ + _loc15_.ny * -_loc14_ < 0)
                           {
                              _loc9_ = _loc9_.next;
                           }
                           else
                           {
                              if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                              {
                                 _loc20_ = false;
                                 break;
                              }
                              _loc9_ = _loc9_.next;
                           }
                        }
                        if(_loc20_)
                        {
                           if(param4)
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = -_loc11_;
                              _loc21_.ny = -_loc14_;
                              _loc21_.dist = _loc6_;
                              _loc21_.updated = true;
                           }
                           else
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = _loc11_;
                              _loc21_.ny = _loc14_;
                              _loc21_.dist = _loc6_;
                              _loc21_.updated = true;
                           }
                           if(++_loc18_ > 2)
                           {
                              _loc19_ = false;
                              break;
                           }
                        }
                        _loc17_++;
                        _loc12_ = _loc12_.next;
                     }
                     if(_loc19_)
                     {
                        _loc17_ = 1000;
                        _loc12_ = param2.pverts.next;
                        while(_loc12_ != null)
                        {
                           _loc13_ = _loc12_;
                           _loc20_ = true;
                           _loc9_ = param1.paxi.next;
                           while(_loc9_ != null)
                           {
                              _loc15_ = _loc9_;
                              if(_loc15_.nx * _loc11_ + _loc15_.ny * _loc14_ < 0)
                              {
                                 _loc9_ = _loc9_.next;
                              }
                              else
                              {
                                 if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                                 {
                                    _loc20_ = false;
                                    break;
                                 }
                                 _loc9_ = _loc9_.next;
                              }
                           }
                           if(_loc20_)
                           {
                              if(param4)
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = -_loc11_;
                                 _loc21_.ny = -_loc14_;
                                 _loc21_.dist = _loc6_;
                                 _loc21_.updated = true;
                              }
                              else
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = _loc11_;
                                 _loc21_.ny = _loc14_;
                                 _loc21_.dist = _loc6_;
                                 _loc21_.updated = true;
                              }
                              if(++_loc18_ > 2)
                              {
                                 _loc19_ = false;
                                 break;
                              }
                           }
                           _loc17_++;
                           _loc12_ = _loc12_.next;
                        }
                     }
                  }
               }
            }
            else
            {
               _loc17_ = 0;
               _loc18_ = 0;
               _loc11_ = _loc8_.nx * -1;
               _loc14_ = _loc8_.ny * -1;
               _loc19_ = true;
               _loc12_ = param1.pverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc20_ = false;
                  _loc9_ = param2.paxi.next;
                  while(_loc9_ != null)
                  {
                     _loc15_ = _loc9_;
                     if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                     {
                        _loc20_ = true;
                        break;
                     }
                     _loc9_ = _loc9_.next;
                  }
                  if(!_loc20_)
                  {
                     if(param4)
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = -_loc11_;
                        _loc21_.ny = -_loc14_;
                        _loc21_.dist = _loc10_;
                        _loc21_.updated = true;
                     }
                     else
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = _loc11_;
                        _loc21_.ny = _loc14_;
                        _loc21_.dist = _loc10_;
                        _loc21_.updated = true;
                     }
                     if(++_loc18_ > 2)
                     {
                        _loc19_ = false;
                        break;
                     }
                  }
                  _loc17_++;
                  _loc12_ = _loc12_.next;
               }
               if(_loc19_)
               {
                  _loc17_ = 1000;
                  _loc12_ = param2.pverts.next;
                  while(_loc12_ != null)
                  {
                     _loc13_ = _loc12_;
                     _loc20_ = false;
                     _loc9_ = param1.paxi.next;
                     while(_loc9_ != null)
                     {
                        _loc15_ = _loc9_;
                        if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                        {
                           _loc20_ = true;
                           break;
                        }
                        _loc9_ = _loc9_.next;
                     }
                     if(!_loc20_)
                     {
                        if(param4)
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = -_loc11_;
                           _loc21_.ny = -_loc14_;
                           _loc21_.dist = _loc10_;
                           _loc21_.updated = true;
                        }
                        else
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = _loc11_;
                           _loc21_.ny = _loc14_;
                           _loc21_.dist = _loc10_;
                           _loc21_.updated = true;
                        }
                        if(++_loc18_ > 2)
                        {
                           _loc19_ = false;
                           break;
                        }
                     }
                     _loc17_++;
                     _loc12_ = _loc12_.next;
                  }
                  if(_loc18_ == 0)
                  {
                     _loc17_ = 0;
                     _loc12_ = param1.pverts.next;
                     while(_loc12_ != null)
                     {
                        _loc13_ = _loc12_;
                        _loc20_ = true;
                        _loc9_ = param2.paxi.next;
                        while(_loc9_ != null)
                        {
                           _loc15_ = _loc9_;
                           if(_loc15_.nx * -_loc11_ + _loc15_.ny * -_loc14_ < 0)
                           {
                              _loc9_ = _loc9_.next;
                           }
                           else
                           {
                              if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                              {
                                 _loc20_ = false;
                                 break;
                              }
                              _loc9_ = _loc9_.next;
                           }
                        }
                        if(_loc20_)
                        {
                           if(param4)
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = -_loc11_;
                              _loc21_.ny = -_loc14_;
                              _loc21_.dist = _loc10_;
                              _loc21_.updated = true;
                           }
                           else
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = _loc11_;
                              _loc21_.ny = _loc14_;
                              _loc21_.dist = _loc10_;
                              _loc21_.updated = true;
                           }
                           if(++_loc18_ > 2)
                           {
                              _loc19_ = false;
                              break;
                           }
                        }
                        _loc17_++;
                        _loc12_ = _loc12_.next;
                     }
                     if(_loc19_)
                     {
                        _loc17_ = 1000;
                        _loc12_ = param2.pverts.next;
                        while(_loc12_ != null)
                        {
                           _loc13_ = _loc12_;
                           _loc20_ = true;
                           _loc9_ = param1.paxi.next;
                           while(_loc9_ != null)
                           {
                              _loc15_ = _loc9_;
                              if(_loc15_.nx * _loc11_ + _loc15_.ny * _loc14_ < 0)
                              {
                                 _loc9_ = _loc9_.next;
                              }
                              else
                              {
                                 if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                                 {
                                    _loc20_ = false;
                                    break;
                                 }
                                 _loc9_ = _loc9_.next;
                              }
                           }
                           if(_loc20_)
                           {
                              if(param4)
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = -_loc11_;
                                 _loc21_.ny = -_loc14_;
                                 _loc21_.dist = _loc10_;
                                 _loc21_.updated = true;
                              }
                              else
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = _loc11_;
                                 _loc21_.ny = _loc14_;
                                 _loc21_.dist = _loc10_;
                                 _loc21_.updated = true;
                              }
                              if(++_loc18_ > 2)
                              {
                                 _loc19_ = false;
                                 break;
                              }
                           }
                           _loc17_++;
                           _loc12_ = _loc12_.next;
                        }
                     }
                  }
               }
            }
            return true;
         }
         return false;
      }
      
      public function poly2poly_test(param1:Polygon, param2:Polygon) : Boolean
      {
         var _loc6_:* = null as Axis;
         var _loc7_:* = null as Axis;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:* = null as Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:Number = NaN;
         var _loc13_:* = null as Axis;
         var _loc14_:Number = NaN;
         var _loc3_:Boolean = true;
         var _loc4_:Number = -1.0e+99;
         var _loc5_:Axis = null;
         _loc6_ = param1.paxi.next;
         while(_loc6_ != null)
         {
            _loc7_ = _loc6_;
            _loc9_ = 1.0e+99;
            _loc10_ = param2.pverts.next;
            while(_loc10_ != null)
            {
               _loc11_ = _loc10_;
               _loc12_ = _loc7_.nx * _loc11_.px + _loc7_.ny * _loc11_.py;
               if(_loc12_ < _loc9_)
               {
                  _loc9_ = _loc12_;
               }
               _loc10_ = _loc10_.next;
            }
            _loc8_ = _loc9_ - _loc7_.d;
            if(_loc8_ > 0)
            {
               _loc3_ = false;
               break;
            }
            if(_loc8_ > _loc4_)
            {
               _loc4_ = _loc8_;
               _loc5_ = _loc7_;
            }
            _loc6_ = _loc6_.next;
         }
         if(_loc3_)
         {
            _loc8_ = -1.0e+99;
            _loc6_ = null;
            _loc7_ = param2.paxi.next;
            while(_loc7_ != null)
            {
               _loc13_ = _loc7_;
               _loc12_ = 1.0e+99;
               _loc10_ = param1.pverts.next;
               while(_loc10_ != null)
               {
                  _loc11_ = _loc10_;
                  _loc14_ = _loc13_.nx * _loc11_.px + _loc13_.ny * _loc11_.py;
                  if(_loc14_ < _loc12_)
                  {
                     _loc12_ = _loc14_;
                  }
                  _loc10_ = _loc10_.next;
               }
               _loc9_ = _loc12_ - _loc13_.d;
               if(_loc9_ > 0)
               {
                  _loc3_ = false;
                  break;
               }
               if(_loc9_ > _loc8_)
               {
                  _loc8_ = _loc9_;
                  _loc6_ = _loc13_;
               }
               _loc7_ = _loc7_.next;
            }
            return _loc3_;
         }
         return false;
      }
      
      public function poly2poly_false_false_true_true(param1:Polygon, param2:Polygon, param3:Arbiter_false_false_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc8_:* = null as Axis;
         var _loc9_:* = null as Axis;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Axis;
         var _loc16_:Number = NaN;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = false;
         var _loc21_:* = null as Contact;
         var _loc22_:* = null as CxFastNode_Contact;
         var _loc23_:* = null as Contact;
         var _loc24_:* = null as Allocator;
         var _loc25_:* = null as CxFastList_Contact;
         var _loc26_:* = null as CxFastNode_Contact;
         var _loc27_:* = null as CxFastNode_Contact;
         var _loc5_:Boolean = true;
         var _loc6_:Number = -1.0e+99;
         var _loc7_:Axis = null;
         _loc8_ = param1.paxi.next;
         while(_loc8_ != null)
         {
            _loc9_ = _loc8_;
            _loc11_ = 1.0e+99;
            _loc12_ = param2.pverts.next;
            while(_loc12_ != null)
            {
               _loc13_ = _loc12_;
               _loc14_ = _loc9_.nx * _loc13_.px + _loc9_.ny * _loc13_.py;
               if(_loc14_ < _loc11_)
               {
                  _loc11_ = _loc14_;
               }
               _loc12_ = _loc12_.next;
            }
            _loc10_ = _loc11_ - _loc9_.d;
            if(_loc10_ > 0)
            {
               _loc5_ = false;
               break;
            }
            if(_loc10_ > _loc6_)
            {
               _loc6_ = _loc10_;
               _loc7_ = _loc9_;
            }
            _loc8_ = _loc8_.next;
         }
         if(_loc5_)
         {
            _loc10_ = -1.0e+99;
            _loc8_ = null;
            _loc9_ = param2.paxi.next;
            while(_loc9_ != null)
            {
               _loc15_ = _loc9_;
               _loc14_ = 1.0e+99;
               _loc12_ = param1.pverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc16_ = _loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py;
                  if(_loc16_ < _loc14_)
                  {
                     _loc14_ = _loc16_;
                  }
                  _loc12_ = _loc12_.next;
               }
               _loc11_ = _loc14_ - _loc15_.d;
               if(_loc11_ > 0)
               {
                  _loc5_ = false;
                  break;
               }
               if(_loc11_ > _loc10_)
               {
                  _loc10_ = _loc11_;
                  _loc8_ = _loc15_;
               }
               _loc9_ = _loc9_.next;
            }
            if(!_loc5_)
            {
               return false;
            }
            if(_loc6_ > _loc10_)
            {
               _loc17_ = 0;
               _loc18_ = 0;
               _loc11_ = _loc7_.nx;
               _loc14_ = _loc7_.ny;
               _loc19_ = true;
               _loc12_ = param1.pverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc20_ = false;
                  _loc9_ = param2.paxi.next;
                  while(_loc9_ != null)
                  {
                     _loc15_ = _loc9_;
                     if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                     {
                        _loc20_ = true;
                        break;
                     }
                     _loc9_ = _loc9_.next;
                  }
                  if(!_loc20_)
                  {
                     if(param4)
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = -_loc11_;
                        _loc21_.ny = -_loc14_;
                        _loc21_.dist = _loc6_;
                        _loc21_.updated = true;
                     }
                     else
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = _loc11_;
                        _loc21_.ny = _loc14_;
                        _loc21_.dist = _loc6_;
                        _loc21_.updated = true;
                     }
                     if(++_loc18_ > 2)
                     {
                        _loc19_ = false;
                        break;
                     }
                  }
                  _loc17_++;
                  _loc12_ = _loc12_.next;
               }
               if(_loc19_)
               {
                  _loc17_ = 1000;
                  _loc12_ = param2.pverts.next;
                  while(_loc12_ != null)
                  {
                     _loc13_ = _loc12_;
                     _loc20_ = false;
                     _loc9_ = param1.paxi.next;
                     while(_loc9_ != null)
                     {
                        _loc15_ = _loc9_;
                        if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                        {
                           _loc20_ = true;
                           break;
                        }
                        _loc9_ = _loc9_.next;
                     }
                     if(!_loc20_)
                     {
                        if(param4)
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = -_loc11_;
                           _loc21_.ny = -_loc14_;
                           _loc21_.dist = _loc6_;
                           _loc21_.updated = true;
                        }
                        else
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = _loc11_;
                           _loc21_.ny = _loc14_;
                           _loc21_.dist = _loc6_;
                           _loc21_.updated = true;
                        }
                        if(++_loc18_ > 2)
                        {
                           _loc19_ = false;
                           break;
                        }
                     }
                     _loc17_++;
                     _loc12_ = _loc12_.next;
                  }
                  if(_loc18_ == 0)
                  {
                     _loc17_ = 0;
                     _loc12_ = param1.pverts.next;
                     while(_loc12_ != null)
                     {
                        _loc13_ = _loc12_;
                        _loc20_ = true;
                        _loc9_ = param2.paxi.next;
                        while(_loc9_ != null)
                        {
                           _loc15_ = _loc9_;
                           if(_loc15_.nx * -_loc11_ + _loc15_.ny * -_loc14_ < 0)
                           {
                              _loc9_ = _loc9_.next;
                           }
                           else
                           {
                              if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                              {
                                 _loc20_ = false;
                                 break;
                              }
                              _loc9_ = _loc9_.next;
                           }
                        }
                        if(_loc20_)
                        {
                           if(param4)
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = -_loc11_;
                              _loc21_.ny = -_loc14_;
                              _loc21_.dist = _loc6_;
                              _loc21_.updated = true;
                           }
                           else
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = _loc11_;
                              _loc21_.ny = _loc14_;
                              _loc21_.dist = _loc6_;
                              _loc21_.updated = true;
                           }
                           if(++_loc18_ > 2)
                           {
                              _loc19_ = false;
                              break;
                           }
                        }
                        _loc17_++;
                        _loc12_ = _loc12_.next;
                     }
                     if(_loc19_)
                     {
                        _loc17_ = 1000;
                        _loc12_ = param2.pverts.next;
                        while(_loc12_ != null)
                        {
                           _loc13_ = _loc12_;
                           _loc20_ = true;
                           _loc9_ = param1.paxi.next;
                           while(_loc9_ != null)
                           {
                              _loc15_ = _loc9_;
                              if(_loc15_.nx * _loc11_ + _loc15_.ny * _loc14_ < 0)
                              {
                                 _loc9_ = _loc9_.next;
                              }
                              else
                              {
                                 if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                                 {
                                    _loc20_ = false;
                                    break;
                                 }
                                 _loc9_ = _loc9_.next;
                              }
                           }
                           if(_loc20_)
                           {
                              if(param4)
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = -_loc11_;
                                 _loc21_.ny = -_loc14_;
                                 _loc21_.dist = _loc6_;
                                 _loc21_.updated = true;
                              }
                              else
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = _loc11_;
                                 _loc21_.ny = _loc14_;
                                 _loc21_.dist = _loc6_;
                                 _loc21_.updated = true;
                              }
                              if(++_loc18_ > 2)
                              {
                                 _loc19_ = false;
                                 break;
                              }
                           }
                           _loc17_++;
                           _loc12_ = _loc12_.next;
                        }
                     }
                  }
               }
            }
            else
            {
               _loc17_ = 0;
               _loc18_ = 0;
               _loc11_ = _loc8_.nx * -1;
               _loc14_ = _loc8_.ny * -1;
               _loc19_ = true;
               _loc12_ = param1.pverts.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc20_ = false;
                  _loc9_ = param2.paxi.next;
                  while(_loc9_ != null)
                  {
                     _loc15_ = _loc9_;
                     if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                     {
                        _loc20_ = true;
                        break;
                     }
                     _loc9_ = _loc9_.next;
                  }
                  if(!_loc20_)
                  {
                     if(param4)
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = -_loc11_;
                        _loc21_.ny = -_loc14_;
                        _loc21_.dist = _loc10_;
                        _loc21_.updated = true;
                     }
                     else
                     {
                        _loc21_ = null;
                        _loc22_ = param3.contacts.head;
                        while(_loc22_ != null)
                        {
                           _loc23_ = _loc22_.elt;
                           if(_loc17_ == _loc23_.hash)
                           {
                              _loc21_ = _loc23_;
                              break;
                           }
                           _loc22_ = _loc22_.next;
                        }
                        if(_loc21_ == null)
                        {
                           _loc24_ = param3.alloc;
                           _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                           _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                           _loc21_.hash = _loc17_;
                           _loc21_.jnAcc = _loc21_.jtAcc = 0;
                           _loc21_.sBias = -1;
                           _loc21_.fresh = true;
                           _loc25_ = param3.contacts;
                           _loc24_ = _loc25_.alloc;
                           _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                           _loc26_.elt = _loc21_;
                           _loc22_ = _loc26_;
                           _loc22_.next = _loc25_.head;
                           _loc25_.head = _loc22_;
                        }
                        else
                        {
                           _loc21_.fresh = false;
                        }
                        _loc21_.px = _loc13_.px;
                        _loc21_.py = _loc13_.py;
                        _loc21_.nx = _loc11_;
                        _loc21_.ny = _loc14_;
                        _loc21_.dist = _loc10_;
                        _loc21_.updated = true;
                     }
                     if(++_loc18_ > 2)
                     {
                        _loc19_ = false;
                        break;
                     }
                  }
                  _loc17_++;
                  _loc12_ = _loc12_.next;
               }
               if(_loc19_)
               {
                  _loc17_ = 1000;
                  _loc12_ = param2.pverts.next;
                  while(_loc12_ != null)
                  {
                     _loc13_ = _loc12_;
                     _loc20_ = false;
                     _loc9_ = param1.paxi.next;
                     while(_loc9_ != null)
                     {
                        _loc15_ = _loc9_;
                        if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                        {
                           _loc20_ = true;
                           break;
                        }
                        _loc9_ = _loc9_.next;
                     }
                     if(!_loc20_)
                     {
                        if(param4)
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = -_loc11_;
                           _loc21_.ny = -_loc14_;
                           _loc21_.dist = _loc10_;
                           _loc21_.updated = true;
                        }
                        else
                        {
                           _loc21_ = null;
                           _loc22_ = param3.contacts.head;
                           while(_loc22_ != null)
                           {
                              _loc23_ = _loc22_.elt;
                              if(_loc17_ == _loc23_.hash)
                              {
                                 _loc21_ = _loc23_;
                                 break;
                              }
                              _loc22_ = _loc22_.next;
                           }
                           if(_loc21_ == null)
                           {
                              _loc24_ = param3.alloc;
                              _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                              _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                              _loc21_.hash = _loc17_;
                              _loc21_.jnAcc = _loc21_.jtAcc = 0;
                              _loc21_.sBias = -1;
                              _loc21_.fresh = true;
                              _loc25_ = param3.contacts;
                              _loc24_ = _loc25_.alloc;
                              _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                              _loc26_.elt = _loc21_;
                              _loc22_ = _loc26_;
                              _loc22_.next = _loc25_.head;
                              _loc25_.head = _loc22_;
                           }
                           else
                           {
                              _loc21_.fresh = false;
                           }
                           _loc21_.px = _loc13_.px;
                           _loc21_.py = _loc13_.py;
                           _loc21_.nx = _loc11_;
                           _loc21_.ny = _loc14_;
                           _loc21_.dist = _loc10_;
                           _loc21_.updated = true;
                        }
                        if(++_loc18_ > 2)
                        {
                           _loc19_ = false;
                           break;
                        }
                     }
                     _loc17_++;
                     _loc12_ = _loc12_.next;
                  }
                  if(_loc18_ == 0)
                  {
                     _loc17_ = 0;
                     _loc12_ = param1.pverts.next;
                     while(_loc12_ != null)
                     {
                        _loc13_ = _loc12_;
                        _loc20_ = true;
                        _loc9_ = param2.paxi.next;
                        while(_loc9_ != null)
                        {
                           _loc15_ = _loc9_;
                           if(_loc15_.nx * -_loc11_ + _loc15_.ny * -_loc14_ < 0)
                           {
                              _loc9_ = _loc9_.next;
                           }
                           else
                           {
                              if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                              {
                                 _loc20_ = false;
                                 break;
                              }
                              _loc9_ = _loc9_.next;
                           }
                        }
                        if(_loc20_)
                        {
                           if(param4)
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = -_loc11_;
                              _loc21_.ny = -_loc14_;
                              _loc21_.dist = _loc10_;
                              _loc21_.updated = true;
                           }
                           else
                           {
                              _loc21_ = null;
                              _loc22_ = param3.contacts.head;
                              while(_loc22_ != null)
                              {
                                 _loc23_ = _loc22_.elt;
                                 if(_loc17_ == _loc23_.hash)
                                 {
                                    _loc21_ = _loc23_;
                                    break;
                                 }
                                 _loc22_ = _loc22_.next;
                              }
                              if(_loc21_ == null)
                              {
                                 _loc24_ = param3.alloc;
                                 _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                 _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                 _loc21_.hash = _loc17_;
                                 _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                 _loc21_.sBias = -1;
                                 _loc21_.fresh = true;
                                 _loc25_ = param3.contacts;
                                 _loc24_ = _loc25_.alloc;
                                 _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                 _loc26_.elt = _loc21_;
                                 _loc22_ = _loc26_;
                                 _loc22_.next = _loc25_.head;
                                 _loc25_.head = _loc22_;
                              }
                              else
                              {
                                 _loc21_.fresh = false;
                              }
                              _loc21_.px = _loc13_.px;
                              _loc21_.py = _loc13_.py;
                              _loc21_.nx = _loc11_;
                              _loc21_.ny = _loc14_;
                              _loc21_.dist = _loc10_;
                              _loc21_.updated = true;
                           }
                           if(++_loc18_ > 2)
                           {
                              _loc19_ = false;
                              break;
                           }
                        }
                        _loc17_++;
                        _loc12_ = _loc12_.next;
                     }
                     if(_loc19_)
                     {
                        _loc17_ = 1000;
                        _loc12_ = param2.pverts.next;
                        while(_loc12_ != null)
                        {
                           _loc13_ = _loc12_;
                           _loc20_ = true;
                           _loc9_ = param1.paxi.next;
                           while(_loc9_ != null)
                           {
                              _loc15_ = _loc9_;
                              if(_loc15_.nx * _loc11_ + _loc15_.ny * _loc14_ < 0)
                              {
                                 _loc9_ = _loc9_.next;
                              }
                              else
                              {
                                 if(_loc15_.nx * _loc13_.px + _loc15_.ny * _loc13_.py > _loc15_.d)
                                 {
                                    _loc20_ = false;
                                    break;
                                 }
                                 _loc9_ = _loc9_.next;
                              }
                           }
                           if(_loc20_)
                           {
                              if(param4)
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = -_loc11_;
                                 _loc21_.ny = -_loc14_;
                                 _loc21_.dist = _loc10_;
                                 _loc21_.updated = true;
                              }
                              else
                              {
                                 _loc21_ = null;
                                 _loc22_ = param3.contacts.head;
                                 while(_loc22_ != null)
                                 {
                                    _loc23_ = _loc22_.elt;
                                    if(_loc17_ == _loc23_.hash)
                                    {
                                       _loc21_ = _loc23_;
                                       break;
                                    }
                                    _loc22_ = _loc22_.next;
                                 }
                                 if(_loc21_ == null)
                                 {
                                    _loc24_ = param3.alloc;
                                    _loc21_ = _loc24_.pool_Contact == null ? new Contact() : (_loc23_ = _loc24_.pool_Contact,_loc24_.pool_Contact = _loc23_.next,_loc23_);
                                    _loc21_.cb_rest = _loc21_.cb_dyn = Number(_loc21_.cb_stat = -1);
                                    _loc21_.hash = _loc17_;
                                    _loc21_.jnAcc = _loc21_.jtAcc = 0;
                                    _loc21_.sBias = -1;
                                    _loc21_.fresh = true;
                                    _loc25_ = param3.contacts;
                                    _loc24_ = _loc25_.alloc;
                                    _loc26_ = _loc24_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc27_ = _loc24_.pool_CxFastNode_Contact,_loc24_.pool_CxFastNode_Contact = _loc27_.next,_loc27_);
                                    _loc26_.elt = _loc21_;
                                    _loc22_ = _loc26_;
                                    _loc22_.next = _loc25_.head;
                                    _loc25_.head = _loc22_;
                                 }
                                 else
                                 {
                                    _loc21_.fresh = false;
                                 }
                                 _loc21_.px = _loc13_.px;
                                 _loc21_.py = _loc13_.py;
                                 _loc21_.nx = _loc11_;
                                 _loc21_.ny = _loc14_;
                                 _loc21_.dist = _loc10_;
                                 _loc21_.updated = true;
                              }
                              if(++_loc18_ > 2)
                              {
                                 _loc19_ = false;
                                 break;
                              }
                           }
                           _loc17_++;
                           _loc12_ = _loc12_.next;
                        }
                     }
                  }
               }
            }
            return true;
         }
         return false;
      }
      
      public function poly2particle_true_true_true(param1:Polygon, param2:Particle, param3:Arbiter_true_true_true_false_Shape_Particle) : Boolean
      {
         var _loc8_:* = null as Axis;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Contact;
         var _loc12_:* = null as CxFastNode_Contact;
         var _loc13_:* = null as Contact;
         var _loc14_:* = null as Allocator;
         var _loc15_:Number = NaN;
         var _loc16_:* = null as CxFastList_Contact;
         var _loc17_:* = null as CxFastNode_Contact;
         var _loc18_:* = null as CxFastNode_Contact;
         var _loc4_:Number = -1.0e+99;
         var _loc5_:Axis = null;
         var _loc6_:Boolean = true;
         var _loc7_:Axis = param1.paxi.next;
         while(_loc7_ != null)
         {
            _loc8_ = _loc7_;
            _loc9_ = _loc8_.nx * param2.px + _loc8_.ny * param2.py - _loc8_.d - 1.5;
            if(_loc9_ > 0)
            {
               _loc6_ = false;
               break;
            }
            if(_loc9_ > _loc4_)
            {
               _loc4_ = _loc9_;
               _loc5_ = _loc8_;
            }
            _loc7_ = _loc7_.next;
         }
         if(_loc6_)
         {
            _loc9_ = _loc5_.nx * (1.5 + _loc4_ * 0.5);
            _loc10_ = _loc5_.ny * (1.5 + _loc4_ * 0.5);
            _loc11_ = null;
            _loc12_ = param3.contacts.head;
            while(_loc12_ != null)
            {
               _loc13_ = _loc12_.elt;
               if(0 == _loc13_.hash)
               {
                  _loc11_ = _loc13_;
                  break;
               }
               _loc12_ = _loc12_.next;
            }
            if(_loc11_ == null)
            {
               _loc14_ = param3.alloc;
               _loc11_ = _loc14_.pool_Contact == null ? new Contact() : (_loc13_ = _loc14_.pool_Contact,_loc14_.pool_Contact = _loc13_.next,_loc13_);
               _loc11_.cb_rest = _loc11_.cb_dyn = Number(_loc11_.cb_stat = -1);
               _loc11_.hash = 0;
               _loc11_.jnAcc = _loc11_.jtAcc = 0;
               _loc11_.sBias = -1;
               _loc11_.fresh = true;
               _loc16_ = param3.contacts;
               _loc14_ = _loc16_.alloc;
               _loc17_ = _loc14_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc18_ = _loc14_.pool_CxFastNode_Contact,_loc14_.pool_CxFastNode_Contact = _loc18_.next,_loc18_);
               _loc17_.elt = _loc11_;
               _loc12_ = _loc17_;
               _loc12_.next = _loc16_.head;
               _loc16_.head = _loc12_;
            }
            else
            {
               _loc11_.fresh = false;
            }
            _loc11_.px = param2.px - _loc9_;
            _loc11_.py = param2.py - _loc10_;
            _loc11_.nx = _loc5_.nx;
            _loc11_.ny = _loc5_.ny;
            _loc11_.dist = _loc4_;
            _loc11_.updated = true;
            return true;
         }
         return false;
      }
      
      public function poly2particle_test(param1:Polygon, param2:Particle) : Boolean
      {
         var _loc7_:* = null as Axis;
         var _loc8_:Number = NaN;
         var _loc3_:Number = -1.0e+99;
         var _loc4_:Axis = null;
         var _loc5_:Boolean = true;
         var _loc6_:Axis = param1.paxi.next;
         while(_loc6_ != null)
         {
            _loc7_ = _loc6_;
            _loc8_ = _loc7_.nx * param2.px + _loc7_.ny * param2.py - _loc7_.d - 1.5;
            if(_loc8_ > 0)
            {
               _loc5_ = false;
               break;
            }
            if(_loc8_ > _loc3_)
            {
               _loc3_ = _loc8_;
               _loc4_ = _loc7_;
            }
            _loc6_ = _loc6_.next;
         }
         return _loc5_;
      }
      
      public function poly2particle_false_false_true(param1:Polygon, param2:Particle, param3:Arbiter_false_false_true_false_Shape_Particle) : Boolean
      {
         var _loc8_:* = null as Axis;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Contact;
         var _loc12_:* = null as CxFastNode_Contact;
         var _loc13_:* = null as Contact;
         var _loc14_:* = null as Allocator;
         var _loc15_:Number = NaN;
         var _loc16_:* = null as CxFastList_Contact;
         var _loc17_:* = null as CxFastNode_Contact;
         var _loc18_:* = null as CxFastNode_Contact;
         var _loc4_:Number = -1.0e+99;
         var _loc5_:Axis = null;
         var _loc6_:Boolean = true;
         var _loc7_:Axis = param1.paxi.next;
         while(_loc7_ != null)
         {
            _loc8_ = _loc7_;
            _loc9_ = _loc8_.nx * param2.px + _loc8_.ny * param2.py - _loc8_.d - 1.5;
            if(_loc9_ > 0)
            {
               _loc6_ = false;
               break;
            }
            if(_loc9_ > _loc4_)
            {
               _loc4_ = _loc9_;
               _loc5_ = _loc8_;
            }
            _loc7_ = _loc7_.next;
         }
         if(_loc6_)
         {
            _loc9_ = _loc5_.nx * (1.5 + _loc4_ * 0.5);
            _loc10_ = _loc5_.ny * (1.5 + _loc4_ * 0.5);
            _loc11_ = null;
            _loc12_ = param3.contacts.head;
            while(_loc12_ != null)
            {
               _loc13_ = _loc12_.elt;
               if(0 == _loc13_.hash)
               {
                  _loc11_ = _loc13_;
                  break;
               }
               _loc12_ = _loc12_.next;
            }
            if(_loc11_ == null)
            {
               _loc14_ = param3.alloc;
               _loc11_ = _loc14_.pool_Contact == null ? new Contact() : (_loc13_ = _loc14_.pool_Contact,_loc14_.pool_Contact = _loc13_.next,_loc13_);
               _loc11_.cb_rest = _loc11_.cb_dyn = Number(_loc11_.cb_stat = -1);
               _loc11_.hash = 0;
               _loc11_.jnAcc = _loc11_.jtAcc = 0;
               _loc11_.sBias = -1;
               _loc11_.fresh = true;
               _loc16_ = param3.contacts;
               _loc14_ = _loc16_.alloc;
               _loc17_ = _loc14_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc18_ = _loc14_.pool_CxFastNode_Contact,_loc14_.pool_CxFastNode_Contact = _loc18_.next,_loc18_);
               _loc17_.elt = _loc11_;
               _loc12_ = _loc17_;
               _loc12_.next = _loc16_.head;
               _loc16_.head = _loc12_;
            }
            else
            {
               _loc11_.fresh = false;
            }
            _loc11_.px = param2.px - _loc9_;
            _loc11_.py = param2.py - _loc10_;
            _loc11_.nx = _loc5_.nx;
            _loc11_.ny = _loc5_.ny;
            _loc11_.dist = _loc4_;
            _loc11_.updated = true;
            return true;
         }
         return false;
      }
      
      public function particleQuery_true_true_true(param1:Arbiter_true_true_true_false_Shape_Particle, param2:Vec2, param3:Particle, param4:Number) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = null as Contact;
         var _loc13_:* = null as CxFastNode_Contact;
         var _loc14_:* = null as Contact;
         var _loc15_:* = null as Allocator;
         var _loc16_:Number = NaN;
         var _loc17_:* = null as CxFastList_Contact;
         var _loc18_:* = null as CxFastNode_Contact;
         var _loc19_:* = null as CxFastNode_Contact;
         var _loc5_:Number = param4 + 1.5;
         var _loc6_:Number = param3.px - param2.px;
         var _loc7_:Number = param3.py - param2.py;
         var _loc8_:Number = _loc6_ * _loc6_ + _loc7_ * _loc7_;
         if(_loc8_ >= _loc5_ * _loc5_)
         {
            return false;
         }
         _loc9_ = _loc8_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc8_);
         _loc10_ = _loc9_ < 1e-99 ? 1.0e+99 : 1 / _loc9_;
         _loc11_ = 0.5 + (param4 - 0.5 * _loc5_) * _loc9_;
         _loc12_ = null;
         _loc13_ = param1.contacts.head;
         while(_loc13_ != null)
         {
            _loc14_ = _loc13_.elt;
            if(0 == _loc14_.hash)
            {
               _loc12_ = _loc14_;
               break;
            }
            _loc13_ = _loc13_.next;
         }
         if(_loc12_ == null)
         {
            _loc15_ = param1.alloc;
            _loc12_ = _loc15_.pool_Contact == null ? new Contact() : (_loc14_ = _loc15_.pool_Contact,_loc15_.pool_Contact = _loc14_.next,_loc14_);
            _loc12_.cb_rest = _loc12_.cb_dyn = Number(_loc12_.cb_stat = -1);
            _loc12_.hash = 0;
            _loc12_.jnAcc = _loc12_.jtAcc = 0;
            _loc12_.sBias = -1;
            _loc12_.fresh = true;
            _loc17_ = param1.contacts;
            _loc15_ = _loc17_.alloc;
            _loc18_ = _loc15_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc19_ = _loc15_.pool_CxFastNode_Contact,_loc15_.pool_CxFastNode_Contact = _loc19_.next,_loc19_);
            _loc18_.elt = _loc12_;
            _loc13_ = _loc18_;
            _loc13_.next = _loc17_.head;
            _loc17_.head = _loc13_;
         }
         else
         {
            _loc12_.fresh = false;
         }
         _loc12_.px = param2.px + _loc6_ * _loc11_;
         _loc12_.py = param2.py + _loc7_ * _loc11_;
         _loc12_.nx = _loc6_ * _loc9_;
         _loc12_.ny = _loc7_ * _loc9_;
         _loc12_.dist = _loc10_ - _loc5_;
         _loc12_.updated = true;
         return true;
      }
      
      public function particleQuery_test(param1:Vec2, param2:Particle, param3:Number) : Boolean
      {
         var _loc4_:Number = param3 + 1.5;
         var _loc5_:Number = param2.px - param1.px;
         var _loc6_:Number = param2.py - param1.py;
         var _loc7_:Number = _loc5_ * _loc5_ + _loc6_ * _loc6_;
         return _loc7_ < _loc4_ * _loc4_;
      }
      
      public function particleQuery_false_false_true(param1:Arbiter_false_false_true_false_Shape_Particle, param2:Vec2, param3:Particle, param4:Number) : Boolean
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = null as Contact;
         var _loc13_:* = null as CxFastNode_Contact;
         var _loc14_:* = null as Contact;
         var _loc15_:* = null as Allocator;
         var _loc16_:Number = NaN;
         var _loc17_:* = null as CxFastList_Contact;
         var _loc18_:* = null as CxFastNode_Contact;
         var _loc19_:* = null as CxFastNode_Contact;
         var _loc5_:Number = param4 + 1.5;
         var _loc6_:Number = param3.px - param2.px;
         var _loc7_:Number = param3.py - param2.py;
         var _loc8_:Number = _loc6_ * _loc6_ + _loc7_ * _loc7_;
         if(_loc8_ >= _loc5_ * _loc5_)
         {
            return false;
         }
         _loc9_ = _loc8_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc8_);
         _loc10_ = _loc9_ < 1e-99 ? 1.0e+99 : 1 / _loc9_;
         _loc11_ = 0.5 + (param4 - 0.5 * _loc5_) * _loc9_;
         _loc12_ = null;
         _loc13_ = param1.contacts.head;
         while(_loc13_ != null)
         {
            _loc14_ = _loc13_.elt;
            if(0 == _loc14_.hash)
            {
               _loc12_ = _loc14_;
               break;
            }
            _loc13_ = _loc13_.next;
         }
         if(_loc12_ == null)
         {
            _loc15_ = param1.alloc;
            _loc12_ = _loc15_.pool_Contact == null ? new Contact() : (_loc14_ = _loc15_.pool_Contact,_loc15_.pool_Contact = _loc14_.next,_loc14_);
            _loc12_.cb_rest = _loc12_.cb_dyn = Number(_loc12_.cb_stat = -1);
            _loc12_.hash = 0;
            _loc12_.jnAcc = _loc12_.jtAcc = 0;
            _loc12_.sBias = -1;
            _loc12_.fresh = true;
            _loc17_ = param1.contacts;
            _loc15_ = _loc17_.alloc;
            _loc18_ = _loc15_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc19_ = _loc15_.pool_CxFastNode_Contact,_loc15_.pool_CxFastNode_Contact = _loc19_.next,_loc19_);
            _loc18_.elt = _loc12_;
            _loc13_ = _loc18_;
            _loc13_.next = _loc17_.head;
            _loc17_.head = _loc13_;
         }
         else
         {
            _loc12_.fresh = false;
         }
         _loc12_.px = param2.px + _loc6_ * _loc11_;
         _loc12_.py = param2.py + _loc7_ * _loc11_;
         _loc12_.nx = _loc6_ * _loc9_;
         _loc12_.ny = _loc7_ * _loc9_;
         _loc12_.dist = _loc10_ - _loc5_;
         _loc12_.updated = true;
         return true;
      }
      
      public function partContains(param1:Particle, param2:Vec2) : Boolean
      {
         var _loc3_:Number = param2.px - param1.px;
         var _loc4_:Number = param2.py - param1.py;
         return _loc3_ * _loc3_ + _loc4_ * _loc4_ < 2.25;
      }
      
      public function findVerts_true_true_true_true(param1:Arbiter_true_true_true_true_Shape_Shape, param2:Polygon, param3:Polygon, param4:Axis, param5:Number, param6:Number, param7:Boolean) : void
      {
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as Vec2;
         var _loc15_:Boolean = false;
         var _loc16_:* = null as Axis;
         var _loc17_:* = null as Axis;
         var _loc18_:* = null as Contact;
         var _loc19_:* = null as CxFastNode_Contact;
         var _loc20_:* = null as Contact;
         var _loc21_:* = null as Allocator;
         var _loc22_:Number = NaN;
         var _loc23_:* = null as CxFastList_Contact;
         var _loc24_:* = null as CxFastNode_Contact;
         var _loc25_:* = null as CxFastNode_Contact;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Number = param4.nx * param5;
         var _loc11_:Number = param4.ny * param5;
         var _loc12_:Boolean = true;
         _loc13_ = param2.pverts.next;
         while(_loc13_ != null)
         {
            _loc14_ = _loc13_;
            _loc15_ = false;
            _loc16_ = param3.paxi.next;
            while(_loc16_ != null)
            {
               _loc17_ = _loc16_;
               if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
               {
                  _loc15_ = true;
                  break;
               }
               _loc16_ = _loc16_.next;
            }
            if(!_loc15_)
            {
               if(param7)
               {
                  _loc18_ = null;
                  _loc19_ = param1.contacts.head;
                  while(_loc19_ != null)
                  {
                     _loc20_ = _loc19_.elt;
                     if(_loc8_ == _loc20_.hash)
                     {
                        _loc18_ = _loc20_;
                        break;
                     }
                     _loc19_ = _loc19_.next;
                  }
                  if(_loc18_ == null)
                  {
                     _loc21_ = param1.alloc;
                     _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                     _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                     _loc18_.hash = _loc8_;
                     _loc18_.jnAcc = _loc18_.jtAcc = 0;
                     _loc18_.sBias = -1;
                     _loc18_.fresh = true;
                     _loc23_ = param1.contacts;
                     _loc21_ = _loc23_.alloc;
                     _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                     _loc24_.elt = _loc18_;
                     _loc19_ = _loc24_;
                     _loc19_.next = _loc23_.head;
                     _loc23_.head = _loc19_;
                  }
                  else
                  {
                     _loc18_.fresh = false;
                  }
                  _loc18_.px = _loc14_.px;
                  _loc18_.py = _loc14_.py;
                  _loc18_.nx = -_loc10_;
                  _loc18_.ny = -_loc11_;
                  _loc18_.dist = param6;
                  _loc18_.updated = true;
               }
               else
               {
                  _loc18_ = null;
                  _loc19_ = param1.contacts.head;
                  while(_loc19_ != null)
                  {
                     _loc20_ = _loc19_.elt;
                     if(_loc8_ == _loc20_.hash)
                     {
                        _loc18_ = _loc20_;
                        break;
                     }
                     _loc19_ = _loc19_.next;
                  }
                  if(_loc18_ == null)
                  {
                     _loc21_ = param1.alloc;
                     _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                     _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                     _loc18_.hash = _loc8_;
                     _loc18_.jnAcc = _loc18_.jtAcc = 0;
                     _loc18_.sBias = -1;
                     _loc18_.fresh = true;
                     _loc23_ = param1.contacts;
                     _loc21_ = _loc23_.alloc;
                     _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                     _loc24_.elt = _loc18_;
                     _loc19_ = _loc24_;
                     _loc19_.next = _loc23_.head;
                     _loc23_.head = _loc19_;
                  }
                  else
                  {
                     _loc18_.fresh = false;
                  }
                  _loc18_.px = _loc14_.px;
                  _loc18_.py = _loc14_.py;
                  _loc18_.nx = _loc10_;
                  _loc18_.ny = _loc11_;
                  _loc18_.dist = param6;
                  _loc18_.updated = true;
               }
               if(++_loc9_ > 2)
               {
                  _loc12_ = false;
                  break;
               }
            }
            _loc8_++;
            _loc13_ = _loc13_.next;
         }
         if(_loc12_)
         {
            _loc8_ = 1000;
            _loc13_ = param3.pverts.next;
            while(_loc13_ != null)
            {
               _loc14_ = _loc13_;
               _loc15_ = false;
               _loc16_ = param2.paxi.next;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_;
                  if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
                  {
                     _loc15_ = true;
                     break;
                  }
                  _loc16_ = _loc16_.next;
               }
               if(!_loc15_)
               {
                  if(param7)
                  {
                     _loc18_ = null;
                     _loc19_ = param1.contacts.head;
                     while(_loc19_ != null)
                     {
                        _loc20_ = _loc19_.elt;
                        if(_loc8_ == _loc20_.hash)
                        {
                           _loc18_ = _loc20_;
                           break;
                        }
                        _loc19_ = _loc19_.next;
                     }
                     if(_loc18_ == null)
                     {
                        _loc21_ = param1.alloc;
                        _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                        _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                        _loc18_.hash = _loc8_;
                        _loc18_.jnAcc = _loc18_.jtAcc = 0;
                        _loc18_.sBias = -1;
                        _loc18_.fresh = true;
                        _loc23_ = param1.contacts;
                        _loc21_ = _loc23_.alloc;
                        _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                        _loc24_.elt = _loc18_;
                        _loc19_ = _loc24_;
                        _loc19_.next = _loc23_.head;
                        _loc23_.head = _loc19_;
                     }
                     else
                     {
                        _loc18_.fresh = false;
                     }
                     _loc18_.px = _loc14_.px;
                     _loc18_.py = _loc14_.py;
                     _loc18_.nx = -_loc10_;
                     _loc18_.ny = -_loc11_;
                     _loc18_.dist = param6;
                     _loc18_.updated = true;
                  }
                  else
                  {
                     _loc18_ = null;
                     _loc19_ = param1.contacts.head;
                     while(_loc19_ != null)
                     {
                        _loc20_ = _loc19_.elt;
                        if(_loc8_ == _loc20_.hash)
                        {
                           _loc18_ = _loc20_;
                           break;
                        }
                        _loc19_ = _loc19_.next;
                     }
                     if(_loc18_ == null)
                     {
                        _loc21_ = param1.alloc;
                        _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                        _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                        _loc18_.hash = _loc8_;
                        _loc18_.jnAcc = _loc18_.jtAcc = 0;
                        _loc18_.sBias = -1;
                        _loc18_.fresh = true;
                        _loc23_ = param1.contacts;
                        _loc21_ = _loc23_.alloc;
                        _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                        _loc24_.elt = _loc18_;
                        _loc19_ = _loc24_;
                        _loc19_.next = _loc23_.head;
                        _loc23_.head = _loc19_;
                     }
                     else
                     {
                        _loc18_.fresh = false;
                     }
                     _loc18_.px = _loc14_.px;
                     _loc18_.py = _loc14_.py;
                     _loc18_.nx = _loc10_;
                     _loc18_.ny = _loc11_;
                     _loc18_.dist = param6;
                     _loc18_.updated = true;
                  }
                  if(++_loc9_ > 2)
                  {
                     _loc12_ = false;
                     break;
                  }
               }
               _loc8_++;
               _loc13_ = _loc13_.next;
            }
            if(_loc9_ == 0)
            {
               _loc8_ = 0;
               _loc13_ = param2.pverts.next;
               while(_loc13_ != null)
               {
                  _loc14_ = _loc13_;
                  _loc15_ = true;
                  _loc16_ = param3.paxi.next;
                  while(_loc16_ != null)
                  {
                     _loc17_ = _loc16_;
                     if(_loc17_.nx * -_loc10_ + _loc17_.ny * -_loc11_ < 0)
                     {
                        _loc16_ = _loc16_.next;
                     }
                     else
                     {
                        if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
                        {
                           _loc15_ = false;
                           break;
                        }
                        _loc16_ = _loc16_.next;
                     }
                  }
                  if(_loc15_)
                  {
                     if(param7)
                     {
                        _loc18_ = null;
                        _loc19_ = param1.contacts.head;
                        while(_loc19_ != null)
                        {
                           _loc20_ = _loc19_.elt;
                           if(_loc8_ == _loc20_.hash)
                           {
                              _loc18_ = _loc20_;
                              break;
                           }
                           _loc19_ = _loc19_.next;
                        }
                        if(_loc18_ == null)
                        {
                           _loc21_ = param1.alloc;
                           _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                           _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                           _loc18_.hash = _loc8_;
                           _loc18_.jnAcc = _loc18_.jtAcc = 0;
                           _loc18_.sBias = -1;
                           _loc18_.fresh = true;
                           _loc23_ = param1.contacts;
                           _loc21_ = _loc23_.alloc;
                           _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                           _loc24_.elt = _loc18_;
                           _loc19_ = _loc24_;
                           _loc19_.next = _loc23_.head;
                           _loc23_.head = _loc19_;
                        }
                        else
                        {
                           _loc18_.fresh = false;
                        }
                        _loc18_.px = _loc14_.px;
                        _loc18_.py = _loc14_.py;
                        _loc18_.nx = -_loc10_;
                        _loc18_.ny = -_loc11_;
                        _loc18_.dist = param6;
                        _loc18_.updated = true;
                     }
                     else
                     {
                        _loc18_ = null;
                        _loc19_ = param1.contacts.head;
                        while(_loc19_ != null)
                        {
                           _loc20_ = _loc19_.elt;
                           if(_loc8_ == _loc20_.hash)
                           {
                              _loc18_ = _loc20_;
                              break;
                           }
                           _loc19_ = _loc19_.next;
                        }
                        if(_loc18_ == null)
                        {
                           _loc21_ = param1.alloc;
                           _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                           _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                           _loc18_.hash = _loc8_;
                           _loc18_.jnAcc = _loc18_.jtAcc = 0;
                           _loc18_.sBias = -1;
                           _loc18_.fresh = true;
                           _loc23_ = param1.contacts;
                           _loc21_ = _loc23_.alloc;
                           _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                           _loc24_.elt = _loc18_;
                           _loc19_ = _loc24_;
                           _loc19_.next = _loc23_.head;
                           _loc23_.head = _loc19_;
                        }
                        else
                        {
                           _loc18_.fresh = false;
                        }
                        _loc18_.px = _loc14_.px;
                        _loc18_.py = _loc14_.py;
                        _loc18_.nx = _loc10_;
                        _loc18_.ny = _loc11_;
                        _loc18_.dist = param6;
                        _loc18_.updated = true;
                     }
                     if(++_loc9_ > 2)
                     {
                        _loc12_ = false;
                        break;
                     }
                  }
                  _loc8_++;
                  _loc13_ = _loc13_.next;
               }
               if(_loc12_)
               {
                  _loc8_ = 1000;
                  _loc13_ = param3.pverts.next;
                  while(_loc13_ != null)
                  {
                     _loc14_ = _loc13_;
                     _loc15_ = true;
                     _loc16_ = param2.paxi.next;
                     while(_loc16_ != null)
                     {
                        _loc17_ = _loc16_;
                        if(_loc17_.nx * _loc10_ + _loc17_.ny * _loc11_ < 0)
                        {
                           _loc16_ = _loc16_.next;
                        }
                        else
                        {
                           if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
                           {
                              _loc15_ = false;
                              break;
                           }
                           _loc16_ = _loc16_.next;
                        }
                     }
                     if(_loc15_)
                     {
                        if(param7)
                        {
                           _loc18_ = null;
                           _loc19_ = param1.contacts.head;
                           while(_loc19_ != null)
                           {
                              _loc20_ = _loc19_.elt;
                              if(_loc8_ == _loc20_.hash)
                              {
                                 _loc18_ = _loc20_;
                                 break;
                              }
                              _loc19_ = _loc19_.next;
                           }
                           if(_loc18_ == null)
                           {
                              _loc21_ = param1.alloc;
                              _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                              _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                              _loc18_.hash = _loc8_;
                              _loc18_.jnAcc = _loc18_.jtAcc = 0;
                              _loc18_.sBias = -1;
                              _loc18_.fresh = true;
                              _loc23_ = param1.contacts;
                              _loc21_ = _loc23_.alloc;
                              _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                              _loc24_.elt = _loc18_;
                              _loc19_ = _loc24_;
                              _loc19_.next = _loc23_.head;
                              _loc23_.head = _loc19_;
                           }
                           else
                           {
                              _loc18_.fresh = false;
                           }
                           _loc18_.px = _loc14_.px;
                           _loc18_.py = _loc14_.py;
                           _loc18_.nx = -_loc10_;
                           _loc18_.ny = -_loc11_;
                           _loc18_.dist = param6;
                           _loc18_.updated = true;
                        }
                        else
                        {
                           _loc18_ = null;
                           _loc19_ = param1.contacts.head;
                           while(_loc19_ != null)
                           {
                              _loc20_ = _loc19_.elt;
                              if(_loc8_ == _loc20_.hash)
                              {
                                 _loc18_ = _loc20_;
                                 break;
                              }
                              _loc19_ = _loc19_.next;
                           }
                           if(_loc18_ == null)
                           {
                              _loc21_ = param1.alloc;
                              _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                              _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                              _loc18_.hash = _loc8_;
                              _loc18_.jnAcc = _loc18_.jtAcc = 0;
                              _loc18_.sBias = -1;
                              _loc18_.fresh = true;
                              _loc23_ = param1.contacts;
                              _loc21_ = _loc23_.alloc;
                              _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                              _loc24_.elt = _loc18_;
                              _loc19_ = _loc24_;
                              _loc19_.next = _loc23_.head;
                              _loc23_.head = _loc19_;
                           }
                           else
                           {
                              _loc18_.fresh = false;
                           }
                           _loc18_.px = _loc14_.px;
                           _loc18_.py = _loc14_.py;
                           _loc18_.nx = _loc10_;
                           _loc18_.ny = _loc11_;
                           _loc18_.dist = param6;
                           _loc18_.updated = true;
                        }
                        if(++_loc9_ > 2)
                        {
                           _loc12_ = false;
                           break;
                        }
                     }
                     _loc8_++;
                     _loc13_ = _loc13_.next;
                  }
               }
            }
         }
      }
      
      public function findVerts_false_false_true_true(param1:Arbiter_false_false_true_true_Shape_Shape, param2:Polygon, param3:Polygon, param4:Axis, param5:Number, param6:Number, param7:Boolean) : void
      {
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as Vec2;
         var _loc15_:Boolean = false;
         var _loc16_:* = null as Axis;
         var _loc17_:* = null as Axis;
         var _loc18_:* = null as Contact;
         var _loc19_:* = null as CxFastNode_Contact;
         var _loc20_:* = null as Contact;
         var _loc21_:* = null as Allocator;
         var _loc22_:Number = NaN;
         var _loc23_:* = null as CxFastList_Contact;
         var _loc24_:* = null as CxFastNode_Contact;
         var _loc25_:* = null as CxFastNode_Contact;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Number = param4.nx * param5;
         var _loc11_:Number = param4.ny * param5;
         var _loc12_:Boolean = true;
         _loc13_ = param2.pverts.next;
         while(_loc13_ != null)
         {
            _loc14_ = _loc13_;
            _loc15_ = false;
            _loc16_ = param3.paxi.next;
            while(_loc16_ != null)
            {
               _loc17_ = _loc16_;
               if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
               {
                  _loc15_ = true;
                  break;
               }
               _loc16_ = _loc16_.next;
            }
            if(!_loc15_)
            {
               if(param7)
               {
                  _loc18_ = null;
                  _loc19_ = param1.contacts.head;
                  while(_loc19_ != null)
                  {
                     _loc20_ = _loc19_.elt;
                     if(_loc8_ == _loc20_.hash)
                     {
                        _loc18_ = _loc20_;
                        break;
                     }
                     _loc19_ = _loc19_.next;
                  }
                  if(_loc18_ == null)
                  {
                     _loc21_ = param1.alloc;
                     _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                     _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                     _loc18_.hash = _loc8_;
                     _loc18_.jnAcc = _loc18_.jtAcc = 0;
                     _loc18_.sBias = -1;
                     _loc18_.fresh = true;
                     _loc23_ = param1.contacts;
                     _loc21_ = _loc23_.alloc;
                     _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                     _loc24_.elt = _loc18_;
                     _loc19_ = _loc24_;
                     _loc19_.next = _loc23_.head;
                     _loc23_.head = _loc19_;
                  }
                  else
                  {
                     _loc18_.fresh = false;
                  }
                  _loc18_.px = _loc14_.px;
                  _loc18_.py = _loc14_.py;
                  _loc18_.nx = -_loc10_;
                  _loc18_.ny = -_loc11_;
                  _loc18_.dist = param6;
                  _loc18_.updated = true;
               }
               else
               {
                  _loc18_ = null;
                  _loc19_ = param1.contacts.head;
                  while(_loc19_ != null)
                  {
                     _loc20_ = _loc19_.elt;
                     if(_loc8_ == _loc20_.hash)
                     {
                        _loc18_ = _loc20_;
                        break;
                     }
                     _loc19_ = _loc19_.next;
                  }
                  if(_loc18_ == null)
                  {
                     _loc21_ = param1.alloc;
                     _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                     _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                     _loc18_.hash = _loc8_;
                     _loc18_.jnAcc = _loc18_.jtAcc = 0;
                     _loc18_.sBias = -1;
                     _loc18_.fresh = true;
                     _loc23_ = param1.contacts;
                     _loc21_ = _loc23_.alloc;
                     _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                     _loc24_.elt = _loc18_;
                     _loc19_ = _loc24_;
                     _loc19_.next = _loc23_.head;
                     _loc23_.head = _loc19_;
                  }
                  else
                  {
                     _loc18_.fresh = false;
                  }
                  _loc18_.px = _loc14_.px;
                  _loc18_.py = _loc14_.py;
                  _loc18_.nx = _loc10_;
                  _loc18_.ny = _loc11_;
                  _loc18_.dist = param6;
                  _loc18_.updated = true;
               }
               if(++_loc9_ > 2)
               {
                  _loc12_ = false;
                  break;
               }
            }
            _loc8_++;
            _loc13_ = _loc13_.next;
         }
         if(_loc12_)
         {
            _loc8_ = 1000;
            _loc13_ = param3.pverts.next;
            while(_loc13_ != null)
            {
               _loc14_ = _loc13_;
               _loc15_ = false;
               _loc16_ = param2.paxi.next;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_;
                  if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
                  {
                     _loc15_ = true;
                     break;
                  }
                  _loc16_ = _loc16_.next;
               }
               if(!_loc15_)
               {
                  if(param7)
                  {
                     _loc18_ = null;
                     _loc19_ = param1.contacts.head;
                     while(_loc19_ != null)
                     {
                        _loc20_ = _loc19_.elt;
                        if(_loc8_ == _loc20_.hash)
                        {
                           _loc18_ = _loc20_;
                           break;
                        }
                        _loc19_ = _loc19_.next;
                     }
                     if(_loc18_ == null)
                     {
                        _loc21_ = param1.alloc;
                        _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                        _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                        _loc18_.hash = _loc8_;
                        _loc18_.jnAcc = _loc18_.jtAcc = 0;
                        _loc18_.sBias = -1;
                        _loc18_.fresh = true;
                        _loc23_ = param1.contacts;
                        _loc21_ = _loc23_.alloc;
                        _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                        _loc24_.elt = _loc18_;
                        _loc19_ = _loc24_;
                        _loc19_.next = _loc23_.head;
                        _loc23_.head = _loc19_;
                     }
                     else
                     {
                        _loc18_.fresh = false;
                     }
                     _loc18_.px = _loc14_.px;
                     _loc18_.py = _loc14_.py;
                     _loc18_.nx = -_loc10_;
                     _loc18_.ny = -_loc11_;
                     _loc18_.dist = param6;
                     _loc18_.updated = true;
                  }
                  else
                  {
                     _loc18_ = null;
                     _loc19_ = param1.contacts.head;
                     while(_loc19_ != null)
                     {
                        _loc20_ = _loc19_.elt;
                        if(_loc8_ == _loc20_.hash)
                        {
                           _loc18_ = _loc20_;
                           break;
                        }
                        _loc19_ = _loc19_.next;
                     }
                     if(_loc18_ == null)
                     {
                        _loc21_ = param1.alloc;
                        _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                        _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                        _loc18_.hash = _loc8_;
                        _loc18_.jnAcc = _loc18_.jtAcc = 0;
                        _loc18_.sBias = -1;
                        _loc18_.fresh = true;
                        _loc23_ = param1.contacts;
                        _loc21_ = _loc23_.alloc;
                        _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                        _loc24_.elt = _loc18_;
                        _loc19_ = _loc24_;
                        _loc19_.next = _loc23_.head;
                        _loc23_.head = _loc19_;
                     }
                     else
                     {
                        _loc18_.fresh = false;
                     }
                     _loc18_.px = _loc14_.px;
                     _loc18_.py = _loc14_.py;
                     _loc18_.nx = _loc10_;
                     _loc18_.ny = _loc11_;
                     _loc18_.dist = param6;
                     _loc18_.updated = true;
                  }
                  if(++_loc9_ > 2)
                  {
                     _loc12_ = false;
                     break;
                  }
               }
               _loc8_++;
               _loc13_ = _loc13_.next;
            }
            if(_loc9_ == 0)
            {
               _loc8_ = 0;
               _loc13_ = param2.pverts.next;
               while(_loc13_ != null)
               {
                  _loc14_ = _loc13_;
                  _loc15_ = true;
                  _loc16_ = param3.paxi.next;
                  while(_loc16_ != null)
                  {
                     _loc17_ = _loc16_;
                     if(_loc17_.nx * -_loc10_ + _loc17_.ny * -_loc11_ < 0)
                     {
                        _loc16_ = _loc16_.next;
                     }
                     else
                     {
                        if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
                        {
                           _loc15_ = false;
                           break;
                        }
                        _loc16_ = _loc16_.next;
                     }
                  }
                  if(_loc15_)
                  {
                     if(param7)
                     {
                        _loc18_ = null;
                        _loc19_ = param1.contacts.head;
                        while(_loc19_ != null)
                        {
                           _loc20_ = _loc19_.elt;
                           if(_loc8_ == _loc20_.hash)
                           {
                              _loc18_ = _loc20_;
                              break;
                           }
                           _loc19_ = _loc19_.next;
                        }
                        if(_loc18_ == null)
                        {
                           _loc21_ = param1.alloc;
                           _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                           _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                           _loc18_.hash = _loc8_;
                           _loc18_.jnAcc = _loc18_.jtAcc = 0;
                           _loc18_.sBias = -1;
                           _loc18_.fresh = true;
                           _loc23_ = param1.contacts;
                           _loc21_ = _loc23_.alloc;
                           _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                           _loc24_.elt = _loc18_;
                           _loc19_ = _loc24_;
                           _loc19_.next = _loc23_.head;
                           _loc23_.head = _loc19_;
                        }
                        else
                        {
                           _loc18_.fresh = false;
                        }
                        _loc18_.px = _loc14_.px;
                        _loc18_.py = _loc14_.py;
                        _loc18_.nx = -_loc10_;
                        _loc18_.ny = -_loc11_;
                        _loc18_.dist = param6;
                        _loc18_.updated = true;
                     }
                     else
                     {
                        _loc18_ = null;
                        _loc19_ = param1.contacts.head;
                        while(_loc19_ != null)
                        {
                           _loc20_ = _loc19_.elt;
                           if(_loc8_ == _loc20_.hash)
                           {
                              _loc18_ = _loc20_;
                              break;
                           }
                           _loc19_ = _loc19_.next;
                        }
                        if(_loc18_ == null)
                        {
                           _loc21_ = param1.alloc;
                           _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                           _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                           _loc18_.hash = _loc8_;
                           _loc18_.jnAcc = _loc18_.jtAcc = 0;
                           _loc18_.sBias = -1;
                           _loc18_.fresh = true;
                           _loc23_ = param1.contacts;
                           _loc21_ = _loc23_.alloc;
                           _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                           _loc24_.elt = _loc18_;
                           _loc19_ = _loc24_;
                           _loc19_.next = _loc23_.head;
                           _loc23_.head = _loc19_;
                        }
                        else
                        {
                           _loc18_.fresh = false;
                        }
                        _loc18_.px = _loc14_.px;
                        _loc18_.py = _loc14_.py;
                        _loc18_.nx = _loc10_;
                        _loc18_.ny = _loc11_;
                        _loc18_.dist = param6;
                        _loc18_.updated = true;
                     }
                     if(++_loc9_ > 2)
                     {
                        _loc12_ = false;
                        break;
                     }
                  }
                  _loc8_++;
                  _loc13_ = _loc13_.next;
               }
               if(_loc12_)
               {
                  _loc8_ = 1000;
                  _loc13_ = param3.pverts.next;
                  while(_loc13_ != null)
                  {
                     _loc14_ = _loc13_;
                     _loc15_ = true;
                     _loc16_ = param2.paxi.next;
                     while(_loc16_ != null)
                     {
                        _loc17_ = _loc16_;
                        if(_loc17_.nx * _loc10_ + _loc17_.ny * _loc11_ < 0)
                        {
                           _loc16_ = _loc16_.next;
                        }
                        else
                        {
                           if(_loc17_.nx * _loc14_.px + _loc17_.ny * _loc14_.py > _loc17_.d)
                           {
                              _loc15_ = false;
                              break;
                           }
                           _loc16_ = _loc16_.next;
                        }
                     }
                     if(_loc15_)
                     {
                        if(param7)
                        {
                           _loc18_ = null;
                           _loc19_ = param1.contacts.head;
                           while(_loc19_ != null)
                           {
                              _loc20_ = _loc19_.elt;
                              if(_loc8_ == _loc20_.hash)
                              {
                                 _loc18_ = _loc20_;
                                 break;
                              }
                              _loc19_ = _loc19_.next;
                           }
                           if(_loc18_ == null)
                           {
                              _loc21_ = param1.alloc;
                              _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                              _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                              _loc18_.hash = _loc8_;
                              _loc18_.jnAcc = _loc18_.jtAcc = 0;
                              _loc18_.sBias = -1;
                              _loc18_.fresh = true;
                              _loc23_ = param1.contacts;
                              _loc21_ = _loc23_.alloc;
                              _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                              _loc24_.elt = _loc18_;
                              _loc19_ = _loc24_;
                              _loc19_.next = _loc23_.head;
                              _loc23_.head = _loc19_;
                           }
                           else
                           {
                              _loc18_.fresh = false;
                           }
                           _loc18_.px = _loc14_.px;
                           _loc18_.py = _loc14_.py;
                           _loc18_.nx = -_loc10_;
                           _loc18_.ny = -_loc11_;
                           _loc18_.dist = param6;
                           _loc18_.updated = true;
                        }
                        else
                        {
                           _loc18_ = null;
                           _loc19_ = param1.contacts.head;
                           while(_loc19_ != null)
                           {
                              _loc20_ = _loc19_.elt;
                              if(_loc8_ == _loc20_.hash)
                              {
                                 _loc18_ = _loc20_;
                                 break;
                              }
                              _loc19_ = _loc19_.next;
                           }
                           if(_loc18_ == null)
                           {
                              _loc21_ = param1.alloc;
                              _loc18_ = _loc21_.pool_Contact == null ? new Contact() : (_loc20_ = _loc21_.pool_Contact,_loc21_.pool_Contact = _loc20_.next,_loc20_);
                              _loc18_.cb_rest = _loc18_.cb_dyn = Number(_loc18_.cb_stat = -1);
                              _loc18_.hash = _loc8_;
                              _loc18_.jnAcc = _loc18_.jtAcc = 0;
                              _loc18_.sBias = -1;
                              _loc18_.fresh = true;
                              _loc23_ = param1.contacts;
                              _loc21_ = _loc23_.alloc;
                              _loc24_ = _loc21_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc25_ = _loc21_.pool_CxFastNode_Contact,_loc21_.pool_CxFastNode_Contact = _loc25_.next,_loc25_);
                              _loc24_.elt = _loc18_;
                              _loc19_ = _loc24_;
                              _loc19_.next = _loc23_.head;
                              _loc23_.head = _loc19_;
                           }
                           else
                           {
                              _loc18_.fresh = false;
                           }
                           _loc18_.px = _loc14_.px;
                           _loc18_.py = _loc14_.py;
                           _loc18_.nx = _loc10_;
                           _loc18_.ny = _loc11_;
                           _loc18_.dist = param6;
                           _loc18_.updated = true;
                        }
                        if(++_loc9_ > 2)
                        {
                           _loc12_ = false;
                           break;
                        }
                     }
                     _loc8_++;
                     _loc13_ = _loc13_.next;
                  }
               }
            }
         }
      }
      
      public function contactCollide_true_true_true_true_Shape_Shape(param1:Shape, param2:Shape, param3:Arbiter_true_true_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc5_:* = null as AABB;
         var _loc6_:* = null as AABB;
         var _loc7_:* = null as Polygon;
         var _loc8_:* = null as Polygon;
         var _loc9_:Boolean = false;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Axis;
         var _loc12_:* = null as Axis;
         var _loc13_:* = null as Axis;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:* = null as Vec2;
         var _loc17_:* = null as Vec2;
         var _loc18_:Number = NaN;
         var _loc19_:* = null as Axis;
         var _loc20_:Number = NaN;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:Boolean = false;
         var _loc24_:Boolean = false;
         var _loc25_:* = null as Contact;
         var _loc26_:* = null as CxFastNode_Contact;
         var _loc27_:* = null as Contact;
         var _loc28_:* = null as Allocator;
         var _loc29_:* = null as CxFastList_Contact;
         var _loc30_:* = null as CxFastNode_Contact;
         var _loc31_:* = null as CxFastNode_Contact;
         var _loc32_:* = null as Circle;
         var _loc33_:* = null as Vec2;
         var _loc34_:* = null as Vec2;
         var _loc35_:* = null as Vec2;
         var _loc36_:Number = NaN;
         var _loc37_:Number = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc40_:Number = NaN;
         var _loc41_:Number = NaN;
         var _loc42_:Number = NaN;
         var _loc43_:Number = NaN;
         var _loc44_:Number = NaN;
         var _loc45_:Number = NaN;
         var _loc46_:Number = NaN;
         var _loc47_:Number = NaN;
         var _loc48_:Number = NaN;
         var _loc49_:Number = NaN;
         var _loc50_:* = null as Circle;
         if(param2.type == 1)
         {
            _loc5_ = param1.aabb;
            _loc6_ = param2.aabb;
            if(_loc6_.miny > _loc5_.maxy || _loc5_.miny > _loc6_.maxy || _loc6_.minx > _loc5_.maxx || _loc5_.minx > _loc6_.maxx)
            {
               return false;
            }
            else if(param1.type == 1)
            {
               _loc7_ = param1.polygon;
               _loc8_ = param2.polygon;
               _loc9_ = true;
               _loc10_ = -1.0e+99;
               _loc11_ = null;
               _loc12_ = _loc7_.paxi.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc15_ = 1.0e+99;
                  _loc16_ = _loc8_.pverts.next;
                  while(_loc16_ != null)
                  {
                     _loc17_ = _loc16_;
                     _loc18_ = _loc13_.nx * _loc17_.px + _loc13_.ny * _loc17_.py;
                     if(_loc18_ < _loc15_)
                     {
                        _loc15_ = _loc18_;
                     }
                     _loc16_ = _loc16_.next;
                  }
                  _loc14_ = _loc15_ - _loc13_.d;
                  if(_loc14_ > 0)
                  {
                     _loc9_ = false;
                     break;
                  }
                  if(_loc14_ > _loc10_)
                  {
                     _loc10_ = _loc14_;
                     _loc11_ = _loc13_;
                  }
                  _loc12_ = _loc12_.next;
               }
               if(_loc9_)
               {
                  _loc14_ = -1.0e+99;
                  _loc12_ = null;
                  _loc13_ = _loc8_.paxi.next;
                  while(_loc13_ != null)
                  {
                     _loc19_ = _loc13_;
                     _loc18_ = 1.0e+99;
                     _loc16_ = _loc7_.pverts.next;
                     while(_loc16_ != null)
                     {
                        _loc17_ = _loc16_;
                        _loc20_ = _loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py;
                        if(_loc20_ < _loc18_)
                        {
                           _loc18_ = _loc20_;
                        }
                        _loc16_ = _loc16_.next;
                     }
                     _loc15_ = _loc18_ - _loc19_.d;
                     if(_loc15_ > 0)
                     {
                        _loc9_ = false;
                        break;
                     }
                     if(_loc15_ > _loc14_)
                     {
                        _loc14_ = _loc15_;
                        _loc12_ = _loc19_;
                     }
                     _loc13_ = _loc13_.next;
                  }
                  if(!_loc9_)
                  {
                     return false;
                  }
                  else
                  {
                     if(_loc10_ > _loc14_)
                     {
                        _loc21_ = 0;
                        _loc22_ = 0;
                        _loc15_ = _loc11_.nx;
                        _loc18_ = _loc11_.ny;
                        _loc23_ = true;
                        _loc16_ = _loc7_.pverts.next;
                        while(_loc16_ != null)
                        {
                           _loc17_ = _loc16_;
                           _loc24_ = false;
                           _loc13_ = _loc8_.paxi.next;
                           while(_loc13_ != null)
                           {
                              _loc19_ = _loc13_;
                              if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                              {
                                 _loc24_ = true;
                                 break;
                              }
                              _loc13_ = _loc13_.next;
                           }
                           if(!_loc24_)
                           {
                              if(param4)
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = -_loc15_;
                                 _loc25_.ny = -_loc18_;
                                 _loc25_.dist = _loc10_;
                                 _loc25_.updated = true;
                              }
                              else
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = _loc15_;
                                 _loc25_.ny = _loc18_;
                                 _loc25_.dist = _loc10_;
                                 _loc25_.updated = true;
                              }
                              if(++_loc22_ > 2)
                              {
                                 _loc23_ = false;
                                 break;
                              }
                           }
                           _loc21_++;
                           _loc16_ = _loc16_.next;
                        }
                        if(_loc23_)
                        {
                           _loc21_ = 1000;
                           _loc16_ = _loc8_.pverts.next;
                           while(_loc16_ != null)
                           {
                              _loc17_ = _loc16_;
                              _loc24_ = false;
                              _loc13_ = _loc7_.paxi.next;
                              while(_loc13_ != null)
                              {
                                 _loc19_ = _loc13_;
                                 if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                 {
                                    _loc24_ = true;
                                    break;
                                 }
                                 _loc13_ = _loc13_.next;
                              }
                              if(!_loc24_)
                              {
                                 if(param4)
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = -_loc15_;
                                    _loc25_.ny = -_loc18_;
                                    _loc25_.dist = _loc10_;
                                    _loc25_.updated = true;
                                 }
                                 else
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = _loc15_;
                                    _loc25_.ny = _loc18_;
                                    _loc25_.dist = _loc10_;
                                    _loc25_.updated = true;
                                 }
                                 if(++_loc22_ > 2)
                                 {
                                    _loc23_ = false;
                                    break;
                                 }
                              }
                              _loc21_++;
                              _loc16_ = _loc16_.next;
                           }
                           if(_loc22_ == 0)
                           {
                              _loc21_ = 0;
                              _loc16_ = _loc7_.pverts.next;
                              while(_loc16_ != null)
                              {
                                 _loc17_ = _loc16_;
                                 _loc24_ = true;
                                 _loc13_ = _loc8_.paxi.next;
                                 while(_loc13_ != null)
                                 {
                                    _loc19_ = _loc13_;
                                    if(_loc19_.nx * -_loc15_ + _loc19_.ny * -_loc18_ < 0)
                                    {
                                       _loc13_ = _loc13_.next;
                                    }
                                    else
                                    {
                                       if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                       {
                                          _loc24_ = false;
                                          break;
                                       }
                                       _loc13_ = _loc13_.next;
                                    }
                                 }
                                 if(_loc24_)
                                 {
                                    if(param4)
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = -_loc15_;
                                       _loc25_.ny = -_loc18_;
                                       _loc25_.dist = _loc10_;
                                       _loc25_.updated = true;
                                    }
                                    else
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = _loc15_;
                                       _loc25_.ny = _loc18_;
                                       _loc25_.dist = _loc10_;
                                       _loc25_.updated = true;
                                    }
                                    if(++_loc22_ > 2)
                                    {
                                       _loc23_ = false;
                                       break;
                                    }
                                 }
                                 _loc21_++;
                                 _loc16_ = _loc16_.next;
                              }
                              if(_loc23_)
                              {
                                 _loc21_ = 1000;
                                 _loc16_ = _loc8_.pverts.next;
                                 while(_loc16_ != null)
                                 {
                                    _loc17_ = _loc16_;
                                    _loc24_ = true;
                                    _loc13_ = _loc7_.paxi.next;
                                    while(_loc13_ != null)
                                    {
                                       _loc19_ = _loc13_;
                                       if(_loc19_.nx * _loc15_ + _loc19_.ny * _loc18_ < 0)
                                       {
                                          _loc13_ = _loc13_.next;
                                       }
                                       else
                                       {
                                          if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                          {
                                             _loc24_ = false;
                                             break;
                                          }
                                          _loc13_ = _loc13_.next;
                                       }
                                    }
                                    if(_loc24_)
                                    {
                                       if(param4)
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = -_loc15_;
                                          _loc25_.ny = -_loc18_;
                                          _loc25_.dist = _loc10_;
                                          _loc25_.updated = true;
                                       }
                                       else
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = _loc15_;
                                          _loc25_.ny = _loc18_;
                                          _loc25_.dist = _loc10_;
                                          _loc25_.updated = true;
                                       }
                                       if(++_loc22_ > 2)
                                       {
                                          _loc23_ = false;
                                          break;
                                       }
                                    }
                                    _loc21_++;
                                    _loc16_ = _loc16_.next;
                                 }
                              }
                           }
                        }
                     }
                     else
                     {
                        _loc21_ = 0;
                        _loc22_ = 0;
                        _loc15_ = _loc12_.nx * -1;
                        _loc18_ = _loc12_.ny * -1;
                        _loc23_ = true;
                        _loc16_ = _loc7_.pverts.next;
                        while(_loc16_ != null)
                        {
                           _loc17_ = _loc16_;
                           _loc24_ = false;
                           _loc13_ = _loc8_.paxi.next;
                           while(_loc13_ != null)
                           {
                              _loc19_ = _loc13_;
                              if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                              {
                                 _loc24_ = true;
                                 break;
                              }
                              _loc13_ = _loc13_.next;
                           }
                           if(!_loc24_)
                           {
                              if(param4)
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = -_loc15_;
                                 _loc25_.ny = -_loc18_;
                                 _loc25_.dist = _loc14_;
                                 _loc25_.updated = true;
                              }
                              else
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = _loc15_;
                                 _loc25_.ny = _loc18_;
                                 _loc25_.dist = _loc14_;
                                 _loc25_.updated = true;
                              }
                              if(++_loc22_ > 2)
                              {
                                 _loc23_ = false;
                                 break;
                              }
                           }
                           _loc21_++;
                           _loc16_ = _loc16_.next;
                        }
                        if(_loc23_)
                        {
                           _loc21_ = 1000;
                           _loc16_ = _loc8_.pverts.next;
                           while(_loc16_ != null)
                           {
                              _loc17_ = _loc16_;
                              _loc24_ = false;
                              _loc13_ = _loc7_.paxi.next;
                              while(_loc13_ != null)
                              {
                                 _loc19_ = _loc13_;
                                 if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                 {
                                    _loc24_ = true;
                                    break;
                                 }
                                 _loc13_ = _loc13_.next;
                              }
                              if(!_loc24_)
                              {
                                 if(param4)
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = -_loc15_;
                                    _loc25_.ny = -_loc18_;
                                    _loc25_.dist = _loc14_;
                                    _loc25_.updated = true;
                                 }
                                 else
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = _loc15_;
                                    _loc25_.ny = _loc18_;
                                    _loc25_.dist = _loc14_;
                                    _loc25_.updated = true;
                                 }
                                 if(++_loc22_ > 2)
                                 {
                                    _loc23_ = false;
                                    break;
                                 }
                              }
                              _loc21_++;
                              _loc16_ = _loc16_.next;
                           }
                           if(_loc22_ == 0)
                           {
                              _loc21_ = 0;
                              _loc16_ = _loc7_.pverts.next;
                              while(_loc16_ != null)
                              {
                                 _loc17_ = _loc16_;
                                 _loc24_ = true;
                                 _loc13_ = _loc8_.paxi.next;
                                 while(_loc13_ != null)
                                 {
                                    _loc19_ = _loc13_;
                                    if(_loc19_.nx * -_loc15_ + _loc19_.ny * -_loc18_ < 0)
                                    {
                                       _loc13_ = _loc13_.next;
                                    }
                                    else
                                    {
                                       if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                       {
                                          _loc24_ = false;
                                          break;
                                       }
                                       _loc13_ = _loc13_.next;
                                    }
                                 }
                                 if(_loc24_)
                                 {
                                    if(param4)
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = -_loc15_;
                                       _loc25_.ny = -_loc18_;
                                       _loc25_.dist = _loc14_;
                                       _loc25_.updated = true;
                                    }
                                    else
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = _loc15_;
                                       _loc25_.ny = _loc18_;
                                       _loc25_.dist = _loc14_;
                                       _loc25_.updated = true;
                                    }
                                    if(++_loc22_ > 2)
                                    {
                                       _loc23_ = false;
                                       break;
                                    }
                                 }
                                 _loc21_++;
                                 _loc16_ = _loc16_.next;
                              }
                              if(_loc23_)
                              {
                                 _loc21_ = 1000;
                                 _loc16_ = _loc8_.pverts.next;
                                 while(_loc16_ != null)
                                 {
                                    _loc17_ = _loc16_;
                                    _loc24_ = true;
                                    _loc13_ = _loc7_.paxi.next;
                                    while(_loc13_ != null)
                                    {
                                       _loc19_ = _loc13_;
                                       if(_loc19_.nx * _loc15_ + _loc19_.ny * _loc18_ < 0)
                                       {
                                          _loc13_ = _loc13_.next;
                                       }
                                       else
                                       {
                                          if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                          {
                                             _loc24_ = false;
                                             break;
                                          }
                                          _loc13_ = _loc13_.next;
                                       }
                                    }
                                    if(_loc24_)
                                    {
                                       if(param4)
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = -_loc15_;
                                          _loc25_.ny = -_loc18_;
                                          _loc25_.dist = _loc14_;
                                          _loc25_.updated = true;
                                       }
                                       else
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = _loc15_;
                                          _loc25_.ny = _loc18_;
                                          _loc25_.dist = _loc14_;
                                          _loc25_.updated = true;
                                       }
                                       if(++_loc22_ > 2)
                                       {
                                          _loc23_ = false;
                                          break;
                                       }
                                    }
                                    _loc21_++;
                                    _loc16_ = _loc16_.next;
                                 }
                              }
                           }
                        }
                     }
                     return true;
                  }
               }
               else
               {
                  return false;
               }
            }
            else
            {
               _loc32_ = param1.circle;
               _loc7_ = param2.polygon;
               _loc11_ = null;
               _loc16_ = null;
               _loc9_ = true;
               _loc10_ = -1.0e+99;
               _loc17_ = _loc7_.pverts.next;
               _loc12_ = _loc7_.paxi.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc14_ = _loc13_.nx * _loc32_.centre.px + _loc13_.ny * _loc32_.centre.py - _loc13_.d - _loc32_.r;
                  if(_loc14_ > 0)
                  {
                     _loc9_ = false;
                     break;
                  }
                  if(_loc14_ > _loc10_)
                  {
                     _loc10_ = _loc14_;
                     _loc11_ = _loc13_;
                     _loc16_ = _loc17_;
                  }
                  _loc17_ = _loc17_.next;
                  _loc12_ = _loc12_.next;
               }
               if(_loc9_)
               {
                  _loc33_ = _loc16_;
                  _loc34_ = _loc16_.next == null ? _loc7_.pverts.next : _loc16_.next;
                  _loc14_ = _loc11_.nx * _loc32_.centre.py - _loc11_.ny * _loc32_.centre.px;
                  if(_loc14_ < _loc11_.nx * _loc34_.py - _loc11_.ny * _loc34_.px)
                  {
                     _loc35_ = _loc32_.centre;
                     _loc18_ = _loc15_ = _loc32_.r;
                     _loc20_ = _loc34_.px - _loc35_.px;
                     _loc36_ = _loc34_.py - _loc35_.py;
                     _loc37_ = _loc20_ * _loc20_ + _loc36_ * _loc36_;
                     if(_loc37_ >= _loc18_ * _loc18_)
                     {
                        return false;
                     }
                     else
                     {
                        _loc38_ = _loc37_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc37_);
                        _loc39_ = _loc38_ < 1e-99 ? 1.0e+99 : 1 / _loc38_;
                        _loc40_ = 0.5 + (_loc15_ - 0.5 * _loc18_) * _loc38_;
                        if(param4)
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = -_loc20_ * _loc38_;
                           _loc25_.ny = -_loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        else
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = _loc20_ * _loc38_;
                           _loc25_.ny = _loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        return true;
                     }
                  }
                  else if(_loc14_ >= _loc11_.nx * _loc33_.py - _loc11_.ny * _loc33_.px)
                  {
                     _loc35_ = _loc32_.centre;
                     _loc18_ = _loc15_ = _loc32_.r;
                     _loc20_ = _loc33_.px - _loc35_.px;
                     _loc36_ = _loc33_.py - _loc35_.py;
                     _loc37_ = _loc20_ * _loc20_ + _loc36_ * _loc36_;
                     if(_loc37_ >= _loc18_ * _loc18_)
                     {
                        return false;
                     }
                     else
                     {
                        _loc38_ = _loc37_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc37_);
                        _loc39_ = _loc38_ < 1e-99 ? 1.0e+99 : 1 / _loc38_;
                        _loc40_ = 0.5 + (_loc15_ - 0.5 * _loc18_) * _loc38_;
                        if(param4)
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = -_loc20_ * _loc38_;
                           _loc25_.ny = -_loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        else
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = _loc20_ * _loc38_;
                           _loc25_.ny = _loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        return true;
                     }
                  }
                  else
                  {
                     _loc15_ = _loc11_.nx * (_loc32_.r + _loc10_ * 0.5);
                     _loc18_ = _loc11_.ny * (_loc32_.r + _loc10_ * 0.5);
                     _loc20_ = _loc32_.centre.px - _loc15_;
                     _loc36_ = _loc32_.centre.py - _loc18_;
                     if(_loc32_.rolling)
                     {
                        _loc37_ = _loc32_.r * 0.025;
                        _loc38_ = -_loc11_.ny * _loc37_;
                        _loc39_ = _loc11_.nx * _loc37_;
                        _loc40_ = _loc20_ + _loc38_;
                        _loc41_ = _loc36_ + _loc39_;
                        _loc42_ = _loc20_ - _loc38_;
                        _loc43_ = _loc36_ - _loc39_;
                        if(_loc40_ * _loc38_ + _loc41_ * _loc39_ > _loc33_.px * _loc38_ + _loc33_.py * _loc39_)
                        {
                           _loc40_ = _loc33_.px;
                           _loc41_ = _loc33_.py;
                        }
                        if(_loc42_ * _loc38_ + _loc43_ * _loc39_ < _loc34_.px * _loc38_ + _loc34_.py * _loc39_)
                        {
                           _loc42_ = _loc34_.px;
                           _loc43_ = _loc34_.py;
                        }
                        _loc44_ = _loc32_.centre.px - _loc40_;
                        _loc45_ = _loc32_.centre.py - _loc41_;
                        _loc46_ = _loc44_ * _loc44_ + _loc45_ * _loc45_;
                        _loc47_ = _loc46_ < 1e-99 ? 0 : (_loc46_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc46_));
                        _loc44_ *= _loc47_;
                        _loc45_ *= _loc47_;
                        _loc46_ = _loc32_.centre.px - _loc42_;
                        _loc47_ = _loc32_.centre.py - _loc43_;
                        _loc48_ = _loc46_ * _loc46_ + _loc47_ * _loc47_;
                        _loc49_ = _loc48_ < 1e-99 ? 0 : (_loc48_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc48_));
                        _loc46_ *= _loc49_;
                        _loc47_ *= _loc49_;
                        if(_loc44_ * _loc11_.nx + _loc45_ * _loc11_.ny < 0)
                        {
                           _loc44_ *= -1;
                           _loc45_ *= -1;
                           _loc46_ *= -1;
                           _loc47_ *= -1;
                        }
                        if(param4)
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc40_;
                           _loc25_.py = _loc41_;
                           _loc25_.nx = _loc44_;
                           _loc25_.ny = _loc45_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(1 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 1;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc42_;
                           _loc25_.py = _loc43_;
                           _loc25_.nx = _loc46_;
                           _loc25_.ny = _loc47_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                        }
                        else
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc40_;
                           _loc25_.py = _loc41_;
                           _loc25_.nx = -_loc44_;
                           _loc25_.ny = -_loc45_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(1 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 1;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc42_;
                           _loc25_.py = _loc43_;
                           _loc25_.nx = -_loc46_;
                           _loc25_.ny = -_loc47_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                        }
                     }
                     else if(param4)
                     {
                        _loc25_ = null;
                        _loc26_ = param3.contacts.head;
                        while(_loc26_ != null)
                        {
                           _loc27_ = _loc26_.elt;
                           if(0 == _loc27_.hash)
                           {
                              _loc25_ = _loc27_;
                              break;
                           }
                           _loc26_ = _loc26_.next;
                        }
                        if(_loc25_ == null)
                        {
                           _loc28_ = param3.alloc;
                           _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                           _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                           _loc25_.hash = 0;
                           _loc25_.jnAcc = _loc25_.jtAcc = 0;
                           _loc25_.sBias = -1;
                           _loc25_.fresh = true;
                           _loc29_ = param3.contacts;
                           _loc28_ = _loc29_.alloc;
                           _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                           _loc30_.elt = _loc25_;
                           _loc26_ = _loc30_;
                           _loc26_.next = _loc29_.head;
                           _loc29_.head = _loc26_;
                        }
                        else
                        {
                           _loc25_.fresh = false;
                        }
                        _loc25_.px = _loc20_;
                        _loc25_.py = _loc36_;
                        _loc25_.nx = _loc11_.nx;
                        _loc25_.ny = _loc11_.ny;
                        _loc25_.dist = _loc10_;
                        _loc25_.updated = true;
                     }
                     else
                     {
                        _loc25_ = null;
                        _loc26_ = param3.contacts.head;
                        while(_loc26_ != null)
                        {
                           _loc27_ = _loc26_.elt;
                           if(0 == _loc27_.hash)
                           {
                              _loc25_ = _loc27_;
                              break;
                           }
                           _loc26_ = _loc26_.next;
                        }
                        if(_loc25_ == null)
                        {
                           _loc28_ = param3.alloc;
                           _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                           _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                           _loc25_.hash = 0;
                           _loc25_.jnAcc = _loc25_.jtAcc = 0;
                           _loc25_.sBias = -1;
                           _loc25_.fresh = true;
                           _loc29_ = param3.contacts;
                           _loc28_ = _loc29_.alloc;
                           _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                           _loc30_.elt = _loc25_;
                           _loc26_ = _loc30_;
                           _loc26_.next = _loc29_.head;
                           _loc29_.head = _loc26_;
                        }
                        else
                        {
                           _loc25_.fresh = false;
                        }
                        _loc25_.px = _loc20_;
                        _loc25_.py = _loc36_;
                        _loc25_.nx = -_loc11_.nx;
                        _loc25_.ny = -_loc11_.ny;
                        _loc25_.dist = _loc10_;
                        _loc25_.updated = true;
                     }
                     return true;
                  }
               }
               else
               {
                  return false;
               }
            }
         }
         _loc32_ = param1.circle;
         _loc50_ = param2.circle;
         _loc16_ = _loc32_.centre;
         _loc17_ = _loc50_.centre;
         _loc10_ = _loc32_.r;
         _loc14_ = _loc10_ + _loc50_.r;
         _loc15_ = _loc17_.px - _loc16_.px;
         _loc18_ = _loc17_.py - _loc16_.py;
         _loc20_ = _loc15_ * _loc15_ + _loc18_ * _loc18_;
         if(_loc20_ >= _loc14_ * _loc14_)
         {
            return false;
         }
         else
         {
            _loc36_ = _loc20_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc20_);
            _loc37_ = _loc36_ < 1e-99 ? 1.0e+99 : 1 / _loc36_;
            _loc38_ = 0.5 + (_loc10_ - 0.5 * _loc14_) * _loc36_;
            if(param4)
            {
               _loc25_ = null;
               _loc26_ = param3.contacts.head;
               while(_loc26_ != null)
               {
                  _loc27_ = _loc26_.elt;
                  if(0 == _loc27_.hash)
                  {
                     _loc25_ = _loc27_;
                     break;
                  }
                  _loc26_ = _loc26_.next;
               }
               if(_loc25_ == null)
               {
                  _loc28_ = param3.alloc;
                  _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                  _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                  _loc25_.hash = 0;
                  _loc25_.jnAcc = _loc25_.jtAcc = 0;
                  _loc25_.sBias = -1;
                  _loc25_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc28_ = _loc29_.alloc;
                  _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc25_;
                  _loc26_ = _loc30_;
                  _loc26_.next = _loc29_.head;
                  _loc29_.head = _loc26_;
               }
               else
               {
                  _loc25_.fresh = false;
               }
               _loc25_.px = _loc16_.px + _loc15_ * _loc38_;
               _loc25_.py = _loc16_.py + _loc18_ * _loc38_;
               _loc25_.nx = -_loc15_ * _loc36_;
               _loc25_.ny = -_loc18_ * _loc36_;
               _loc25_.dist = _loc37_ - _loc14_;
               _loc25_.updated = true;
            }
            else
            {
               _loc25_ = null;
               _loc26_ = param3.contacts.head;
               while(_loc26_ != null)
               {
                  _loc27_ = _loc26_.elt;
                  if(0 == _loc27_.hash)
                  {
                     _loc25_ = _loc27_;
                     break;
                  }
                  _loc26_ = _loc26_.next;
               }
               if(_loc25_ == null)
               {
                  _loc28_ = param3.alloc;
                  _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                  _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                  _loc25_.hash = 0;
                  _loc25_.jnAcc = _loc25_.jtAcc = 0;
                  _loc25_.sBias = -1;
                  _loc25_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc28_ = _loc29_.alloc;
                  _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc25_;
                  _loc26_ = _loc30_;
                  _loc26_.next = _loc29_.head;
                  _loc29_.head = _loc26_;
               }
               else
               {
                  _loc25_.fresh = false;
               }
               _loc25_.px = _loc16_.px + _loc15_ * _loc38_;
               _loc25_.py = _loc16_.py + _loc18_ * _loc38_;
               _loc25_.nx = _loc15_ * _loc36_;
               _loc25_.ny = _loc18_ * _loc36_;
               _loc25_.dist = _loc37_ - _loc14_;
               _loc25_.updated = true;
            }
            return true;
         }
      }
      
      public function contactCollide_true_true_true_false_Shape_Particle(param1:Shape, param2:Particle, param3:Arbiter_true_true_true_false_Shape_Particle, param4:Boolean) : Boolean
      {
         var _loc5_:* = null as AABB;
         var _loc6_:* = null as AABB;
         var _loc7_:Number = NaN;
         var _loc8_:* = null as Axis;
         var _loc9_:Boolean = false;
         var _loc10_:* = null as Axis;
         var _loc11_:* = null as Axis;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = null as Contact;
         var _loc15_:* = null as CxFastNode_Contact;
         var _loc16_:* = null as Contact;
         var _loc17_:* = null as Allocator;
         var _loc18_:Number = NaN;
         var _loc19_:* = null as CxFastList_Contact;
         var _loc20_:* = null as CxFastNode_Contact;
         var _loc21_:* = null as CxFastNode_Contact;
         var _loc22_:* = null as Circle;
         var _loc23_:* = null as Vec2;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         if(param1.type == 1)
         {
            _loc5_ = param1.aabb;
            _loc6_ = param2.aabb;
            if(_loc6_.miny > _loc5_.maxy || _loc5_.miny > _loc6_.maxy || _loc6_.minx > _loc5_.maxx || _loc5_.minx > _loc6_.maxx)
            {
               return false;
            }
            else
            {
               _loc7_ = -1.0e+99;
               _loc8_ = null;
               _loc9_ = true;
               _loc10_ = param1.polygon.paxi.next;
               while(_loc10_ != null)
               {
                  _loc11_ = _loc10_;
                  _loc12_ = _loc11_.nx * param2.px + _loc11_.ny * param2.py - _loc11_.d - 1.5;
                  if(_loc12_ > 0)
                  {
                     _loc9_ = false;
                     break;
                  }
                  if(_loc12_ > _loc7_)
                  {
                     _loc7_ = _loc12_;
                     _loc8_ = _loc11_;
                  }
                  _loc10_ = _loc10_.next;
               }
               if(_loc9_)
               {
                  _loc12_ = _loc8_.nx * (1.5 + _loc7_ * 0.5);
                  _loc13_ = _loc8_.ny * (1.5 + _loc7_ * 0.5);
                  _loc14_ = null;
                  _loc15_ = param3.contacts.head;
                  while(_loc15_ != null)
                  {
                     _loc16_ = _loc15_.elt;
                     if(0 == _loc16_.hash)
                     {
                        _loc14_ = _loc16_;
                        break;
                     }
                     _loc15_ = _loc15_.next;
                  }
                  if(_loc14_ == null)
                  {
                     _loc17_ = param3.alloc;
                     _loc14_ = _loc17_.pool_Contact == null ? new Contact() : (_loc16_ = _loc17_.pool_Contact,_loc17_.pool_Contact = _loc16_.next,_loc16_);
                     _loc14_.cb_rest = _loc14_.cb_dyn = Number(_loc14_.cb_stat = -1);
                     _loc14_.hash = 0;
                     _loc14_.jnAcc = _loc14_.jtAcc = 0;
                     _loc14_.sBias = -1;
                     _loc14_.fresh = true;
                     _loc19_ = param3.contacts;
                     _loc17_ = _loc19_.alloc;
                     _loc20_ = _loc17_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc21_ = _loc17_.pool_CxFastNode_Contact,_loc17_.pool_CxFastNode_Contact = _loc21_.next,_loc21_);
                     _loc20_.elt = _loc14_;
                     _loc15_ = _loc20_;
                     _loc15_.next = _loc19_.head;
                     _loc19_.head = _loc15_;
                  }
                  else
                  {
                     _loc14_.fresh = false;
                  }
                  _loc14_.px = param2.px - _loc12_;
                  _loc14_.py = param2.py - _loc13_;
                  _loc14_.nx = _loc8_.nx;
                  _loc14_.ny = _loc8_.ny;
                  _loc14_.dist = _loc7_;
                  _loc14_.updated = true;
                  return true;
               }
               else
               {
                  return false;
               }
            }
         }
         _loc22_ = param1.circle;
         _loc23_ = _loc22_.centre;
         _loc7_ = _loc22_.r;
         _loc12_ = _loc7_ + 1.5;
         _loc13_ = param2.px - _loc23_.px;
         _loc18_ = param2.py - _loc23_.py;
         _loc24_ = _loc13_ * _loc13_ + _loc18_ * _loc18_;
         if(_loc24_ >= _loc12_ * _loc12_)
         {
            return false;
         }
         else
         {
            _loc25_ = _loc24_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc24_);
            _loc26_ = _loc25_ < 1e-99 ? 1.0e+99 : 1 / _loc25_;
            _loc27_ = 0.5 + (_loc7_ - 0.5 * _loc12_) * _loc25_;
            _loc14_ = null;
            _loc15_ = param3.contacts.head;
            while(_loc15_ != null)
            {
               _loc16_ = _loc15_.elt;
               if(0 == _loc16_.hash)
               {
                  _loc14_ = _loc16_;
                  break;
               }
               _loc15_ = _loc15_.next;
            }
            if(_loc14_ == null)
            {
               _loc17_ = param3.alloc;
               _loc14_ = _loc17_.pool_Contact == null ? new Contact() : (_loc16_ = _loc17_.pool_Contact,_loc17_.pool_Contact = _loc16_.next,_loc16_);
               _loc14_.cb_rest = _loc14_.cb_dyn = Number(_loc14_.cb_stat = -1);
               _loc14_.hash = 0;
               _loc14_.jnAcc = _loc14_.jtAcc = 0;
               _loc14_.sBias = -1;
               _loc14_.fresh = true;
               _loc19_ = param3.contacts;
               _loc17_ = _loc19_.alloc;
               _loc20_ = _loc17_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc21_ = _loc17_.pool_CxFastNode_Contact,_loc17_.pool_CxFastNode_Contact = _loc21_.next,_loc21_);
               _loc20_.elt = _loc14_;
               _loc15_ = _loc20_;
               _loc15_.next = _loc19_.head;
               _loc19_.head = _loc15_;
            }
            else
            {
               _loc14_.fresh = false;
            }
            _loc14_.px = _loc23_.px + _loc13_ * _loc27_;
            _loc14_.py = _loc23_.py + _loc18_ * _loc27_;
            _loc14_.nx = _loc13_ * _loc25_;
            _loc14_.ny = _loc18_ * _loc25_;
            _loc14_.dist = _loc26_ - _loc12_;
            _loc14_.updated = true;
            return true;
         }
      }
      
      public function contactCollide_false_false_true_true_Shape_Shape(param1:Shape, param2:Shape, param3:Arbiter_false_false_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc5_:* = null as AABB;
         var _loc6_:* = null as AABB;
         var _loc7_:* = null as Polygon;
         var _loc8_:* = null as Polygon;
         var _loc9_:Boolean = false;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Axis;
         var _loc12_:* = null as Axis;
         var _loc13_:* = null as Axis;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:* = null as Vec2;
         var _loc17_:* = null as Vec2;
         var _loc18_:Number = NaN;
         var _loc19_:* = null as Axis;
         var _loc20_:Number = NaN;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:Boolean = false;
         var _loc24_:Boolean = false;
         var _loc25_:* = null as Contact;
         var _loc26_:* = null as CxFastNode_Contact;
         var _loc27_:* = null as Contact;
         var _loc28_:* = null as Allocator;
         var _loc29_:* = null as CxFastList_Contact;
         var _loc30_:* = null as CxFastNode_Contact;
         var _loc31_:* = null as CxFastNode_Contact;
         var _loc32_:* = null as Circle;
         var _loc33_:* = null as Vec2;
         var _loc34_:* = null as Vec2;
         var _loc35_:* = null as Vec2;
         var _loc36_:Number = NaN;
         var _loc37_:Number = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc40_:Number = NaN;
         var _loc41_:Number = NaN;
         var _loc42_:Number = NaN;
         var _loc43_:Number = NaN;
         var _loc44_:Number = NaN;
         var _loc45_:Number = NaN;
         var _loc46_:Number = NaN;
         var _loc47_:Number = NaN;
         var _loc48_:Number = NaN;
         var _loc49_:Number = NaN;
         var _loc50_:* = null as Circle;
         if(param2.type == 1)
         {
            _loc5_ = param1.aabb;
            _loc6_ = param2.aabb;
            if(_loc6_.miny > _loc5_.maxy || _loc5_.miny > _loc6_.maxy || _loc6_.minx > _loc5_.maxx || _loc5_.minx > _loc6_.maxx)
            {
               return false;
            }
            else if(param1.type == 1)
            {
               _loc7_ = param1.polygon;
               _loc8_ = param2.polygon;
               _loc9_ = true;
               _loc10_ = -1.0e+99;
               _loc11_ = null;
               _loc12_ = _loc7_.paxi.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc15_ = 1.0e+99;
                  _loc16_ = _loc8_.pverts.next;
                  while(_loc16_ != null)
                  {
                     _loc17_ = _loc16_;
                     _loc18_ = _loc13_.nx * _loc17_.px + _loc13_.ny * _loc17_.py;
                     if(_loc18_ < _loc15_)
                     {
                        _loc15_ = _loc18_;
                     }
                     _loc16_ = _loc16_.next;
                  }
                  _loc14_ = _loc15_ - _loc13_.d;
                  if(_loc14_ > 0)
                  {
                     _loc9_ = false;
                     break;
                  }
                  if(_loc14_ > _loc10_)
                  {
                     _loc10_ = _loc14_;
                     _loc11_ = _loc13_;
                  }
                  _loc12_ = _loc12_.next;
               }
               if(_loc9_)
               {
                  _loc14_ = -1.0e+99;
                  _loc12_ = null;
                  _loc13_ = _loc8_.paxi.next;
                  while(_loc13_ != null)
                  {
                     _loc19_ = _loc13_;
                     _loc18_ = 1.0e+99;
                     _loc16_ = _loc7_.pverts.next;
                     while(_loc16_ != null)
                     {
                        _loc17_ = _loc16_;
                        _loc20_ = _loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py;
                        if(_loc20_ < _loc18_)
                        {
                           _loc18_ = _loc20_;
                        }
                        _loc16_ = _loc16_.next;
                     }
                     _loc15_ = _loc18_ - _loc19_.d;
                     if(_loc15_ > 0)
                     {
                        _loc9_ = false;
                        break;
                     }
                     if(_loc15_ > _loc14_)
                     {
                        _loc14_ = _loc15_;
                        _loc12_ = _loc19_;
                     }
                     _loc13_ = _loc13_.next;
                  }
                  if(!_loc9_)
                  {
                     return false;
                  }
                  else
                  {
                     if(_loc10_ > _loc14_)
                     {
                        _loc21_ = 0;
                        _loc22_ = 0;
                        _loc15_ = _loc11_.nx;
                        _loc18_ = _loc11_.ny;
                        _loc23_ = true;
                        _loc16_ = _loc7_.pverts.next;
                        while(_loc16_ != null)
                        {
                           _loc17_ = _loc16_;
                           _loc24_ = false;
                           _loc13_ = _loc8_.paxi.next;
                           while(_loc13_ != null)
                           {
                              _loc19_ = _loc13_;
                              if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                              {
                                 _loc24_ = true;
                                 break;
                              }
                              _loc13_ = _loc13_.next;
                           }
                           if(!_loc24_)
                           {
                              if(param4)
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = -_loc15_;
                                 _loc25_.ny = -_loc18_;
                                 _loc25_.dist = _loc10_;
                                 _loc25_.updated = true;
                              }
                              else
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = _loc15_;
                                 _loc25_.ny = _loc18_;
                                 _loc25_.dist = _loc10_;
                                 _loc25_.updated = true;
                              }
                              if(++_loc22_ > 2)
                              {
                                 _loc23_ = false;
                                 break;
                              }
                           }
                           _loc21_++;
                           _loc16_ = _loc16_.next;
                        }
                        if(_loc23_)
                        {
                           _loc21_ = 1000;
                           _loc16_ = _loc8_.pverts.next;
                           while(_loc16_ != null)
                           {
                              _loc17_ = _loc16_;
                              _loc24_ = false;
                              _loc13_ = _loc7_.paxi.next;
                              while(_loc13_ != null)
                              {
                                 _loc19_ = _loc13_;
                                 if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                 {
                                    _loc24_ = true;
                                    break;
                                 }
                                 _loc13_ = _loc13_.next;
                              }
                              if(!_loc24_)
                              {
                                 if(param4)
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = -_loc15_;
                                    _loc25_.ny = -_loc18_;
                                    _loc25_.dist = _loc10_;
                                    _loc25_.updated = true;
                                 }
                                 else
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = _loc15_;
                                    _loc25_.ny = _loc18_;
                                    _loc25_.dist = _loc10_;
                                    _loc25_.updated = true;
                                 }
                                 if(++_loc22_ > 2)
                                 {
                                    _loc23_ = false;
                                    break;
                                 }
                              }
                              _loc21_++;
                              _loc16_ = _loc16_.next;
                           }
                           if(_loc22_ == 0)
                           {
                              _loc21_ = 0;
                              _loc16_ = _loc7_.pverts.next;
                              while(_loc16_ != null)
                              {
                                 _loc17_ = _loc16_;
                                 _loc24_ = true;
                                 _loc13_ = _loc8_.paxi.next;
                                 while(_loc13_ != null)
                                 {
                                    _loc19_ = _loc13_;
                                    if(_loc19_.nx * -_loc15_ + _loc19_.ny * -_loc18_ < 0)
                                    {
                                       _loc13_ = _loc13_.next;
                                    }
                                    else
                                    {
                                       if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                       {
                                          _loc24_ = false;
                                          break;
                                       }
                                       _loc13_ = _loc13_.next;
                                    }
                                 }
                                 if(_loc24_)
                                 {
                                    if(param4)
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = -_loc15_;
                                       _loc25_.ny = -_loc18_;
                                       _loc25_.dist = _loc10_;
                                       _loc25_.updated = true;
                                    }
                                    else
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = _loc15_;
                                       _loc25_.ny = _loc18_;
                                       _loc25_.dist = _loc10_;
                                       _loc25_.updated = true;
                                    }
                                    if(++_loc22_ > 2)
                                    {
                                       _loc23_ = false;
                                       break;
                                    }
                                 }
                                 _loc21_++;
                                 _loc16_ = _loc16_.next;
                              }
                              if(_loc23_)
                              {
                                 _loc21_ = 1000;
                                 _loc16_ = _loc8_.pverts.next;
                                 while(_loc16_ != null)
                                 {
                                    _loc17_ = _loc16_;
                                    _loc24_ = true;
                                    _loc13_ = _loc7_.paxi.next;
                                    while(_loc13_ != null)
                                    {
                                       _loc19_ = _loc13_;
                                       if(_loc19_.nx * _loc15_ + _loc19_.ny * _loc18_ < 0)
                                       {
                                          _loc13_ = _loc13_.next;
                                       }
                                       else
                                       {
                                          if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                          {
                                             _loc24_ = false;
                                             break;
                                          }
                                          _loc13_ = _loc13_.next;
                                       }
                                    }
                                    if(_loc24_)
                                    {
                                       if(param4)
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = -_loc15_;
                                          _loc25_.ny = -_loc18_;
                                          _loc25_.dist = _loc10_;
                                          _loc25_.updated = true;
                                       }
                                       else
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = _loc15_;
                                          _loc25_.ny = _loc18_;
                                          _loc25_.dist = _loc10_;
                                          _loc25_.updated = true;
                                       }
                                       if(++_loc22_ > 2)
                                       {
                                          _loc23_ = false;
                                          break;
                                       }
                                    }
                                    _loc21_++;
                                    _loc16_ = _loc16_.next;
                                 }
                              }
                           }
                        }
                     }
                     else
                     {
                        _loc21_ = 0;
                        _loc22_ = 0;
                        _loc15_ = _loc12_.nx * -1;
                        _loc18_ = _loc12_.ny * -1;
                        _loc23_ = true;
                        _loc16_ = _loc7_.pverts.next;
                        while(_loc16_ != null)
                        {
                           _loc17_ = _loc16_;
                           _loc24_ = false;
                           _loc13_ = _loc8_.paxi.next;
                           while(_loc13_ != null)
                           {
                              _loc19_ = _loc13_;
                              if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                              {
                                 _loc24_ = true;
                                 break;
                              }
                              _loc13_ = _loc13_.next;
                           }
                           if(!_loc24_)
                           {
                              if(param4)
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = -_loc15_;
                                 _loc25_.ny = -_loc18_;
                                 _loc25_.dist = _loc14_;
                                 _loc25_.updated = true;
                              }
                              else
                              {
                                 _loc25_ = null;
                                 _loc26_ = param3.contacts.head;
                                 while(_loc26_ != null)
                                 {
                                    _loc27_ = _loc26_.elt;
                                    if(_loc21_ == _loc27_.hash)
                                    {
                                       _loc25_ = _loc27_;
                                       break;
                                    }
                                    _loc26_ = _loc26_.next;
                                 }
                                 if(_loc25_ == null)
                                 {
                                    _loc28_ = param3.alloc;
                                    _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                    _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                    _loc25_.hash = _loc21_;
                                    _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                    _loc25_.sBias = -1;
                                    _loc25_.fresh = true;
                                    _loc29_ = param3.contacts;
                                    _loc28_ = _loc29_.alloc;
                                    _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                    _loc30_.elt = _loc25_;
                                    _loc26_ = _loc30_;
                                    _loc26_.next = _loc29_.head;
                                    _loc29_.head = _loc26_;
                                 }
                                 else
                                 {
                                    _loc25_.fresh = false;
                                 }
                                 _loc25_.px = _loc17_.px;
                                 _loc25_.py = _loc17_.py;
                                 _loc25_.nx = _loc15_;
                                 _loc25_.ny = _loc18_;
                                 _loc25_.dist = _loc14_;
                                 _loc25_.updated = true;
                              }
                              if(++_loc22_ > 2)
                              {
                                 _loc23_ = false;
                                 break;
                              }
                           }
                           _loc21_++;
                           _loc16_ = _loc16_.next;
                        }
                        if(_loc23_)
                        {
                           _loc21_ = 1000;
                           _loc16_ = _loc8_.pverts.next;
                           while(_loc16_ != null)
                           {
                              _loc17_ = _loc16_;
                              _loc24_ = false;
                              _loc13_ = _loc7_.paxi.next;
                              while(_loc13_ != null)
                              {
                                 _loc19_ = _loc13_;
                                 if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                 {
                                    _loc24_ = true;
                                    break;
                                 }
                                 _loc13_ = _loc13_.next;
                              }
                              if(!_loc24_)
                              {
                                 if(param4)
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = -_loc15_;
                                    _loc25_.ny = -_loc18_;
                                    _loc25_.dist = _loc14_;
                                    _loc25_.updated = true;
                                 }
                                 else
                                 {
                                    _loc25_ = null;
                                    _loc26_ = param3.contacts.head;
                                    while(_loc26_ != null)
                                    {
                                       _loc27_ = _loc26_.elt;
                                       if(_loc21_ == _loc27_.hash)
                                       {
                                          _loc25_ = _loc27_;
                                          break;
                                       }
                                       _loc26_ = _loc26_.next;
                                    }
                                    if(_loc25_ == null)
                                    {
                                       _loc28_ = param3.alloc;
                                       _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                       _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                       _loc25_.hash = _loc21_;
                                       _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                       _loc25_.sBias = -1;
                                       _loc25_.fresh = true;
                                       _loc29_ = param3.contacts;
                                       _loc28_ = _loc29_.alloc;
                                       _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                       _loc30_.elt = _loc25_;
                                       _loc26_ = _loc30_;
                                       _loc26_.next = _loc29_.head;
                                       _loc29_.head = _loc26_;
                                    }
                                    else
                                    {
                                       _loc25_.fresh = false;
                                    }
                                    _loc25_.px = _loc17_.px;
                                    _loc25_.py = _loc17_.py;
                                    _loc25_.nx = _loc15_;
                                    _loc25_.ny = _loc18_;
                                    _loc25_.dist = _loc14_;
                                    _loc25_.updated = true;
                                 }
                                 if(++_loc22_ > 2)
                                 {
                                    _loc23_ = false;
                                    break;
                                 }
                              }
                              _loc21_++;
                              _loc16_ = _loc16_.next;
                           }
                           if(_loc22_ == 0)
                           {
                              _loc21_ = 0;
                              _loc16_ = _loc7_.pverts.next;
                              while(_loc16_ != null)
                              {
                                 _loc17_ = _loc16_;
                                 _loc24_ = true;
                                 _loc13_ = _loc8_.paxi.next;
                                 while(_loc13_ != null)
                                 {
                                    _loc19_ = _loc13_;
                                    if(_loc19_.nx * -_loc15_ + _loc19_.ny * -_loc18_ < 0)
                                    {
                                       _loc13_ = _loc13_.next;
                                    }
                                    else
                                    {
                                       if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                       {
                                          _loc24_ = false;
                                          break;
                                       }
                                       _loc13_ = _loc13_.next;
                                    }
                                 }
                                 if(_loc24_)
                                 {
                                    if(param4)
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = -_loc15_;
                                       _loc25_.ny = -_loc18_;
                                       _loc25_.dist = _loc14_;
                                       _loc25_.updated = true;
                                    }
                                    else
                                    {
                                       _loc25_ = null;
                                       _loc26_ = param3.contacts.head;
                                       while(_loc26_ != null)
                                       {
                                          _loc27_ = _loc26_.elt;
                                          if(_loc21_ == _loc27_.hash)
                                          {
                                             _loc25_ = _loc27_;
                                             break;
                                          }
                                          _loc26_ = _loc26_.next;
                                       }
                                       if(_loc25_ == null)
                                       {
                                          _loc28_ = param3.alloc;
                                          _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                          _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                          _loc25_.hash = _loc21_;
                                          _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                          _loc25_.sBias = -1;
                                          _loc25_.fresh = true;
                                          _loc29_ = param3.contacts;
                                          _loc28_ = _loc29_.alloc;
                                          _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                          _loc30_.elt = _loc25_;
                                          _loc26_ = _loc30_;
                                          _loc26_.next = _loc29_.head;
                                          _loc29_.head = _loc26_;
                                       }
                                       else
                                       {
                                          _loc25_.fresh = false;
                                       }
                                       _loc25_.px = _loc17_.px;
                                       _loc25_.py = _loc17_.py;
                                       _loc25_.nx = _loc15_;
                                       _loc25_.ny = _loc18_;
                                       _loc25_.dist = _loc14_;
                                       _loc25_.updated = true;
                                    }
                                    if(++_loc22_ > 2)
                                    {
                                       _loc23_ = false;
                                       break;
                                    }
                                 }
                                 _loc21_++;
                                 _loc16_ = _loc16_.next;
                              }
                              if(_loc23_)
                              {
                                 _loc21_ = 1000;
                                 _loc16_ = _loc8_.pverts.next;
                                 while(_loc16_ != null)
                                 {
                                    _loc17_ = _loc16_;
                                    _loc24_ = true;
                                    _loc13_ = _loc7_.paxi.next;
                                    while(_loc13_ != null)
                                    {
                                       _loc19_ = _loc13_;
                                       if(_loc19_.nx * _loc15_ + _loc19_.ny * _loc18_ < 0)
                                       {
                                          _loc13_ = _loc13_.next;
                                       }
                                       else
                                       {
                                          if(_loc19_.nx * _loc17_.px + _loc19_.ny * _loc17_.py > _loc19_.d)
                                          {
                                             _loc24_ = false;
                                             break;
                                          }
                                          _loc13_ = _loc13_.next;
                                       }
                                    }
                                    if(_loc24_)
                                    {
                                       if(param4)
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = -_loc15_;
                                          _loc25_.ny = -_loc18_;
                                          _loc25_.dist = _loc14_;
                                          _loc25_.updated = true;
                                       }
                                       else
                                       {
                                          _loc25_ = null;
                                          _loc26_ = param3.contacts.head;
                                          while(_loc26_ != null)
                                          {
                                             _loc27_ = _loc26_.elt;
                                             if(_loc21_ == _loc27_.hash)
                                             {
                                                _loc25_ = _loc27_;
                                                break;
                                             }
                                             _loc26_ = _loc26_.next;
                                          }
                                          if(_loc25_ == null)
                                          {
                                             _loc28_ = param3.alloc;
                                             _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                                             _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                                             _loc25_.hash = _loc21_;
                                             _loc25_.jnAcc = _loc25_.jtAcc = 0;
                                             _loc25_.sBias = -1;
                                             _loc25_.fresh = true;
                                             _loc29_ = param3.contacts;
                                             _loc28_ = _loc29_.alloc;
                                             _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                                             _loc30_.elt = _loc25_;
                                             _loc26_ = _loc30_;
                                             _loc26_.next = _loc29_.head;
                                             _loc29_.head = _loc26_;
                                          }
                                          else
                                          {
                                             _loc25_.fresh = false;
                                          }
                                          _loc25_.px = _loc17_.px;
                                          _loc25_.py = _loc17_.py;
                                          _loc25_.nx = _loc15_;
                                          _loc25_.ny = _loc18_;
                                          _loc25_.dist = _loc14_;
                                          _loc25_.updated = true;
                                       }
                                       if(++_loc22_ > 2)
                                       {
                                          _loc23_ = false;
                                          break;
                                       }
                                    }
                                    _loc21_++;
                                    _loc16_ = _loc16_.next;
                                 }
                              }
                           }
                        }
                     }
                     return true;
                  }
               }
               else
               {
                  return false;
               }
            }
            else
            {
               _loc32_ = param1.circle;
               _loc7_ = param2.polygon;
               _loc11_ = null;
               _loc16_ = null;
               _loc9_ = true;
               _loc10_ = -1.0e+99;
               _loc17_ = _loc7_.pverts.next;
               _loc12_ = _loc7_.paxi.next;
               while(_loc12_ != null)
               {
                  _loc13_ = _loc12_;
                  _loc14_ = _loc13_.nx * _loc32_.centre.px + _loc13_.ny * _loc32_.centre.py - _loc13_.d - _loc32_.r;
                  if(_loc14_ > 0)
                  {
                     _loc9_ = false;
                     break;
                  }
                  if(_loc14_ > _loc10_)
                  {
                     _loc10_ = _loc14_;
                     _loc11_ = _loc13_;
                     _loc16_ = _loc17_;
                  }
                  _loc17_ = _loc17_.next;
                  _loc12_ = _loc12_.next;
               }
               if(_loc9_)
               {
                  _loc33_ = _loc16_;
                  _loc34_ = _loc16_.next == null ? _loc7_.pverts.next : _loc16_.next;
                  _loc14_ = _loc11_.nx * _loc32_.centre.py - _loc11_.ny * _loc32_.centre.px;
                  if(_loc14_ < _loc11_.nx * _loc34_.py - _loc11_.ny * _loc34_.px)
                  {
                     _loc35_ = _loc32_.centre;
                     _loc18_ = _loc15_ = _loc32_.r;
                     _loc20_ = _loc34_.px - _loc35_.px;
                     _loc36_ = _loc34_.py - _loc35_.py;
                     _loc37_ = _loc20_ * _loc20_ + _loc36_ * _loc36_;
                     if(_loc37_ >= _loc18_ * _loc18_)
                     {
                        return false;
                     }
                     else
                     {
                        _loc38_ = _loc37_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc37_);
                        _loc39_ = _loc38_ < 1e-99 ? 1.0e+99 : 1 / _loc38_;
                        _loc40_ = 0.5 + (_loc15_ - 0.5 * _loc18_) * _loc38_;
                        if(param4)
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = -_loc20_ * _loc38_;
                           _loc25_.ny = -_loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        else
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = _loc20_ * _loc38_;
                           _loc25_.ny = _loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        return true;
                     }
                  }
                  else if(_loc14_ >= _loc11_.nx * _loc33_.py - _loc11_.ny * _loc33_.px)
                  {
                     _loc35_ = _loc32_.centre;
                     _loc18_ = _loc15_ = _loc32_.r;
                     _loc20_ = _loc33_.px - _loc35_.px;
                     _loc36_ = _loc33_.py - _loc35_.py;
                     _loc37_ = _loc20_ * _loc20_ + _loc36_ * _loc36_;
                     if(_loc37_ >= _loc18_ * _loc18_)
                     {
                        return false;
                     }
                     else
                     {
                        _loc38_ = _loc37_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc37_);
                        _loc39_ = _loc38_ < 1e-99 ? 1.0e+99 : 1 / _loc38_;
                        _loc40_ = 0.5 + (_loc15_ - 0.5 * _loc18_) * _loc38_;
                        if(param4)
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = -_loc20_ * _loc38_;
                           _loc25_.ny = -_loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        else
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc35_.px + _loc20_ * _loc40_;
                           _loc25_.py = _loc35_.py + _loc36_ * _loc40_;
                           _loc25_.nx = _loc20_ * _loc38_;
                           _loc25_.ny = _loc36_ * _loc38_;
                           _loc25_.dist = _loc39_ - _loc18_;
                           _loc25_.updated = true;
                        }
                        return true;
                     }
                  }
                  else
                  {
                     _loc15_ = _loc11_.nx * (_loc32_.r + _loc10_ * 0.5);
                     _loc18_ = _loc11_.ny * (_loc32_.r + _loc10_ * 0.5);
                     _loc20_ = _loc32_.centre.px - _loc15_;
                     _loc36_ = _loc32_.centre.py - _loc18_;
                     if(_loc32_.rolling)
                     {
                        _loc37_ = _loc32_.r * 0.025;
                        _loc38_ = -_loc11_.ny * _loc37_;
                        _loc39_ = _loc11_.nx * _loc37_;
                        _loc40_ = _loc20_ + _loc38_;
                        _loc41_ = _loc36_ + _loc39_;
                        _loc42_ = _loc20_ - _loc38_;
                        _loc43_ = _loc36_ - _loc39_;
                        if(_loc40_ * _loc38_ + _loc41_ * _loc39_ > _loc33_.px * _loc38_ + _loc33_.py * _loc39_)
                        {
                           _loc40_ = _loc33_.px;
                           _loc41_ = _loc33_.py;
                        }
                        if(_loc42_ * _loc38_ + _loc43_ * _loc39_ < _loc34_.px * _loc38_ + _loc34_.py * _loc39_)
                        {
                           _loc42_ = _loc34_.px;
                           _loc43_ = _loc34_.py;
                        }
                        _loc44_ = _loc32_.centre.px - _loc40_;
                        _loc45_ = _loc32_.centre.py - _loc41_;
                        _loc46_ = _loc44_ * _loc44_ + _loc45_ * _loc45_;
                        _loc47_ = _loc46_ < 1e-99 ? 0 : (_loc46_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc46_));
                        _loc44_ *= _loc47_;
                        _loc45_ *= _loc47_;
                        _loc46_ = _loc32_.centre.px - _loc42_;
                        _loc47_ = _loc32_.centre.py - _loc43_;
                        _loc48_ = _loc46_ * _loc46_ + _loc47_ * _loc47_;
                        _loc49_ = _loc48_ < 1e-99 ? 0 : (_loc48_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc48_));
                        _loc46_ *= _loc49_;
                        _loc47_ *= _loc49_;
                        if(_loc44_ * _loc11_.nx + _loc45_ * _loc11_.ny < 0)
                        {
                           _loc44_ *= -1;
                           _loc45_ *= -1;
                           _loc46_ *= -1;
                           _loc47_ *= -1;
                        }
                        if(param4)
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc40_;
                           _loc25_.py = _loc41_;
                           _loc25_.nx = _loc44_;
                           _loc25_.ny = _loc45_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(1 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 1;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc42_;
                           _loc25_.py = _loc43_;
                           _loc25_.nx = _loc46_;
                           _loc25_.ny = _loc47_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                        }
                        else
                        {
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(0 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 0;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc40_;
                           _loc25_.py = _loc41_;
                           _loc25_.nx = -_loc44_;
                           _loc25_.ny = -_loc45_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                           _loc25_ = null;
                           _loc26_ = param3.contacts.head;
                           while(_loc26_ != null)
                           {
                              _loc27_ = _loc26_.elt;
                              if(1 == _loc27_.hash)
                              {
                                 _loc25_ = _loc27_;
                                 break;
                              }
                              _loc26_ = _loc26_.next;
                           }
                           if(_loc25_ == null)
                           {
                              _loc28_ = param3.alloc;
                              _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                              _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                              _loc25_.hash = 1;
                              _loc25_.jnAcc = _loc25_.jtAcc = 0;
                              _loc25_.sBias = -1;
                              _loc25_.fresh = true;
                              _loc29_ = param3.contacts;
                              _loc28_ = _loc29_.alloc;
                              _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                              _loc30_.elt = _loc25_;
                              _loc26_ = _loc30_;
                              _loc26_.next = _loc29_.head;
                              _loc29_.head = _loc26_;
                           }
                           else
                           {
                              _loc25_.fresh = false;
                           }
                           _loc25_.px = _loc42_;
                           _loc25_.py = _loc43_;
                           _loc25_.nx = -_loc46_;
                           _loc25_.ny = -_loc47_;
                           _loc25_.dist = _loc10_;
                           _loc25_.updated = true;
                        }
                     }
                     else if(param4)
                     {
                        _loc25_ = null;
                        _loc26_ = param3.contacts.head;
                        while(_loc26_ != null)
                        {
                           _loc27_ = _loc26_.elt;
                           if(0 == _loc27_.hash)
                           {
                              _loc25_ = _loc27_;
                              break;
                           }
                           _loc26_ = _loc26_.next;
                        }
                        if(_loc25_ == null)
                        {
                           _loc28_ = param3.alloc;
                           _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                           _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                           _loc25_.hash = 0;
                           _loc25_.jnAcc = _loc25_.jtAcc = 0;
                           _loc25_.sBias = -1;
                           _loc25_.fresh = true;
                           _loc29_ = param3.contacts;
                           _loc28_ = _loc29_.alloc;
                           _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                           _loc30_.elt = _loc25_;
                           _loc26_ = _loc30_;
                           _loc26_.next = _loc29_.head;
                           _loc29_.head = _loc26_;
                        }
                        else
                        {
                           _loc25_.fresh = false;
                        }
                        _loc25_.px = _loc20_;
                        _loc25_.py = _loc36_;
                        _loc25_.nx = _loc11_.nx;
                        _loc25_.ny = _loc11_.ny;
                        _loc25_.dist = _loc10_;
                        _loc25_.updated = true;
                     }
                     else
                     {
                        _loc25_ = null;
                        _loc26_ = param3.contacts.head;
                        while(_loc26_ != null)
                        {
                           _loc27_ = _loc26_.elt;
                           if(0 == _loc27_.hash)
                           {
                              _loc25_ = _loc27_;
                              break;
                           }
                           _loc26_ = _loc26_.next;
                        }
                        if(_loc25_ == null)
                        {
                           _loc28_ = param3.alloc;
                           _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                           _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                           _loc25_.hash = 0;
                           _loc25_.jnAcc = _loc25_.jtAcc = 0;
                           _loc25_.sBias = -1;
                           _loc25_.fresh = true;
                           _loc29_ = param3.contacts;
                           _loc28_ = _loc29_.alloc;
                           _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                           _loc30_.elt = _loc25_;
                           _loc26_ = _loc30_;
                           _loc26_.next = _loc29_.head;
                           _loc29_.head = _loc26_;
                        }
                        else
                        {
                           _loc25_.fresh = false;
                        }
                        _loc25_.px = _loc20_;
                        _loc25_.py = _loc36_;
                        _loc25_.nx = -_loc11_.nx;
                        _loc25_.ny = -_loc11_.ny;
                        _loc25_.dist = _loc10_;
                        _loc25_.updated = true;
                     }
                     return true;
                  }
               }
               else
               {
                  return false;
               }
            }
         }
         _loc32_ = param1.circle;
         _loc50_ = param2.circle;
         _loc16_ = _loc32_.centre;
         _loc17_ = _loc50_.centre;
         _loc10_ = _loc32_.r;
         _loc14_ = _loc10_ + _loc50_.r;
         _loc15_ = _loc17_.px - _loc16_.px;
         _loc18_ = _loc17_.py - _loc16_.py;
         _loc20_ = _loc15_ * _loc15_ + _loc18_ * _loc18_;
         if(_loc20_ >= _loc14_ * _loc14_)
         {
            return false;
         }
         else
         {
            _loc36_ = _loc20_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc20_);
            _loc37_ = _loc36_ < 1e-99 ? 1.0e+99 : 1 / _loc36_;
            _loc38_ = 0.5 + (_loc10_ - 0.5 * _loc14_) * _loc36_;
            if(param4)
            {
               _loc25_ = null;
               _loc26_ = param3.contacts.head;
               while(_loc26_ != null)
               {
                  _loc27_ = _loc26_.elt;
                  if(0 == _loc27_.hash)
                  {
                     _loc25_ = _loc27_;
                     break;
                  }
                  _loc26_ = _loc26_.next;
               }
               if(_loc25_ == null)
               {
                  _loc28_ = param3.alloc;
                  _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                  _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                  _loc25_.hash = 0;
                  _loc25_.jnAcc = _loc25_.jtAcc = 0;
                  _loc25_.sBias = -1;
                  _loc25_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc28_ = _loc29_.alloc;
                  _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc25_;
                  _loc26_ = _loc30_;
                  _loc26_.next = _loc29_.head;
                  _loc29_.head = _loc26_;
               }
               else
               {
                  _loc25_.fresh = false;
               }
               _loc25_.px = _loc16_.px + _loc15_ * _loc38_;
               _loc25_.py = _loc16_.py + _loc18_ * _loc38_;
               _loc25_.nx = -_loc15_ * _loc36_;
               _loc25_.ny = -_loc18_ * _loc36_;
               _loc25_.dist = _loc37_ - _loc14_;
               _loc25_.updated = true;
            }
            else
            {
               _loc25_ = null;
               _loc26_ = param3.contacts.head;
               while(_loc26_ != null)
               {
                  _loc27_ = _loc26_.elt;
                  if(0 == _loc27_.hash)
                  {
                     _loc25_ = _loc27_;
                     break;
                  }
                  _loc26_ = _loc26_.next;
               }
               if(_loc25_ == null)
               {
                  _loc28_ = param3.alloc;
                  _loc25_ = _loc28_.pool_Contact == null ? new Contact() : (_loc27_ = _loc28_.pool_Contact,_loc28_.pool_Contact = _loc27_.next,_loc27_);
                  _loc25_.cb_rest = _loc25_.cb_dyn = Number(_loc25_.cb_stat = -1);
                  _loc25_.hash = 0;
                  _loc25_.jnAcc = _loc25_.jtAcc = 0;
                  _loc25_.sBias = -1;
                  _loc25_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc28_ = _loc29_.alloc;
                  _loc30_ = _loc28_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc28_.pool_CxFastNode_Contact,_loc28_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc25_;
                  _loc26_ = _loc30_;
                  _loc26_.next = _loc29_.head;
                  _loc29_.head = _loc26_;
               }
               else
               {
                  _loc25_.fresh = false;
               }
               _loc25_.px = _loc16_.px + _loc15_ * _loc38_;
               _loc25_.py = _loc16_.py + _loc18_ * _loc38_;
               _loc25_.nx = _loc15_ * _loc36_;
               _loc25_.ny = _loc18_ * _loc36_;
               _loc25_.dist = _loc37_ - _loc14_;
               _loc25_.updated = true;
            }
            return true;
         }
      }
      
      public function contactCollide_false_false_true_false_Shape_Particle(param1:Shape, param2:Particle, param3:Arbiter_false_false_true_false_Shape_Particle, param4:Boolean) : Boolean
      {
         var _loc5_:* = null as AABB;
         var _loc6_:* = null as AABB;
         var _loc7_:Number = NaN;
         var _loc8_:* = null as Axis;
         var _loc9_:Boolean = false;
         var _loc10_:* = null as Axis;
         var _loc11_:* = null as Axis;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = null as Contact;
         var _loc15_:* = null as CxFastNode_Contact;
         var _loc16_:* = null as Contact;
         var _loc17_:* = null as Allocator;
         var _loc18_:Number = NaN;
         var _loc19_:* = null as CxFastList_Contact;
         var _loc20_:* = null as CxFastNode_Contact;
         var _loc21_:* = null as CxFastNode_Contact;
         var _loc22_:* = null as Circle;
         var _loc23_:* = null as Vec2;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         if(param1.type == 1)
         {
            _loc5_ = param1.aabb;
            _loc6_ = param2.aabb;
            if(_loc6_.miny > _loc5_.maxy || _loc5_.miny > _loc6_.maxy || _loc6_.minx > _loc5_.maxx || _loc5_.minx > _loc6_.maxx)
            {
               return false;
            }
            else
            {
               _loc7_ = -1.0e+99;
               _loc8_ = null;
               _loc9_ = true;
               _loc10_ = param1.polygon.paxi.next;
               while(_loc10_ != null)
               {
                  _loc11_ = _loc10_;
                  _loc12_ = _loc11_.nx * param2.px + _loc11_.ny * param2.py - _loc11_.d - 1.5;
                  if(_loc12_ > 0)
                  {
                     _loc9_ = false;
                     break;
                  }
                  if(_loc12_ > _loc7_)
                  {
                     _loc7_ = _loc12_;
                     _loc8_ = _loc11_;
                  }
                  _loc10_ = _loc10_.next;
               }
               if(_loc9_)
               {
                  _loc12_ = _loc8_.nx * (1.5 + _loc7_ * 0.5);
                  _loc13_ = _loc8_.ny * (1.5 + _loc7_ * 0.5);
                  _loc14_ = null;
                  _loc15_ = param3.contacts.head;
                  while(_loc15_ != null)
                  {
                     _loc16_ = _loc15_.elt;
                     if(0 == _loc16_.hash)
                     {
                        _loc14_ = _loc16_;
                        break;
                     }
                     _loc15_ = _loc15_.next;
                  }
                  if(_loc14_ == null)
                  {
                     _loc17_ = param3.alloc;
                     _loc14_ = _loc17_.pool_Contact == null ? new Contact() : (_loc16_ = _loc17_.pool_Contact,_loc17_.pool_Contact = _loc16_.next,_loc16_);
                     _loc14_.cb_rest = _loc14_.cb_dyn = Number(_loc14_.cb_stat = -1);
                     _loc14_.hash = 0;
                     _loc14_.jnAcc = _loc14_.jtAcc = 0;
                     _loc14_.sBias = -1;
                     _loc14_.fresh = true;
                     _loc19_ = param3.contacts;
                     _loc17_ = _loc19_.alloc;
                     _loc20_ = _loc17_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc21_ = _loc17_.pool_CxFastNode_Contact,_loc17_.pool_CxFastNode_Contact = _loc21_.next,_loc21_);
                     _loc20_.elt = _loc14_;
                     _loc15_ = _loc20_;
                     _loc15_.next = _loc19_.head;
                     _loc19_.head = _loc15_;
                  }
                  else
                  {
                     _loc14_.fresh = false;
                  }
                  _loc14_.px = param2.px - _loc12_;
                  _loc14_.py = param2.py - _loc13_;
                  _loc14_.nx = _loc8_.nx;
                  _loc14_.ny = _loc8_.ny;
                  _loc14_.dist = _loc7_;
                  _loc14_.updated = true;
                  return true;
               }
               else
               {
                  return false;
               }
            }
         }
         _loc22_ = param1.circle;
         _loc23_ = _loc22_.centre;
         _loc7_ = _loc22_.r;
         _loc12_ = _loc7_ + 1.5;
         _loc13_ = param2.px - _loc23_.px;
         _loc18_ = param2.py - _loc23_.py;
         _loc24_ = _loc13_ * _loc13_ + _loc18_ * _loc18_;
         if(_loc24_ >= _loc12_ * _loc12_)
         {
            return false;
         }
         else
         {
            _loc25_ = _loc24_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc24_);
            _loc26_ = _loc25_ < 1e-99 ? 1.0e+99 : 1 / _loc25_;
            _loc27_ = 0.5 + (_loc7_ - 0.5 * _loc12_) * _loc25_;
            _loc14_ = null;
            _loc15_ = param3.contacts.head;
            while(_loc15_ != null)
            {
               _loc16_ = _loc15_.elt;
               if(0 == _loc16_.hash)
               {
                  _loc14_ = _loc16_;
                  break;
               }
               _loc15_ = _loc15_.next;
            }
            if(_loc14_ == null)
            {
               _loc17_ = param3.alloc;
               _loc14_ = _loc17_.pool_Contact == null ? new Contact() : (_loc16_ = _loc17_.pool_Contact,_loc17_.pool_Contact = _loc16_.next,_loc16_);
               _loc14_.cb_rest = _loc14_.cb_dyn = Number(_loc14_.cb_stat = -1);
               _loc14_.hash = 0;
               _loc14_.jnAcc = _loc14_.jtAcc = 0;
               _loc14_.sBias = -1;
               _loc14_.fresh = true;
               _loc19_ = param3.contacts;
               _loc17_ = _loc19_.alloc;
               _loc20_ = _loc17_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc21_ = _loc17_.pool_CxFastNode_Contact,_loc17_.pool_CxFastNode_Contact = _loc21_.next,_loc21_);
               _loc20_.elt = _loc14_;
               _loc15_ = _loc20_;
               _loc15_.next = _loc19_.head;
               _loc19_.head = _loc15_;
            }
            else
            {
               _loc14_.fresh = false;
            }
            _loc14_.px = _loc23_.px + _loc13_ * _loc27_;
            _loc14_.py = _loc23_.py + _loc18_ * _loc27_;
            _loc14_.nx = _loc13_ * _loc25_;
            _loc14_.ny = _loc18_ * _loc25_;
            _loc14_.dist = _loc26_ - _loc12_;
            _loc14_.updated = true;
            return true;
         }
      }
      
      public function circleContains(param1:Circle, param2:Vec2) : Boolean
      {
         var _loc3_:Number = param2.px - param1.centre.px;
         var _loc4_:Number = param2.py - param1.centre.py;
         return _loc3_ * _loc3_ + _loc4_ * _loc4_ < param1.r * param1.r;
      }
      
      public function circle2poly_true_true_true_true(param1:Circle, param2:Polygon, param3:Arbiter_true_true_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc11_:* = null as Axis;
         var _loc12_:Number = NaN;
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as Vec2;
         var _loc15_:* = null as Vec2;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:* = null as Contact;
         var _loc25_:* = null as CxFastNode_Contact;
         var _loc26_:* = null as Contact;
         var _loc27_:* = null as Allocator;
         var _loc28_:Number = NaN;
         var _loc29_:* = null as CxFastList_Contact;
         var _loc30_:* = null as CxFastNode_Contact;
         var _loc31_:* = null as CxFastNode_Contact;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:Number = NaN;
         var _loc37_:Number = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc5_:Axis = null;
         var _loc6_:Vec2 = null;
         var _loc7_:Boolean = true;
         var _loc8_:Number = -1.0e+99;
         var _loc9_:Vec2 = param2.pverts.next;
         var _loc10_:Axis = param2.paxi.next;
         while(_loc10_ != null)
         {
            _loc11_ = _loc10_;
            _loc12_ = _loc11_.nx * param1.centre.px + _loc11_.ny * param1.centre.py - _loc11_.d - param1.r;
            if(_loc12_ > 0)
            {
               _loc7_ = false;
               break;
            }
            if(_loc12_ > _loc8_)
            {
               _loc8_ = _loc12_;
               _loc5_ = _loc11_;
               _loc6_ = _loc9_;
            }
            _loc9_ = _loc9_.next;
            _loc10_ = _loc10_.next;
         }
         if(_loc7_)
         {
            _loc13_ = _loc6_;
            _loc14_ = _loc6_.next == null ? param2.pverts.next : _loc6_.next;
            _loc12_ = _loc5_.nx * param1.centre.py - _loc5_.ny * param1.centre.px;
            if(_loc12_ < _loc5_.nx * _loc14_.py - _loc5_.ny * _loc14_.px)
            {
               _loc15_ = param1.centre;
               _loc17_ = _loc16_ = param1.r;
               _loc18_ = _loc14_.px - _loc15_.px;
               _loc19_ = _loc14_.py - _loc15_.py;
               _loc20_ = _loc18_ * _loc18_ + _loc19_ * _loc19_;
               if(_loc20_ >= _loc17_ * _loc17_)
               {
                  return false;
               }
               else
               {
                  _loc21_ = _loc20_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc20_);
                  _loc22_ = _loc21_ < 1e-99 ? 1.0e+99 : 1 / _loc21_;
                  _loc23_ = 0.5 + (_loc16_ - 0.5 * _loc17_) * _loc21_;
                  if(param4)
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = -_loc18_ * _loc21_;
                     _loc24_.ny = -_loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  else
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = _loc18_ * _loc21_;
                     _loc24_.ny = _loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  return true;
               }
            }
            if(_loc12_ >= _loc5_.nx * _loc13_.py - _loc5_.ny * _loc13_.px)
            {
               _loc15_ = param1.centre;
               _loc17_ = _loc16_ = param1.r;
               _loc18_ = _loc13_.px - _loc15_.px;
               _loc19_ = _loc13_.py - _loc15_.py;
               _loc20_ = _loc18_ * _loc18_ + _loc19_ * _loc19_;
               if(_loc20_ >= _loc17_ * _loc17_)
               {
                  return false;
               }
               else
               {
                  _loc21_ = _loc20_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc20_);
                  _loc22_ = _loc21_ < 1e-99 ? 1.0e+99 : 1 / _loc21_;
                  _loc23_ = 0.5 + (_loc16_ - 0.5 * _loc17_) * _loc21_;
                  if(param4)
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = -_loc18_ * _loc21_;
                     _loc24_.ny = -_loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  else
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = _loc18_ * _loc21_;
                     _loc24_.ny = _loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  return true;
               }
            }
            _loc16_ = _loc5_.nx * (param1.r + _loc8_ * 0.5);
            _loc17_ = _loc5_.ny * (param1.r + _loc8_ * 0.5);
            _loc18_ = param1.centre.px - _loc16_;
            _loc19_ = param1.centre.py - _loc17_;
            if(param1.rolling)
            {
               _loc20_ = param1.r * 0.025;
               _loc21_ = -_loc5_.ny * _loc20_;
               _loc22_ = _loc5_.nx * _loc20_;
               _loc23_ = _loc18_ + _loc21_;
               _loc28_ = _loc19_ + _loc22_;
               _loc32_ = _loc18_ - _loc21_;
               _loc33_ = _loc19_ - _loc22_;
               if(_loc23_ * _loc21_ + _loc28_ * _loc22_ > _loc13_.px * _loc21_ + _loc13_.py * _loc22_)
               {
                  _loc23_ = _loc13_.px;
                  _loc28_ = _loc13_.py;
               }
               if(_loc32_ * _loc21_ + _loc33_ * _loc22_ < _loc14_.px * _loc21_ + _loc14_.py * _loc22_)
               {
                  _loc32_ = _loc14_.px;
                  _loc33_ = _loc14_.py;
               }
               _loc34_ = param1.centre.px - _loc23_;
               _loc35_ = param1.centre.py - _loc28_;
               _loc36_ = _loc34_ * _loc34_ + _loc35_ * _loc35_;
               _loc37_ = _loc36_ < 1e-99 ? 0 : (_loc36_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc36_));
               _loc34_ *= _loc37_;
               _loc35_ *= _loc37_;
               _loc36_ = param1.centre.px - _loc32_;
               _loc37_ = param1.centre.py - _loc33_;
               _loc38_ = _loc36_ * _loc36_ + _loc37_ * _loc37_;
               _loc39_ = _loc38_ < 1e-99 ? 0 : (_loc38_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc38_));
               _loc36_ *= _loc39_;
               _loc37_ *= _loc39_;
               if(_loc34_ * _loc5_.nx + _loc35_ * _loc5_.ny < 0)
               {
                  _loc34_ *= -1;
                  _loc35_ *= -1;
                  _loc36_ *= -1;
                  _loc37_ *= -1;
               }
               if(param4)
               {
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(0 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 0;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc23_;
                  _loc24_.py = _loc28_;
                  _loc24_.nx = _loc34_;
                  _loc24_.ny = _loc35_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(1 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 1;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc32_;
                  _loc24_.py = _loc33_;
                  _loc24_.nx = _loc36_;
                  _loc24_.ny = _loc37_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
               }
               else
               {
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(0 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 0;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc23_;
                  _loc24_.py = _loc28_;
                  _loc24_.nx = -_loc34_;
                  _loc24_.ny = -_loc35_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(1 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 1;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc32_;
                  _loc24_.py = _loc33_;
                  _loc24_.nx = -_loc36_;
                  _loc24_.ny = -_loc37_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
               }
            }
            else if(param4)
            {
               _loc24_ = null;
               _loc25_ = param3.contacts.head;
               while(_loc25_ != null)
               {
                  _loc26_ = _loc25_.elt;
                  if(0 == _loc26_.hash)
                  {
                     _loc24_ = _loc26_;
                     break;
                  }
                  _loc25_ = _loc25_.next;
               }
               if(_loc24_ == null)
               {
                  _loc27_ = param3.alloc;
                  _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                  _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                  _loc24_.hash = 0;
                  _loc24_.jnAcc = _loc24_.jtAcc = 0;
                  _loc24_.sBias = -1;
                  _loc24_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc27_ = _loc29_.alloc;
                  _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc24_;
                  _loc25_ = _loc30_;
                  _loc25_.next = _loc29_.head;
                  _loc29_.head = _loc25_;
               }
               else
               {
                  _loc24_.fresh = false;
               }
               _loc24_.px = _loc18_;
               _loc24_.py = _loc19_;
               _loc24_.nx = _loc5_.nx;
               _loc24_.ny = _loc5_.ny;
               _loc24_.dist = _loc8_;
               _loc24_.updated = true;
            }
            else
            {
               _loc24_ = null;
               _loc25_ = param3.contacts.head;
               while(_loc25_ != null)
               {
                  _loc26_ = _loc25_.elt;
                  if(0 == _loc26_.hash)
                  {
                     _loc24_ = _loc26_;
                     break;
                  }
                  _loc25_ = _loc25_.next;
               }
               if(_loc24_ == null)
               {
                  _loc27_ = param3.alloc;
                  _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                  _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                  _loc24_.hash = 0;
                  _loc24_.jnAcc = _loc24_.jtAcc = 0;
                  _loc24_.sBias = -1;
                  _loc24_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc27_ = _loc29_.alloc;
                  _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc24_;
                  _loc25_ = _loc30_;
                  _loc25_.next = _loc29_.head;
                  _loc29_.head = _loc25_;
               }
               else
               {
                  _loc24_.fresh = false;
               }
               _loc24_.px = _loc18_;
               _loc24_.py = _loc19_;
               _loc24_.nx = -_loc5_.nx;
               _loc24_.ny = -_loc5_.ny;
               _loc24_.dist = _loc8_;
               _loc24_.updated = true;
            }
            return true;
         }
         return false;
      }
      
      public function circle2poly_test(param1:Circle, param2:Polygon) : Boolean
      {
         var _loc9_:* = null as Axis;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc3_:Axis = null;
         var _loc4_:Vec2 = null;
         var _loc5_:Boolean = true;
         var _loc6_:Number = -1.0e+99;
         var _loc7_:Vec2 = param2.pverts.next;
         var _loc8_:Axis = param2.paxi.next;
         while(_loc8_ != null)
         {
            _loc9_ = _loc8_;
            _loc10_ = _loc9_.nx * param1.centre.px + _loc9_.ny * param1.centre.py - _loc9_.d - param1.r;
            if(_loc10_ > 0)
            {
               _loc5_ = false;
               break;
            }
            if(_loc10_ > _loc6_)
            {
               _loc6_ = _loc10_;
               _loc3_ = _loc9_;
               _loc4_ = _loc7_;
            }
            _loc7_ = _loc7_.next;
            _loc8_ = _loc8_.next;
         }
         if(_loc5_)
         {
            _loc11_ = _loc4_;
            _loc12_ = _loc4_.next == null ? param2.pverts.next : _loc4_.next;
            _loc10_ = _loc3_.nx * param1.centre.py - _loc3_.ny * param1.centre.px;
            if(_loc10_ < _loc3_.nx * _loc12_.py - _loc3_.ny * _loc12_.px)
            {
               _loc13_ = param1.centre;
               _loc14_ = param1.r;
               _loc15_ = _loc12_.px - _loc13_.px;
               _loc16_ = _loc12_.py - _loc13_.py;
               _loc17_ = _loc15_ * _loc15_ + _loc16_ * _loc16_;
               return _loc17_ < _loc14_ * _loc14_;
            }
            if(_loc10_ >= _loc3_.nx * _loc11_.py - _loc3_.ny * _loc11_.px)
            {
               _loc13_ = param1.centre;
               _loc14_ = param1.r;
               _loc15_ = _loc11_.px - _loc13_.px;
               _loc16_ = _loc11_.py - _loc13_.py;
               _loc17_ = _loc15_ * _loc15_ + _loc16_ * _loc16_;
               return _loc17_ < _loc14_ * _loc14_;
            }
            return true;
         }
         return false;
      }
      
      public function circle2poly_false_false_true_true(param1:Circle, param2:Polygon, param3:Arbiter_false_false_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc11_:* = null as Axis;
         var _loc12_:Number = NaN;
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as Vec2;
         var _loc15_:* = null as Vec2;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:* = null as Contact;
         var _loc25_:* = null as CxFastNode_Contact;
         var _loc26_:* = null as Contact;
         var _loc27_:* = null as Allocator;
         var _loc28_:Number = NaN;
         var _loc29_:* = null as CxFastList_Contact;
         var _loc30_:* = null as CxFastNode_Contact;
         var _loc31_:* = null as CxFastNode_Contact;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:Number = NaN;
         var _loc37_:Number = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc5_:Axis = null;
         var _loc6_:Vec2 = null;
         var _loc7_:Boolean = true;
         var _loc8_:Number = -1.0e+99;
         var _loc9_:Vec2 = param2.pverts.next;
         var _loc10_:Axis = param2.paxi.next;
         while(_loc10_ != null)
         {
            _loc11_ = _loc10_;
            _loc12_ = _loc11_.nx * param1.centre.px + _loc11_.ny * param1.centre.py - _loc11_.d - param1.r;
            if(_loc12_ > 0)
            {
               _loc7_ = false;
               break;
            }
            if(_loc12_ > _loc8_)
            {
               _loc8_ = _loc12_;
               _loc5_ = _loc11_;
               _loc6_ = _loc9_;
            }
            _loc9_ = _loc9_.next;
            _loc10_ = _loc10_.next;
         }
         if(_loc7_)
         {
            _loc13_ = _loc6_;
            _loc14_ = _loc6_.next == null ? param2.pverts.next : _loc6_.next;
            _loc12_ = _loc5_.nx * param1.centre.py - _loc5_.ny * param1.centre.px;
            if(_loc12_ < _loc5_.nx * _loc14_.py - _loc5_.ny * _loc14_.px)
            {
               _loc15_ = param1.centre;
               _loc17_ = _loc16_ = param1.r;
               _loc18_ = _loc14_.px - _loc15_.px;
               _loc19_ = _loc14_.py - _loc15_.py;
               _loc20_ = _loc18_ * _loc18_ + _loc19_ * _loc19_;
               if(_loc20_ >= _loc17_ * _loc17_)
               {
                  return false;
               }
               else
               {
                  _loc21_ = _loc20_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc20_);
                  _loc22_ = _loc21_ < 1e-99 ? 1.0e+99 : 1 / _loc21_;
                  _loc23_ = 0.5 + (_loc16_ - 0.5 * _loc17_) * _loc21_;
                  if(param4)
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = -_loc18_ * _loc21_;
                     _loc24_.ny = -_loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  else
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = _loc18_ * _loc21_;
                     _loc24_.ny = _loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  return true;
               }
            }
            if(_loc12_ >= _loc5_.nx * _loc13_.py - _loc5_.ny * _loc13_.px)
            {
               _loc15_ = param1.centre;
               _loc17_ = _loc16_ = param1.r;
               _loc18_ = _loc13_.px - _loc15_.px;
               _loc19_ = _loc13_.py - _loc15_.py;
               _loc20_ = _loc18_ * _loc18_ + _loc19_ * _loc19_;
               if(_loc20_ >= _loc17_ * _loc17_)
               {
                  return false;
               }
               else
               {
                  _loc21_ = _loc20_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc20_);
                  _loc22_ = _loc21_ < 1e-99 ? 1.0e+99 : 1 / _loc21_;
                  _loc23_ = 0.5 + (_loc16_ - 0.5 * _loc17_) * _loc21_;
                  if(param4)
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = -_loc18_ * _loc21_;
                     _loc24_.ny = -_loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  else
                  {
                     _loc24_ = null;
                     _loc25_ = param3.contacts.head;
                     while(_loc25_ != null)
                     {
                        _loc26_ = _loc25_.elt;
                        if(0 == _loc26_.hash)
                        {
                           _loc24_ = _loc26_;
                           break;
                        }
                        _loc25_ = _loc25_.next;
                     }
                     if(_loc24_ == null)
                     {
                        _loc27_ = param3.alloc;
                        _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                        _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                        _loc24_.hash = 0;
                        _loc24_.jnAcc = _loc24_.jtAcc = 0;
                        _loc24_.sBias = -1;
                        _loc24_.fresh = true;
                        _loc29_ = param3.contacts;
                        _loc27_ = _loc29_.alloc;
                        _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                        _loc30_.elt = _loc24_;
                        _loc25_ = _loc30_;
                        _loc25_.next = _loc29_.head;
                        _loc29_.head = _loc25_;
                     }
                     else
                     {
                        _loc24_.fresh = false;
                     }
                     _loc24_.px = _loc15_.px + _loc18_ * _loc23_;
                     _loc24_.py = _loc15_.py + _loc19_ * _loc23_;
                     _loc24_.nx = _loc18_ * _loc21_;
                     _loc24_.ny = _loc19_ * _loc21_;
                     _loc24_.dist = _loc22_ - _loc17_;
                     _loc24_.updated = true;
                  }
                  return true;
               }
            }
            _loc16_ = _loc5_.nx * (param1.r + _loc8_ * 0.5);
            _loc17_ = _loc5_.ny * (param1.r + _loc8_ * 0.5);
            _loc18_ = param1.centre.px - _loc16_;
            _loc19_ = param1.centre.py - _loc17_;
            if(param1.rolling)
            {
               _loc20_ = param1.r * 0.025;
               _loc21_ = -_loc5_.ny * _loc20_;
               _loc22_ = _loc5_.nx * _loc20_;
               _loc23_ = _loc18_ + _loc21_;
               _loc28_ = _loc19_ + _loc22_;
               _loc32_ = _loc18_ - _loc21_;
               _loc33_ = _loc19_ - _loc22_;
               if(_loc23_ * _loc21_ + _loc28_ * _loc22_ > _loc13_.px * _loc21_ + _loc13_.py * _loc22_)
               {
                  _loc23_ = _loc13_.px;
                  _loc28_ = _loc13_.py;
               }
               if(_loc32_ * _loc21_ + _loc33_ * _loc22_ < _loc14_.px * _loc21_ + _loc14_.py * _loc22_)
               {
                  _loc32_ = _loc14_.px;
                  _loc33_ = _loc14_.py;
               }
               _loc34_ = param1.centre.px - _loc23_;
               _loc35_ = param1.centre.py - _loc28_;
               _loc36_ = _loc34_ * _loc34_ + _loc35_ * _loc35_;
               _loc37_ = _loc36_ < 1e-99 ? 0 : (_loc36_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc36_));
               _loc34_ *= _loc37_;
               _loc35_ *= _loc37_;
               _loc36_ = param1.centre.px - _loc32_;
               _loc37_ = param1.centre.py - _loc33_;
               _loc38_ = _loc36_ * _loc36_ + _loc37_ * _loc37_;
               _loc39_ = _loc38_ < 1e-99 ? 0 : (_loc38_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc38_));
               _loc36_ *= _loc39_;
               _loc37_ *= _loc39_;
               if(_loc34_ * _loc5_.nx + _loc35_ * _loc5_.ny < 0)
               {
                  _loc34_ *= -1;
                  _loc35_ *= -1;
                  _loc36_ *= -1;
                  _loc37_ *= -1;
               }
               if(param4)
               {
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(0 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 0;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc23_;
                  _loc24_.py = _loc28_;
                  _loc24_.nx = _loc34_;
                  _loc24_.ny = _loc35_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(1 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 1;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc32_;
                  _loc24_.py = _loc33_;
                  _loc24_.nx = _loc36_;
                  _loc24_.ny = _loc37_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
               }
               else
               {
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(0 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 0;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc23_;
                  _loc24_.py = _loc28_;
                  _loc24_.nx = -_loc34_;
                  _loc24_.ny = -_loc35_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
                  _loc24_ = null;
                  _loc25_ = param3.contacts.head;
                  while(_loc25_ != null)
                  {
                     _loc26_ = _loc25_.elt;
                     if(1 == _loc26_.hash)
                     {
                        _loc24_ = _loc26_;
                        break;
                     }
                     _loc25_ = _loc25_.next;
                  }
                  if(_loc24_ == null)
                  {
                     _loc27_ = param3.alloc;
                     _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                     _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                     _loc24_.hash = 1;
                     _loc24_.jnAcc = _loc24_.jtAcc = 0;
                     _loc24_.sBias = -1;
                     _loc24_.fresh = true;
                     _loc29_ = param3.contacts;
                     _loc27_ = _loc29_.alloc;
                     _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                     _loc30_.elt = _loc24_;
                     _loc25_ = _loc30_;
                     _loc25_.next = _loc29_.head;
                     _loc29_.head = _loc25_;
                  }
                  else
                  {
                     _loc24_.fresh = false;
                  }
                  _loc24_.px = _loc32_;
                  _loc24_.py = _loc33_;
                  _loc24_.nx = -_loc36_;
                  _loc24_.ny = -_loc37_;
                  _loc24_.dist = _loc8_;
                  _loc24_.updated = true;
               }
            }
            else if(param4)
            {
               _loc24_ = null;
               _loc25_ = param3.contacts.head;
               while(_loc25_ != null)
               {
                  _loc26_ = _loc25_.elt;
                  if(0 == _loc26_.hash)
                  {
                     _loc24_ = _loc26_;
                     break;
                  }
                  _loc25_ = _loc25_.next;
               }
               if(_loc24_ == null)
               {
                  _loc27_ = param3.alloc;
                  _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                  _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                  _loc24_.hash = 0;
                  _loc24_.jnAcc = _loc24_.jtAcc = 0;
                  _loc24_.sBias = -1;
                  _loc24_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc27_ = _loc29_.alloc;
                  _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc24_;
                  _loc25_ = _loc30_;
                  _loc25_.next = _loc29_.head;
                  _loc29_.head = _loc25_;
               }
               else
               {
                  _loc24_.fresh = false;
               }
               _loc24_.px = _loc18_;
               _loc24_.py = _loc19_;
               _loc24_.nx = _loc5_.nx;
               _loc24_.ny = _loc5_.ny;
               _loc24_.dist = _loc8_;
               _loc24_.updated = true;
            }
            else
            {
               _loc24_ = null;
               _loc25_ = param3.contacts.head;
               while(_loc25_ != null)
               {
                  _loc26_ = _loc25_.elt;
                  if(0 == _loc26_.hash)
                  {
                     _loc24_ = _loc26_;
                     break;
                  }
                  _loc25_ = _loc25_.next;
               }
               if(_loc24_ == null)
               {
                  _loc27_ = param3.alloc;
                  _loc24_ = _loc27_.pool_Contact == null ? new Contact() : (_loc26_ = _loc27_.pool_Contact,_loc27_.pool_Contact = _loc26_.next,_loc26_);
                  _loc24_.cb_rest = _loc24_.cb_dyn = Number(_loc24_.cb_stat = -1);
                  _loc24_.hash = 0;
                  _loc24_.jnAcc = _loc24_.jtAcc = 0;
                  _loc24_.sBias = -1;
                  _loc24_.fresh = true;
                  _loc29_ = param3.contacts;
                  _loc27_ = _loc29_.alloc;
                  _loc30_ = _loc27_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc31_ = _loc27_.pool_CxFastNode_Contact,_loc27_.pool_CxFastNode_Contact = _loc31_.next,_loc31_);
                  _loc30_.elt = _loc24_;
                  _loc25_ = _loc30_;
                  _loc25_.next = _loc29_.head;
                  _loc29_.head = _loc25_;
               }
               else
               {
                  _loc24_.fresh = false;
               }
               _loc24_.px = _loc18_;
               _loc24_.py = _loc19_;
               _loc24_.nx = -_loc5_.nx;
               _loc24_.ny = -_loc5_.ny;
               _loc24_.dist = _loc8_;
               _loc24_.updated = true;
            }
            return true;
         }
         return false;
      }
      
      public function circle2particle_true_true_true(param1:Circle, param2:Particle, param3:Arbiter_true_true_true_false_Shape_Particle) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:* = null as Contact;
         var _loc14_:* = null as CxFastNode_Contact;
         var _loc15_:* = null as Contact;
         var _loc16_:* = null as Allocator;
         var _loc17_:Number = NaN;
         var _loc18_:* = null as CxFastList_Contact;
         var _loc19_:* = null as CxFastNode_Contact;
         var _loc20_:* = null as CxFastNode_Contact;
         var _loc4_:Vec2 = param1.centre;
         var _loc5_:Number = param1.r;
         var _loc6_:Number = _loc5_ + 1.5;
         var _loc7_:Number = param2.px - _loc4_.px;
         var _loc8_:Number = param2.py - _loc4_.py;
         var _loc9_:Number = _loc7_ * _loc7_ + _loc8_ * _loc8_;
         if(_loc9_ >= _loc6_ * _loc6_)
         {
            return false;
         }
         else
         {
            _loc10_ = _loc9_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc9_);
            _loc11_ = _loc10_ < 1e-99 ? 1.0e+99 : 1 / _loc10_;
            _loc12_ = 0.5 + (_loc5_ - 0.5 * _loc6_) * _loc10_;
            _loc13_ = null;
            _loc14_ = param3.contacts.head;
            while(_loc14_ != null)
            {
               _loc15_ = _loc14_.elt;
               if(0 == _loc15_.hash)
               {
                  _loc13_ = _loc15_;
                  break;
               }
               _loc14_ = _loc14_.next;
            }
            if(_loc13_ == null)
            {
               _loc16_ = param3.alloc;
               _loc13_ = _loc16_.pool_Contact == null ? new Contact() : (_loc15_ = _loc16_.pool_Contact,_loc16_.pool_Contact = _loc15_.next,_loc15_);
               _loc13_.cb_rest = _loc13_.cb_dyn = Number(_loc13_.cb_stat = -1);
               _loc13_.hash = 0;
               _loc13_.jnAcc = _loc13_.jtAcc = 0;
               _loc13_.sBias = -1;
               _loc13_.fresh = true;
               _loc18_ = param3.contacts;
               _loc16_ = _loc18_.alloc;
               _loc19_ = _loc16_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc20_ = _loc16_.pool_CxFastNode_Contact,_loc16_.pool_CxFastNode_Contact = _loc20_.next,_loc20_);
               _loc19_.elt = _loc13_;
               _loc14_ = _loc19_;
               _loc14_.next = _loc18_.head;
               _loc18_.head = _loc14_;
            }
            else
            {
               _loc13_.fresh = false;
            }
            _loc13_.px = _loc4_.px + _loc7_ * _loc12_;
            _loc13_.py = _loc4_.py + _loc8_ * _loc12_;
            _loc13_.nx = _loc7_ * _loc10_;
            _loc13_.ny = _loc8_ * _loc10_;
            _loc13_.dist = _loc11_ - _loc6_;
            _loc13_.updated = true;
            return true;
         }
      }
      
      public function circle2particle_test(param1:Circle, param2:Particle) : Boolean
      {
         var _loc3_:Vec2 = param1.centre;
         var _loc4_:Number = param1.r + 1.5;
         var _loc5_:Number = param2.px - _loc3_.px;
         var _loc6_:Number = param2.py - _loc3_.py;
         var _loc7_:Number = _loc5_ * _loc5_ + _loc6_ * _loc6_;
         return _loc7_ < _loc4_ * _loc4_;
      }
      
      public function circle2particle_false_false_true(param1:Circle, param2:Particle, param3:Arbiter_false_false_true_false_Shape_Particle) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:* = null as Contact;
         var _loc14_:* = null as CxFastNode_Contact;
         var _loc15_:* = null as Contact;
         var _loc16_:* = null as Allocator;
         var _loc17_:Number = NaN;
         var _loc18_:* = null as CxFastList_Contact;
         var _loc19_:* = null as CxFastNode_Contact;
         var _loc20_:* = null as CxFastNode_Contact;
         var _loc4_:Vec2 = param1.centre;
         var _loc5_:Number = param1.r;
         var _loc6_:Number = _loc5_ + 1.5;
         var _loc7_:Number = param2.px - _loc4_.px;
         var _loc8_:Number = param2.py - _loc4_.py;
         var _loc9_:Number = _loc7_ * _loc7_ + _loc8_ * _loc8_;
         if(_loc9_ >= _loc6_ * _loc6_)
         {
            return false;
         }
         else
         {
            _loc10_ = _loc9_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc9_);
            _loc11_ = _loc10_ < 1e-99 ? 1.0e+99 : 1 / _loc10_;
            _loc12_ = 0.5 + (_loc5_ - 0.5 * _loc6_) * _loc10_;
            _loc13_ = null;
            _loc14_ = param3.contacts.head;
            while(_loc14_ != null)
            {
               _loc15_ = _loc14_.elt;
               if(0 == _loc15_.hash)
               {
                  _loc13_ = _loc15_;
                  break;
               }
               _loc14_ = _loc14_.next;
            }
            if(_loc13_ == null)
            {
               _loc16_ = param3.alloc;
               _loc13_ = _loc16_.pool_Contact == null ? new Contact() : (_loc15_ = _loc16_.pool_Contact,_loc16_.pool_Contact = _loc15_.next,_loc15_);
               _loc13_.cb_rest = _loc13_.cb_dyn = Number(_loc13_.cb_stat = -1);
               _loc13_.hash = 0;
               _loc13_.jnAcc = _loc13_.jtAcc = 0;
               _loc13_.sBias = -1;
               _loc13_.fresh = true;
               _loc18_ = param3.contacts;
               _loc16_ = _loc18_.alloc;
               _loc19_ = _loc16_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc20_ = _loc16_.pool_CxFastNode_Contact,_loc16_.pool_CxFastNode_Contact = _loc20_.next,_loc20_);
               _loc19_.elt = _loc13_;
               _loc14_ = _loc19_;
               _loc14_.next = _loc18_.head;
               _loc18_.head = _loc14_;
            }
            else
            {
               _loc13_.fresh = false;
            }
            _loc13_.px = _loc4_.px + _loc7_ * _loc12_;
            _loc13_.py = _loc4_.py + _loc8_ * _loc12_;
            _loc13_.nx = _loc7_ * _loc10_;
            _loc13_.ny = _loc8_ * _loc10_;
            _loc13_.dist = _loc11_ - _loc6_;
            _loc13_.updated = true;
            return true;
         }
      }
      
      public function circle2circle_true_true_true_true(param1:Circle, param2:Circle, param3:Arbiter_true_true_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Contact;
         var _loc16_:* = null as CxFastNode_Contact;
         var _loc17_:* = null as Contact;
         var _loc18_:* = null as Allocator;
         var _loc19_:Number = NaN;
         var _loc20_:* = null as CxFastList_Contact;
         var _loc21_:* = null as CxFastNode_Contact;
         var _loc22_:* = null as CxFastNode_Contact;
         var _loc5_:Vec2 = param1.centre;
         var _loc6_:Vec2 = param2.centre;
         var _loc7_:Number = param1.r;
         var _loc8_:Number = _loc7_ + param2.r;
         var _loc9_:Number = _loc6_.px - _loc5_.px;
         var _loc10_:Number = _loc6_.py - _loc5_.py;
         var _loc11_:Number = _loc9_ * _loc9_ + _loc10_ * _loc10_;
         if(_loc11_ >= _loc8_ * _loc8_)
         {
            return false;
         }
         else
         {
            _loc12_ = _loc11_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc11_);
            _loc13_ = _loc12_ < 1e-99 ? 1.0e+99 : 1 / _loc12_;
            _loc14_ = 0.5 + (_loc7_ - 0.5 * _loc8_) * _loc12_;
            if(param4)
            {
               _loc15_ = null;
               _loc16_ = param3.contacts.head;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_.elt;
                  if(0 == _loc17_.hash)
                  {
                     _loc15_ = _loc17_;
                     break;
                  }
                  _loc16_ = _loc16_.next;
               }
               if(_loc15_ == null)
               {
                  _loc18_ = param3.alloc;
                  _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
                  _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
                  _loc15_.hash = 0;
                  _loc15_.jnAcc = _loc15_.jtAcc = 0;
                  _loc15_.sBias = -1;
                  _loc15_.fresh = true;
                  _loc20_ = param3.contacts;
                  _loc18_ = _loc20_.alloc;
                  _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
                  _loc21_.elt = _loc15_;
                  _loc16_ = _loc21_;
                  _loc16_.next = _loc20_.head;
                  _loc20_.head = _loc16_;
               }
               else
               {
                  _loc15_.fresh = false;
               }
               _loc15_.px = _loc5_.px + _loc9_ * _loc14_;
               _loc15_.py = _loc5_.py + _loc10_ * _loc14_;
               _loc15_.nx = -_loc9_ * _loc12_;
               _loc15_.ny = -_loc10_ * _loc12_;
               _loc15_.dist = _loc13_ - _loc8_;
               _loc15_.updated = true;
            }
            else
            {
               _loc15_ = null;
               _loc16_ = param3.contacts.head;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_.elt;
                  if(0 == _loc17_.hash)
                  {
                     _loc15_ = _loc17_;
                     break;
                  }
                  _loc16_ = _loc16_.next;
               }
               if(_loc15_ == null)
               {
                  _loc18_ = param3.alloc;
                  _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
                  _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
                  _loc15_.hash = 0;
                  _loc15_.jnAcc = _loc15_.jtAcc = 0;
                  _loc15_.sBias = -1;
                  _loc15_.fresh = true;
                  _loc20_ = param3.contacts;
                  _loc18_ = _loc20_.alloc;
                  _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
                  _loc21_.elt = _loc15_;
                  _loc16_ = _loc21_;
                  _loc16_.next = _loc20_.head;
                  _loc20_.head = _loc16_;
               }
               else
               {
                  _loc15_.fresh = false;
               }
               _loc15_.px = _loc5_.px + _loc9_ * _loc14_;
               _loc15_.py = _loc5_.py + _loc10_ * _loc14_;
               _loc15_.nx = _loc9_ * _loc12_;
               _loc15_.ny = _loc10_ * _loc12_;
               _loc15_.dist = _loc13_ - _loc8_;
               _loc15_.updated = true;
            }
            return true;
         }
      }
      
      public function circle2circle_test(param1:Circle, param2:Circle) : Boolean
      {
         var _loc3_:Vec2 = param1.centre;
         var _loc4_:Vec2 = param2.centre;
         var _loc5_:Number = param1.r + param2.r;
         var _loc6_:Number = _loc4_.px - _loc3_.px;
         var _loc7_:Number = _loc4_.py - _loc3_.py;
         var _loc8_:Number = _loc6_ * _loc6_ + _loc7_ * _loc7_;
         return _loc8_ < _loc5_ * _loc5_;
      }
      
      public function circle2circle_query_true_true_true_true(param1:Vec2, param2:Vec2, param3:Arbiter_true_true_true_true_Shape_Shape, param4:Number, param5:Number, param6:Boolean, param7:int = 0) : Boolean
      {
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Contact;
         var _loc16_:* = null as CxFastNode_Contact;
         var _loc17_:* = null as Contact;
         var _loc18_:* = null as Allocator;
         var _loc19_:Number = NaN;
         var _loc20_:* = null as CxFastList_Contact;
         var _loc21_:* = null as CxFastNode_Contact;
         var _loc22_:* = null as CxFastNode_Contact;
         var _loc8_:Number = param4 + param5;
         var _loc9_:Number = param2.px - param1.px;
         var _loc10_:Number = param2.py - param1.py;
         var _loc11_:Number = _loc9_ * _loc9_ + _loc10_ * _loc10_;
         if(_loc11_ >= _loc8_ * _loc8_)
         {
            return false;
         }
         _loc12_ = _loc11_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc11_);
         _loc13_ = _loc12_ < 1e-99 ? 1.0e+99 : 1 / _loc12_;
         _loc14_ = 0.5 + (param4 - 0.5 * _loc8_) * _loc12_;
         if(param6)
         {
            _loc15_ = null;
            _loc16_ = param3.contacts.head;
            while(_loc16_ != null)
            {
               _loc17_ = _loc16_.elt;
               if(param7 == _loc17_.hash)
               {
                  _loc15_ = _loc17_;
                  break;
               }
               _loc16_ = _loc16_.next;
            }
            if(_loc15_ == null)
            {
               _loc18_ = param3.alloc;
               _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
               _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
               _loc15_.hash = param7;
               _loc15_.jnAcc = _loc15_.jtAcc = 0;
               _loc15_.sBias = -1;
               _loc15_.fresh = true;
               _loc20_ = param3.contacts;
               _loc18_ = _loc20_.alloc;
               _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
               _loc21_.elt = _loc15_;
               _loc16_ = _loc21_;
               _loc16_.next = _loc20_.head;
               _loc20_.head = _loc16_;
            }
            else
            {
               _loc15_.fresh = false;
            }
            _loc15_.px = param1.px + _loc9_ * _loc14_;
            _loc15_.py = param1.py + _loc10_ * _loc14_;
            _loc15_.nx = -_loc9_ * _loc12_;
            _loc15_.ny = -_loc10_ * _loc12_;
            _loc15_.dist = _loc13_ - _loc8_;
            _loc15_.updated = true;
         }
         else
         {
            _loc15_ = null;
            _loc16_ = param3.contacts.head;
            while(_loc16_ != null)
            {
               _loc17_ = _loc16_.elt;
               if(param7 == _loc17_.hash)
               {
                  _loc15_ = _loc17_;
                  break;
               }
               _loc16_ = _loc16_.next;
            }
            if(_loc15_ == null)
            {
               _loc18_ = param3.alloc;
               _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
               _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
               _loc15_.hash = param7;
               _loc15_.jnAcc = _loc15_.jtAcc = 0;
               _loc15_.sBias = -1;
               _loc15_.fresh = true;
               _loc20_ = param3.contacts;
               _loc18_ = _loc20_.alloc;
               _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
               _loc21_.elt = _loc15_;
               _loc16_ = _loc21_;
               _loc16_.next = _loc20_.head;
               _loc20_.head = _loc16_;
            }
            else
            {
               _loc15_.fresh = false;
            }
            _loc15_.px = param1.px + _loc9_ * _loc14_;
            _loc15_.py = param1.py + _loc10_ * _loc14_;
            _loc15_.nx = _loc9_ * _loc12_;
            _loc15_.ny = _loc10_ * _loc12_;
            _loc15_.dist = _loc13_ - _loc8_;
            _loc15_.updated = true;
         }
         return true;
      }
      
      public function circle2circle_query_test(param1:Vec2, param2:Vec2, param3:Number, param4:Number) : Boolean
      {
         var _loc5_:Number = param3 + param4;
         var _loc6_:Number = param2.px - param1.px;
         var _loc7_:Number = param2.py - param1.py;
         var _loc8_:Number = _loc6_ * _loc6_ + _loc7_ * _loc7_;
         return _loc8_ < _loc5_ * _loc5_;
      }
      
      public function circle2circle_query_false_false_true_true(param1:Vec2, param2:Vec2, param3:Arbiter_false_false_true_true_Shape_Shape, param4:Number, param5:Number, param6:Boolean, param7:int = 0) : Boolean
      {
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Contact;
         var _loc16_:* = null as CxFastNode_Contact;
         var _loc17_:* = null as Contact;
         var _loc18_:* = null as Allocator;
         var _loc19_:Number = NaN;
         var _loc20_:* = null as CxFastList_Contact;
         var _loc21_:* = null as CxFastNode_Contact;
         var _loc22_:* = null as CxFastNode_Contact;
         var _loc8_:Number = param4 + param5;
         var _loc9_:Number = param2.px - param1.px;
         var _loc10_:Number = param2.py - param1.py;
         var _loc11_:Number = _loc9_ * _loc9_ + _loc10_ * _loc10_;
         if(_loc11_ >= _loc8_ * _loc8_)
         {
            return false;
         }
         _loc12_ = _loc11_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc11_);
         _loc13_ = _loc12_ < 1e-99 ? 1.0e+99 : 1 / _loc12_;
         _loc14_ = 0.5 + (param4 - 0.5 * _loc8_) * _loc12_;
         if(param6)
         {
            _loc15_ = null;
            _loc16_ = param3.contacts.head;
            while(_loc16_ != null)
            {
               _loc17_ = _loc16_.elt;
               if(param7 == _loc17_.hash)
               {
                  _loc15_ = _loc17_;
                  break;
               }
               _loc16_ = _loc16_.next;
            }
            if(_loc15_ == null)
            {
               _loc18_ = param3.alloc;
               _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
               _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
               _loc15_.hash = param7;
               _loc15_.jnAcc = _loc15_.jtAcc = 0;
               _loc15_.sBias = -1;
               _loc15_.fresh = true;
               _loc20_ = param3.contacts;
               _loc18_ = _loc20_.alloc;
               _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
               _loc21_.elt = _loc15_;
               _loc16_ = _loc21_;
               _loc16_.next = _loc20_.head;
               _loc20_.head = _loc16_;
            }
            else
            {
               _loc15_.fresh = false;
            }
            _loc15_.px = param1.px + _loc9_ * _loc14_;
            _loc15_.py = param1.py + _loc10_ * _loc14_;
            _loc15_.nx = -_loc9_ * _loc12_;
            _loc15_.ny = -_loc10_ * _loc12_;
            _loc15_.dist = _loc13_ - _loc8_;
            _loc15_.updated = true;
         }
         else
         {
            _loc15_ = null;
            _loc16_ = param3.contacts.head;
            while(_loc16_ != null)
            {
               _loc17_ = _loc16_.elt;
               if(param7 == _loc17_.hash)
               {
                  _loc15_ = _loc17_;
                  break;
               }
               _loc16_ = _loc16_.next;
            }
            if(_loc15_ == null)
            {
               _loc18_ = param3.alloc;
               _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
               _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
               _loc15_.hash = param7;
               _loc15_.jnAcc = _loc15_.jtAcc = 0;
               _loc15_.sBias = -1;
               _loc15_.fresh = true;
               _loc20_ = param3.contacts;
               _loc18_ = _loc20_.alloc;
               _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
               _loc21_.elt = _loc15_;
               _loc16_ = _loc21_;
               _loc16_.next = _loc20_.head;
               _loc20_.head = _loc16_;
            }
            else
            {
               _loc15_.fresh = false;
            }
            _loc15_.px = param1.px + _loc9_ * _loc14_;
            _loc15_.py = param1.py + _loc10_ * _loc14_;
            _loc15_.nx = _loc9_ * _loc12_;
            _loc15_.ny = _loc10_ * _loc12_;
            _loc15_.dist = _loc13_ - _loc8_;
            _loc15_.updated = true;
         }
         return true;
      }
      
      public function circle2circle_false_false_true_true(param1:Circle, param2:Circle, param3:Arbiter_false_false_true_true_Shape_Shape, param4:Boolean) : Boolean
      {
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = null as Contact;
         var _loc16_:* = null as CxFastNode_Contact;
         var _loc17_:* = null as Contact;
         var _loc18_:* = null as Allocator;
         var _loc19_:Number = NaN;
         var _loc20_:* = null as CxFastList_Contact;
         var _loc21_:* = null as CxFastNode_Contact;
         var _loc22_:* = null as CxFastNode_Contact;
         var _loc5_:Vec2 = param1.centre;
         var _loc6_:Vec2 = param2.centre;
         var _loc7_:Number = param1.r;
         var _loc8_:Number = _loc7_ + param2.r;
         var _loc9_:Number = _loc6_.px - _loc5_.px;
         var _loc10_:Number = _loc6_.py - _loc5_.py;
         var _loc11_:Number = _loc9_ * _loc9_ + _loc10_ * _loc10_;
         if(_loc11_ >= _loc8_ * _loc8_)
         {
            return false;
         }
         else
         {
            _loc12_ = _loc11_ < 1e-99 ? 1.0e+99 : 1 / Math.sqrt(_loc11_);
            _loc13_ = _loc12_ < 1e-99 ? 1.0e+99 : 1 / _loc12_;
            _loc14_ = 0.5 + (_loc7_ - 0.5 * _loc8_) * _loc12_;
            if(param4)
            {
               _loc15_ = null;
               _loc16_ = param3.contacts.head;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_.elt;
                  if(0 == _loc17_.hash)
                  {
                     _loc15_ = _loc17_;
                     break;
                  }
                  _loc16_ = _loc16_.next;
               }
               if(_loc15_ == null)
               {
                  _loc18_ = param3.alloc;
                  _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
                  _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
                  _loc15_.hash = 0;
                  _loc15_.jnAcc = _loc15_.jtAcc = 0;
                  _loc15_.sBias = -1;
                  _loc15_.fresh = true;
                  _loc20_ = param3.contacts;
                  _loc18_ = _loc20_.alloc;
                  _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
                  _loc21_.elt = _loc15_;
                  _loc16_ = _loc21_;
                  _loc16_.next = _loc20_.head;
                  _loc20_.head = _loc16_;
               }
               else
               {
                  _loc15_.fresh = false;
               }
               _loc15_.px = _loc5_.px + _loc9_ * _loc14_;
               _loc15_.py = _loc5_.py + _loc10_ * _loc14_;
               _loc15_.nx = -_loc9_ * _loc12_;
               _loc15_.ny = -_loc10_ * _loc12_;
               _loc15_.dist = _loc13_ - _loc8_;
               _loc15_.updated = true;
            }
            else
            {
               _loc15_ = null;
               _loc16_ = param3.contacts.head;
               while(_loc16_ != null)
               {
                  _loc17_ = _loc16_.elt;
                  if(0 == _loc17_.hash)
                  {
                     _loc15_ = _loc17_;
                     break;
                  }
                  _loc16_ = _loc16_.next;
               }
               if(_loc15_ == null)
               {
                  _loc18_ = param3.alloc;
                  _loc15_ = _loc18_.pool_Contact == null ? new Contact() : (_loc17_ = _loc18_.pool_Contact,_loc18_.pool_Contact = _loc17_.next,_loc17_);
                  _loc15_.cb_rest = _loc15_.cb_dyn = Number(_loc15_.cb_stat = -1);
                  _loc15_.hash = 0;
                  _loc15_.jnAcc = _loc15_.jtAcc = 0;
                  _loc15_.sBias = -1;
                  _loc15_.fresh = true;
                  _loc20_ = param3.contacts;
                  _loc18_ = _loc20_.alloc;
                  _loc21_ = _loc18_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc22_ = _loc18_.pool_CxFastNode_Contact,_loc18_.pool_CxFastNode_Contact = _loc22_.next,_loc22_);
                  _loc21_.elt = _loc15_;
                  _loc16_ = _loc21_;
                  _loc16_.next = _loc20_.head;
                  _loc20_.head = _loc16_;
               }
               else
               {
                  _loc15_.fresh = false;
               }
               _loc15_.px = _loc5_.px + _loc9_ * _loc14_;
               _loc15_.py = _loc5_.py + _loc10_ * _loc14_;
               _loc15_.nx = _loc9_ * _loc12_;
               _loc15_.ny = _loc10_ * _loc12_;
               _loc15_.dist = _loc13_ - _loc8_;
               _loc15_.updated = true;
            }
            return true;
         }
      }
      
      public function bodyContains(param1:Body, param2:Vec2) : Boolean
      {
         var _loc5_:* = null as Shape;
         var _loc6_:* = null as Circle;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Boolean = false;
         var _loc10_:* = null as Axis;
         var _loc11_:* = null as Axis;
         var _loc3_:Boolean = false;
         var _loc4_:Shape = param1.shapes.next;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_;
            if(_loc5_.type == 0)
            {
               _loc6_ = _loc5_.circle;
               _loc7_ = param2.px - _loc6_.centre.px;
               _loc8_ = param2.py - _loc6_.centre.py;
               §§push(_loc7_ * _loc7_ + _loc8_ * _loc8_ < _loc6_.r * _loc6_.r);
            }
            else
            {
               _loc9_ = false;
               _loc10_ = _loc5_.polygon.paxi.next;
               while(_loc10_ != null)
               {
                  _loc11_ = _loc10_;
                  if(_loc11_.nx * param2.px + _loc11_.ny * param2.py > _loc11_.d)
                  {
                     _loc9_ = true;
                     break;
                  }
                  _loc10_ = _loc10_.next;
               }
               §§push(!_loc9_);
            }
            if(§§pop())
            {
               _loc3_ = true;
               break;
            }
            _loc4_ = _loc4_.next;
         }
         return _loc3_;
      }
   }
}

