package ZombyHillCommon
{
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.ObjectProperty;
   import FGKit.World.Behaviour;
   import flash.geom.Point;
   
   public class GlideBehaviour extends Behaviour
   {
      
      public function GlideBehaviour()
      {
         super();
         AddProperty(ObjectProperty.Create("logic",null));
         AddProperty(NumberProperty.Create("speed",0));
         AddProperty(NumberProperty.Create("shift",0));
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Number = GetEntity().GetX() + GetNumberPropertyValue("speed") * param1;
         var _loc3_:Point = new Point(_loc2_,GetEntity().GetY() - 100);
         var _loc4_:Point = new Point(_loc2_,GetEntity().GetY() + 100);
         var _loc5_:ZombyHillGameLogic = GetObjectPropertyValue("logic") as ZombyHillGameLogic;
         var _loc6_:Point = new Point();
         if(_loc5_.LandscapeRayTrace(_loc3_,_loc4_,_loc6_))
         {
            GetEntity().SetPositionXY(_loc2_,_loc6_.y + GetNumberPropertyValue("shift"));
         }
         else
         {
            GetEntity().SetX(_loc2_);
         }
      }
   }
}

