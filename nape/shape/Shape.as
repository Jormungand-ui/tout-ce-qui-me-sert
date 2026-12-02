package nape.shape
{
   import flash.Boot;
   import nape.Config;
   import nape.callbacks.Callbackable;
   import nape.geom.AABB;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   
   public class Shape extends Callbackable
   {
      
      public static var nextId:int = 0;
      
      public static var CIRCLE:int = 0;
      
      public static var POLYGON:int = 1;
      
      public var type:int;
      
      public var sensor:int;
      
      public var polygon:Polygon;
      
      public var next:Shape;
      
      public var material:Material;
      
      public var id:int;
      
      public var group:int;
      
      public var data:*;
      
      public var collideWith:int;
      
      public var circle:Circle;
      
      public var category:int;
      
      public var body:Body;
      
      public var area:Number;
      
      public var aabb:AABB;
      
      public function Shape(param1:int = 65535, param2:Material = undefined, param3:int = 16777215, param4:int = 0)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         type = param1;
         group = param3;
         sensor = param4;
         material = param2 == null ? Config.DEFAULT_MATERIAL : param2;
         area = 0;
         aabb = new AABB(0,0,0,0);
         var _temp_1:* = Shape;
         var _loc5_:int;
         _temp_1.nextId = int((_loc5_ = int(_temp_1.nextId)) + 1);
         id = _loc5_;
      }
      
      public function updateShape() : void
      {
         var _loc1_:* = null as Circle;
         var _loc2_:* = null as Vec2;
         var _loc3_:* = null as Vec2;
         var _loc4_:* = null as Body;
         var _loc5_:* = null as AABB;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:* = null as AABB;
         if(type == 0)
         {
            _loc1_ = circle;
            _loc2_ = _loc1_.offset;
            _loc3_ = _loc1_.centre;
            var _temp_2:* = _loc3_;
            var _temp_1:* = _loc1_.body.px;
            _loc4_ = _loc1_.body;
            _temp_2.px = _temp_1 + (_loc2_.px * _loc4_.roty - _loc2_.py * _loc4_.rotx);
            var _temp_4:* = _loc3_;
            var _temp_3:* = _loc1_.body.py;
            _loc4_ = _loc1_.body;
            _temp_4.py = _temp_3 + (_loc2_.px * _loc4_.rotx + _loc2_.py * _loc4_.roty);
            _loc5_ = _loc1_.aabb;
            _loc2_ = _loc1_.centre;
            _loc6_ = _loc1_.r;
            _loc7_ = _loc1_.r;
            _loc5_.minx = _loc2_.px - _loc6_;
            _loc5_.miny = _loc2_.py - _loc7_;
            _loc5_.maxx = _loc2_.px + _loc6_;
            _loc5_.maxy = _loc2_.py + _loc7_;
            _loc5_ = _loc1_.body.aabb;
            _loc8_ = _loc1_.aabb;
            if(_loc8_.minx < _loc5_.minx)
            {
               _loc5_.minx = _loc8_.minx;
            }
            if(_loc8_.maxx > _loc5_.maxx)
            {
               _loc5_.maxx = _loc8_.maxx;
            }
            if(_loc8_.miny < _loc5_.miny)
            {
               _loc5_.miny = _loc8_.miny;
            }
            if(_loc8_.maxy > _loc5_.maxy)
            {
               _loc5_.maxy = _loc8_.maxy;
            }
         }
         else
         {
            polygon.update();
         }
      }
      
      public function transform(param1:Vec2, param2:Vec2) : void
      {
         var _temp_2:* = param2;
         var _temp_1:* = body.px;
         var _loc3_:Body = body;
         _temp_2.px = _temp_1 + (param1.px * _loc3_.roty - param1.py * _loc3_.rotx);
         var _temp_4:* = param2;
         var _temp_3:* = body.py;
         _loc3_ = body;
         _temp_4.py = _temp_3 + (param1.px * _loc3_.rotx + param1.py * _loc3_.roty);
      }
      
      public function splice(param1:Shape, param2:Shape, param3:int) : Shape
      {
         var _loc4_:* = null as Shape;
         var _loc5_:* = null as Shape;
         while(param3-- > 0 && param2 != null)
         {
            _loc5_ = param2;
            _loc4_ = _loc5_.next;
            if(param1 == null)
            {
               next = _loc4_;
            }
            else
            {
               param1.next = _loc4_;
            }
            param2 = _loc4_;
         }
         return param2;
      }
      
      public function size() : int
      {
         var _loc1_:int = 0;
         var _loc2_:Shape = next;
         while(_loc2_ != null)
         {
            _loc1_++;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function reverse() : void
      {
         var _loc1_:* = null as Shape;
         var _loc2_:* = null as Shape;
         if(next != null)
         {
            _loc1_ = next.next;
            next.next = null;
            while(_loc1_ != null)
            {
               _loc2_ = _loc1_.next;
               _loc1_.next = next;
               next = _loc1_;
               _loc1_ = _loc2_;
            }
         }
      }
      
      public function remove(param1:Shape) : Boolean
      {
         var _loc5_:* = null as Shape;
         var _loc6_:* = null as Shape;
         var _loc2_:Shape = null;
         var _loc3_:Shape = next;
         var _loc4_:Boolean = false;
         while(_loc3_ != null)
         {
            if(_loc3_ == param1)
            {
               _loc6_ = _loc3_;
               _loc5_ = _loc6_.next;
               if(_loc2_ == null)
               {
                  next = _loc5_;
               }
               else
               {
                  _loc2_.next = _loc5_;
               }
               _loc3_ = _loc5_;
               _loc4_ = true;
               break;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         return _loc4_;
      }
      
      public function pop() : void
      {
         var _loc1_:Shape = next;
         next = _loc1_.next;
      }
      
      public function iterator_at(param1:int) : Shape
      {
         var _loc2_:Shape = next;
         while(param1-- > 0)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
      
      public function insert(param1:Shape, param2:Shape) : Shape
      {
         var _loc3_:* = null as Shape;
         if(param1 == null)
         {
            _loc3_ = param2;
            _loc3_.next = next;
            next = _loc3_;
            return next;
         }
         _loc3_ = param2;
         _loc3_.next = param1.next;
         param1.next = _loc3_;
         return _loc3_;
      }
      
      public function has(param1:Shape) : Boolean
      {
         var _loc4_:* = null as Shape;
         var _loc2_:Boolean = false;
         var _loc3_:Shape = next;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_;
            if(_loc4_ == param1)
            {
               _loc2_ = true;
               break;
            }
            _loc3_ = _loc3_.next;
         }
         return _loc2_;
      }
      
      public function front() : Shape
      {
         return next;
      }
      
      public function free(param1:Shape) : void
      {
      }
      
      public function erase(param1:Shape, param2:Shape) : Shape
      {
         var _loc3_:Shape = param2;
         param2 = param2.next;
         if(param1 == null)
         {
            next = param2;
         }
         else
         {
            param1.next = param2;
         }
         return param2;
      }
      
      public function end() : Shape
      {
         return null;
      }
      
      public function empty() : Boolean
      {
         return next == null;
      }
      
      public function elem() : Shape
      {
         return this;
      }
      
      public function clear() : void
      {
         next = null;
      }
      
      public function begin() : Shape
      {
         return next;
      }
      
      public function back() : Shape
      {
         var _loc1_:Shape = next;
         var _loc2_:Shape = _loc1_;
         while(_loc2_ != null)
         {
            _loc1_ = _loc2_;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function at(param1:int) : Shape
      {
         var _loc2_:int = param1;
         var _loc3_:Shape = next;
         while(_loc2_-- > 0)
         {
            _loc3_ = _loc3_.next;
         }
         return _loc3_;
      }
      
      public function addAll(param1:Shape) : void
      {
         var _loc3_:* = null as Shape;
         var _loc4_:* = null as Shape;
         var _loc2_:Shape = param1.next;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            _loc4_ = _loc3_;
            _loc4_.next = next;
            next = _loc4_;
            _loc2_ = _loc2_.next;
         }
      }
      
      public function add(param1:Shape) : void
      {
         var _loc2_:Shape = param1;
         _loc2_.next = next;
         next = _loc2_;
      }
      
      public function _setbeg(param1:Shape) : void
      {
         next = param1;
      }
      
      public function _new(param1:Shape) : Shape
      {
         return param1;
      }
      
      public function _delete(param1:Shape) : void
      {
      }
      
      public function _delelt(param1:Shape) : void
      {
      }
      
      public function _clear() : Boolean
      {
         return false;
      }
   }
}

