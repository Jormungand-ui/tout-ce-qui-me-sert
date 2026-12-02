package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.Properties.ObjectWithProperties;
   import ZombyHill.Application;
   import ZombyHill.Objects.Credits;
   import flash.events.MouseEvent;
   
   public class CreditsState extends AppState
   {
      
      private var m_gui:Credits;
      
      public function CreditsState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         this.m_gui = new Credits();
         Application.Instance().GetMainWindow().addChild(this.m_gui);
         this.m_gui.backBtn.addEventListener(MouseEvent.CLICK,this.OnBackClick,false,0,true);
      }
      
      private function OnBackClick(param1:MouseEvent) : void
      {
         Application.Instance().ChangeState("mainmenu",null);
      }
      
      override public function OnLeave() : void
      {
         this.m_gui.parent.removeChild(this.m_gui);
         this.m_gui = null;
      }
   }
}

