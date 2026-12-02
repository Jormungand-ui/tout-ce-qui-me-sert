package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.MainWindow;
   import FGKit.Properties.ObjectWithProperties;
   import ZombyHill.Application;
   import ZombyHill.Objects.NotDopplerIntro;
   import ZombyHillCommon.NotDoppler;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class NotDopplerSplashState extends AppState
   {
      
      private var m_gui:NotDopplerIntro;
      
      public function NotDopplerSplashState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         this.m_gui = new NotDopplerIntro();
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         _loc2_.addChild(this.m_gui);
         this.m_gui.buttonMode = true;
         this.m_gui.addEventListener(Event.ENTER_FRAME,this.OnEnterFrame,false,0,true);
         this.m_gui.stage.addEventListener(MouseEvent.CLICK,this.OnLogoClick,false,0,true);
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         if(this.m_gui.currentFrame >= this.m_gui.totalFrames - 1)
         {
            this.m_gui.stop();
            Application.Instance().ChangeState("mainmenu",null);
         }
      }
      
      private function OnLogoClick(param1:Event) : void
      {
         if(this.m_gui.currentFrame > 1)
         {
            NotDoppler.Click("splash");
         }
      }
      
      override public function OnLeave() : void
      {
         this.m_gui.stop();
         this.m_gui.removeEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
         this.m_gui.stage.removeEventListener(MouseEvent.CLICK,this.OnLogoClick);
         this.m_gui.parent.removeChild(this.m_gui);
         this.m_gui = null;
      }
   }
}

