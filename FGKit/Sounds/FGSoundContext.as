package FGKit.Sounds
{
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.media.SoundTransform;
   
   public class FGSoundContext
   {
      
      private static var s_tempPoint:Point = new Point();
      
      private var m_listenerPosition:Point = new Point();
      
      private var m_volume:Number = 1;
      
      private var m_timer:Number = 0;
      
      private var m_stoppingAll:Boolean;
      
      private var m_sounds:Array = [];
      
      private var m_volumeFalloffFactor:Number = 0.002;
      
      private var m_volumeFalloffYScale:Number = 1;
      
      private var m_panFactor:Number = 0.006;
      
      private var m_enabled:Boolean = true;
      
      public function FGSoundContext(param1:Number = 0.002, param2:Number = 1, param3:Number = 0.006)
      {
         super();
         this.m_volumeFalloffFactor = param1;
         this.m_volumeFalloffYScale = param2;
         this.m_panFactor = param3;
      }
      
      public function PlaySound(param1:FGSound, param2:Point = null, param3:int = 1, param4:Number = 1) : FGSoundChannel
      {
         var _loc5_:FGSoundChannel = null;
         if(this.m_enabled)
         {
            _loc5_ = new FGSoundChannel(param1,this,param2,param3,param4);
            if(_loc5_.IsPlaying())
            {
               return _loc5_;
            }
         }
         return null;
      }
      
      public function GetListenerPosition() : Point
      {
         return this.m_listenerPosition;
      }
      
      public function SetListenerPosition(param1:Point) : void
      {
         this.m_listenerPosition.x = param1.x;
         this.m_listenerPosition.y = param1.y;
      }
      
      public function SetVolume(param1:Number) : void
      {
         var _loc2_:FGSoundChannel = null;
         this.m_volume = Math.min(1,param1);
         for each(_loc2_ in this.m_sounds)
         {
            _loc2_.UpdateSoundParams();
         }
      }
      
      public function GetVolume() : Number
      {
         return this.m_volume;
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         this.m_enabled = param1;
         if(!param1)
         {
            this.StopAll();
         }
      }
      
      public function IsEnabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function Update(param1:Number) : void
      {
         var _loc2_:FGSoundChannel = null;
         this.m_timer += param1;
         if(this.m_timer > 0.1)
         {
            this.m_timer = 0;
            for each(_loc2_ in this.m_sounds)
            {
               if(_loc2_.GetPosition() != null)
               {
                  _loc2_.UpdateSoundParams();
               }
            }
         }
      }
      
      public function StopAll() : void
      {
         var _loc1_:FGSoundChannel = null;
         this.m_stoppingAll = true;
         for each(_loc1_ in this.m_sounds)
         {
            _loc1_.Stop();
         }
         this.m_sounds = [];
         this.m_stoppingAll = false;
      }
      
      public function GetActiveChannelsCount() : int
      {
         return this.m_sounds.length;
      }
      
      public function GetSoundTransform(param1:Point, param2:SoundTransform) : void
      {
         param2.volume = this.GetSoundVolume(param1);
         param2.pan = this.GetSoundPan(param1);
      }
      
      public function GetSoundVolume(param1:Point) : Number
      {
         var _loc2_:Number = NaN;
         if(param1 != null)
         {
            s_tempPoint.x = param1.x - this.m_listenerPosition.x;
            s_tempPoint.y = (param1.y - this.m_listenerPosition.y) * this.m_volumeFalloffYScale;
            _loc2_ = s_tempPoint.length;
            return Math.max(1 - _loc2_ * this.m_volumeFalloffFactor,0) * this.m_volume;
         }
         return this.m_volume;
      }
      
      public function GetSoundPan(param1:Point) : Number
      {
         var _loc2_:Number = NaN;
         if(param1 != null)
         {
            _loc2_ = param1.x - this.m_listenerPosition.x;
            return Utils.Clamp(_loc2_ * this.m_panFactor,-1,1);
         }
         return 0;
      }
      
      internal function AddSoundChannel(param1:FGSoundChannel) : void
      {
         this.m_sounds.push(param1);
      }
      
      internal function RemoveSoundChannel(param1:FGSoundChannel) : void
      {
         if(!this.m_stoppingAll)
         {
            Utils.ArrayRemove(this.m_sounds,param1);
         }
      }
   }
}

