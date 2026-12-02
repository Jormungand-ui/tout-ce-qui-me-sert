package ZombyHillCommon
{
   import FGKit.Application;
   import FGKit.Utils;
   import flash.display.DisplayObject;
   
   public class NotDoppler
   {
      
      public function NotDoppler()
      {
         super();
      }
      
      public static function Click(param1:String) : void
      {
         Application.Instance()["NotDoppler"](param1);
      }
      
      public static function IsUse4399Branding() : Boolean
      {
         return false;
      }
      
      private static function GetSwfName(param1:DisplayObject) : String
      {
         var _loc2_:String = param1.stage.loaderInfo.url;
         var _loc3_:int = _loc2_.lastIndexOf("/");
         if(_loc3_ != -1)
         {
            _loc2_ = _loc2_.substr(_loc3_ + 1);
         }
         return _loc2_;
      }
      
      public static function IsUseAddictingGamesBranding(param1:DisplayObject) : Boolean
      {
         return Utils.CheckDomains(["addictinggames.com"]) || Utils.IsLocalRun() && GetSwfName(param1).toLowerCase() == "addictinggamestest.swf";
      }
   }
}

