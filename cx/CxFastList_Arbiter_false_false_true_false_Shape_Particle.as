package cx
{
   import flash.Boot;
   import nape.dynamics.Arbiter_false_false_true_false_Shape_Particle;
   
   public class CxFastList_Arbiter_false_false_true_false_Shape_Particle
   {
      
      public var head:CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
      
      public var alloc:Allocator;
      
      public function CxFastList_Arbiter_false_false_true_false_Shape_Particle(param1:Allocator = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         alloc = param1 == null ? Allocator.GLOBAL : param1;
      }
      
      public function splice(param1:CxFastNode_Arbiter_false_false_true_false_Shape_Particle, param2:CxFastNode_Arbiter_false_false_true_false_Shape_Particle, param3:int) : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc4_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc5_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc6_:* = null as Allocator;
         while(param3-- > 0 && param2 != null)
         {
            _loc5_ = param2;
            _loc4_ = _loc5_.next;
            if(param1 == null)
            {
               head = _loc4_;
            }
            else
            {
               param1.next = _loc4_;
            }
            _loc6_ = alloc;
            _loc5_.next = _loc6_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
            _loc6_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc5_;
            param2 = _loc4_;
         }
         return param2;
      }
      
      public function size() : int
      {
         var _loc1_:int = 0;
         var _loc2_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         while(_loc2_ != null)
         {
            _loc1_++;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function reverse() : void
      {
         var _loc1_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc2_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         if(head != null)
         {
            _loc1_ = head.next;
            head.next = null;
            while(_loc1_ != null)
            {
               _loc2_ = _loc1_.next;
               _loc1_.next = head;
               head = _loc1_;
               _loc1_ = _loc2_;
            }
         }
      }
      
      public function remove(param1:Arbiter_false_false_true_false_Shape_Particle) : Boolean
      {
         var _loc5_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc6_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc7_:* = null as Allocator;
         var _loc2_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = null;
         var _loc3_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         var _loc4_:Boolean = false;
         while(_loc3_ != null)
         {
            if(_loc3_.elt == param1)
            {
               _loc6_ = _loc3_;
               _loc5_ = _loc6_.next;
               if(_loc2_ == null)
               {
                  head = _loc5_;
               }
               else
               {
                  _loc2_.next = _loc5_;
               }
               _loc7_ = alloc;
               _loc6_.next = _loc7_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
               _loc7_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc6_;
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
         var _loc1_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         head = _loc1_.next;
         var _loc2_:Allocator = alloc;
         _loc1_.next = _loc2_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         _loc2_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc1_;
      }
      
      public function iterator_at(param1:int) : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc2_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         while(param1-- > 0)
         {
            _loc2_ = _loc2_.next;
         }
         return _loc2_;
      }
      
      public function insert(param1:CxFastNode_Arbiter_false_false_true_false_Shape_Particle, param2:Arbiter_false_false_true_false_Shape_Particle) : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc3_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc4_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc5_:* = null as Allocator;
         var _loc6_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         if(param1 == null)
         {
            _loc5_ = alloc;
            _loc4_ = _loc5_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle == null ? new CxFastNode_Arbiter_false_false_true_false_Shape_Particle() : (_loc6_ = _loc5_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle,_loc5_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc6_.next,_loc6_);
            _loc4_.elt = param2;
            _loc3_ = _loc4_;
            _loc3_.next = head;
            head = _loc3_;
            return head;
         }
         _loc5_ = alloc;
         _loc4_ = _loc5_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle == null ? new CxFastNode_Arbiter_false_false_true_false_Shape_Particle() : (_loc6_ = _loc5_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle,_loc5_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc6_.next,_loc6_);
         _loc4_.elt = param2;
         _loc3_ = _loc4_;
         _loc3_.next = param1.next;
         param1.next = _loc3_;
         return _loc3_;
      }
      
      public function has(param1:Arbiter_false_false_true_false_Shape_Particle) : Boolean
      {
         var _loc4_:* = null as Arbiter_false_false_true_false_Shape_Particle;
         var _loc2_:Boolean = false;
         var _loc3_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.elt;
            if(_loc4_ == param1)
            {
               _loc2_ = true;
               break;
            }
            _loc3_ = _loc3_.next;
         }
         return _loc2_;
      }
      
      public function front() : Arbiter_false_false_true_false_Shape_Particle
      {
         return head.elt;
      }
      
      public function free(param1:Arbiter_false_false_true_false_Shape_Particle) : void
      {
      }
      
      public function erase(param1:CxFastNode_Arbiter_false_false_true_false_Shape_Particle, param2:CxFastNode_Arbiter_false_false_true_false_Shape_Particle) : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc3_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = param2;
         param2 = param2.next;
         if(param1 == null)
         {
            head = param2;
         }
         else
         {
            param1.next = param2;
         }
         var _loc4_:Allocator = alloc;
         _loc3_.next = _loc4_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         _loc4_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc3_;
         return param2;
      }
      
      public function end() : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         return null;
      }
      
      public function empty() : Boolean
      {
         return head == null;
      }
      
      public function clear() : void
      {
         var _loc1_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc2_:* = null as Allocator;
         while(head != null)
         {
            _loc1_ = head;
            head = _loc1_.next;
            _loc2_ = alloc;
            _loc1_.next = _loc2_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
            _loc2_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc1_;
         }
      }
      
      public function begin() : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         return head;
      }
      
      public function back() : Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc1_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         var _loc2_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc1_;
         while(_loc2_ != null)
         {
            _loc1_ = _loc2_;
            _loc2_ = _loc2_.next;
         }
         return _loc1_.elt;
      }
      
      public function at(param1:int) : Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc2_:int = param1;
         var _loc3_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = head;
         while(_loc2_-- > 0)
         {
            _loc3_ = _loc3_.next;
         }
         return _loc3_.elt;
      }
      
      public function addAll(param1:CxFastList_Arbiter_false_false_true_false_Shape_Particle) : void
      {
         var _loc3_:* = null as Arbiter_false_false_true_false_Shape_Particle;
         var _loc4_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc5_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc6_:* = null as Allocator;
         var _loc7_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc2_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = param1.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc6_ = alloc;
            _loc5_ = _loc6_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle == null ? new CxFastNode_Arbiter_false_false_true_false_Shape_Particle() : (_loc7_ = _loc6_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle,_loc6_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc7_.next,_loc7_);
            _loc5_.elt = _loc3_;
            _loc4_ = _loc5_;
            _loc4_.next = head;
            head = _loc4_;
            _loc2_ = _loc2_.next;
         }
      }
      
      public function add(param1:Arbiter_false_false_true_false_Shape_Particle) : void
      {
         var _loc5_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         var _loc4_:Allocator = alloc;
         var _loc3_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc4_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle == null ? new CxFastNode_Arbiter_false_false_true_false_Shape_Particle() : (_loc5_ = _loc4_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle,_loc4_.pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc5_.next,_loc5_);
         _loc3_.elt = param1;
         var _loc2_:CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc3_;
         _loc2_.next = head;
         head = _loc2_;
      }
   }
}

