package nape.constraint
{
   import cx.CxFastList_PhysObj;
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   import nape.space.Space;
   
   public class Constraint
   {
      
      public static var nextId:int = 0;
      
      public var sleept:int;
      
      public var sleep:Boolean;
      
      public var maxForce:Number;
      
      public var maxBias:Number;
      
      public var live:Boolean;
      
      public var ignore:Boolean;
      
      public var id:int;
      
      public var dt:Number;
      
      public var data:*;
      
      public var csleep:int;
      
      public var cbBreak:Boolean;
      
      public var canSleep:Boolean;
      
      public var breakable:Boolean;
      
      public var biasCoef:Number;
      
      public function Constraint()
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         maxForce = Number(Math.POSITIVE_INFINITY);
         maxBias = Number(Math.POSITIVE_INFINITY);
         biasCoef = 0.1;
         live = false;
         sleep = false;
         breakable = false;
         var _temp_1:* = Constraint;
         var _loc1_:int;
         _temp_1.nextId = int((_loc1_ = int(_temp_1.nextId)) + 1);
         id = _loc1_;
      }
      
      public function wakeBodies(param1:Space) : void
      {
      }
      
      public function removeFromBodies() : void
      {
      }
      
      public function preStep(param1:Number) : Boolean
      {
         return false;
      }
      
      public function impulse(param1:PhysObj, param2:Vec2) : void
      {
      }
      
      public function disallowBodySleep() : void
      {
      }
      
      public function body_list() : CxFastList_PhysObj
      {
         return null;
      }
      
      public function bodyPairExists(param1:PhysObj, param2:PhysObj) : Boolean
      {
         return false;
      }
      
      public function applyImpulse() : Boolean
      {
         return false;
      }
      
      public function anyBodiesAwake() : Boolean
      {
         return false;
      }
      
      public function addToBodies() : void
      {
      }
   }
}

