package FGKit.Sounds
{
   import flash.media.Sound;
   
   public class FGSound
   {
      
      private var m_flashSound:Sound;
      
      public function FGSound(param1:Sound)
      {
         super();
         this.m_flashSound = param1;
      }
      
      internal function GetInnerSound() : Sound
      {
         return this.m_flashSound;
      }
   }
}

