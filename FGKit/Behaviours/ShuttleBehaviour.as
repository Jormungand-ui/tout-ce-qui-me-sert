package FGKit.Behaviours
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import flash.geom.Point;
   
   public class ShuttleBehaviour extends Behaviour
   {
      
      public static var STAY_AT_1:int = 0;
      
      public static var MOVE_TO_2:int = 1;
      
      public static var STAY_AT_2:int = 2;
      
      public static var MOVE_TO_1:int = 3;
      
      private static var s_tempPosition:Point = new Point();
      
      private var m_timer:Number = 0;
      
      public function ShuttleBehaviour()
      {
         super();
         AddProperty(PointProperty.Create("targetPoint1",0,0));
         AddProperty(PointProperty.Create("targetPoint2",100,0));
         AddProperty(NumberProperty.Create("speed1",100));
         AddProperty(NumberProperty.Create("speed2",100));
         AddProperty(NumberProperty.Create("timeout1",1));
         AddProperty(NumberProperty.Create("timeout2",1));
         AddProperty(IntProperty.Create("state",1));
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Point = null;
         var _loc6_:Entity = null;
         var _loc2_:IntProperty = GetProperty("state") as IntProperty;
         var _loc3_:int = _loc2_.GetValue();
         if(_loc3_ == STAY_AT_1 || _loc3_ == STAY_AT_2)
         {
            this.m_timer -= param1;
            if(this.m_timer < 0)
            {
               _loc2_.SetValue(_loc3_ + 1);
            }
         }
         else
         {
            _loc4_ = (GetProperty(_loc3_ == MOVE_TO_2 ? "speed2" : "speed1") as NumberProperty).GetValue();
            _loc5_ = (GetProperty(_loc3_ == MOVE_TO_2 ? "targetPoint2" : "targetPoint1") as PointProperty).GetValue();
            _loc6_ = GetEntity();
            s_tempPosition.x = _loc6_.GetX();
            s_tempPosition.y = _loc6_.GetY();
            if(Utils.AdvancePoint(s_tempPosition,_loc5_,_loc4_ * param1))
            {
               this.m_timer = (GetProperty(_loc3_ == MOVE_TO_2 ? "timeout2" : "timeout1") as NumberProperty).GetValue();
               _loc2_.SetValue((_loc3_ + 1) % 4);
            }
            _loc6_.SetPosition(s_tempPosition);
         }
      }
   }
}

