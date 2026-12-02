package FGKit
{
   import flash.utils.getTimer;
   
   public class FPSCounter
   {
      
      private static var m_instance:FPSCounter;
      
      private var m_frames:int = 0;
      
      private var m_startTimer:int = 0;
      
      private var m_fps:int = 0;
      
      private var m_time:int = 0;
      
      public function FPSCounter()
      {
         super();
         this.m_startTimer = getTimer();
         MainTimer.Instance().AddHandler(this);
      }
      
      public static function Instance() : FPSCounter
      {
         if(m_instance == null)
         {
            m_instance = new FPSCounter();
         }
         return m_instance;
      }
      
      public function GetFPS() : int
      {
         return this.m_fps;
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         ++this.m_frames;
         if(this.m_frames == 30)
         {
            _loc2_ = getTimer();
            _loc3_ = _loc2_ - this.m_startTimer;
            this.m_fps = _loc3_ > 0 ? int(30000 / _loc3_) : 0;
            this.m_frames = 0;
            this.m_startTimer = _loc2_;
         }
      }
   }
}

