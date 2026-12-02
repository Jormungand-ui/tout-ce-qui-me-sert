package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.KeyCodes;
   import FGKit.MainWindow;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Tracker.Tracker;
   import ZombyHill.Application;
   import ZombyHill.Objects.Intro;
   import ZombyHillCommon.Music;
   import ZombyHillCommon.ProgressManager;
   import flash.display.StageQuality;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class IntroState extends AppState
   {
      
      private var m_gui:Intro;
      
      private var m_stageQuality:String;
      
      public function IntroState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         this.m_gui = new Intro();
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         _loc2_.addChild(this.m_gui);
         this.m_gui.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
         this.m_gui.addEventListener(Event.ENTER_FRAME,this.OnEnterFrame,false,0,true);
         this.m_gui.stage.focus = this.m_gui.stage;
         this.m_gui.skip_btn.addEventListener(MouseEvent.CLICK,this.OnSkipClick,false,0,true);
         this.m_stageQuality = this.m_gui.stage.quality;
         this.m_gui.stage.quality = StageQuality.MEDIUM;
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         if(this.m_gui.currentFrame == 610)
         {
            Music.Instance().Play("menu");
         }
         if(this.m_gui.currentFrame == this.m_gui.totalFrames)
         {
            this.m_gui.stop();
            Application.Instance().ChangeState("garage",null);
         }
      }
      
      private function Skip() : void
      {
         if(ProgressManager.Instance().IsAllSlotsEmpty())
         {
            Tracker.Counter("IntroSkipped");
         }
         else
         {
            Tracker.Counter("IntroReskipped");
         }
         Application.Instance().ChangeState("garage",null);
      }
      
      private function OnKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == KeyCodes.VK_ESCAPE)
         {
            this.Skip();
         }
      }
      
      private function OnSkipClick(param1:MouseEvent) : void
      {
         this.Skip();
      }
      
      override public function OnLeave() : void
      {
         this.m_gui.stage.quality = this.m_stageQuality;
         this.m_gui.stop();
         this.m_gui.removeEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
         this.m_gui.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
         this.m_gui.parent.removeChild(this.m_gui);
         this.m_gui = null;
      }
   }
}

