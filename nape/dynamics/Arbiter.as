package nape.dynamics
{
   import cx.Allocator;
   import cx.CxFastList_Contact;
   import cx.CxFastNode_Contact;
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.PhysObj;
   
   public class Arbiter
   {
      
      public var woken:Boolean;
      
      public var updated:Boolean;
      
      public var temp_ignore:Boolean;
      
      public var stat_fric:Number;
      
      public var stamp:int;
      
      public var sstamp:int;
      
      public var sensor:Boolean;
      
      public var restitution:Number;
      
      public var p2:PhysObj;
      
      public var p1:PhysObj;
      
      public var obj_arb:ObjArb;
      
      public var live:Boolean;
      
      public var ignore:Boolean;
      
      public var id:int;
      
      public var dyn_fric:Number;
      
      public var contacts:CxFastList_Contact;
      
      public var b2:Body;
      
      public var b1:Body;
      
      public var alloc:Allocator;
      
      public function Arbiter()
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         contacts = new CxFastList_Contact();
      }
      
      public function totalImpulseWithFriction() : Vec2
      {
         var _loc3_:* = null as Contact;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc1_:Vec2 = new Vec2();
         var _loc2_:CxFastNode_Contact = contacts.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc4_ = _loc3_.jtAcc + _loc3_.pjtAcc;
            _loc5_ = _loc3_.jnAcc + _loc3_.pjnAcc;
            _loc1_.px += _loc4_ * _loc3_.ny - _loc5_ * _loc3_.nx;
            _loc1_.py += _loc4_ * _loc3_.nx + _loc5_ * _loc3_.ny;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function totalImpulse() : Vec2
      {
         var _loc3_:* = null as Contact;
         var _loc4_:Number = NaN;
         var _loc1_:Vec2 = new Vec2();
         var _loc2_:CxFastNode_Contact = contacts.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc4_ = _loc3_.jnAcc + _loc3_.pjnAcc;
            _loc1_.px += _loc3_.nx * _loc4_;
            _loc1_.py += _loc3_.ny * _loc4_;
            _loc2_ = _loc2_.next;
         }
         return _loc1_;
      }
      
      public function impactImpulse() : Vec2
      {
         var _loc3_:* = null as Contact;
         var _loc4_:Number = NaN;
         var _loc1_:Vec2 = new Vec2();
         var _loc2_:CxFastNode_Contact = contacts.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            if(!_loc3_.fresh)
            {
               _loc2_ = _loc2_.next;
            }
            else
            {
               _loc4_ = _loc3_.jnAcc + _loc3_.pjnAcc;
               _loc1_.px += _loc3_.nx * _loc4_;
               _loc1_.py += _loc3_.ny * _loc4_;
               _loc2_ = _loc2_.next;
            }
         }
         return _loc1_;
      }
      
      public function getObjectB() : *
      {
         return _s2;
      }
      
      public function getObjectA() : *
      {
         return _s1;
      }
   }
}

