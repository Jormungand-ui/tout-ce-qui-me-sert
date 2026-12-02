package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.geom.Point;
   
   public class ParticleData
   {
      
      public var minLifeTime:Number = 1;
      
      public var maxLifeTime:Number = 1;
      
      public var duration:Number = 0;
      
      public var interval:Number = 0.1;
      
      public var speedMinRadius:Number = 0;
      
      public var speedMaxRadius:Number = 0;
      
      public var speedMinAngle:Number = 0;
      
      public var speedMaxAngle:Number = 0;
      
      public var gravity:Point;
      
      public var friction:Number = 0;
      
      public var scale:Array;
      
      public var alpha:Array;
      
      public var minBaseScale:Number = 1;
      
      public var maxBaseScale:Number = 1;
      
      public var bitmaps:Array;
      
      public var blendMode:String;
      
      public var minSpin:Number = 0;
      
      public var maxSpin:Number = 0;
      
      public var rotateForward:Boolean = false;
      
      public var randomAngle:Boolean = false;
      
      public var positionMinRadius:Number = 0;
      
      public var positionMaxRadius:Number = 0;
      
      public var positionMinAngle:Number = 0;
      
      public var positionMaxAngle:Number = 0;
      
      public function ParticleData()
      {
         super();
      }
      
      public function Clone() : ParticleData
      {
         var _loc1_:ParticleData = new ParticleData();
         _loc1_.interval = this.interval;
         _loc1_.duration = this.duration;
         _loc1_.minLifeTime = this.minLifeTime;
         _loc1_.maxLifeTime = this.maxLifeTime;
         _loc1_.speedMinRadius = this.speedMinRadius;
         _loc1_.speedMaxRadius = this.speedMaxRadius;
         _loc1_.speedMinAngle = this.speedMinAngle;
         _loc1_.speedMaxAngle = this.speedMaxAngle;
         _loc1_.gravity = this.gravity.clone();
         _loc1_.friction = this.friction;
         _loc1_.scale = Utils.CloneArray(this.scale);
         _loc1_.alpha = Utils.CloneArray(this.alpha);
         _loc1_.minBaseScale = this.minBaseScale;
         _loc1_.maxBaseScale = this.maxBaseScale;
         _loc1_.bitmaps = Utils.CloneArray(this.bitmaps);
         _loc1_.blendMode = this.blendMode;
         _loc1_.minSpin = this.minSpin;
         _loc1_.maxSpin = this.maxSpin;
         _loc1_.rotateForward = this.rotateForward;
         _loc1_.randomAngle = this.randomAngle;
         _loc1_.positionMinRadius = this.positionMinRadius;
         _loc1_.positionMaxRadius = this.positionMaxRadius;
         _loc1_.positionMinAngle = this.positionMinAngle;
         _loc1_.positionMaxAngle = this.positionMaxAngle;
         return _loc1_;
      }
   }
}

