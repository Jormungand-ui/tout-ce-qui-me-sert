package nape.geom
{
   import flash.Boot;
   
   public class GeomVert
   {
      
      public var strict:Boolean;
      
      public var p:Vec2;
      
      public var next:GeomVert;
      
      public function GeomVert(param1:Vec2 = undefined, param2:Boolean = false)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         p = param1;
         strict = param2;
      }
      
      public function splice(param1:GeomVert, param2:GeomVert, param3:int) : GeomVert
      {
         var _loc4_:* = null as GeomVert;
         var _loc5_:* = null as GeomVert;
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
         var _loc2_:GeomVert = next;
         while(_loc2_ != null)
         {
            _loc1_++;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function reverse() : void
      {
         var _loc1_:* = null as GeomVert;
         var _loc2_:* = null as GeomVert;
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
      
      public function remove(param1:GeomVert) : Boolean
      {
         var _loc5_:* = null as GeomVert;
         var _loc6_:* = null as GeomVert;
         var _loc2_:GeomVert = null;
         var _loc3_:GeomVert = next;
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
         var _loc1_:GeomVert = next;
         next = _loc1_.next;
      }
      
      public function iterator_at(param1:int) : GeomVert
      {
         var _loc2_:GeomVert = next;
         while(param1-- > 0)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
      
      public function insert(param1:GeomVert, param2:GeomVert) : GeomVert
      {
         var _loc3_:* = null as GeomVert;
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
      
      public function has(param1:GeomVert) : Boolean
      {
         var _loc4_:* = null as GeomVert;
         var _loc2_:Boolean = false;
         var _loc3_:GeomVert = next;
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
      
      public function front() : GeomVert
      {
         return next;
      }
      
      public function free(param1:GeomVert) : void
      {
      }
      
      public function erase(param1:GeomVert, param2:GeomVert) : GeomVert
      {
         var _loc3_:GeomVert = param2;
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
      
      public function end() : GeomVert
      {
         return null;
      }
      
      public function empty() : Boolean
      {
         return next == null;
      }
      
      public function elem() : GeomVert
      {
         return this;
      }
      
      public function clone() : GeomVert
      {
         var _loc1_:Vec2 = p;
         return new GeomVert(new Vec2(_loc1_.px,_loc1_.py),strict);
      }
      
      public function clear() : void
      {
         next = null;
      }
      
      public function begin() : GeomVert
      {
         return next;
      }
      
      public function back() : GeomVert
      {
         var _loc1_:GeomVert = next;
         var _loc2_:GeomVert = _loc1_;
         while(_loc2_ != null)
         {
            _loc1_ = _loc2_;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function at(param1:int) : GeomVert
      {
         var _loc2_:int = param1;
         var _loc3_:GeomVert = next;
         while(_loc2_-- > 0)
         {
            _loc3_ = _loc3_.next;
         }
         return _loc3_;
      }
      
      public function addAll(param1:GeomVert) : void
      {
         var _loc3_:* = null as GeomVert;
         var _loc4_:* = null as GeomVert;
         var _loc2_:GeomVert = param1.next;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_;
            _loc4_ = _loc3_;
            _loc4_.next = next;
            next = _loc4_;
            _loc2_ = _loc2_.next;
         }
      }
      
      public function add(param1:GeomVert) : void
      {
         var _loc2_:GeomVert = param1;
         _loc2_.next = next;
         next = _loc2_;
      }
      
      public function _setbeg(param1:GeomVert) : void
      {
         next = param1;
      }
      
      public function _new(param1:GeomVert) : GeomVert
      {
         return param1;
      }
      
      public function _delete(param1:GeomVert) : void
      {
      }
      
      public function _delelt(param1:GeomVert) : void
      {
      }
      
      public function _clear() : Boolean
      {
         return false;
      }
   }
}

