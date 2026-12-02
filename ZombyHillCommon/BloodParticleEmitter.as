package ZombyHillCommon
{
   import FGKit.Graphics.DefaultParticleEmitterGraphic;
   import FGKit.Graphics.Particle;
   
   public class BloodParticleEmitter extends DefaultParticleEmitterGraphic
   {
      
      public function BloodParticleEmitter()
      {
         super();
      }
      
      override protected function EmitParticle() : Particle
      {
         UpdateParticleData();
         if(m_particleData == null)
         {
            return null;
         }
         return new BloodParticle(m_particleData);
      }
   }
}

