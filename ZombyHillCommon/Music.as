package ZombyHillCommon
{
   import FGKit.MainTimer;
   import FGKit.Utils;
   import ZombyHill.Sounds.GameMusic;
   import ZombyHill.Sounds.HeliMusic;
   import ZombyHill.Sounds.MenuMusic;
   import ZombyHill.Sounds.WindMusic;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class Music
   {
      
      private static var m_instance:Music;
      
      private var m_musics:Object = {
         "menu":new MenuMusic(),
         "game":new GameMusic(),
         "wind":new WindMusic(),
         "heli":new HeliMusic()
      };
      
      private var m_desiredSound:Sound = null;
      
      private var m_currentSound:Sound = null;
      
      private var m_currentChannel:SoundChannel = null;
      
      private var m_desiredSoundName:String = null;
      
      private var m_enabled:Boolean = true;
      
      private const m_maxVolume:Number = 0.5;
      
      private var m_volume:Number = 0.5;
      
      public function Music()
      {
         super();
         MainTimer.Instance().AddHandler(this);
      }
      
      public static function Instance() : Music
      {
         if(m_instance == null)
         {
            m_instance = new Music();
         }
         return m_instance;
      }
      
      public function GetCurrentDesiredSound() : String
      {
         return this.m_desiredSoundName;
      }
      
      public function Play(param1:String) : void
      {
         this.m_desiredSoundName = param1;
         this.m_desiredSound = this.m_musics[param1];
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         if(this.IsPlaying())
         {
            if(!this.m_enabled)
            {
               if(this.FadeTo(param1 * 3,0))
               {
                  this.Stop();
               }
            }
            else if(this.m_currentSound != this.m_desiredSound)
            {
               if(this.FadeTo(param1 * 2,0))
               {
                  this.Stop();
               }
            }
            else
            {
               this.FadeTo(param1,this.m_maxVolume);
            }
         }
         else if(this.m_enabled && this.m_desiredSound != null)
         {
            this.PlaySound(this.m_desiredSound);
         }
      }
      
      private function IsPlaying() : Boolean
      {
         return this.m_currentChannel != null;
      }
      
      private function PlaySound(param1:Sound) : void
      {
         this.m_currentSound = param1;
         this.m_currentChannel = this.m_currentSound.play(0,2147483647,new SoundTransform(this.m_maxVolume,0));
         this.m_volume = this.m_maxVolume;
      }
      
      private function Stop() : void
      {
         this.m_currentChannel.stop();
         this.m_currentChannel = null;
         this.m_currentSound = null;
      }
      
      private function FadeTo(param1:Number, param2:Number) : Boolean
      {
         if(this.m_volume != param2)
         {
            this.m_volume = Utils.AdvanceNumber(this.m_volume,param2,param1 * 0.9);
            this.m_currentChannel.soundTransform = new SoundTransform(this.m_volume,0);
            return false;
         }
         return true;
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         this.m_enabled = param1;
      }
      
      public function Toggle() : void
      {
         this.SetEnabled(!this.m_enabled);
      }
      
      public function IsEnabled() : Boolean
      {
         return this.m_enabled;
      }
   }
}

