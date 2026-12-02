package nape.geom
{
   import flash.Boot;
   
   public class Vec2
   {
      
      public var py:Number;
      
      public var px:Number;
      
      public var next:Vec2;
      
      public function Vec2(param1:Number = 0, param2:Number = 0)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         px = param1;
         py = param2;
      }
      
      public function splice(param1:Vec2, param2:Vec2, param3:int) : Vec2
      {
         var _loc4_:* = null as Vec2;
         var _loc5_:* = null as Vec2;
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
         var _loc2_:Vec2 = next;
         while(_loc2_ != null)
         {
            _loc1_++;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function setvec(param1:Vec2) : void
      {
         px = param1.px;
         py = param1.py;
      }
      
      public function set(param1:Number, param2:Number) : void
      {
         px = param1;
         py = param2;
      }
      
      public function reverse() : void
      {
         var _loc1_:* = null as Vec2;
         var _loc2_:* = null as Vec2;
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
      
      public function remove(param1:Vec2) : Boolean
      {
         var _loc5_:* = null as Vec2;
         var _loc6_:* = null as Vec2;
         var _loc2_:Vec2 = null;
         var _loc3_:Vec2 = next;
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
         var _loc1_:Vec2 = next;
         next = _loc1_.next;
      }
      
      public function lsq() : Number
      {
         return px * px + py * py;
      }
      
      public function length() : Number
      {
         return Math.sqrt(px * px + py * py);
      }
      
      public function iterator_at(param1:int) : Vec2
      {
         var _loc2_:Vec2 = next;
         while(param1-- > 0)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
      
      public function insert(param1:Vec2, param2:Vec2) : Vec2
      {
         var _loc3_:* = null as Vec2;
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
      
      public function has(param1:Vec2) : Boolean
      {
         var _loc4_:* = null as Vec2;
         var _loc2_:Boolean = false;
         var _loc3_:Vec2 = next;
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
      
      public function front() : Vec2
      {
         return next;
      }
      
      public function free(param1:Vec2) : void
      {
      }
      
      public function erase(param1:Vec2, param2:Vec2) : Vec2
      {
         var _loc3_:Vec2 = param2;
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
      
      public function end() : Vec2
      {
         return null;
      }
      
      public function empty() : Boolean
      {
         return next == null;
      }
      
      public function elem() : Vec2
      {
         return this;
      }
      
      public function dot(param1:Vec2) : Number
      {
         return px * param1.px + py * param1.py;
      }
      
      public function cross(param1:Vec2) : Number
      {
         return px * param1.py - py * param1.px;
      }
      
      public function clone() : Vec2
      {
         return new Vec2(px,py);
      }
      
      public function clear() : void
      {
         next = null;
      }
      
      public function begin() : Vec2
      {
         return next;
      }
      
      public function back() : Vec2
      {
         var _loc1_:Vec2 = next;
         var _loc2_:Vec2 = _loc1_;
         while(_loc2_ != null)
         {
            _loc1_ = _loc2_;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function at(param1:int) : Vec2
      {
         var _loc2_:int = param1;
         var _loc3_:Vec2 = next;
         while(_loc2_-- > 0)
         {
            _loc3_ = _loc3_.next;
         }
         return _loc3_;
      }
      
      public function addAll(param1:Vec2) : void
      {
         var _loc3_:* = null as Vec2;
         var _loc4_:* = null as Vec2;
         var _loc2_:Vec2 = param1.next;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            _loc4_ = _loc3_;
            _loc4_.next = next;
            next = _loc4_;
            _loc2_ = _loc2_.next;
         }
      }
      
      public function add(param1:Vec2) : void
      {
         var _loc2_:Vec2 = param1;
         _loc2_.next = next;
         next = _loc2_;
      }
      
      public function _setbeg(param1:Vec2) : void
      {
         next = param1;
      }
      
      public function _new(param1:Vec2) : Vec2
      {
         return param1;
      }
      
      public function _delete(param1:Vec2) : void
      {
      }
      
      public function _delelt(param1:Vec2) : void
      {
      }
      
      public function _clear() : Boolean
      {
         return false;
      }
   }
}

