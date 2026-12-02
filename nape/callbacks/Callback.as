package nape.callbacks
{
   import nape.constraint.Constraint;
   import nape.dynamics.Arbiter;
   import nape.dynamics.GroupArb;
   import nape.dynamics.ObjArb;
   import nape.phys.PhysObj;
   
   public class Callback
   {
      
      public static var END:int = 0;
      
      public static var BEGIN:int = 1;
      
      public static var SENSE_BEGIN:int = 2;
      
      public static var SENSE_END:int = 3;
      
      public static var POST_SOLVE:int = 4;
      
      public static var CONSTRAINT_BREAK:int = 5;
      
      public static var PHYSOBJ_WAKE:int = 6;
      
      public static var PHYSOBJ_SLEEP:int = 7;
      
      public static var PHYSOBJ_OUTOFBOUNDS:int = 8;
      
      public static var PHYSOBJ_SHOW:int = 9;
      
      public static var PHYSOBJ_HIDE:int = 10;
      
      public static var ARBITER_SHAPE:int = 0;
      
      public static var ARBITER_OBJECT:int = 1;
      
      public static var ARBITER_GROUP:int = 2;
      
      public static var ACCEPT:int = 0;
      
      public static var IGNORE_ONCE:int = 1;
      
      public static var IGNORE:int = 2;
      
      public var type:int;
      
      public var obj_arb:ObjArb;
      
      public var obj:PhysObj;
      
      public var next:Callback;
      
      public var id:int;
      
      public var group_arb:GroupArb;
      
      public var constraint:Constraint;
      
      public var arbiter_type:int;
      
      public var arb:Arbiter;
      
      public function Callback()
      {
      }
   }
}

