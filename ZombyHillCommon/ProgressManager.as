package ZombyHillCommon
{
   import flash.display.DisplayObject;
   import flash.display.LoaderInfo;
   import flash.events.EventDispatcher;
   import flash.net.SharedObject;
   
   public class ProgressManager extends EventDispatcher
   {
      
      private static var m_instance:ProgressManager = new ProgressManager();
      
      private var m_currentSlot:int = 0;
      
      private var m_slots:Array;
      
      private var m_gameComplete:Boolean = false;
      
      private var m_appStoreChecksDone:int = 0;
      
      private var m_nextAppStoreReminder:int = 10;
      
      public function ProgressManager()
      {
         super();
      }
      
      public static function Instance() : ProgressManager
      {
         return m_instance;
      }
      
      private function GetMagic() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.m_slots.length)
         {
            if(this.m_slots[_loc2_] != null)
            {
               _loc1_ += 1569552 + this.m_slots[_loc2_].day + this.m_slots[_loc2_].money * 2 + this.m_slots[_loc2_].upgrades.Chasis * 33 + this.m_slots[_loc2_].upgrades.Boost * 41 + this.m_slots[_loc2_].upgrades.Bullets * 56 + this.m_slots[_loc2_].upgrades.Engine * 64 + this.m_slots[_loc2_].upgrades.Fuel * 74 + this.m_slots[_loc2_].upgrades.Transmission * 87 + this.m_slots[_loc2_].upgrades.Weapon * 98 + this.m_slots[_loc2_].upgrades.Wheels * 100;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function Reset() : void
      {
         this.m_slots = [];
         this.m_appStoreChecksDone = 0;
         this.m_nextAppStoreReminder = 10;
         this.m_gameComplete = false;
      }
      
      public function Init(param1:DisplayObject) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = LoaderInfo(param1.loaderInfo).parameters;
         var _loc3_:SharedObject = SharedObject.getLocal("GameProgress");
         if(_loc3_.size > 0 && _loc3_.data.d is Array)
         {
            this.m_slots = [];
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               this.m_slots.push(ProgressData.FromObject(_loc3_.data.d[_loc4_]));
               _loc4_++;
            }
            if(this.GetMagic() != _loc3_.data.magic)
            {
               this.Reset();
            }
            this.m_gameComplete = Boolean(_loc3_.data.cpt);
            if(_loc3_.data.acf != null)
            {
               this.m_appStoreChecksDone = _loc3_.data.acf;
            }
            if(_loc3_.data.nar != null)
            {
               this.m_nextAppStoreReminder = _loc3_.data.nar;
            }
         }
         else
         {
            this.Reset();
         }
      }
      
      public function StartNewGameAtSlot(param1:int) : void
      {
         this.m_currentSlot = param1;
         this.m_slots[this.m_currentSlot] = new ProgressData();
      }
      
      public function ContinueGameAtSlot(param1:int) : void
      {
         this.m_currentSlot = param1;
      }
      
      public function SlotProgress(param1:int) : ProgressData
      {
         return this.m_slots[param1];
      }
      
      public function Progress() : ProgressData
      {
         return this.m_slots[this.m_currentSlot];
      }
      
      public function IsGameComplete() : Boolean
      {
         return this.m_gameComplete;
      }
      
      public function SetGameComplete(param1:Boolean) : void
      {
         this.m_gameComplete = param1;
      }
      
      public function IsAllSlotsEmpty() : Boolean
      {
         var _loc1_:int = 0;
         while(_loc1_ < 3)
         {
            if(this.m_slots[_loc1_] != null && this.m_slots[_loc1_].upgrades.Chasis != -1)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      public function Update() : void
      {
         var _loc1_:SharedObject = SharedObject.getLocal("GameProgress");
         _loc1_.data.d = this.m_slots;
         _loc1_.data.magic = this.GetMagic();
         _loc1_.data.cpt = this.m_gameComplete;
         _loc1_.data.acf = this.m_appStoreChecksDone;
         _loc1_.data.nar = this.m_nextAppStoreReminder;
         _loc1_.flush();
      }
      
      public function CheckShowAppStore() : Boolean
      {
         ++this.m_appStoreChecksDone;
         if(this.m_appStoreChecksDone >= this.m_nextAppStoreReminder)
         {
            this.m_nextAppStoreReminder *= 1.5;
            this.m_appStoreChecksDone = 0;
            this.Update();
            return true;
         }
         return false;
      }
   }
}

