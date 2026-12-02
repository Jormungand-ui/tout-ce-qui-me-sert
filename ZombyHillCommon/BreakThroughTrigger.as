package ZombyHillCommon
{
   import FGKit.Physics.PhysicalBody;
   import FGKit.Properties.NumberProperty;
   import FGKit.World.Behaviour;
   
   public class BreakThroughTrigger extends Behaviour
   {
      
      public function BreakThroughTrigger()
      {
         super();
         AddProperty(NumberProperty.Create("speed1",400));
         AddProperty(NumberProperty.Create("speed2",600));
         AddProperty(NumberProperty.Create("speed3",800));
         AddProperty(NumberProperty.Create("speed4",1000));
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc2_:PhysicalBody = GetEntity().GetWorld().GetObjectPropertyValue("frontWheel") as PhysicalBody;
         if(_loc2_.GetPosition().x > GetEntity().GetX())
         {
            _loc3_ = _loc2_.GetVelocity().length;
            _loc4_ = 0;
            if(_loc3_ > GetNumberPropertyValue("speed4"))
            {
               _loc4_ = 4;
            }
            else if(_loc3_ > GetNumberPropertyValue("speed3"))
            {
               _loc4_ = 3;
            }
            else if(_loc3_ > GetNumberPropertyValue("speed2"))
            {
               _loc4_ = 2;
            }
            else if(_loc3_ > GetNumberPropertyValue("speed1"))
            {
               _loc4_ = 1;
            }
            if(_loc4_ > 0 && _loc2_.GetPosition().y > GetEntity().GetY())
            {
               GetEntity().GetWorld().dispatchEvent(new BreakthroughEvent("bt",_loc4_));
            }
            SetActive(false);
         }
      }
   }
}

