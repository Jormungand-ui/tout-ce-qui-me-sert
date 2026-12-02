package nape.phys
{
   import cx.Allocator;
   import cx.CxFastList_ObjArb;
   import cx.CxFastList_PhysObj;
   import cx.CxFastNode_ObjArb;
   import cx.CxFastNode_PhysObj;
   import flash.Boot;
   import nape.callbacks.Callbackable;
   import nape.dynamics.GroupArb;
   import nape.dynamics.ObjArb;
   
   public class Group extends Callbackable
   {
      
      public static var nextId:int;
      
      public var objs:CxFastList_PhysObj;
      
      public var ignore:Boolean;
      
      public var id:int;
      
      public var data:*;
      
      public function Group()
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         var _temp_1:* = Group;
         var _loc1_:int;
         _temp_1.nextId = int((_loc1_ = int(_temp_1.nextId)) + 1);
         id = _loc1_;
         objs = new CxFastList_PhysObj();
      }
      
      public function removeObject(param1:PhysObj) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:* = null as CxFastNode_PhysObj;
         var _loc7_:* = null as CxFastNode_PhysObj;
         var _loc8_:* = null as Allocator;
         var _loc9_:* = null as CxFastNode_ObjArb;
         var _loc10_:* = null as ObjArb;
         var _loc11_:* = null as GroupArb;
         var _loc12_:* = null as CxFastList_ObjArb;
         var _loc13_:* = null as CxFastNode_ObjArb;
         var _loc14_:* = null as CxFastNode_ObjArb;
         var _loc15_:* = null as CxFastNode_ObjArb;
         var _loc16_:* = null as CxFastNode_ObjArb;
         var _loc17_:int = 0;
         var _loc2_:CxFastList_PhysObj = objs;
         var _loc3_:CxFastNode_PhysObj = null;
         var _loc4_:CxFastNode_PhysObj = _loc2_.head;
         _loc5_ = false;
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
               _loc7_.next = _loc8_.pool_CxFastNode_PhysObj;
               _loc8_.pool_CxFastNode_PhysObj = _loc7_;
               _loc4_ = _loc6_;
               _loc5_ = true;
               break;
            }
            _loc3_ = _loc4_;
            _loc4_ = _loc4_.next;
         }
         if(_loc5_)
         {
            param1.group_obj = null;
            _loc9_ = param1.p_objarb.head;
            while(_loc9_ != null)
            {
               _loc10_ = _loc9_.elt;
               _loc11_ = _loc10_.group_arb;
               if(_loc11_ != null && (_loc11_.g1 == this || _loc11_.g2 == this))
               {
                  _loc12_ = _loc11_.obj_arbs;
                  _loc13_ = null;
                  _loc14_ = _loc12_.head;
                  _loc5_ = false;
                  while(_loc14_ != null)
                  {
                     if(_loc14_.elt == _loc10_)
                     {
                        _loc16_ = _loc14_;
                        _loc15_ = _loc16_.next;
                        if(_loc13_ == null)
                        {
                           _loc12_.head = _loc15_;
                        }
                        else
                        {
                           _loc13_.next = _loc15_;
                        }
                        _loc8_ = _loc12_.alloc;
                        _loc16_.next = _loc8_.pool_CxFastNode_ObjArb;
                        _loc8_.pool_CxFastNode_ObjArb = _loc16_;
                        _loc14_ = _loc15_;
                        _loc5_ = true;
                        break;
                     }
                     _loc13_ = _loc14_;
                     _loc14_ = _loc14_.next;
                  }
                  _loc5_;
                  (_loc11_.count = int(_loc11_.count - 1)) == 0;
                  _loc10_.group_arb = null;
               }
               _loc9_ = _loc9_.next;
            }
            return true;
         }
         return false;
      }
      
      public function addObject(param1:PhysObj) : Boolean
      {
         var _loc3_:* = null as CxFastNode_PhysObj;
         var _loc4_:* = null as PhysObj;
         var _loc5_:* = null as CxFastList_PhysObj;
         var _loc6_:* = null as CxFastNode_PhysObj;
         var _loc7_:* = null as Allocator;
         var _loc8_:* = null as CxFastNode_PhysObj;
         var _loc2_:Boolean = false;
         _loc3_ = objs.head;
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
         if(!_loc2_)
         {
            _loc5_ = objs;
            _loc7_ = _loc5_.alloc;
            _loc6_ = _loc7_.pool_CxFastNode_PhysObj == null ? new CxFastNode_PhysObj() : (_loc8_ = _loc7_.pool_CxFastNode_PhysObj,_loc7_.pool_CxFastNode_PhysObj = _loc8_.next,_loc8_);
            _loc6_.elt = param1;
            _loc3_ = _loc6_;
            _loc3_.next = _loc5_.head;
            _loc5_.head = _loc3_;
            param1.group_obj = this;
            return true;
         }
         return false;
      }
   }
}

