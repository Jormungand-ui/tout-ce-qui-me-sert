package ZombyHillCommon
{
   import FGKit.Utils;
   
   public class ProgressData
   {
      
      public static const TIME_ATTACK_DAYS:int = 3;
      
      public static const MODE_STORY:int = 0;
      
      public static const MODE_TIME:int = 1;
      
      public var upgrades:UpgradeDesc = new UpgradeDesc();
      
      public var day:int = 0;
      
      public var money:int = 500;
      
      public var daysComplete:int = -1;
      
      public var maxDistanceFt:Number = 0;
      
      public var gameMode:int = 0;
      
      public var hintsShown:Array = [];
      
      public var achievements:Array = [];
      
      public function ProgressData()
      {
         super();
      }
      
      public static function FromObject(param1:Object) : ProgressData
      {
         var _loc3_:* = undefined;
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:ProgressData = new ProgressData();
         _loc2_.day = param1.day;
         _loc2_.money = param1.money;
         _loc2_.daysComplete = param1.daysComplete != null ? int(param1.daysComplete) : -1;
         _loc2_.maxDistanceFt = param1.maxDistanceFt != null ? Number(param1.maxDistanceFt) : 0;
         _loc2_.gameMode = param1.gameMode != null ? int(param1.gameMode) : 0;
         if(param1.hintsShown != null)
         {
            _loc2_.hintsShown = Utils.CloneArray(param1.hintsShown);
         }
         if(param1.achievements != null)
         {
            _loc2_.achievements = Utils.CloneArray(param1.achievements);
         }
         for(_loc3_ in param1.upgrades)
         {
            _loc2_.upgrades[_loc3_] = param1.upgrades[_loc3_];
         }
         return _loc2_;
      }
      
      public function IsGameComplete() : Boolean
      {
         return this.gameMode == MODE_STORY && this.daysComplete != -1 || this.gameMode == MODE_TIME && this.day >= TIME_ATTACK_DAYS;
      }
   }
}

