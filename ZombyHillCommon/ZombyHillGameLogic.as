package ZombyHillCommon
{
   import FGKit.Application;
   import FGKit.DefaultGameLogic;
   import FGKit.FPSCounter;
   import FGKit.InputManager;
   import FGKit.KeyCodes;
   import FGKit.Physics.PhysicalBody;
   import FGKit.Properties.ObjectProperty;
   import FGKit.Shapes.ShapeCollider;
   import FGKit.Sounds.FGSoundContext;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class ZombyHillGameLogic extends DefaultGameLogic
   {
      
      public static const STATE_PLAY:int = 0;
      
      public static const STATE_WIN:int = 1;
      
      public static const STATE_FAIL:int = 2;
      
      private const rapidLength:Number = 2;
      
      public var m_levelId:int = 0;
      
      public var m_car:Entity;
      
      public var m_spawner:Entity;
      
      public var m_carBehaviour:CarBehaviour;
      
      public var m_goal:Entity;
      
      private var m_scopers:Array = [];
      
      private var m_activeScopers:Array = [];
      
      private var m_nextScoperToActivate:int = 0;
      
      private var m_failTimer:Number = 0;
      
      public var m_state:int = 0;
      
      public var m_winTimer:Number = 0;
      
      public var m_upgradeDesc:UpgradeDesc;
      
      public var m_failHandler:Function;
      
      private var m_infoBar:TextField;
      
      private var m_showInfoBar:Boolean = false;
      
      private var m_infoUpdateTimer:Number = 0;
      
      private var m_sumTime:Number = 0;
      
      private var m_sumVel:Number = 0;
      
      private var m_firstUpdate:Boolean = true;
      
      private var m_landscapes:Array;
      
      private var m_guiController:GuiController;
      
      public var m_ctrMaxDistance:Number = 0;
      
      public var m_ctrMaxSpeed:Number = 0;
      
      public var m_ctrDuration:Number = 0;
      
      public var m_distanceMoney:int = 0;
      
      public var m_stuntMoney:int = 0;
      
      public var m_isEditor:Boolean;
      
      private var m_soundContext:FGSoundContext;
      
      private var m_stuntManager:StuntManager;
      
      private var m_rapidTimer:Number = 1.7976931348623157e+308;
      
      public function ZombyHillGameLogic()
      {
         super();
      }
      
      override protected function InitGame() : void
      {
         var _loc1_:TextFormat = null;
         this.m_isEditor = Utils.IsAir();
         SetRenderPhysicsDebug(false);
         this.InitCar();
         this.InitLandscapes();
         this.InitScopers();
         this.m_guiController = new GuiController(this);
         this.m_guiController.Init();
         this.m_showInfoBar = m_container.root.loaderInfo.parameters.showInfoBar == "true";
         if(this.m_showInfoBar)
         {
            this.m_infoBar = new TextField();
            this.m_infoBar.width = 300;
            this.m_infoBar.height = 500;
            this.m_infoBar.mouseEnabled = false;
            this.m_infoBar.htmlText = "";
            this.m_infoBar.multiline = true;
            m_container.addChild(this.m_infoBar);
            _loc1_ = new TextFormat("Courier New",12,4294967295);
            this.m_infoBar.defaultTextFormat = _loc1_;
         }
         this.m_soundContext = new FGSoundContext(0.0005,1.3,0.005);
         m_world.SetSoundContext(this.m_soundContext);
         this.m_soundContext.SetEnabled(Sounds.IsEnabled());
         m_world.addEventListener("zb",this.OnZombieBlown,false,0,true);
         m_world.addEventListener("bt",this.OnBreakThrough,false,0,true);
         m_container.stage.addEventListener(Event.DEACTIVATE,this.OnDeactivate,false,0,true);
         this.m_stuntManager = new StuntManager(this);
      }
      
      private function OnZombieBlown(param1:ZombieBlowEvent) : void
      {
         this.m_stuntManager.ZombieBlown(param1.Count);
      }
      
      private function OnBreakThrough(param1:BreakthroughEvent) : void
      {
         this.m_stuntManager.BreakThrough(param1.Count);
      }
      
      private function InitCar() : void
      {
         var _loc2_:Behaviour = null;
         var _loc3_:Point = null;
         var _loc4_:UpgradeDesc = null;
         this.m_car = m_world.FindEntityByName("player");
         this.m_goal = m_world.FindEntityByName("goal");
         if(this.m_car == null)
         {
            this.m_spawner = GetWorld().FindEntityByName("carSpawner");
            if(this.m_spawner != null)
            {
               _loc2_ = this.m_spawner.GetBehaviourAt(0);
               if(this.m_upgradeDesc == null)
               {
                  _loc4_ = new UpgradeDesc();
                  _loc4_.Boost = _loc2_.GetIntPropertyValue("Boost");
                  _loc4_.Chasis = _loc2_.GetIntPropertyValue("Chasis");
                  _loc4_.Engine = _loc2_.GetIntPropertyValue("Engine");
                  _loc4_.Fuel = _loc2_.GetIntPropertyValue("Fuel");
                  _loc4_.Transmission = _loc2_.GetIntPropertyValue("Transmission");
                  _loc4_.Wheels = _loc2_.GetIntPropertyValue("Wheels");
                  _loc4_.Bullets = _loc2_.GetIntPropertyValue("Bullets");
                  _loc4_.Weapon = _loc2_.GetIntPropertyValue("Weapon");
                  this.m_upgradeDesc = _loc4_;
               }
               this.m_car = UpgradeLogic.BuildCar(this.m_upgradeDesc);
               _loc3_ = this.m_spawner.GetPosition().clone();
               if(this.m_upgradeDesc.Chasis == 0)
               {
                  _loc3_.y += 17;
               }
               if(this.m_upgradeDesc.Chasis == 1)
               {
                  _loc3_.y += 8;
               }
               this.m_car.SetPosition(_loc3_);
               this.m_car.SetRotation(this.m_spawner.GetRotation());
               this.m_car.SetName("player");
               m_world.AddEntity(this.m_car);
            }
         }
         this.m_carBehaviour = this.m_car.GetBehaviourByClass(CarBehaviour) as CarBehaviour;
         m_world.AddProperty(ObjectProperty.Create("car",this.m_car));
         var _loc1_:int = 0;
         switch(this.m_upgradeDesc.Chasis)
         {
            case 0:
               _loc1_ = 0;
               break;
            case 1:
               _loc1_ = 1;
               break;
            case 2:
               _loc1_ = 1;
         }
         m_world.AddProperty(ObjectProperty.Create("frontWheel",this.m_carBehaviour.GetWheels()[_loc1_]));
      }
      
      private function InitLandscapes() : void
      {
         var _loc1_:Entity = null;
         var _loc2_:LandscapeGraphic = null;
         this.m_landscapes = [];
         for each(_loc1_ in m_world.GetEntities())
         {
            _loc2_ = _loc1_.GetGraphic() as LandscapeGraphic;
            if(_loc2_ != null)
            {
               _loc2_.RenderControlPoints = false;
               this.m_landscapes.push(_loc1_);
            }
         }
      }
      
      private function ScoperSorter(param1:Entity, param2:Entity) : int
      {
         return param1.GetWorldBounds().x - param2.GetWorldBounds().x;
      }
      
      private function InitScopers() : void
      {
         var _loc1_:Entity = null;
         var _loc2_:Entity = null;
         var _loc3_:Behaviour = null;
         for each(_loc1_ in m_world.GetEntities())
         {
            if(this.m_upgradeDesc.Chasis == 2 && this.m_upgradeDesc.Wheels == 2 && !_loc1_.IsVisible())
            {
               if(_loc1_.GetTemplate().GetFriendlyName().indexOf("stone_BIG") == 0)
               {
                  _loc1_.SetY(_loc1_.GetY() + 5);
               }
               else if(_loc1_.GetTemplate().GetFriendlyName().indexOf("stone") == 0)
               {
                  _loc1_.SetY(_loc1_.GetY() + 2);
               }
            }
            if(_loc1_.GetBehaviourByClass(ScoperBehaviour) != null)
            {
               this.m_scopers.push(_loc1_);
            }
         }
         this.m_scopers.sort(this.ScoperSorter);
         for each(_loc2_ in m_world.GetEntities())
         {
            _loc3_ = _loc2_.GetBehaviourByClass(GlideBehaviour);
            if(_loc3_ != null)
            {
               _loc3_.SetObjectPropertyValue("logic",this);
            }
         }
      }
      
      override protected function InitCameraController() : void
      {
         var _loc1_:Entity = m_world.FindEntityByName("player");
         if(_loc1_ != null)
         {
            m_cameraController = new ZombyHillCameraController(m_camera,_loc1_,this,m_world.FindEntityByName("helicopter"));
         }
      }
      
      override protected function InitKeyboardInput() : void
      {
         super.InitKeyboardInput();
         var _loc1_:InputManager = m_world.GetInputManager();
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_UP,KeyCodes.VK_UP);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_DOWN,KeyCodes.VK_DOWN);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_LEFT,KeyCodes.VK_LEFT);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_RIGHT,KeyCodes.VK_RIGHT);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_FIRE,KeyCodes.VK_X);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_FIRE,KeyCodes.VK_CONTROL);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_UP,KeyCodes.VK_W);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_DOWN,KeyCodes.VK_S);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_LEFT,KeyCodes.VK_A);
         _loc1_.RegisterKeyboardAction(InputManager.ACTION_RIGHT,KeyCodes.VK_D);
      }
      
      private function OnDeactivate(param1:Event) : void
      {
         if(this.m_state == STATE_PLAY && !this.m_guiController.IsPaused())
         {
            this.m_guiController.TogglePause();
         }
      }
      
      override protected function DestroyGame() : void
      {
         m_container.stage.removeEventListener(Event.DEACTIVATE,this.OnDeactivate);
         this.m_guiController.Dispose();
         this.m_guiController = null;
         m_cameraController = null;
         this.m_soundContext.StopAll();
         this.m_soundContext = null;
         this.m_stuntManager = null;
         if(this.m_showInfoBar)
         {
            m_container.removeChild(this.m_infoBar);
            this.m_infoBar = null;
         }
      }
      
      override protected function OnKeyDown(param1:KeyboardEvent) : void
      {
         if(!this.m_isEditor)
         {
            if(param1.keyCode == KeyCodes.VK_ESCAPE)
            {
               if(this.m_guiController.IsShowingHint())
               {
                  this.m_guiController.ShowNextHint();
               }
               else if(this.m_state == STATE_PLAY)
               {
                  this.m_guiController.TogglePause();
               }
            }
            if(param1.keyCode == KeyCodes.VK_SPACE || param1.keyCode == KeyCodes.VK_ENTER)
            {
               if(this.m_guiController.IsShowingHint())
               {
                  this.m_guiController.ShowNextHint();
               }
               else if(this.m_guiController.IsSuccessScreenShown())
               {
                  if(this.m_guiController.IsTimeAttackComplete())
                  {
                     Application.Instance()["ChangeState"]("mainmenu",null);
                  }
                  else
                  {
                     Application.Instance()["ChangeState"]("garage",null);
                  }
               }
            }
         }
      }
      
      override protected function OnMouseDown(param1:MouseEvent) : void
      {
      }
      
      override protected function OnMouseUp(param1:MouseEvent) : void
      {
      }
      
      private function CheckFail(param1:Number) : Boolean
      {
         var _loc2_:Point = this.m_carBehaviour.GetBody().GetVelocity();
         if(_loc2_.x < 0 || _loc2_.x < 30 && Math.abs(_loc2_.y) < 100)
         {
            this.m_failTimer += param1;
            if(this.m_failTimer > 2 || this.m_carBehaviour.IsOutOfFuelAndBoost() && this.m_failTimer > 1.5)
            {
               return true;
            }
         }
         else
         {
            this.m_failTimer = Utils.AdvanceNumber(this.m_failTimer,0,param1);
         }
         return false;
      }
      
      private function Fail() : void
      {
         var _loc3_:String = null;
         this.m_carBehaviour.BlockWheels();
         this.m_state = STATE_FAIL;
         var _loc1_:Number = this.m_ctrMaxDistance * 0.001;
         this.m_distanceMoney = _loc1_ * _loc1_ * _loc1_ * 4;
         this.m_guiController.ShowSuccessScreen();
         var _loc2_:ProgressData = ProgressManager.Instance().Progress();
         ++_loc2_.day;
         _loc2_.money += this.m_distanceMoney + this.m_stuntMoney;
         _loc2_.maxDistanceFt = Math.max(this.DistanceToFeet(this.GetReachedDistance()),_loc2_.maxDistanceFt);
         for each(_loc3_ in this.m_stuntManager.GetGotAchievements())
         {
            _loc2_.achievements.push(_loc3_);
         }
         ProgressManager.Instance().Update();
         if(_loc2_.gameMode == ProgressData.MODE_STORY)
         {
            Tracker.LevelAvgCounter((_loc2_.day + 1).toString(),"Distance",int(this.DistanceToFeet(this.GetReachedDistance())));
         }
      }
      
      private function CheckWin() : Boolean
      {
         return this.m_goal != null && this.m_car.GetX() >= this.m_goal.GetX();
      }
      
      private function Win() : void
      {
         this.m_carBehaviour.Brake();
         var _loc1_:ProgressData = ProgressManager.Instance().Progress();
         ProgressManager.Instance().SetGameComplete(true);
         if(_loc1_.daysComplete == -1)
         {
            _loc1_.daysComplete = _loc1_.day;
            ++_loc1_.day;
            _loc1_.money += 500000;
            ProgressManager.Instance().Update();
            this.m_guiController.ShowWinText();
            if(Kongregate.API != null)
            {
               Kongregate.API.stats.submit("storyComplete",_loc1_.daysComplete + 1);
            }
            this.m_state = STATE_WIN;
            Tracker.Counter("GoalReached");
            Tracker.LevelCounter((_loc1_.day + 1).toString(),"GoalReachedDay");
         }
      }
      
      public function GetTotalDistance() : Number
      {
         return this.m_goal.GetX() - this.m_spawner.GetX();
      }
      
      public function GetReachedDistance() : Number
      {
         return this.m_ctrMaxDistance - this.m_spawner.GetX();
      }
      
      public function GetCurrentDistance() : Number
      {
         return this.m_car.GetX() - this.m_spawner.GetX();
      }
      
      public function DistanceToFeet(param1:Number) : Number
      {
         return param1 * 3127 / this.GetTotalDistance();
      }
      
      override protected function UpdateGame(param1:Number) : void
      {
         var _loc3_:Point = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:PhysicalBody = null;
         var _loc7_:Number = NaN;
         var _loc8_:String = null;
         var _loc9_:Object = null;
         var _loc10_:String = null;
         m_container.stage.focus = m_container.stage;
         if(this.m_showInfoBar)
         {
            this.m_infoUpdateTimer -= param1;
            if(this.m_infoUpdateTimer < 0)
            {
               this.m_infoUpdateTimer += 0.2;
               _loc3_ = this.m_carBehaviour.GetBody().GetVelocity();
               _loc4_ = "";
               _loc4_ = _loc4_ + ("Car position: " + Utils.ExpandString(this.m_car.GetX(),4,6) + " " + Utils.ExpandString(this.m_car.GetY(),4,6) + "<br/>");
               _loc4_ = _loc4_ + ("Car velocity: " + Utils.ExpandString(_loc3_.x,4,6) + " " + Utils.ExpandString(_loc3_.y,4,6) + "<br/>");
               this.m_sumVel = _loc3_.x;
               this.m_sumTime += param1;
               _loc4_ += "Avg velocity: " + Utils.ExpandString(this.m_sumVel / (this.m_sumTime + 0.0001),4,6) + "<br/>";
               _loc5_ = 0;
               while(_loc5_ < this.m_carBehaviour.GetWheels().length)
               {
                  _loc6_ = this.m_carBehaviour.GetWheels()[_loc5_];
                  _loc4_ += "Wheel" + (_loc5_ + 1) + " spin: " + Utils.ExpandString(_loc6_.GetSpin(),4,6) + "<br/>";
                  _loc7_ = this.m_carBehaviour.GetNumberPropertyValue("wheelRadius") * _loc6_.GetSpin() / (_loc6_.GetVelocity().length + 0.001);
                  _loc4_ += "Wheel" + (_loc5_ + 1) + " slip: " + Utils.ExpandString(_loc7_,4,6) + "<br/>";
                  _loc5_++;
               }
               _loc4_ += "Fuel: " + Utils.ExpandString(this.m_carBehaviour.GetFuel(),4,6) + "<br/>";
               _loc4_ = _loc4_ + ("Boost: " + Utils.ExpandString(this.m_carBehaviour.GetBoost(),4,6) + "<br/>");
               _loc4_ = _loc4_ + ("Car mass:" + Utils.ExpandString(this.m_carBehaviour.GetBody().GetMass(),4,6) + "<br/>");
               if(this.m_carBehaviour.GetWheels().length > 0)
               {
                  _loc4_ += "Wheel mass:" + Utils.ExpandString(this.m_carBehaviour.GetWheels()[0].GetMass(),4,6) + "<br/>";
               }
               _loc4_ += "Fail timer:" + Utils.ExpandString(this.m_failTimer,4,6) + "<br/>";
               _loc4_ = _loc4_ + ("FPS: " + FPSCounter.Instance().GetFPS() + "<br/>");
               _loc4_ = _loc4_ + ("Bodies:" + m_world.GetPhysicalWorld().GetBodiesCount() + "<br/>");
               this.m_infoBar.htmlText = _loc4_;
            }
         }
         this.HandleScopers();
         this.UpdateCounters(param1);
         m_world.GetSoundContext().SetListenerPosition(m_camera.GetPosition());
         this.m_guiController.Update(param1);
         var _loc2_:ProgressData = ProgressManager.Instance().Progress();
         if(_loc2_.gameMode == ProgressData.MODE_STORY)
         {
            _loc8_ = this.m_stuntManager.Update(param1,!this.IsInRapid());
            if(_loc8_ != null)
            {
               _loc9_ = this.m_stuntManager.GetAchievementTextAndMoney(_loc8_);
               _loc10_ = _loc9_.text + "!<br/>$" + _loc9_.money;
               this.m_stuntMoney += _loc9_.money;
               this.m_guiController.ShowStuntText(_loc10_);
               this.m_rapidTimer = 0;
            }
         }
         if(_loc2_.gameMode == ProgressData.MODE_STORY)
         {
            if(this.m_state == STATE_PLAY && this.CheckWin())
            {
               this.Win();
            }
         }
         else if(!this.m_carBehaviour.IsWheelsBlocked() && this.CheckWin())
         {
            this.m_carBehaviour.Brake();
         }
         if(this.m_state == STATE_PLAY)
         {
            if(this.CheckFail(param1))
            {
               this.Fail();
            }
         }
         else if(this.m_state == STATE_WIN)
         {
            if(this.m_carBehaviour.GetBody().GetVelocity().length < 10)
            {
               this.m_winTimer += param1;
               if(this.m_winTimer >= 3.5)
               {
                  Application.Instance()["ChangeState"]("outro",null);
               }
            }
         }
      }
      
      private function HandleScopers() : void
      {
         var _loc2_:Entity = null;
         var _loc3_:Entity = null;
         if(this.m_nextScoperToActivate < this.m_scopers.length)
         {
            _loc2_ = this.m_scopers[this.m_nextScoperToActivate];
            if(_loc2_.GetWorldBounds().left < this.m_car.GetX() + 550)
            {
               _loc2_.AcceptMessage(new ActivateScoperMessage(null));
               this.m_car.AcceptMessage(new ActivateScoperMessage(_loc2_));
               ++this.m_nextScoperToActivate;
               this.m_activeScopers.push(_loc2_);
            }
         }
         var _loc1_:* = 0;
         while(_loc1_ < this.m_activeScopers.length)
         {
            _loc3_ = this.m_activeScopers[_loc1_];
            if(_loc3_.GetWorldBounds().right < this.m_car.GetX() - 500)
            {
               _loc3_.AcceptMessage(new DestroyScoperMessage(null));
               this.m_activeScopers.splice(_loc1_,1);
               _loc1_--;
            }
            _loc1_++;
         }
      }
      
      private function IsInRapid() : Boolean
      {
         return this.m_rapidTimer < this.rapidLength;
      }
      
      private function GetRapidFactor(param1:Number) : Number
      {
         if(this.m_rapidTimer < this.rapidLength)
         {
            this.m_rapidTimer = Utils.AdvanceNumber(this.m_rapidTimer,this.rapidLength,param1);
            if(this.m_rapidTimer == this.rapidLength)
            {
               this.m_guiController.HideStuntText();
            }
            if(this.m_rapidTimer < 0.05)
            {
               return 1 + this.m_rapidTimer / 0.05 * (7 - 1);
            }
            if(this.m_rapidTimer > this.rapidLength - 0.4)
            {
               return 1 + (this.rapidLength - this.m_rapidTimer) / 0.4 * (7 - 1);
            }
            return 7;
         }
         return 1;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         if(!this.m_guiController.IsPaused() && !this.m_guiController.IsShowingHint() || this.m_firstUpdate)
         {
            _loc2_ = this.GetRapidFactor(param1);
            if(_loc2_ > 1)
            {
               param1 /= _loc2_;
            }
            m_world.SetPhysicsSteps(Math.max(1,4 / _loc2_));
            super.Update(param1);
            this.m_firstUpdate = false;
         }
      }
      
      private function UpdateCounters(param1:Number) : void
      {
         var _loc2_:Number = this.m_car.GetX();
         if(_loc2_ > this.m_ctrMaxDistance)
         {
            this.m_ctrMaxDistance = _loc2_;
         }
         var _loc3_:Number = this.m_carBehaviour.GetBody().GetVelocity().length;
         if(_loc3_ > this.m_ctrMaxSpeed)
         {
            this.m_ctrMaxSpeed = _loc3_;
         }
         this.m_ctrDuration += param1;
      }
      
      override protected function ClearScreen() : void
      {
      }
      
      override public function Render() : void
      {
         if(!this.m_guiController.IsPaused())
         {
            super.Render();
         }
      }
      
      public function LandscapeRayTrace(param1:Point, param2:Point, param3:Point) : Boolean
      {
         var _loc5_:Entity = null;
         var _loc6_:Rectangle = null;
         var _loc7_:Number = NaN;
         if(param1.x != param2.x)
         {
            throw new IllegalOperationError();
         }
         var _loc4_:Number = Number.MAX_VALUE;
         for each(_loc5_ in this.m_landscapes)
         {
            _loc6_ = _loc5_.GetWorldBounds();
            if(_loc6_.x <= param1.x && _loc6_.right >= param1.x)
            {
               _loc7_ = ShapeCollider.CastRay(_loc5_.GetCollisionAt(0).GetShape(),_loc5_.GetTransform(),param1,param2,null);
               if(_loc7_ < _loc4_)
               {
                  _loc4_ = _loc7_;
               }
            }
         }
         if(_loc4_ <= 1)
         {
            param3.x = param1.x;
            param3.y = param1.y + (param2.y - param1.y) * _loc4_;
            return true;
         }
         return false;
      }
      
      public function GetContainer() : DisplayObjectContainer
      {
         return m_container;
      }
   }
}

