package nape.dynamics
{
   import cx.Allocator;
   import cx.CxFastList_Arbiter;
   import cx.CxFastList_ObjArb;
   import cx.CxFastNode_Arbiter;
   import cx.CxFastNode_ObjArb;
   import nape.phys.PhysObj;
   
   public class ObjArb
   {
      
      public var updated:Boolean;
      
      public var temp_ignore:Boolean;
      
      public var p2:PhysObj;
      
      public var p1:PhysObj;
      
      public var next:ObjArb;
      
      public var ignore:Boolean;
      
      public var id:int;
      
      public var group_arb:GroupArb;
      
      public var count:int;
      
      public var arbiters:CxFastList_Arbiter;
      
      public function ObjArb()
      {
      }
      
      public function retire_arb(param1:Arbiter = undefined) : Boolean
      {
         var _loc6_:* = null as CxFastNode_Arbiter;
         var _loc7_:* = null as CxFastNode_Arbiter;
         var _loc8_:* = null as Allocator;
         var _loc2_:CxFastList_Arbiter = arbiters;
         var _loc3_:CxFastNode_Arbiter = null;
         var _loc4_:CxFastNode_Arbiter = _loc2_.head;
         var _loc5_:Boolean = false;
         while(_loc4_ != null)
         {
            if(_loc4_.elt == param1)
            {
               _loc7_ = _loc4_;
               _loc6_ = _loc7_.next;
               if(_loc3_ == null)
               {
                  _loc2_.head = _loc6_;
               }
               else
               {
                  _loc3_.next = _loc6_;
               }
               _loc8_ = _loc2_.alloc;
               _loc7_.next = _loc8_.pool_CxFastNode_Arbiter;
               _loc8_.pool_CxFastNode_Arbiter = _loc7_;
               _loc4_ = _loc6_;
               _loc5_ = true;
               break;
            }
            _loc3_ = _loc4_;
            _loc4_ = _loc4_.next;
         }
         _loc5_;
         return (count = int(count - 1)) == 0;
      }
      
      public function retire() : void
      {
         var _loc5_:* = null as CxFastNode_ObjArb;
         var _loc6_:* = null as CxFastNode_ObjArb;
         var _loc7_:* = null as Allocator;
         var _loc1_:CxFastList_ObjArb = p1.p_objarb;
         var _loc2_:CxFastNode_ObjArb = null;
         var _loc3_:CxFastNode_ObjArb = _loc1_.head;
         var _loc4_:Boolean = false;
         while(_loc3_ != null)
         {
            if(_loc3_.elt == this)
            {
               _loc6_ = _loc3_;
               _loc5_ = _loc6_.next;
               if(_loc2_ == null)
               {
                  _loc1_.head = _loc5_;
               }
               else
               {
                  _loc2_.next = _loc5_;
               }
               _loc7_ = _loc1_.alloc;
               _loc6_.next = _loc7_.pool_CxFastNode_ObjArb;
               _loc7_.pool_CxFastNode_ObjArb = _loc6_;
               _loc3_ = _loc5_;
               _loc4_ = true;
               break;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         _loc4_;
         _loc1_ = p2.p_objarb;
         _loc2_ = null;
         _loc3_ = _loc1_.head;
         _loc4_ = false;
         while(_loc3_ != null)
         {
            if(_loc3_.elt == this)
            {
               _loc6_ = _loc3_;
               _loc5_ = _loc6_.next;
               if(_loc2_ == null)
               {
                  _loc1_.head = _loc5_;
               }
               else
               {
                  _loc2_.next = _loc5_;
               }
               _loc7_ = _loc1_.alloc;
               _loc6_.next = _loc7_.pool_CxFastNode_ObjArb;
               _loc7_.pool_CxFastNode_ObjArb = _loc6_;
               _loc3_ = _loc5_;
               _loc4_ = true;
               break;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         _loc4_;
      }
      
      public function assign_arb(param1:Arbiter = undefined) : Boolean
      {
         var _loc6_:* = null as CxFastNode_Arbiter;
         var _loc2_:CxFastList_Arbiter = arbiters;
         var _loc5_:Allocator = _loc2_.alloc;
         var _loc4_:CxFastNode_Arbiter = _loc5_.pool_CxFastNode_Arbiter == null ? new CxFastNode_Arbiter() : (_loc6_ = _loc5_.pool_CxFastNode_Arbiter,_loc5_.pool_CxFastNode_Arbiter = _loc6_.next,_loc6_);
         _loc4_.elt = param1;
         var _loc3_:CxFastNode_Arbiter = _loc4_;
         _loc3_.next = _loc2_.head;
         _loc2_.head = _loc3_;
         var _loc7_:int;
         count = int((_loc7_ = count) + 1);
         return _loc7_ == 0;
      }
      
      public function assign(param1:PhysObj, param2:PhysObj) : void
      {
         var _loc7_:* = null as CxFastNode_ObjArb;
         p1 = param1;
         p2 = param2;
         var _loc3_:CxFastList_ObjArb = p1.p_objarb;
         var _loc6_:Allocator = _loc3_.alloc;
         var _loc5_:CxFastNode_ObjArb = _loc6_.pool_CxFastNode_ObjArb == null ? new CxFastNode_ObjArb() : (_loc7_ = _loc6_.pool_CxFastNode_ObjArb,_loc6_.pool_CxFastNode_ObjArb = _loc7_.next,_loc7_);
         _loc5_.elt = this;
         var _loc4_:CxFastNode_ObjArb = _loc5_;
         _loc4_.next = _loc3_.head;
         _loc3_.head = _loc4_;
         _loc3_ = p2.p_objarb;
         _loc6_ = _loc3_.alloc;
         _loc5_ = _loc6_.pool_CxFastNode_ObjArb == null ? new CxFastNode_ObjArb() : (_loc7_ = _loc6_.pool_CxFastNode_ObjArb,_loc6_.pool_CxFastNode_ObjArb = _loc7_.next,_loc7_);
         _loc5_.elt = this;
         _loc4_ = _loc5_;
         _loc4_.next = _loc3_.head;
         _loc3_.head = _loc4_;
      }
   }
}

