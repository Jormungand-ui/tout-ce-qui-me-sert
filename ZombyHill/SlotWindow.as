package ZombyHill
{
   import FGKit.Tracker.Tracker;
   import ZombyHill.Objects.Budget;
   import ZombyHill.Objects.Game_Slot;
   import ZombyHill.Objects.Hint_window_overwrite;
   import ZombyHillCommon.ProgressData;
   import ZombyHillCommon.ProgressManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class SlotWindow
   {
      
      public static const MODE_NEWSTORY:int = 0;
      
      public static const MODE_NEWTIMEATTACK:int = 1;
      
      public static const MODE_CONTINUE:int = 2;
      
      private var m_containter:MovieClip;
      
      private var m_slotWindow:Game_Slot;
      
      private var m_slotWindowMode:int = 0;
      
      public function SlotWindow()
      {
         super();
      }
      
      public function Init(param1:MovieClip) : void
      {
         var _loc3_:ProgressData = null;
         var _loc4_:MovieClip = null;
         var _loc5_:TextField = null;
         var _loc6_:TextField = null;
         var _loc7_:TextField = null;
         var _loc8_:TextField = null;
         var _loc9_:SimpleButton = null;
         var _loc10_:SimpleButton = null;
         var _loc11_:MovieClip = null;
         this.m_containter = param1;
         this.m_slotWindow = new Game_Slot();
         this.m_slotWindow.bt_closed.addEventListener(MouseEvent.CLICK,this.OnSlotWindowCloseClick,false,0,true);
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = ProgressManager.Instance().SlotProgress(_loc2_);
            _loc4_ = this.m_slotWindow.getChildByName("car_" + _loc2_) as MovieClip;
            _loc4_.visible = false;
            _loc5_ = this.m_slotWindow.getChildByName("price_" + _loc2_) as TextField;
            _loc6_ = this.m_slotWindow.getChildByName("race_" + _loc2_) as TextField;
            _loc7_ = this.m_slotWindow.getChildByName("vic_" + _loc2_) as TextField;
            _loc8_ = this.m_slotWindow.getChildByName("game_mode_" + _loc2_) as TextField;
            _loc8_.mouseEnabled = false;
            _loc5_.mouseEnabled = false;
            _loc6_.mouseEnabled = false;
            _loc9_ = this.m_slotWindow.getChildByName("slot_saved_" + _loc2_) as SimpleButton;
            _loc10_ = this.m_slotWindow.getChildByName("slot_emp_" + _loc2_) as SimpleButton;
            if(_loc3_ != null)
            {
               _loc11_ = SlotCarBuilder.BuildCar(_loc3_.upgrades);
               if(_loc11_ != null)
               {
                  this.m_slotWindow.addChild(_loc11_);
                  _loc11_.x += _loc4_.x;
                  _loc11_.y += _loc4_.y;
                  _loc11_.mouseEnabled = false;
                  _loc11_.mouseChildren = false;
               }
               _loc8_.text = _loc3_.gameMode == ProgressData.MODE_STORY ? "Story mode" : "Challenge";
               if(_loc3_.gameMode == ProgressData.MODE_STORY && _loc3_.daysComplete != -1)
               {
                  _loc5_.visible = false;
                  _loc6_.visible = false;
                  _loc7_.htmlText = "Completed<br/>in " + (_loc3_.daysComplete + 1) + " days";
               }
               else if(_loc3_.gameMode == ProgressData.MODE_TIME && _loc3_.day >= ProgressData.TIME_ATTACK_DAYS)
               {
                  _loc5_.visible = false;
                  _loc6_.visible = false;
                  _loc7_.text = "Reached " + int(_loc3_.maxDistanceFt) + " feet";
               }
               else
               {
                  _loc5_.text = "$ " + _loc3_.money;
                  _loc6_.text = "Day " + (_loc3_.day + 1);
                  _loc7_.visible = false;
               }
               _loc9_.visible = true;
               _loc10_.visible = false;
               _loc9_.addEventListener(MouseEvent.CLICK,this.OnSlotClick,false,0,true);
            }
            else
            {
               _loc5_.visible = false;
               _loc6_.visible = false;
               _loc7_.visible = false;
               _loc8_.visible = false;
               _loc9_.visible = false;
               _loc10_.visible = true;
               _loc10_.addEventListener(MouseEvent.CLICK,this.OnSlotClick,false,0,true);
            }
            _loc2_++;
         }
      }
      
      public function Dispose() : void
      {
         this.Hide();
         this.m_slotWindow = null;
      }
      
      public function Show(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         this.Hide();
         this.m_slotWindowMode = param1;
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            (this.m_slotWindow.getChildByName("slot_emp_" + _loc2_) as SimpleButton).enabled = param1 != MODE_CONTINUE;
            _loc3_ = ProgressManager.Instance().SlotProgress(_loc2_) != null && ProgressManager.Instance().SlotProgress(_loc2_).IsGameComplete();
            _loc4_ = false;
            (this.m_slotWindow.getChildByName("slot_saved_" + _loc2_) as SimpleButton).enabled = !_loc4_;
            _loc2_++;
         }
         switch(param1)
         {
            case MODE_NEWSTORY:
               this.m_slotWindow.Select.text = "New Game";
               this.m_slotWindow.game_desc.text = "Choose slot to save your game";
               break;
            case MODE_NEWTIMEATTACK:
               this.m_slotWindow.Select.text = "New Challenge";
               this.m_slotWindow.game_desc.text = "Choose slot to save your challenge";
               break;
            case MODE_CONTINUE:
               this.m_slotWindow.Select.text = "Load Game";
               this.m_slotWindow.game_desc.text = "Choose slot to load";
         }
         this.m_containter.addChild(this.m_slotWindow);
      }
      
      public function Hide() : void
      {
         if(this.m_slotWindow.parent != null)
         {
            this.m_slotWindow.parent.removeChild(this.m_slotWindow);
         }
      }
      
      private function OnSlotWindowCloseClick(param1:MouseEvent) : void
      {
         this.Hide();
      }
      
      private function OnSlotClick(param1:MouseEvent) : void
      {
         var slot:int = 0;
         var confirmOverwrite:Hint_window_overwrite = null;
         var e:MouseEvent = param1;
         var slotButton:SimpleButton = e.target as SimpleButton;
         if(!slotButton.enabled)
         {
            return;
         }
         slot = int(slotButton.name.charAt(slotButton.name.length - 1));
         if(this.m_slotWindowMode != MODE_CONTINUE)
         {
            if(ProgressManager.Instance().SlotProgress(slot) == null)
            {
               this.StartNewGame(slot);
            }
            else
            {
               confirmOverwrite = new Hint_window_overwrite();
               this.m_slotWindow.addChild(confirmOverwrite);
               confirmOverwrite.no_btn.addEventListener(MouseEvent.CLICK,function(param1:Event):void
               {
                  confirmOverwrite.parent.removeChild(confirmOverwrite);
               },false,0,false);
               confirmOverwrite.yes_btn.addEventListener(MouseEvent.CLICK,function(param1:Event):void
               {
                  confirmOverwrite.parent.removeChild(confirmOverwrite);
                  StartNewGame(slot);
               },false,0,false);
            }
         }
         else
         {
            this.ContinueGame(slot);
         }
      }
      
      private function StartNewGame(param1:int) : void
      {
         if(this.m_slotWindowMode == MODE_NEWSTORY)
         {
            this.StartNewStory(param1);
         }
         else
         {
            this.StartNewTimeAttack(param1);
         }
      }
      
      private function StartNewStory(param1:int) : void
      {
         Tracker.Counter("NewStory");
         ProgressManager.Instance().StartNewGameAtSlot(param1);
         ProgressManager.Instance().Update();
         Application.Instance().ChangeState("intro",null);
      }
      
      private function StartTimeAttackWithBudget(param1:int, param2:int) : void
      {
         Tracker.Counter("NewChallenge" + param2);
         ProgressManager.Instance().StartNewGameAtSlot(param1);
         var _loc3_:ProgressData = ProgressManager.Instance().Progress();
         _loc3_.gameMode = ProgressData.MODE_TIME;
         switch(param2)
         {
            case 0:
               _loc3_.upgrades.Chasis = 0;
               _loc3_.money = 7000;
               break;
            case 1:
               _loc3_.upgrades.Chasis = 1;
               _loc3_.money = 50000;
               break;
            case 2:
               _loc3_.upgrades.Chasis = 2;
               _loc3_.money = 100000;
         }
         ProgressManager.Instance().Update();
         Application.Instance().ChangeState("garage",null);
      }
      
      private function StartNewTimeAttack(param1:int) : void
      {
         var budget:Budget = null;
         var slot:int = param1;
         budget = new Budget();
         this.m_slotWindow.addChild(budget);
         budget.back.addEventListener(MouseEvent.CLICK,function(param1:Event):void
         {
            budget.parent.removeChild(budget);
            Hide();
         },false,0,false);
         budget.summ01.addEventListener(MouseEvent.CLICK,function(param1:Event):void
         {
            StartTimeAttackWithBudget(slot,0);
         },false,0,false);
         budget.summ02.addEventListener(MouseEvent.CLICK,function(param1:Event):void
         {
            StartTimeAttackWithBudget(slot,1);
         },false,0,false);
         budget.summ03.addEventListener(MouseEvent.CLICK,function(param1:Event):void
         {
            StartTimeAttackWithBudget(slot,2);
         },false,0,false);
      }
      
      private function ContinueGame(param1:int) : void
      {
         Tracker.Counter("LoadGame");
         ProgressManager.Instance().ContinueGameAtSlot(param1);
         ProgressManager.Instance().Update();
         Application.Instance().ChangeState("garage",null);
      }
   }
}

