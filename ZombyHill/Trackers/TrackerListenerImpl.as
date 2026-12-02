package ZombyHill.Trackers
{
   import FGKit.Tracker.TrackerListener;
   import Playtomic.Log;
   import flash.display.MovieClip;
   
   public class TrackerListenerImpl extends TrackerListener
   {
      
      public function TrackerListenerImpl()
      {
         super();
      }
      
      override public function Init(param1:MovieClip) : void
      {
         MochiBot.track(param1,"4ca2a15e");
         MochiBot.track(param1,"1df7e5c3");
         Log.View(4898,"98ca2d3fff534dbc","75c587973c6a47f79e3f8b50ff2044",param1.root.loaderInfo.loaderURL);
      }
      
      override public function Play() : void
      {
         Log.Play();
      }
      
      override public function LevelAvgCounter(param1:String, param2:String, param3:Number, param4:Boolean) : void
      {
         if(int(param1) < 100)
         {
            Log.LevelAverageMetric(param2,param1,param3);
            if(param4)
            {
               Log.ForceSend();
            }
         }
      }
      
      override public function Counter(param1:String, param2:Boolean) : void
      {
         Log.CustomMetric(param1);
         if(param2)
         {
            Log.ForceSend();
         }
      }
      
      override public function LevelCounter(param1:String, param2:String, param3:Boolean) : void
      {
         if(int(param1) < 100)
         {
            Log.LevelCounterMetric(param2,param1);
            if(param3)
            {
               Log.ForceSend();
            }
         }
      }
      
      override public function ForceSend() : void
      {
         Log.ForceSend();
      }
   }
}

