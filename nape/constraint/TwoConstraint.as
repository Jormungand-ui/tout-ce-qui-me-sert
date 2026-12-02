package nape.constraint
{
   import cx.Allocator;
   import cx.CxFastList_Constraint;
   import cx.CxFastList_PhysObj;
   import cx.CxFastNode_Constraint;
   import cx.CxFastNode_PhysObj;
   import flash.Boot;
   import nape.phys.PhysObj;
   import nape.space.Space;
   
   public class TwoConstraint extends Constraint
   {
      
      public var b2:PhysObj;
      
      public var b1:PhysObj;
      
      public function TwoConstraint(param1:PhysObj = undefined, param2:PhysObj = undefined)
      {
         if(!Boot.skip_constructor)
         {
            super();
            b1 = param1;
            b2 = param2;
         }
      }
      
      override public function wakeBodies(param1:Space) : void
      {
         param1.wakeObject(b1);
         param1.wakeObject(b2);
      }
      
      override public function removeFromBodies() : void
      {
         var _loc5_:* = null as CxFastNode_Constraint;
         var _loc6_:* = null as CxFastNode_Constraint;
         var _loc7_:* = null as Allocator;
         var _loc1_:CxFastList_Constraint = b1.p_constraints;
         var _loc2_:CxFastNode_Constraint = null;
         var _loc3_:CxFastNode_Constraint = _loc1_.head;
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
               _loc6_.next = _loc7_.pool_CxFastNode_Constraint;
               _loc7_.pool_CxFastNode_Constraint = _loc6_;
               _loc3_ = _loc5_;
               _loc4_ = true;
               break;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         _loc4_;
         _loc1_ = b2.p_constraints;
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
               _loc6_.next = _loc7_.pool_CxFastNode_Constraint;
               _loc7_.pool_CxFastNode_Constraint = _loc6_;
               _loc3_ = _loc5_;
               _loc4_ = true;
               break;
            }
            _loc2_ = _loc3_;
            _loc3_ = _loc3_.next;
         }
         _loc4_;
      }
      
      override public function disallowBodySleep() : void
      {
         if(b1.id != 0)
         {
            b1.evslp = 0;
         }
         if(b2.id != 0)
         {
            b2.evslp = 0;
         }
      }
      
      override public function body_list() : CxFastList_PhysObj
      {
         var _loc5_:* = null as CxFastNode_PhysObj;
         var _loc1_:CxFastList_PhysObj = new CxFastList_PhysObj();
         var _loc4_:Allocator = _loc1_.alloc;
         var _loc3_:CxFastNode_PhysObj = _loc4_.pool_CxFastNode_PhysObj == null ? new CxFastNode_PhysObj() : (_loc5_ = _loc4_.pool_CxFastNode_PhysObj,_loc4_.pool_CxFastNode_PhysObj = _loc5_.next,_loc5_);
         _loc3_.elt = b1;
         var _loc2_:CxFastNode_PhysObj = _loc3_;
         _loc2_.next = _loc1_.head;
         _loc1_.head = _loc2_;
         _loc4_ = _loc1_.alloc;
         _loc3_ = _loc4_.pool_CxFastNode_PhysObj == null ? new CxFastNode_PhysObj() : (_loc5_ = _loc4_.pool_CxFastNode_PhysObj,_loc4_.pool_CxFastNode_PhysObj = _loc5_.next,_loc5_);
         _loc3_.elt = b2;
         _loc2_ = _loc3_;
         _loc2_.next = _loc1_.head;
         _loc1_.head = _loc2_;
         return _loc1_;
      }
      
      override public function bodyPairExists(param1:PhysObj, param2:PhysObj) : Boolean
      {
         return b1 == param1 && b2 == param2 || b1 == param2 && b2 == param1;
      }
      
      override public function anyBodiesAwake() : Boolean
      {
         return !b1.sleep || !b2.sleep;
      }
      
      override public function addToBodies() : void
      {
         var _loc5_:* = null as CxFastNode_Constraint;
         var _loc1_:CxFastList_Constraint = b1.p_constraints;
         var _loc4_:Allocator = _loc1_.alloc;
         var _loc3_:CxFastNode_Constraint = _loc4_.pool_CxFastNode_Constraint == null ? new CxFastNode_Constraint() : (_loc5_ = _loc4_.pool_CxFastNode_Constraint,_loc4_.pool_CxFastNode_Constraint = _loc5_.next,_loc5_);
         _loc3_.elt = this;
         var _loc2_:CxFastNode_Constraint = _loc3_;
         _loc2_.next = _loc1_.head;
         _loc1_.head = _loc2_;
         _loc1_ = b2.p_constraints;
         _loc4_ = _loc1_.alloc;
         _loc3_ = _loc4_.pool_CxFastNode_Constraint == null ? new CxFastNode_Constraint() : (_loc5_ = _loc4_.pool_CxFastNode_Constraint,_loc4_.pool_CxFastNode_Constraint = _loc5_.next,_loc5_);
         _loc3_.elt = this;
         _loc2_ = _loc3_;
         _loc2_.next = _loc1_.head;
         _loc1_.head = _loc2_;
      }
   }
}

