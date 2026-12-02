package FGKit.Physics
{
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class PhysicalWorld
   {
      
      public function PhysicalWorld()
      {
         super();
      }
      
      public function CreateBody(param1:Point, param2:Number, param3:Number, param4:Number) : PhysicalBody
      {
         throw new IllegalOperationError();
      }
      
      public function Update(param1:Number, param2:Number) : void
      {
      }
      
      public function CreateRevoluteJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Number = NaN, param5:Number = NaN) : PhysicalRevoluteJoint
      {
         throw new IllegalOperationError();
      }
      
      public function CreateGrooveJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Point, param5:Point) : PhysicalGrooveJoint
      {
         throw new IllegalOperationError();
      }
      
      public function CreateSpringJoint(param1:PhysicalBody, param2:PhysicalBody, param3:Point, param4:Point, param5:Number, param6:Number, param7:Number) : PhysicalSpringJoint
      {
         throw new IllegalOperationError();
      }
      
      public function GetGroundBody() : PhysicalBody
      {
         throw new IllegalOperationError();
      }
      
      public function GetBodiesCount() : int
      {
         throw new IllegalOperationError();
      }
   }
}

