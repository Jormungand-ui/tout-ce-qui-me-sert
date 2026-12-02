package ZombyHillCommon
{
   import FGKit.Properties.IntProperty;
   import FGKit.World.Behaviour;
   
   public class CarSpawnerBehaviour extends Behaviour
   {
      
      public function CarSpawnerBehaviour()
      {
         super();
         AddProperty(IntProperty.Create("Chasis",0));
         AddProperty(IntProperty.Create("Engine",0));
         AddProperty(IntProperty.Create("Wheels",0));
         AddProperty(IntProperty.Create("Fuel",0));
         AddProperty(IntProperty.Create("Boost",0));
         AddProperty(IntProperty.Create("Transmission",0));
         AddProperty(IntProperty.Create("Weapon",0));
         AddProperty(IntProperty.Create("Bullets",0));
      }
   }
}

