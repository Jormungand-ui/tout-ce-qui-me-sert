package FGKit.Tracker
{
   import flash.display.MovieClip;
   
   public class Tracker
   {
      
      private static var m_listener:TrackerListener;
      
      public function Tracker()
      {
         super();
      }
      
      public static function SetListener(param1:TrackerListener) : void
      {
         m_listener = param1;
      }
      
      public static function Init(param1:MovieClip) : void
      {
         if(m_listener != null)
         {
            m_listener.Init(param1);
         }
      }
      
      public static function Play() : void
      {
         if(m_listener != null)
         {
            m_listener.Play();
         }
      }
      
      public static function Counter(param1:String, param2:Boolean = true) : void
      {
         if(m_listener != null)
         {
            m_listener.Counter(param1,param2);
         }
      }
      
      public static function LevelCounter(param1:String, param2:String, param3:Boolean = true) : void
      {
         if(m_listener != null)
         {
            m_listener.LevelCounter(param1,param2,param3);
         }
      }
      
      public static function LevelAvgCounter(param1:String, param2:String, param3:Number, param4:Boolean = true) : void
      {
         if(m_listener != null)
         {
            m_listener.LevelAvgCounter(param1,param2,param3,param4);
         }
      }
      
      public function ForceSend() : void
      {
         if(m_listener != null)
         {
            m_listener.ForceSend();
         }
      }
   }
}

