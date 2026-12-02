package FGKit.Graphics
{
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class ParticleSystemGraphic extends Graphic
   {
      
      protected var m_particles:Array = [];
      
      private var m_localBounds:Rectangle = new Rectangle(Number.NaN);
      
      public function ParticleSystemGraphic()
      {
         super();
      }
      
      override public function GetWidth() : int
      {
         return 40;
      }
      
      override public function GetHeight() : int
      {
         return 40;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return new Rectangle(-20,-20,40,40);
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Particle = null;
         for each(_loc2_ in this.m_particles)
         {
            if(_loc2_.active)
            {
               _loc2_.Update(param1);
            }
         }
      }
      
      protected function Clear() : void
      {
         this.m_particles = [];
      }
      
      public function GetActiveParticleCount() : int
      {
         var _loc2_:Particle = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.m_particles)
         {
            if(_loc2_.active)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _loc4_:Particle = null;
         for each(_loc4_ in this.m_particles)
         {
            if(_loc4_.active)
            {
               _loc4_.Render(param1,param3);
            }
         }
      }
   }
}

