package ZombyHill
{
   import FGKit.Preloader;
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import Playtomic.Link;
   import ZombyHill.Objects.Preloader;
   import ZombyHill.Trackers.TrackerListenerImpl;
   import ZombyHillCommon.NotDoppler;
   import ZombyHillCommon.PromotionBanner;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="700",height="500",backgroundColor="#808080",frameRate="30")]
   public class Preloader extends FGKit.Preloader
   {
      
      private var m_gui:ZombyHill.Objects.Preloader;
      
      public function Preloader()
      {
         super();
         if(!Utils.CheckDomains(["armorgames.com"]))
         {
            Tracker.SetListener(new TrackerListenerImpl());
            Tracker.Init(this);
         }
         PromotionBanner.Load();
         this.m_gui = new ZombyHill.Objects.Preloader();
         this.m_gui.preloader_bar_current.width = 0;
         addChild(this.m_gui);
         this.m_gui.doppler_logo.addEventListener(MouseEvent.CLICK,this.OnLogoClick,false,0,true);
         this.m_gui.addicting_games.addEventListener(MouseEvent.CLICK,this.OnAddictingClicked,false,0,true);
         this.m_gui.logo_4399.addEventListener(MouseEvent.CLICK,this.On4399Click,false,0,true);
         if(NotDoppler.IsUse4399Branding())
         {
            this.m_gui.doppler_logo.visible = false;
         }
         else
         {
            this.m_gui.logo_4399.visible = false;
         }
         if(!NotDoppler.IsUseAddictingGamesBranding(this))
         {
            this.m_gui.addicting_games.visible = false;
         }
         this.m_gui.play_btn.addEventListener(MouseEvent.CLICK,this.OnPlayClick,false,0,true);
         this.m_gui.play_btn.visible = false;
         if(Utils.CheckDomains(["kongregate.com"]))
         {
            Kongregate.Init(this);
         }
      }
      
      override protected function OnProgressChanged() : void
      {
         this.m_gui.preloader_bar_current.width = GetProgress() * 270;
      }
      
      override protected function OnLoadComplete() : void
      {
         this.m_gui.play_btn.visible = true;
         this.m_gui.bar_frame_1.visible = false;
         this.m_gui.bar_frame_2.visible = false;
         this.m_gui.bar_base.visible = false;
         this.m_gui.preloader_bar_current.visible = false;
      }
      
      private function Startup() : void
      {
         removeChild(this.m_gui);
         var _loc1_:Class = getDefinitionByName("ZombyHill.MainWindow") as Class;
         addChild(new _loc1_() as DisplayObject);
      }
      
      private function OnLogoClick(param1:MouseEvent) : void
      {
         Link.Open("http://www.notdoppler.com/?ref=earntodie","preloader_logo","preloader_logo");
      }
      
      private function On4399Click(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://4399.com"));
      }
      
      private function OnPlayClick(param1:MouseEvent) : void
      {
         this.Startup();
      }
      
      private function OnAddictingClicked(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://www.addictinggames.com"));
      }
   }
}

