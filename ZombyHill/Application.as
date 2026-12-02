package ZombyHill
{
   import FGKit.AppStates.StateManager;
   import FGKit.Application;
   import FGKit.CrossFader;
   import FGKit.MainTimer;
   import FGKit.MainWindow;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Resources.ParticleDataResourceManager;
   import FGKit.Tracker.Tracker;
   import FGKit.World.EntityTemplatesManager;
   import Playtomic.Link;
   import ZombyHill.AppStates.CreditsState;
   import ZombyHill.AppStates.GarageState;
   import ZombyHill.AppStates.IntroState;
   import ZombyHill.AppStates.LevelState;
   import ZombyHill.AppStates.MainMenuState;
   import ZombyHill.AppStates.NotDopplerSplashState;
   import ZombyHill.AppStates.OutroState;
   import ZombyHillCommon.Embeds;
   import ZombyHillCommon.Music;
   import ZombyHillCommon.ProgressManager;
   import ZombyHillCommon.Ragdolls;
   import ZombyHillCommon.RegisterClasses;
   import ZombyHillCommon.Resources;
   import flash.utils.Dictionary;
   import flash.xml.XMLDocument;
   
   public class Application extends FGKit.Application
   {
      
      private var s_stateMusic:Dictionary;
      
      private var m_stateManager:StateManager;
      
      private var m_crossFader:CrossFader;
      
      public function Application(param1:FGKit.MainWindow)
      {
         super(param1);
      }
      
      public static function Instance() : ZombyHill.Application
      {
         return FGKit.Application.Instance() as ZombyHill.Application;
      }
      
      override public function Initialize() : void
      {
         super.Initialize();
         RegisterClasses.Do();
         Resources.Register();
         Ragdolls.Register();
         this.m_crossFader = new CrossFader(4278190080);
         var _loc1_:XMLDocument = new XMLDocument(Embeds.Templates_xml.data.toXMLString());
         EntityTemplatesManager.Instance().Load(_loc1_);
         var _loc2_:XMLDocument = new XMLDocument(Embeds.Particles_xml.data.toXMLString());
         ParticleDataResourceManager.Instance().Load(_loc2_);
         this.m_stateManager = new StateManager();
         this.m_stateManager.AddState("mainmenu",new MainMenuState());
         this.m_stateManager.AddState("level",new LevelState());
         this.m_stateManager.AddState("garage",new GarageState());
         this.m_stateManager.AddState("intro",new IntroState());
         this.m_stateManager.AddState("outro",new OutroState());
         this.m_stateManager.AddState("credits",new CreditsState());
         this.m_stateManager.AddState("splash",new NotDopplerSplashState());
         ProgressManager.Instance().Init(GetMainWindow().root);
         MainTimer.Instance().UseFixedDt(true);
         Tracker.Play();
         this.m_stateManager.SetCurrentState("splash",null);
      }
      
      public function NotDoppler(param1:String) : void
      {
         Link.Open("http://www.notdoppler.com/?ref=earntodie",param1,param1);
      }
      
      public function ChangeState(param1:String, param2:ObjectWithProperties) : void
      {
         var name:String = param1;
         var params:ObjectWithProperties = param2;
         if(!this.m_crossFader.IsCrossFading())
         {
            if(this.s_stateMusic == null)
            {
               this.s_stateMusic = new Dictionary();
               this.s_stateMusic["mainmenu"] = "game";
               this.s_stateMusic["level"] = "game";
               this.s_stateMusic["garage"] = "menu";
               this.s_stateMusic["intro"] = "wind";
               this.s_stateMusic["outro"] = "heli";
            }
            if(Music.Instance().GetCurrentDesiredSound() != this.s_stateMusic[name])
            {
               Music.Instance().Play("");
            }
            this.m_crossFader.CrossFade(0.6,function():void
            {
               m_stateManager.SetCurrentState(name,params);
               Music.Instance().Play(s_stateMusic[name]);
            });
         }
      }
      
      public function GetStateManager() : StateManager
      {
         return this.m_stateManager;
      }
      
      override public function GetAppName() : String
      {
         return "ZombyHill";
      }
      
      override public function GetAppVersion() : String
      {
         return "1.0";
      }
   }
}

