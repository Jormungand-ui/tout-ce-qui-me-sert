package FGKit.Graphics
{
   import FGKit.Properties.BoolProperty;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class ParticleEmitterGraphic extends ParticleSystemGraphic
   {
      
      private var m_timeSinceLastEmit:Number = 0;
      
      private var m_durationTimer:Number = 0;
      
      private var m_prevPosition:Point;
      
      private var m_speed:Point = new Point();
      
      public function ParticleEmitterGraphic()
      {
         super();
         AddProperty(BoolProperty.Create("active",true));
         AddProperty(BoolProperty.Create("autoDestroy",false));
      }
      
      protected function GetInterval() : Number
      {
         throw new IllegalOperationError();
      }
      
      protected function GetDuration() : Number
      {
         throw 0;
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         super.OnPropertyChanged(param1);
         if(param1 == "active")
         {
            this.m_durationTimer = 0;
         }
      }
      
      private function EmitParticles(param1:Number) : void
      {
         var _loc3_:Particle = null;
         var _loc4_:Particle = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         var _loc2_:Number = this.GetInterval();
         if(_loc2_ <= 0 || !GetBoolPropertyValue("active"))
         {
            this.m_timeSinceLastEmit = 0;
            return;
         }
         this.m_timeSinceLastEmit += param1;
         while(this.m_timeSinceLastEmit > _loc2_)
         {
            this.m_timeSinceLastEmit -= _loc2_;
            _loc3_ = null;
            for each(_loc4_ in m_particles)
            {
               if(!_loc4_.active)
               {
                  _loc3_ = _loc4_;
                  break;
               }
            }
            if(_loc3_ == null)
            {
               _loc3_ = this.EmitParticle();
               if(_loc3_ == null)
               {
                  continue;
               }
               m_particles.push(_loc3_);
            }
            _loc3_.active = true;
            _loc5_ = new Point();
            _loc5_.x = GetEntity().GetX() - this.m_timeSinceLastEmit * this.m_speed.x;
            _loc5_.y = GetEntity().GetY() - this.m_timeSinceLastEmit * this.m_speed.y;
            _loc6_ = this.m_speed.clone();
            _loc6_.x *= 0.5;
            _loc6_.y *= 0;
            _loc3_.Init(_loc5_,GetEntity().GetRotation(),_loc6_);
            _loc3_.Update(this.m_timeSinceLastEmit);
         }
      }
      
      protected function EmitParticle() : Particle
      {
         throw null;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Number = this.GetDuration();
         if(!isNaN(_loc2_) && _loc2_ > 0)
         {
            this.m_durationTimer += param1;
            if(this.m_durationTimer > _loc2_)
            {
               _loc2_ = 0;
               SetBoolPropertyValue("active",false);
            }
         }
         if(this.m_prevPosition != null)
         {
            this.m_speed.x = (GetEntity().GetX() - this.m_prevPosition.x) / param1;
            this.m_speed.y = (GetEntity().GetY() - this.m_prevPosition.y) / param1;
         }
         else
         {
            this.m_speed.x = 0;
            this.m_speed.y = 0;
         }
         this.EmitParticles(param1);
         super.Update(param1);
         if(GetBoolPropertyValue("autoDestroy") && !GetBoolPropertyValue("active") && GetActiveParticleCount() == 0)
         {
            GetEntity().RemoveFromWorld();
         }
         this.m_prevPosition = GetEntity().GetPosition().clone();
      }
   }
}

