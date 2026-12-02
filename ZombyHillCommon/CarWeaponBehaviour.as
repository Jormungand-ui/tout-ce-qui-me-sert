package ZombyHillCommon
{
   import FGKit.Messages.DamageMessage;
   import FGKit.Messages.Message;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Sounds.FGSoundChannel;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import flash.geom.Point;
   
   public class CarWeaponBehaviour extends Behaviour
   {
      
      private var m_targets:Array = [];
      
      private var m_reloadTimer:Number = 0;
      
      private var m_bulletsUsed:int = 0;
      
      private var m_soundChannel:FGSoundChannel;
      
      private var m_frontDirection:Point = new Point(1,0);
      
      private var m_vecOfWeapon:Point = new Point();
      
      public function CarWeaponBehaviour()
      {
         super();
         AddProperty(NumberProperty.Create("reloadTime",0.3));
         AddProperty(NumberProperty.Create("damage",1));
         AddProperty(NumberProperty.Create("maxDistance",400));
         AddProperty(NumberProperty.Create("minDistance",50));
         AddProperty(IntProperty.Create("bulletCount",7));
         AddProperty(IntProperty.Create("sound",0));
      }
      
      override public function AcceptMessage(param1:Message) : Boolean
      {
         if(param1 is ActivateScoperMessage)
         {
            if(GetNumberPropertyValue("damage") > 0)
            {
               if(param1.GetSender().GetBehaviourByClass(WalkingZomby) != null)
               {
                  this.m_targets.push(param1.GetSender());
               }
            }
            return true;
         }
         return false;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Entity = null;
         var _loc3_:Number = NaN;
         var _loc4_:Point = null;
         if(this.m_reloadTimer > 0)
         {
            this.m_reloadTimer -= param1;
         }
         if(this.m_bulletsUsed >= GetIntPropertyValue("bulletCount"))
         {
            return;
         }
         if(this.m_targets.length > 0)
         {
            _loc2_ = this.m_targets[0];
            _loc3_ = _loc2_.GetX() - GetEntity().GetX();
            if(_loc2_.GetWorld() != GetEntity().GetWorld() || _loc3_ < 0)
            {
               this.m_targets.shift();
               return;
            }
            if(this.m_reloadTimer > 0)
            {
               return;
            }
            _loc4_ = _loc2_.GetPosition().subtract(GetEntity().GetPosition());
            _loc4_.normalize(1);
            Utils.RotateVector(this.m_frontDirection,GetEntity().GetRotation(),this.m_vecOfWeapon);
            if(Utils.Dot(_loc4_,this.m_vecOfWeapon) > 0.9 && _loc3_ > GetNumberPropertyValue("minDistance") && _loc3_ < GetNumberPropertyValue("maxDistance"))
            {
               this.m_reloadTimer = GetNumberPropertyValue("reloadTime");
               ++this.m_bulletsUsed;
               _loc2_.AcceptMessage(new DamageMessage(GetEntity(),GetNumberPropertyValue("damage")));
               if(this.m_soundChannel == null || !this.m_soundChannel.IsPlaying())
               {
                  this.m_soundChannel = GetEntity().GetWorld().GetSoundContext().PlaySound(Sounds.m_guns[GetIntPropertyValue("sound")]);
               }
            }
         }
      }
      
      public function JustShoot() : Boolean
      {
         return this.m_reloadTimer == GetNumberPropertyValue("reloadTime");
      }
      
      public function GetAmmoCount() : int
      {
         return GetIntPropertyValue("bulletCount") - this.m_bulletsUsed;
      }
   }
}

