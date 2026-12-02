package ZombyHillCommon
{
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplate;
   import FGKit.World.EntityTemplatesManager;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class UpgradeLogic
   {
      
      public function UpgradeLogic()
      {
         super();
      }
      
      public static function BuildCar(param1:UpgradeDesc) : Entity
      {
         var _loc2_:EntityTemplate = EntityTemplatesManager.Instance().GetTemplateByFriendlyName(GetTemplate(param1));
         var _loc3_:Entity = new Entity(_loc2_);
         var _loc4_:CarBehaviour = _loc3_.GetBehaviourByClass(CarBehaviour) as CarBehaviour;
         var _loc5_:CarGraphic = _loc3_.GetGraphic() as CarGraphic;
         ApplyEngineParams(_loc5_,_loc4_,param1);
         ApplyWheelParams(_loc5_,_loc4_,param1);
         ApplyTransmissionParams(_loc5_,_loc4_,param1);
         ApplyBoostParams(_loc5_,_loc4_,param1);
         ApplyFuelParams(_loc5_,_loc4_,param1);
         ApplyWeaponParams(_loc5_,_loc4_,param1);
         ApplyBulletParams(_loc5_,_loc4_,param1);
         _loc5_.SetObjectPropertyValue("upgrade",param1);
         var _loc6_:int = param1.Engine + param1.Transmission + param1.Wheels;
         var _loc9_:Number = Utils.Lerp(0.15,0.05,Number(_loc6_) / 6);
         _loc4_.SetNumberPropertyValue("chasisDamping",_loc9_);
         return _loc3_;
      }
      
      public static function GetTemplate(param1:UpgradeDesc) : String
      {
         var _loc2_:int = param1.Chasis;
         switch(_loc2_)
         {
            case 0:
            default:
               return "Car1";
         }
      }
      
      private static function ApplyEngineParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(param3.Chasis == 0)
         {
            switch(param3.Engine)
            {
               case 0:
                  _loc5_ = 50;
                  _loc4_ = 3980;
                  break;
               case 1:
                  _loc5_ = 60;
                  _loc4_ = 4800;
                  break;
               case 2:
                  _loc5_ = 70;
                  _loc4_ = 5400;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 1)
         {
            switch(param3.Engine)
            {
               case 0:
                  _loc5_ = 70;
                  _loc4_ = 20800;
                  break;
               case 1:
                  _loc5_ = 80;
                  _loc4_ = 23000;
                  break;
               case 2:
                  _loc5_ = 90;
                  _loc4_ = 25900;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 2)
         {
            switch(param3.Engine)
            {
               case 0:
                  _loc5_ = 70;
                  _loc4_ = 40000;
                  break;
               case 1:
                  _loc5_ = 80;
                  _loc4_ = 45000;
                  break;
               case 2:
                  _loc5_ = 90;
                  _loc4_ = 56000;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         param2.SetNumberPropertyValue("motorSpeed",_loc5_);
         param2.SetNumberPropertyValue("motorTorque",_loc4_);
      }
      
      private static function ApplyWheelParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc11_:String = null;
         var _loc10_:Number = 0;
         if(param3.Chasis == 0)
         {
            switch(param3.Wheels)
            {
               case 0:
                  _loc5_ = 100;
                  _loc6_ = 1;
                  _loc7_ = 33000;
                  _loc8_ = 0.8;
                  _loc11_ = "Wheel1";
                  _loc4_ = 10;
                  _loc9_ = 1;
                  break;
               case 1:
                  _loc5_ = 100;
                  _loc6_ = 0.5;
                  _loc7_ = 11000;
                  _loc8_ = 0.4;
                  _loc11_ = "Wheel2";
                  _loc4_ = 13;
                  _loc9_ = 1;
                  break;
               case 2:
                  _loc5_ = 100;
                  _loc6_ = 0.25;
                  _loc7_ = 11000;
                  _loc8_ = 0;
                  _loc11_ = "Wheel3";
                  _loc4_ = 17;
                  _loc9_ = 1.5;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 1)
         {
            switch(param3.Wheels)
            {
               case 0:
                  _loc5_ = 100;
                  _loc6_ = 1;
                  _loc7_ = 44000;
                  _loc8_ = 0.8;
                  _loc11_ = "Wheel2";
                  _loc4_ = 13;
                  _loc9_ = 1;
                  break;
               case 1:
                  _loc5_ = 100;
                  _loc6_ = 0.5;
                  _loc7_ = 28000;
                  _loc8_ = 0.4;
                  _loc11_ = "Wheel3";
                  _loc4_ = 17;
                  _loc9_ = 1.1;
                  break;
               case 2:
                  _loc5_ = 100;
                  _loc6_ = 0.4;
                  _loc7_ = 24000;
                  _loc8_ = 0.1;
                  _loc11_ = "Wheel4";
                  _loc4_ = 20;
                  _loc9_ = 1.25;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 2)
         {
            switch(param3.Wheels)
            {
               case 0:
                  _loc5_ = 100;
                  _loc6_ = 1;
                  _loc7_ = 61000;
                  _loc8_ = 0.8;
                  _loc11_ = "Wheel3";
                  _loc4_ = 17;
                  _loc9_ = 1;
                  break;
               case 1:
                  _loc5_ = 100;
                  _loc6_ = 0.5;
                  _loc7_ = 38000;
                  _loc8_ = 0.1;
                  _loc11_ = "Wheel4";
                  _loc4_ = 20;
                  _loc9_ = 1.05;
                  break;
               case 2:
                  _loc5_ = 100;
                  _loc6_ = 0.4;
                  _loc7_ = 20000;
                  _loc8_ = 0.1;
                  _loc11_ = "Wheel3";
                  _loc4_ = 25;
                  _loc9_ = 2;
                  _loc10_ = 25;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         param2.SetNumberPropertyValue("wheelRadius",_loc4_);
         param2.SetNumberPropertyValue("wheelFriction",_loc5_);
         param2.SetNumberPropertyValue("wheelDensity",_loc6_);
         param2.SetNumberPropertyValue("wheelDamping",_loc8_);
         param2.SetNumberPropertyValue("suspensionStiffness",_loc7_);
         var _loc12_:Number = param2.GetNumberPropertyValue("motorTorque");
         param2.SetNumberPropertyValue("motorTorque",_loc12_ * _loc9_);
         var _loc13_:Number = param2.GetNumberPropertyValue("motorSpeed");
         param2.SetNumberPropertyValue("motorSpeed",_loc13_ + _loc10_);
      }
      
      private static function ApplyTransmissionParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         if(param3.Chasis == 0)
         {
            switch(param3.Transmission)
            {
               case 0:
                  _loc5_ = 1;
                  _loc4_ = 1;
                  break;
               case 1:
                  _loc5_ = 1.3;
                  _loc4_ = 1;
                  break;
               case 2:
                  _loc5_ = 0.75;
                  _loc4_ = 2;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 1)
         {
            switch(param3.Transmission)
            {
               case 0:
                  _loc5_ = 1;
                  _loc4_ = 1;
                  break;
               case 1:
                  _loc5_ = 1.2;
                  _loc4_ = 1;
                  break;
               case 2:
                  _loc5_ = 0.65;
                  _loc4_ = 2;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 2)
         {
            switch(param3.Transmission)
            {
               case 0:
                  _loc5_ = 1;
                  _loc4_ = 2;
                  break;
               case 1:
                  _loc5_ = 1.15;
                  _loc4_ = 2;
                  break;
               case 2:
                  _loc5_ = 0.6;
                  _loc4_ = 3;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         param2.SetIntPropertyValue("drivingWheels",_loc4_);
         var _loc6_:Number = param2.GetNumberPropertyValue("motorTorque");
         param2.SetNumberPropertyValue("motorTorque",_loc6_ * _loc5_);
      }
      
      private static function ApplyBoostParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:Point = null;
         var _loc5_:Number = 0;
         if(param3.Chasis == 0)
         {
            _loc4_ = new Point(10000,0);
            if(param3.Boost > 0)
            {
               _loc5_ = 1 + param3.BoostCount * 0.15;
            }
         }
         else if(param3.Chasis == 1)
         {
            _loc4_ = new Point(25000,0);
            if(param3.Boost > 0)
            {
               _loc5_ = 1 + param3.BoostCount * 0.2;
            }
         }
         else if(param3.Chasis == 2)
         {
            _loc4_ = new Point(50000,0);
            if(param3.Boost > 0)
            {
               _loc5_ = 1 + param3.BoostCount * 0.5;
            }
         }
         param2.SetNumberPropertyValue("boostCount",_loc5_);
         param2.SetPointPropertyValue("boostForce",_loc4_);
      }
      
      private static function ApplyFuelParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:Number = NaN;
         if(param3.Chasis == 0)
         {
            _loc4_ = 4.5 + 10 * param3.Fuel / 9;
         }
         else if(param3.Chasis == 1)
         {
            _loc4_ = 20 + 4 * param3.Fuel / 9;
         }
         else if(param3.Chasis == 2)
         {
            _loc4_ = 23 + 3 * param3.Fuel / 9;
            if(param3.Wheels == 2)
            {
               param2.m_superWheel = true;
            }
         }
         param2.SetNumberPropertyValue("fuelCount",_loc4_);
      }
      
      private static function ApplyWeaponParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         if(param3.Chasis == 0)
         {
            switch(param3.Weapon)
            {
               case 0:
                  _loc4_ = 1;
                  _loc5_ = 0;
                  break;
               case 1:
                  _loc4_ = 0.1;
                  _loc5_ = 3;
                  break;
               case 2:
                  _loc4_ = 0.3;
                  _loc5_ = 3;
                  break;
               case 3:
                  _loc4_ = 0.1;
                  _loc5_ = 3;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 1)
         {
            switch(param3.Weapon)
            {
               case 0:
                  _loc4_ = 1;
                  _loc5_ = 0;
                  break;
               case 1:
                  _loc4_ = 0.1;
                  _loc5_ = 3;
                  break;
               case 2:
                  _loc4_ = 0.3;
                  _loc5_ = 3;
                  break;
               case 3:
                  _loc4_ = 0.1;
                  _loc5_ = 3;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         else if(param3.Chasis == 2)
         {
            switch(param3.Weapon)
            {
               case 0:
                  _loc4_ = 1;
                  _loc5_ = 0;
                  break;
               case 1:
                  _loc4_ = 0.1;
                  _loc5_ = 3;
                  break;
               case 2:
                  _loc4_ = 0.3;
                  _loc5_ = 3;
                  break;
               case 3:
                  _loc4_ = 0.1;
                  _loc5_ = 3;
                  break;
               default:
                  throw new IllegalOperationError("Invalid upgrade");
            }
         }
         var _loc6_:Behaviour = param2.GetEntity().GetBehaviourByClass(CarWeaponBehaviour);
         _loc6_.SetNumberPropertyValue("reloadTime",_loc4_);
         _loc6_.SetNumberPropertyValue("damage",_loc5_);
      }
      
      private static function ApplyBulletParams(param1:CarGraphic, param2:CarBehaviour, param3:UpgradeDesc) : void
      {
         var _loc4_:int = 0;
         if(param3.Chasis == 0)
         {
            if(param3.Weapon > 0)
            {
               _loc4_ = 3 + param3.Bullets;
            }
         }
         else if(param3.Chasis == 1)
         {
            if(param3.Weapon > 0)
            {
               _loc4_ = 5 + param3.Bullets;
            }
         }
         else if(param3.Chasis == 2)
         {
            if(param3.Weapon > 0)
            {
               _loc4_ = 8 + param3.Bullets * 2;
            }
         }
         var _loc5_:Behaviour = param2.GetEntity().GetBehaviourByClass(CarWeaponBehaviour);
         _loc5_.SetIntPropertyValue("bulletCount",_loc4_);
      }
   }
}

