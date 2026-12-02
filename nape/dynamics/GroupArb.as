package nape.dynamics
{
   import cx.Allocator;
   import cx.CxFastList_ObjArb;
   import cx.CxFastNode_ObjArb;
   import nape.phys.Group;
   
   public class GroupArb
   {
      
      public var updated:Boolean;
      
      public var temp_ignore:Boolean;
      
      public var obj_arbs:CxFastList_ObjArb;
      
      public var next:GroupArb;
      
      public var ignore:Boolean;
      
      public var id:int;
      
      public var g2:Group;
      
      public var g1:Group;
      
      public var count:int;
      
      public function GroupArb()
      {
      }
      
      public function retire_arb(param1:ObjArb = undefined) : Boolean
      {
         var _loc6_:* = null as CxFastNode_ObjArb;
         var _loc7_:* = null as CxFastNode_ObjArb;
         var _loc8_:* = null as Allocator;
         var _loc2_:CxFastList_ObjArb = obj_arbs;
         var _loc3_:CxFastNode_ObjArb = null;
         var _loc4_:CxFastNode_ObjArb = _loc2_.head;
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
               _loc7_.next = _loc8_.pool_CxFastNode_ObjArb;
               _loc8_.pool_CxFastNode_ObjArb = _loc7_;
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
      
      public function assign_arb(param1:ObjArb = undefined) : Boolean
      {
         var _loc6_:* = null as CxFastNode_ObjArb;
         var _loc2_:CxFastList_ObjArb = obj_arbs;
         var _loc5_:Allocator = _loc2_.alloc;
         var _loc4_:CxFastNode_ObjArb = _loc5_.pool_CxFastNode_ObjArb == null ? new CxFastNode_ObjArb() : (_loc6_ = _loc5_.pool_CxFastNode_ObjArb,_loc5_.pool_CxFastNode_ObjArb = _loc6_.next,_loc6_);
         _loc4_.elt = param1;
         var _loc3_:CxFastNode_ObjArb = _loc4_;
         _loc3_.next = _loc2_.head;
         _loc2_.head = _loc3_;
         var _loc7_:int;
         count = int((_loc7_ = count) + 1);
         return _loc7_ == 0;
      }
   }
}

