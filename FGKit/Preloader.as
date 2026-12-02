package FGKit
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   
   public class Preloader extends MovieClip
   {
      
      private var m_startBytes:int = -1;
      
      private var m_currentBytes:int = 0;
      
      private var m_totalBytes:int = 1;
      
      private var m_progressTimer:Number = 0;
      
      private var m_progressDelay:Number = 0;
      
      private var m_downloaded:Boolean = false;
      
      public function Preloader()
      {
         super();
         loaderInfo.addEventListener(ProgressEvent.PROGRESS,this.OnProgress);
         loaderInfo.addEventListener(Event.COMPLETE,this.OnComplete);
         addEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
         stop();
      }
      
      protected function SetDelay(param1:Number) : void
      {
         this.m_progressDelay = param1;
      }
      
      protected function GetProgress() : Number
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = this.m_startBytes == this.m_totalBytes ? 1 : Number(this.m_currentBytes - this.m_startBytes) / (this.m_totalBytes - this.m_startBytes);
         if(this.m_progressDelay > 0)
         {
            _loc2_ = this.m_progressTimer / this.m_progressDelay;
            _loc1_ = Math.min(_loc1_,_loc2_);
         }
         return _loc1_;
      }
      
      protected function OnLoadComplete() : void
      {
      }
      
      protected function OnProgressChanged() : void
      {
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         var _loc2_:Boolean = this.m_progressTimer >= this.m_progressDelay && this.m_downloaded;
         if(_loc2_)
         {
            if(currentFrame == totalFrames)
            {
               loaderInfo.removeEventListener(Event.COMPLETE,this.OnComplete);
               loaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.OnProgress);
               removeEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
               this.OnLoadComplete();
            }
            else
            {
               gotoAndStop(totalFrames);
            }
         }
         else if(this.m_progressDelay > 0)
         {
            this.m_progressTimer += 1 / stage.frameRate;
            this.OnProgressChanged();
         }
      }
      
      private function OnProgress(param1:ProgressEvent) : void
      {
         if(this.m_startBytes == -1)
         {
            this.m_startBytes = param1.bytesLoaded;
            this.m_totalBytes = param1.bytesTotal;
         }
         this.m_currentBytes = param1.bytesLoaded;
         this.OnProgressChanged();
      }
      
      private function OnComplete(param1:Event) : void
      {
         this.m_downloaded = true;
      }
   }
}

