package ZombyHillCommon
{
   import FGKit.World.Entity;
   import flash.utils.Dictionary;
   
   public class StuntManager
   {
      
      private static var m_texts:Dictionary;
      
      private static var m_moneys:Dictionary;
      
      private var m_currentTime:Number = 0;
      
      private var m_lastBlowTime:Number = 0;
      
      private var m_comboLengthA:int = 0;
      
      private var m_comboLengthB:int = 0;
      
      private var m_comboLengthC:int = 0;
      
      private var m_comboLengthD:int = 0;
      
      private var m_gotAchievements:Array = [];
      
      private var m_breakThrough:int = 0;
      
      private var m_carBehaviour:CarBehaviour;
      
      private var m_car:Entity;
      
      private var m_carChasis:int;
      
      private var m_day:int;
      
      public function StuntManager(param1:ZombyHillGameLogic)
      {
         super();
         if(m_texts == null)
         {
            m_texts = new Dictionary();
            m_texts["comboA"] = "Stri<font size=\'24\'>K</font>e";
            m_texts["comboB"] = "Great Stri<font size=\'24\'>K</font>e";
            m_texts["comboC"] = "SuperB Stri<font size=\'24\'>K</font>e";
            m_texts["comboD"] = "Epic Stri<font size=\'24\'>K</font>e";
            m_texts["break1"] = "Breach";
            m_texts["break2"] = "Great Breach";
            m_texts["break3"] = "SuperB Breach";
            m_texts["break4"] = "Epic Breach";
            m_moneys = new Dictionary();
            m_moneys["comboA"] = 50;
            m_moneys["comboB"] = 150;
            m_moneys["comboC"] = 300;
            m_moneys["comboD"] = 1000;
            m_moneys["break1"] = 3000;
            m_moneys["break2"] = 6000;
            m_moneys["break3"] = 30000;
            m_moneys["break4"] = 50000;
         }
         this.m_carBehaviour = param1.m_carBehaviour;
         this.m_carChasis = param1.m_upgradeDesc.Chasis;
         this.m_car = param1.m_car;
         this.m_day = ProgressManager.Instance().Progress().day;
      }
      
      public function BreakThrough(param1:int) : void
      {
         this.m_breakThrough = Math.max(param1,this.m_breakThrough);
      }
      
      public function ZombieBlown(param1:int) : void
      {
         var _loc2_:Number = this.m_carBehaviour.GetBody().GetVelocity().length;
         if((this.m_comboLengthA == 0 && param1 == 2 || this.m_comboLengthA > 0 && this.m_comboLengthA < 3 && param1 == 1) && _loc2_ > 150 && this.m_day > 0)
         {
            ++this.m_comboLengthA;
         }
         if(this.m_car.GetX() > 2000)
         {
            if((this.m_comboLengthB == 0 && param1 == 4 || this.m_comboLengthB > 0 && this.m_comboLengthB < 3 && param1 == 2) && _loc2_ > 200)
            {
               ++this.m_comboLengthB;
            }
            if((this.m_comboLengthC == 0 && param1 == 5 || this.m_comboLengthC > 0 && this.m_comboLengthC < 3 && param1 == 3 && this.m_carChasis >= 1) && _loc2_ > 300)
            {
               ++this.m_comboLengthC;
            }
            if((this.m_comboLengthD == 0 && param1 == 5 && this.m_carChasis >= 1 || this.m_comboLengthD > 0 && this.m_comboLengthD < 3 && param1 == 5 && this.m_carChasis >= 2) && _loc2_ > 400)
            {
               ++this.m_comboLengthD;
            }
         }
         this.m_lastBlowTime = this.m_currentTime;
      }
      
      public function IsNewAchievement(param1:String) : Boolean
      {
         if(this.m_gotAchievements.indexOf(param1) != -1)
         {
            return false;
         }
         var _loc2_:ProgressData = ProgressManager.Instance().Progress();
         return _loc2_.achievements.indexOf(param1) == -1;
      }
      
      public function Update(param1:Number, param2:Boolean) : String
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc3_:int = this.m_breakThrough;
         this.m_breakThrough = 0;
         if(this.m_currentTime > this.m_lastBlowTime + 0.1 || !param2)
         {
            this.m_comboLengthA = 0;
            this.m_comboLengthB = 0;
            this.m_comboLengthC = 0;
            this.m_comboLengthD = 0;
         }
         this.m_currentTime += param1;
         if(param2)
         {
            if(_loc3_ > 0)
            {
               _loc4_ = 1;
               while(_loc4_ <= _loc3_)
               {
                  _loc5_ = "break" + _loc4_;
                  if(this.IsNewAchievement(_loc5_))
                  {
                     this.m_gotAchievements.push(_loc5_);
                     return _loc5_;
                  }
                  _loc4_++;
               }
            }
            if(this.m_comboLengthA > 0)
            {
               _loc6_ = "comboA" + this.m_comboLengthA;
               if(this.IsNewAchievement(_loc6_))
               {
                  this.m_comboLengthA = 0;
                  this.m_gotAchievements.push(_loc6_);
                  return _loc6_;
               }
            }
            if(this.m_comboLengthB > 0)
            {
               _loc6_ = "comboB" + this.m_comboLengthB;
               if(this.IsNewAchievement(_loc6_))
               {
                  this.m_comboLengthB = 0;
                  this.m_gotAchievements.push(_loc6_);
                  return _loc6_;
               }
            }
            if(this.m_comboLengthC > 0)
            {
               _loc6_ = "comboC" + this.m_comboLengthC;
               if(this.IsNewAchievement(_loc6_))
               {
                  this.m_comboLengthC = 0;
                  this.m_gotAchievements.push(_loc6_);
                  return _loc6_;
               }
            }
            if(this.m_comboLengthD > 0)
            {
               _loc6_ = "comboD" + this.m_comboLengthD;
               if(this.IsNewAchievement(_loc6_))
               {
                  this.m_comboLengthD = 0;
                  this.m_gotAchievements.push(_loc6_);
                  return _loc6_;
               }
            }
         }
         return null;
      }
      
      public function GetGotAchievements() : Array
      {
         return this.m_gotAchievements;
      }
      
      public function GetAchievementTextAndMoney(param1:String) : Object
      {
         var _loc2_:int = 0;
         if(param1.substr(0,5) == "combo")
         {
            _loc2_ = int(param1.substr(6));
            param1 = param1.substr(0,6);
         }
         var _loc3_:String = m_texts[param1] || "Unknown stunt";
         var _loc4_:int = int(m_moneys[param1]);
         if(_loc2_ > 1)
         {
            _loc3_ += " x" + _loc2_;
            if(_loc2_ >= 2)
            {
               _loc4_ *= 7;
            }
            if(_loc2_ >= 3)
            {
               _loc4_ *= 7;
            }
            if(_loc2_ >= 4)
            {
               _loc4_ *= 7;
            }
         }
         return {
            "text":_loc3_,
            "money":_loc4_
         };
      }
   }
}

