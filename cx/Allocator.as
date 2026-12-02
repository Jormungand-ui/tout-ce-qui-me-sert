package cx
{
   import nape.callbacks.Callback;
   import nape.dynamics.Arbiter_false_false_true_false_Shape_Particle;
   import nape.dynamics.Arbiter_false_false_true_true_Shape_Shape;
   import nape.dynamics.Arbiter_true_true_true_false_Shape_Particle;
   import nape.dynamics.Arbiter_true_true_true_true_Shape_Shape;
   import nape.dynamics.Contact;
   import nape.dynamics.GroupArb;
   import nape.dynamics.ObjArb;
   import nape.geom.Vec2;
   
   public class Allocator
   {
      
      public static var GLOBAL:Allocator = new Allocator();
      
      public var pool_Vec2:Vec2;
      
      public var pool_ObjArb:ObjArb;
      
      public var pool_GroupArb:GroupArb;
      
      public var pool_CxFastNode_UniformSleepCell:CxFastNode_UniformSleepCell;
      
      public var pool_CxFastNode_UniformCell:CxFastNode_UniformCell;
      
      public var pool_CxFastNode_Shape:CxFastNode_Shape;
      
      public var pool_CxFastNode_Properties:CxFastNode_Properties;
      
      public var pool_CxFastNode_PhysObj:CxFastNode_PhysObj;
      
      public var pool_CxFastNode_Particle:CxFastNode_Particle;
      
      public var pool_CxFastNode_ObjArb:CxFastNode_ObjArb;
      
      public var pool_CxFastNode_MPConsPair:CxFastNode_MPConsPair;
      
      public var pool_CxFastNode_Group:CxFastNode_Group;
      
      public var pool_CxFastNode_GeomPoly:CxFastNode_GeomPoly;
      
      public var pool_CxFastNode_Contact:CxFastNode_Contact;
      
      public var pool_CxFastNode_Constraint:CxFastNode_Constraint;
      
      public var pool_CxFastNode_Callback:CxFastNode_Callback;
      
      public var pool_CxFastNode_Body:CxFastNode_Body;
      
      public var pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape:CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
      
      public var pool_CxFastNode_Arbiter_true_true_true_false_Shape_Particle:CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
      
      public var pool_CxFastNode_Arbiter_false_false_true_true_Shape_Shape:CxFastNode_Arbiter_false_false_true_true_Shape_Shape;
      
      public var pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle:CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
      
      public var pool_CxFastNode_Arbiter:CxFastNode_Arbiter;
      
      public var pool_CxFastNode_Anchor:CxFastNode_Anchor;
      
      public var pool_Contact:Contact;
      
      public var pool_Callback:Callback;
      
      public var pool_Arbiter_true_true_true_true_Shape_Shape:Arbiter_true_true_true_true_Shape_Shape;
      
      public var pool_Arbiter_true_true_true_false_Shape_Particle:Arbiter_true_true_true_false_Shape_Particle;
      
      public var pool_Arbiter_false_false_true_true_Shape_Shape:Arbiter_false_false_true_true_Shape_Shape;
      
      public var pool_Arbiter_false_false_true_false_Shape_Particle:Arbiter_false_false_true_false_Shape_Particle;
      
      public function Allocator()
      {
      }
      
      public function CxFree_ObjArb(param1:ObjArb) : void
      {
         param1.next = pool_ObjArb;
         pool_ObjArb = param1;
      }
      
      public function CxFree_GroupArb(param1:GroupArb) : void
      {
         param1.next = pool_GroupArb;
         pool_GroupArb = param1;
      }
      
      public function CxFree_CxFastNode_UniformSleepCell(param1:CxFastNode_UniformSleepCell) : void
      {
         param1.next = pool_CxFastNode_UniformSleepCell;
         pool_CxFastNode_UniformSleepCell = param1;
      }
      
      public function CxFree_CxFastNode_UniformCell(param1:CxFastNode_UniformCell) : void
      {
         param1.next = pool_CxFastNode_UniformCell;
         pool_CxFastNode_UniformCell = param1;
      }
      
      public function CxFree_CxFastNode_Shape(param1:CxFastNode_Shape) : void
      {
         param1.next = pool_CxFastNode_Shape;
         pool_CxFastNode_Shape = param1;
      }
      
      public function CxFree_CxFastNode_Properties(param1:CxFastNode_Properties) : void
      {
         param1.next = pool_CxFastNode_Properties;
         pool_CxFastNode_Properties = param1;
      }
      
      public function CxFree_CxFastNode_PhysObj(param1:CxFastNode_PhysObj) : void
      {
         param1.next = pool_CxFastNode_PhysObj;
         pool_CxFastNode_PhysObj = param1;
      }
      
      public function CxFree_CxFastNode_Particle(param1:CxFastNode_Particle) : void
      {
         param1.next = pool_CxFastNode_Particle;
         pool_CxFastNode_Particle = param1;
      }
      
      public function CxFree_CxFastNode_ObjArb(param1:CxFastNode_ObjArb) : void
      {
         param1.next = pool_CxFastNode_ObjArb;
         pool_CxFastNode_ObjArb = param1;
      }
      
      public function CxFree_CxFastNode_MPConsPair(param1:CxFastNode_MPConsPair) : void
      {
         param1.next = pool_CxFastNode_MPConsPair;
         pool_CxFastNode_MPConsPair = param1;
      }
      
      public function CxFree_CxFastNode_Group(param1:CxFastNode_Group) : void
      {
         param1.next = pool_CxFastNode_Group;
         pool_CxFastNode_Group = param1;
      }
      
      public function CxFree_CxFastNode_GeomPoly(param1:CxFastNode_GeomPoly) : void
      {
         param1.next = pool_CxFastNode_GeomPoly;
         pool_CxFastNode_GeomPoly = param1;
      }
      
      public function CxFree_CxFastNode_Contact(param1:CxFastNode_Contact) : void
      {
         param1.next = pool_CxFastNode_Contact;
         pool_CxFastNode_Contact = param1;
      }
      
      public function CxFree_CxFastNode_Constraint(param1:CxFastNode_Constraint) : void
      {
         param1.next = pool_CxFastNode_Constraint;
         pool_CxFastNode_Constraint = param1;
      }
      
      public function CxFree_CxFastNode_Callback(param1:CxFastNode_Callback) : void
      {
         param1.next = pool_CxFastNode_Callback;
         pool_CxFastNode_Callback = param1;
      }
      
      public function CxFree_CxFastNode_Body(param1:CxFastNode_Body) : void
      {
         param1.next = pool_CxFastNode_Body;
         pool_CxFastNode_Body = param1;
      }
      
      public function CxFree_CxFastNode_Arbiter_true_true_true_true_Shape_Shape(param1:CxFastNode_Arbiter_true_true_true_true_Shape_Shape) : void
      {
         param1.next = pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape = param1;
      }
      
      public function CxFree_CxFastNode_Arbiter_true_true_true_false_Shape_Particle(param1:CxFastNode_Arbiter_true_true_true_false_Shape_Particle) : void
      {
         param1.next = pool_CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
         pool_CxFastNode_Arbiter_true_true_true_false_Shape_Particle = param1;
      }
      
      public function CxFree_CxFastNode_Arbiter_false_false_true_true_Shape_Shape(param1:CxFastNode_Arbiter_false_false_true_true_Shape_Shape) : void
      {
         param1.next = pool_CxFastNode_Arbiter_false_false_true_true_Shape_Shape;
         pool_CxFastNode_Arbiter_false_false_true_true_Shape_Shape = param1;
      }
      
      public function CxFree_CxFastNode_Arbiter_false_false_true_false_Shape_Particle(param1:CxFastNode_Arbiter_false_false_true_false_Shape_Particle) : void
      {
         param1.next = pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = param1;
      }
      
      public function CxFree_CxFastNode_Arbiter(param1:CxFastNode_Arbiter) : void
      {
         param1.next = pool_CxFastNode_Arbiter;
         pool_CxFastNode_Arbiter = param1;
      }
      
      public function CxFree_CxFastNode_Anchor(param1:CxFastNode_Anchor) : void
      {
         param1.next = pool_CxFastNode_Anchor;
         pool_CxFastNode_Anchor = param1;
      }
      
      public function CxFree_Contact(param1:Contact) : void
      {
         param1.next = pool_Contact;
         pool_Contact = param1;
      }
      
      public function CxFree_Callback(param1:Callback) : void
      {
         param1.next = pool_Callback;
         pool_Callback = param1;
      }
      
      public function CxFree_Arbiter_true_true_true_true_Shape_Shape(param1:Arbiter_true_true_true_true_Shape_Shape) : void
      {
         param1.next = pool_Arbiter_true_true_true_true_Shape_Shape;
         pool_Arbiter_true_true_true_true_Shape_Shape = param1;
      }
      
      public function CxFree_Arbiter_true_true_true_false_Shape_Particle(param1:Arbiter_true_true_true_false_Shape_Particle) : void
      {
         param1.next = pool_Arbiter_true_true_true_false_Shape_Particle;
         pool_Arbiter_true_true_true_false_Shape_Particle = param1;
      }
      
      public function CxFree_Arbiter_false_false_true_true_Shape_Shape(param1:Arbiter_false_false_true_true_Shape_Shape) : void
      {
         param1.next = pool_Arbiter_false_false_true_true_Shape_Shape;
         pool_Arbiter_false_false_true_true_Shape_Shape = param1;
      }
      
      public function CxFree_Arbiter_false_false_true_false_Shape_Particle(param1:Arbiter_false_false_true_false_Shape_Particle) : void
      {
         param1.next = pool_Arbiter_false_false_true_false_Shape_Particle;
         pool_Arbiter_false_false_true_false_Shape_Particle = param1;
      }
      
      public function CxAlloc_Vec2() : Vec2
      {
         var _loc1_:* = null as Vec2;
         if(pool_Vec2 == null)
         {
            return new Vec2();
         }
         _loc1_ = pool_Vec2;
         pool_Vec2 = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_ObjArb() : ObjArb
      {
         var _loc1_:* = null as ObjArb;
         if(pool_ObjArb == null)
         {
            return new ObjArb();
         }
         _loc1_ = pool_ObjArb;
         pool_ObjArb = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_GroupArb() : GroupArb
      {
         var _loc1_:* = null as GroupArb;
         if(pool_GroupArb == null)
         {
            return new GroupArb();
         }
         _loc1_ = pool_GroupArb;
         pool_GroupArb = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_UniformSleepCell() : CxFastNode_UniformSleepCell
      {
         var _loc1_:* = null as CxFastNode_UniformSleepCell;
         if(pool_CxFastNode_UniformSleepCell == null)
         {
            return new CxFastNode_UniformSleepCell();
         }
         _loc1_ = pool_CxFastNode_UniformSleepCell;
         pool_CxFastNode_UniformSleepCell = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_UniformCell() : CxFastNode_UniformCell
      {
         var _loc1_:* = null as CxFastNode_UniformCell;
         if(pool_CxFastNode_UniformCell == null)
         {
            return new CxFastNode_UniformCell();
         }
         _loc1_ = pool_CxFastNode_UniformCell;
         pool_CxFastNode_UniformCell = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Shape() : CxFastNode_Shape
      {
         var _loc1_:* = null as CxFastNode_Shape;
         if(pool_CxFastNode_Shape == null)
         {
            return new CxFastNode_Shape();
         }
         _loc1_ = pool_CxFastNode_Shape;
         pool_CxFastNode_Shape = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Properties() : CxFastNode_Properties
      {
         var _loc1_:* = null as CxFastNode_Properties;
         if(pool_CxFastNode_Properties == null)
         {
            return new CxFastNode_Properties();
         }
         _loc1_ = pool_CxFastNode_Properties;
         pool_CxFastNode_Properties = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_PhysObj() : CxFastNode_PhysObj
      {
         var _loc1_:* = null as CxFastNode_PhysObj;
         if(pool_CxFastNode_PhysObj == null)
         {
            return new CxFastNode_PhysObj();
         }
         _loc1_ = pool_CxFastNode_PhysObj;
         pool_CxFastNode_PhysObj = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Particle() : CxFastNode_Particle
      {
         var _loc1_:* = null as CxFastNode_Particle;
         if(pool_CxFastNode_Particle == null)
         {
            return new CxFastNode_Particle();
         }
         _loc1_ = pool_CxFastNode_Particle;
         pool_CxFastNode_Particle = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_ObjArb() : CxFastNode_ObjArb
      {
         var _loc1_:* = null as CxFastNode_ObjArb;
         if(pool_CxFastNode_ObjArb == null)
         {
            return new CxFastNode_ObjArb();
         }
         _loc1_ = pool_CxFastNode_ObjArb;
         pool_CxFastNode_ObjArb = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_MPConsPair() : CxFastNode_MPConsPair
      {
         var _loc1_:* = null as CxFastNode_MPConsPair;
         if(pool_CxFastNode_MPConsPair == null)
         {
            return new CxFastNode_MPConsPair();
         }
         _loc1_ = pool_CxFastNode_MPConsPair;
         pool_CxFastNode_MPConsPair = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Group() : CxFastNode_Group
      {
         var _loc1_:* = null as CxFastNode_Group;
         if(pool_CxFastNode_Group == null)
         {
            return new CxFastNode_Group();
         }
         _loc1_ = pool_CxFastNode_Group;
         pool_CxFastNode_Group = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_GeomPoly() : CxFastNode_GeomPoly
      {
         var _loc1_:* = null as CxFastNode_GeomPoly;
         if(pool_CxFastNode_GeomPoly == null)
         {
            return new CxFastNode_GeomPoly();
         }
         _loc1_ = pool_CxFastNode_GeomPoly;
         pool_CxFastNode_GeomPoly = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Contact() : CxFastNode_Contact
      {
         var _loc1_:* = null as CxFastNode_Contact;
         if(pool_CxFastNode_Contact == null)
         {
            return new CxFastNode_Contact();
         }
         _loc1_ = pool_CxFastNode_Contact;
         pool_CxFastNode_Contact = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Constraint() : CxFastNode_Constraint
      {
         var _loc1_:* = null as CxFastNode_Constraint;
         if(pool_CxFastNode_Constraint == null)
         {
            return new CxFastNode_Constraint();
         }
         _loc1_ = pool_CxFastNode_Constraint;
         pool_CxFastNode_Constraint = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Callback() : CxFastNode_Callback
      {
         var _loc1_:* = null as CxFastNode_Callback;
         if(pool_CxFastNode_Callback == null)
         {
            return new CxFastNode_Callback();
         }
         _loc1_ = pool_CxFastNode_Callback;
         pool_CxFastNode_Callback = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Body() : CxFastNode_Body
      {
         var _loc1_:* = null as CxFastNode_Body;
         if(pool_CxFastNode_Body == null)
         {
            return new CxFastNode_Body();
         }
         _loc1_ = pool_CxFastNode_Body;
         pool_CxFastNode_Body = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Arbiter_true_true_true_true_Shape_Shape() : CxFastNode_Arbiter_true_true_true_true_Shape_Shape
      {
         var _loc1_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         if(pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape == null)
         {
            return new CxFastNode_Arbiter_true_true_true_true_Shape_Shape();
         }
         _loc1_ = pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Arbiter_true_true_true_false_Shape_Particle() : CxFastNode_Arbiter_true_true_true_false_Shape_Particle
      {
         var _loc1_:* = null as CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
         if(pool_CxFastNode_Arbiter_true_true_true_false_Shape_Particle == null)
         {
            return new CxFastNode_Arbiter_true_true_true_false_Shape_Particle();
         }
         _loc1_ = pool_CxFastNode_Arbiter_true_true_true_false_Shape_Particle;
         pool_CxFastNode_Arbiter_true_true_true_false_Shape_Particle = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Arbiter_false_false_true_true_Shape_Shape() : CxFastNode_Arbiter_false_false_true_true_Shape_Shape
      {
         var _loc1_:* = null as CxFastNode_Arbiter_false_false_true_true_Shape_Shape;
         if(pool_CxFastNode_Arbiter_false_false_true_true_Shape_Shape == null)
         {
            return new CxFastNode_Arbiter_false_false_true_true_Shape_Shape();
         }
         _loc1_ = pool_CxFastNode_Arbiter_false_false_true_true_Shape_Shape;
         pool_CxFastNode_Arbiter_false_false_true_true_Shape_Shape = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Arbiter_false_false_true_false_Shape_Particle() : CxFastNode_Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc1_:* = null as CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         if(pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle == null)
         {
            return new CxFastNode_Arbiter_false_false_true_false_Shape_Particle();
         }
         _loc1_ = pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle;
         pool_CxFastNode_Arbiter_false_false_true_false_Shape_Particle = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Arbiter() : CxFastNode_Arbiter
      {
         var _loc1_:* = null as CxFastNode_Arbiter;
         if(pool_CxFastNode_Arbiter == null)
         {
            return new CxFastNode_Arbiter();
         }
         _loc1_ = pool_CxFastNode_Arbiter;
         pool_CxFastNode_Arbiter = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_CxFastNode_Anchor() : CxFastNode_Anchor
      {
         var _loc1_:* = null as CxFastNode_Anchor;
         if(pool_CxFastNode_Anchor == null)
         {
            return new CxFastNode_Anchor();
         }
         _loc1_ = pool_CxFastNode_Anchor;
         pool_CxFastNode_Anchor = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_Contact() : Contact
      {
         var _loc1_:* = null as Contact;
         if(pool_Contact == null)
         {
            return new Contact();
         }
         _loc1_ = pool_Contact;
         pool_Contact = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_Callback() : Callback
      {
         var _loc1_:* = null as Callback;
         if(pool_Callback == null)
         {
            return new Callback();
         }
         _loc1_ = pool_Callback;
         pool_Callback = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_Arbiter_true_true_true_true_Shape_Shape() : Arbiter_true_true_true_true_Shape_Shape
      {
         var _loc1_:* = null as Arbiter_true_true_true_true_Shape_Shape;
         if(pool_Arbiter_true_true_true_true_Shape_Shape == null)
         {
            return new Arbiter_true_true_true_true_Shape_Shape();
         }
         _loc1_ = pool_Arbiter_true_true_true_true_Shape_Shape;
         pool_Arbiter_true_true_true_true_Shape_Shape = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_Arbiter_true_true_true_false_Shape_Particle() : Arbiter_true_true_true_false_Shape_Particle
      {
         var _loc1_:* = null as Arbiter_true_true_true_false_Shape_Particle;
         if(pool_Arbiter_true_true_true_false_Shape_Particle == null)
         {
            return new Arbiter_true_true_true_false_Shape_Particle();
         }
         _loc1_ = pool_Arbiter_true_true_true_false_Shape_Particle;
         pool_Arbiter_true_true_true_false_Shape_Particle = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_Arbiter_false_false_true_true_Shape_Shape() : Arbiter_false_false_true_true_Shape_Shape
      {
         var _loc1_:* = null as Arbiter_false_false_true_true_Shape_Shape;
         if(pool_Arbiter_false_false_true_true_Shape_Shape == null)
         {
            return new Arbiter_false_false_true_true_Shape_Shape();
         }
         _loc1_ = pool_Arbiter_false_false_true_true_Shape_Shape;
         pool_Arbiter_false_false_true_true_Shape_Shape = _loc1_.next;
         return _loc1_;
      }
      
      public function CxAlloc_Arbiter_false_false_true_false_Shape_Particle() : Arbiter_false_false_true_false_Shape_Particle
      {
         var _loc1_:* = null as Arbiter_false_false_true_false_Shape_Particle;
         if(pool_Arbiter_false_false_true_false_Shape_Particle == null)
         {
            return new Arbiter_false_false_true_false_Shape_Particle();
         }
         _loc1_ = pool_Arbiter_false_false_true_false_Shape_Particle;
         pool_Arbiter_false_false_true_false_Shape_Particle = _loc1_.next;
         return _loc1_;
      }
   }
}

