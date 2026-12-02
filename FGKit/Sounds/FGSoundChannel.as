package FGKit.Sounds
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class FGSoundChannel
   {
      
      private static var s_tempPoint:Point = new Point();
      
      private var m_context:FGSoundContext;
      
      private var m_flashChannel:SoundChannel;
      
      private var m_position:Point;
      
      private var m_baseVolume:Number;
      
      public function FGSoundChannel(param1:FGSound, param2:FGSoundContext, param3:Point, param4:int, param5:Number)
      {
         super();
         this.m_baseVolume = param5;
         this.m_context = param2;
         this.m_position = param3 != null ? param3.clone() : null;
         var _loc6_:SoundTransform = new SoundTransform(this.m_context.GetSoundVolume(param3) * this.m_baseVolume,this.m_context.GetSoundPan(param3));
         this.m_flashChannel = param1.GetInnerSound().play(0,param4,_loc6_);
         if(this.m_flashChannel != null)
         {
            this.m_context.AddSoundChannel(this);
            this.m_flashChannel.addEventListener(Event.SOUND_COMPLETE,this.OnSoundComplete);
         }
      }
      
      public function SetVolume(param1:Number) : void
      {
         this.m_baseVolume = param1;
         if(this.m_flashChannel != null)
         {
            this.UpdateSoundParams();
         }
      }
      
      public function GetVolume() : Number
      {
         return this.m_baseVolume;
      }
      
      public function SetPosition(param1:Point) : void
      {
         if(this.m_position == null)
         {
            this.m_position = new Point();
         }
         this.m_position.x = param1.x;
         this.m_position.y = param1.y;
      }
      
      public function GetPosition() : Point
      {
         return this.m_position;
      }
      
      public function Stop() : void
      {
         if(this.m_flashChannel != null)
         {
            this.m_flashChannel.stop();
            this.OnStopped();
         }
      }
      
      public function IsPlaying() : Boolean
      {
         return this.m_flashChannel != null;
      }
      
      internal function UpdateSoundParams() : void
      {
         var _loc1_:SoundTransform = new SoundTransform(this.m_context.GetSoundVolume(this.m_position) * this.m_baseVolume,this.m_context.GetSoundPan(this.m_position));
         this.m_flashChannel.soundTransform = _loc1_;
      }
      
      private function OnSoundComplete(param1:Event) : void
      {
         this.OnStopped();
      }
      
      private function OnStopped() : void
      {
         this.m_context.RemoveSoundChannel(this);
         this.m_context = null;
         this.m_flashChannel = null;
      }
   }
}

