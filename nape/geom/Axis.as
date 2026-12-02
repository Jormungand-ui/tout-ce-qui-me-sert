package nape.geom
{
   import flash.Boot;
   
   public class Axis
   {
      
      public var ny:Number;
      
      public var nx:Number;
      
      public var next:Axis;
      
      public var d:Number;
      
      public function Axis(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         nx = param1;
         ny = param2;
         d = param3;
      }
      
      public function splice(param1:Axis, param2:Axis, param3:int) : Axis
      {
         var _loc4_:* = null as Axis;
         var _loc5_:* = null as Axis;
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
         var _loc2_:Axis = next;
         while(_loc2_ != null)
         {
            _loc1_++;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function reverse() : void
      {
         var _loc1_:* = null as Axis;
         var _loc2_:* = null as Axis;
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
      
      public function remove(param1:Axis) : Boolean
      {
         var _loc5_:* = null as Axis;
         var _loc6_:* = null as Axis;
         var _loc2_:Axis = null;
         var _loc3_:Axis = next;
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
         var _loc1_:Axis = next;
         next = _loc1_.next;
      }
      
      public function iterator_at(param1:int) : Axis
      {
         var _loc2_:Axis = next;
         while(param1-- > 0)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
      
      public function insert(param1:Axis, param2:Axis) : Axis
      {
         var _loc3_:* = null as Axis;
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
      
      public function has(param1:Axis) : Boolean
      {
         var _loc4_:* = null as Axis;
         var _loc2_:Boolean = false;
         var _loc3_:Axis = next;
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
      
      public function front() : Axis
      {
         return next;
      }
      
      public function free(param1:Axis) : void
      {
      }
      
      public function erase(param1:Axis, param2:Axis) : Axis
      {
         var _loc3_:Axis = param2;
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
      
      public function end() : Axis
      {
         return null;
      }
      
      public function empty() : Boolean
      {
         return next == null;
      }
      
      public function elem() : Axis
      {
         return this;
      }
      
      public function clone() : Axis
      {
         return new Axis(nx,ny,d);
      }
      
      public function clear() : void
      {
         next = null;
      }
      
      public function begin() : Axis
      {
         return next;
      }
      
      public function back() : Axis
      {
         var _loc1_:Axis = next;
         var _loc2_:Axis = _loc1_;
         while(_loc2_ != null)
         {
            _loc1_ = _loc2_;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function at(param1:int) : Axis
      {
         var _loc2_:int = param1;
         var _loc3_:Axis = next;
         while(_loc2_-- > 0)
         {
            _loc3_ = _loc3_.next;
         }
         return _loc3_;
      }
      
      public function addAll(param1:Axis) : void
      {
         var _loc3_:* = null as Axis;
         var _loc4_:* = null as Axis;
         var _loc2_:Axis = param1.next;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            _loc4_ = _loc3_;
            _loc4_.next = next;
            next = _loc4_;
            _loc2_ = _loc2_.next;
         }
      }
      
      public function add(param1:Axis) : void
      {
         var _loc2_:Axis = param1;
         _loc2_.next = next;
         next = _loc2_;
      }
      
      public function _setbeg(param1:Axis) : void
      {
         next = param1;
      }
      
      public function _new(param1:Axis) : Axis
      {
         return param1;
      }
      
      public function _delete(param1:Axis) : void
      {
      }
      
      public function _delelt(param1:Axis) : void
      {
      }
      
      public function _clear() : Boolean
      {
         return false;
      }
   }
}

