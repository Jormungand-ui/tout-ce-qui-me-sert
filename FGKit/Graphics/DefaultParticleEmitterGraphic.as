package FGKit.Graphics
{
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.ParticleDataResourceManager;
   
   public class DefaultParticleEmitterGraphic extends ParticleEmitterGraphic
   {
      
      protected var m_particleData:ParticleData;
      
      public function DefaultParticleEmitterGraphic()
      {
         super();
         AddProperty(StringProperty.Create("particleData",""));
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         super.OnPropertyChanged(param1);
         if(param1 == "particleData")
         {
            this.m_particleData = null;
            Clear();
         }
      }
      
      protected function UpdateParticleData() : void
      {
         if(this.m_particleData == null)
         {
            this.m_particleData = ParticleDataResourceManager.Instance().GetResource(GetStringPropertyValue("particleData"));
         }
      }
      
      override protected function GetDuration() : Number
      {
         this.UpdateParticleData();
         if(this.m_particleData != null)
         {
            return this.m_particleData.duration;
         }
         return 0;
      }
      
      override protected function GetInterval() : Number
      {
         this.UpdateParticleData();
         if(this.m_particleData != null)
         {
            return this.m_particleData.interval;
         }
         return 0;
      }
      
      override protected function EmitParticle() : Particle
      {
         this.UpdateParticleData();
         if(this.m_particleData == null)
         {
            return null;
         }
         return new DefaultParticle(this.m_particleData);
      }
   }
}

