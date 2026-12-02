package
{
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.Security;
   
   public class Kongregate
   {
      
      public static var API:*;
      
      public function Kongregate()
      {
         super();
      }
      
      public static function Init(param1:MovieClip) : void
      {
         var _loc2_:Object = LoaderInfo(param1.loaderInfo).parameters;
         Security.allowDomain("http://www.kongregate.com/flash/API_AS3_Local.swf");
         var _loc4_:URLRequest = new URLRequest("http://www.kongregate.com/flash/API_AS3_Local.swf");
         var _loc5_:Loader = new Loader();
         _loc5_.contentLoaderInfo.addEventListener(Event.COMPLETE,LoadComplete,false,0,true);
         _loc5_.load(_loc4_);
         param1.addChild(_loc5_);
      }
      
      private static function LoadComplete(param1:Event) : void
      {
         API = param1.target.content;
         API.services.connect();
      }
   }
}

