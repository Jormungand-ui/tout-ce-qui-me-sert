package ZombyHillCommon
{
   import FGKit.Graphics.Particle;
   import FGKit.Graphics.ParticleData;
   import FGKit.Resources.BitmapResourceManager;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BloodParticle extends Particle
   {
      
      private static var m_alphaBitmaps:Array;
      
      private static var s_point:Point = new Point();
      
      protected var m_position:Point = new Point();
      
      protected var m_speed:Point = new Point();
      
      protected var m_time:Number;
      
      protected var m_lifeTime:Number;
      
      protected var m_bitmap:BitmapData;
      
      protected var m_particleData:ParticleData;
      
      private var m_rect:Rectangle;
      
      public function BloodParticle(param1:ParticleData)
      {
         super();
         this.m_particleData = param1;
      }
      
      override public function Init(param1:Point, param2:Number, param3:Point) : void
      {
         var _loc8_:int = 0;
         if(m_alphaBitmaps == null)
         {
            m_alphaBitmaps = [];
            _loc8_ = 0;
            while(_loc8_ <= 255)
            {
               m_alphaBitmaps[_loc8_] = new BitmapData(10,10,true,_loc8_ << 24);
               _loc8_++;
            }
            m_alphaBitmaps[256] = null;
         }
         var _loc4_:Number = Utils.Random(this.m_particleData.positionMinAngle,this.m_particleData.positionMaxAngle);
         var _loc5_:Number = Utils.Random(this.m_particleData.positionMinRadius,this.m_particleData.positionMaxRadius);
         this.m_position.x = Math.cos(_loc4_) * _loc5_ + param1.x;
         this.m_position.y = Math.sin(_loc4_) * _loc5_ + param1.y;
         var _loc6_:Number = Utils.Random(this.m_particleData.speedMinAngle,this.m_particleData.speedMaxAngle) + param2;
         var _loc7_:Number = Utils.Random(this.m_particleData.speedMinRadius,this.m_particleData.speedMaxRadius);
         this.m_speed.x = Math.cos(_loc6_) * _loc7_ + param3.x;
         this.m_speed.y = Math.sin(_loc6_) * _loc7_ + param3.y;
         this.m_time = 0;
         this.m_bitmap = BitmapResourceManager.Instance().GetResource(this.m_particleData.bitmaps[Utils.RandomInt(0,this.m_particleData.bitmaps.length - 1)]).GetBitmapData();
         this.m_rect = new Rectangle(0,0,this.m_bitmap.width,this.m_bitmap.height);
         this.m_lifeTime = Utils.Random(this.m_particleData.minLifeTime,this.m_particleData.maxLifeTime);
      }
      
      override public function Update(param1:Number) : void
      {
         this.m_time += param1;
         if(this.m_time >= this.m_lifeTime)
         {
            active = false;
            return;
         }
         this.m_position.x += this.m_speed.x * param1;
         this.m_position.y += this.m_speed.y * param1;
         this.m_speed.x += this.m_particleData.gravity.x * param1;
         this.m_speed.y += this.m_particleData.gravity.y * param1;
         if(this.m_particleData.friction != 0)
         {
            Utils.AdvancePoint(this.m_speed,Utils.ZeroPoint,this.m_particleData.friction * param1);
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix) : void
      {
         var _loc3_:int = Math.min(256,(this.m_lifeTime - this.m_time) / this.m_lifeTime * 1024);
         s_point.x = this.m_position.x - this.m_rect.width / 2 + param2.tx;
         s_point.y = this.m_position.y - this.m_rect.height / 2 + param2.ty;
         param1.copyPixels(this.m_bitmap,this.m_rect,s_point,m_alphaBitmaps[_loc3_]);
      }
   }
}

