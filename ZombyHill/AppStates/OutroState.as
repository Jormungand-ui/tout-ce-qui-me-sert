package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.KeyCodes;
   import FGKit.MainWindow;
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Tracker.Tracker;
   import ZombyHill.Application;
   import ZombyHill.Objects.scene__final;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   
   public class OutroState extends AppState
   {
      
      private var m_gui:scene__final;
      
      public function OutroState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         this.m_gui = new scene__final();
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         _loc2_.addChild(this.m_gui);
         this.m_gui.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
         this.m_gui.addEventListener(Event.ENTER_FRAME,this.OnEnterFrame,false,0,true);
         this.m_gui.stage.focus = this.m_gui.stage;
         this.m_gui.skip_btn.addEventListener(MouseEvent.CLICK,this.OnSkipClick,false,0,true);
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         if(this.m_gui.currentFrame == this.m_gui.totalFrames)
         {
            this.Return();
         }
      }
      
      private function Skip() : void
      {
         Tracker.Counter("OutroSkipped");
         this.Return();
      }
      
      private function Return() : void
      {
         this.m_gui.stop();
         var _loc1_:ObjectWithProperties = new ObjectWithProperties();
         _loc1_.AddProperty(BoolProperty.Create("challengeHint",true));
         Application.Instance().ChangeState("mainmenu",_loc1_);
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
         this.m_gui.stop();
         this.m_gui.removeEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
         this.m_gui.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
         this.m_gui.parent.removeChild(this.m_gui);
         this.m_gui = null;
      }
   }
}

