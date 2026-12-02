package FGKit.Resources
{
   import flash.geom.Point;
   
   public class RagdollJoint
   {
      
      public var body1:String;
      
      public var body2:String;
      
      public var minAngle:Number = NaN;
      
      public var maxAngle:Number = NaN;
      
      public var anchor:Point = null;
      
      public function RagdollJoint(param1:String, param2:String, param3:Number = NaN, param4:Number = NaN, param5:Point = null)
      {
         super();
         this.body1 = param1;
         this.body2 = param2;
         this.minAngle = param3;
         this.maxAngle = param4;
         this.anchor = param5;
      }
   }
}

