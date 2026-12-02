package ZombyHillCommon
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   
   public class PromotionBanner
   {
      
      private static var m_banner:MovieClip;
      
      private static var m_button:MovieClip;
      
      private static var m_loader:Loader = null;
      
      private static var m_failed:Boolean = false;
      
      public function PromotionBanner()
      {
         super();
      }
      
      public static function Load() : void
      {
         m_loader = new Loader();
         m_loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,OnError);
         m_loader.contentLoaderInfo.addEventListener(Event.COMPLETE,OnComplete);
         var _loc1_:Date = new Date();
         var _loc2_:int = _loc1_.month * 3 + _loc1_.date / 11;
         var _loc3_:URLRequest = new URLRequest("http://i.notdoppler.com/php/external/earntodie2012_banner.swf?i=" + _loc2_);
         m_loader.load(_loc3_,null);
      }
      
      private static function OnError(param1:IOErrorEvent) : void
      {
         m_failed = true;
      }
      
      private static function OnComplete(param1:Event) : void
      {
         m_banner = (m_loader.content as MovieClip).GetBanner();
         m_button = (m_loader.content as MovieClip).GetBadge();
      }
      
      public static function IsLoaded() : Boolean
      {
         return m_banner != null;
      }
      
      public static function IsFailed() : Boolean
      {
         return m_failed;
      }
      
      public static function GetBanner() : MovieClip
      {
         return m_banner;
      }
      
      public static function GetButton() : MovieClip
      {
         return m_button;
      }
   }
}

