package ZombyHillCommon
{
   import FGKit.Properties.NumberProperty;
   import FGKit.World.Behaviour;
   import FGKit.World.World;
   
   public class FadeoutLifetimeBehaviour extends Behaviour
   {
      
      private var m_timer:Number = 0;
      
      public function FadeoutLifetimeBehaviour()
      {
         super();
         AddProperty(NumberProperty.Create("lifeTime",7));
      }
      
      override public function OnAddedToWorld(param1:World) : void
      {
         super.OnAddedToWorld(param1);
         this.m_timer = GetNumberPropertyValue("lifeTime");
      }
      
      override public function Update(param1:Number) : void
      {
         this.m_timer -= param1;
         if(this.m_timer <= 0)
         {
            GetEntity().RemoveFromWorld();
         }
         if(this.m_timer <= 1)
         {
            GetEntity().GetGraphic().SetNumberPropertyValue("alpha",this.m_timer);
         }
      }
   }
}

