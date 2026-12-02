package FGKit.Graphics
{
   import FGKit.Resources.BitmapResourceManager;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class DefaultParticle extends Particle
   {
      
      private static var s_matrix:Matrix = new Matrix();
      
      private static var s_colorTransform:ColorTransform = new ColorTransform();
      
      private static var s_rect:Rectangle = new Rectangle();
      
      private static var s_point:Point = new Point();
      
      protected var m_position:Point = new Point();
      
      protected var m_speed:Point = new Point();
      
      protected var m_time:Number;
      
      private var m_rotation:Number;
      
      private var m_spin:Number;
      
      protected var m_lifeTime:Number;
      
      protected var m_bitmap:BitmapData;
      
      protected var m_baseScale:Number;
      
      protected var m_particleData:ParticleData;
      
      public function DefaultParticle(param1:ParticleData)
      {
         super();
         this.m_particleData = param1;
      }
      
      override public function Init(param1:Point, param2:Number, param3:Point) : void
      {
         var _loc4_:Number = Utils.Random(this.m_particleData.positionMinAngle,this.m_particleData.positionMaxAngle);
         var _loc5_:Number = Utils.Random(this.m_particleData.positionMinRadius,this.m_particleData.positionMaxRadius);
         this.m_position.x = Math.cos(_loc4_) * _loc5_ + param1.x;
         this.m_position.y = Math.sin(_loc4_) * _loc5_ + param1.y;
         var _loc6_:Number = Utils.Random(this.m_particleData.speedMinAngle,this.m_particleData.speedMaxAngle) + param2;
         var _loc7_:Number = Utils.Random(this.m_particleData.speedMinRadius,this.m_particleData.speedMaxRadius);
         this.m_speed.x = Math.cos(_loc6_) * _loc7_ + param3.x;
         this.m_speed.y = Math.sin(_loc6_) * _loc7_ + param3.y;
         if(!this.m_particleData.rotateForward)
         {
            this.m_rotation = this.m_particleData.randomAngle ? Utils.Random(0,Math.PI * 2) : 0;
            this.m_spin = Utils.Random(this.m_particleData.minSpin,this.m_particleData.maxSpin);
         }
         this.m_time = 0;
         this.m_bitmap = BitmapResourceManager.Instance().GetResource(this.m_particleData.bitmaps[Utils.RandomInt(0,this.m_particleData.bitmaps.length - 1)]).GetBitmapData();
         this.m_lifeTime = Utils.Random(this.m_particleData.minLifeTime,this.m_particleData.maxLifeTime);
         this.m_baseScale = Utils.Random(this.m_particleData.minBaseScale,this.m_particleData.maxBaseScale);
      }
      
      override public function Render(param1:BitmapData, param2:Matrix) : void
      {
         var _loc3_:int = int(this.m_particleData.alpha.length);
         var _loc4_:Number;
         var _loc5_:int = _loc4_ = Math.min(this.m_time * (_loc3_ - 1) / this.m_lifeTime,_loc3_ - 0.001);
         var _loc6_:Number = _loc4_ - Math.floor(_loc4_);
         var _loc7_:Number = Utils.Lerp(this.m_particleData.alpha[_loc5_],this.m_particleData.alpha[_loc5_ + 1],_loc6_);
         var _loc8_:Number = this.m_baseScale * Utils.Lerp(this.m_particleData.scale[_loc5_],this.m_particleData.scale[_loc5_ + 1],_loc6_);
         if(this.m_rotation == 0 && _loc7_ == 1 && _loc8_ == 1 && param2.a == 1 && param2.d == 1)
         {
            s_rect.width = this.m_bitmap.width;
            s_rect.height = this.m_bitmap.height;
            s_point.x = this.m_position.x - s_rect.width / 2 + param2.tx;
            s_point.y = this.m_position.y - s_rect.height / 2 + param2.ty;
            param1.copyPixels(this.m_bitmap,s_rect,s_point);
         }
         else
         {
            s_colorTransform.alphaMultiplier = _loc7_;
            s_matrix.identity();
            s_matrix.translate(-this.m_bitmap.width / 2,-this.m_bitmap.height / 2);
            s_matrix.scale(_loc8_,_loc8_);
            s_matrix.rotate(this.m_rotation);
            s_matrix.translate(this.m_position.x,this.m_position.y);
            s_matrix.concat(param2);
            param1.draw(this.m_bitmap,s_matrix,s_colorTransform,this.m_particleData.blendMode,null,true);
         }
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
            Utils.AdvancePoint(this.m_speed,new Point(0,0),this.m_particleData.friction * param1);
         }
         if(!this.m_particleData.rotateForward)
         {
            this.m_rotation += this.m_spin * param1;
         }
         else
         {
            this.m_rotation = Math.atan2(this.m_speed.y,this.m_speed.x);
         }
      }
   }
}

