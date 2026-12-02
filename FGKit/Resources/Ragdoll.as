package FGKit.Resources
{
   import flash.geom.Point;
   
   public class Ragdoll
   {
      
      public var Joints:Array = [];
      
      public function Ragdoll()
      {
         super();
      }
      
      public function AddJoint(param1:String, param2:String, param3:Number = NaN, param4:Number = NaN, param5:Point = null) : void
      {
         this.Joints.push(new RagdollJoint(param1,param2,param3,param4,param5));
      }
   }
}

