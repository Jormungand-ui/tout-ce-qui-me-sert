package ZombyHillCommon
{
   import ZombyHill.Objects.Ios;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class AppStoreWindow
   {
      
      private var m_gui:MovieClip;
      
      private var m_shape:MovieClip;
      
      public function AppStoreWindow()
      {
         super();
      }
      
      public function Show(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Shape = new Shape();
         _loc2_.graphics.beginFill(0,0.5);
         _loc2_.graphics.drawRect(0,0,param1.root.width,param1.root.height);
         _loc2_.graphics.endFill();
         this.m_shape = new MovieClip();
         this.m_shape.addChild(_loc2_);
         if(PromotionBanner.IsLoaded())
         {
            this.m_gui = PromotionBanner.GetBanner();
            this.m_gui.x = param1.stage.stageWidth / 2;
            this.m_gui.y = param1.stage.stageHeight / 2;
            this.m_gui.back.addEventListener(MouseEvent.CLICK,this.OnCrossClicked,false,0,false);
         }
         else
         {
            this.m_gui = new Ios();
            this.m_gui.iphone.addEventListener(MouseEvent.CLICK,this.OniPhoneClicked,false,0,true);
            this.m_gui.ipad.addEventListener(MouseEvent.CLICK,this.OniPadClicked,false,0,true);
            this.m_gui.bt_closed.addEventListener(MouseEvent.CLICK,this.OnCrossClicked,false,0,false);
         }
         param1.addChild(this.m_shape);
         param1.addChild(this.m_gui);
      }
      
      private function OnCrossClicked(param1:MouseEvent) : void
      {
         this.Hide();
      }
      
      private function OniPhoneClicked(param1:MouseEvent) : void
      {
         MochiBot.track(this.m_gui.root as Sprite,"88b7d2fc");
         if(NotDoppler.IsUse4399Branding())
         {
            navigateToURL(new URLRequest("http://itunes.apple.com/cn/app/earn-to-die/id554937499?mt=8"));
         }
         else
         {
            navigateToURL(new URLRequest("http://itunes.apple.com/us/app/earn-to-die/id554937499?mt=8"));
         }
      }
      
      private function OniPadClicked(param1:MouseEvent) : void
      {
         MochiBot.track(this.m_gui.root as Sprite,"67ae17e5");
         if(NotDoppler.IsUse4399Branding())
         {
            navigateToURL(new URLRequest("http://itunes.apple.com/cn/app/earn-to-die-hd/id554941343?mt=8"));
         }
         else
         {
            navigateToURL(new URLRequest("http://itunes.apple.com/us/app/earn-to-die-hd/id554941343?mt=8"));
         }
      }
      
      private function Hide() : void
      {
         if(this.m_gui is Ios)
         {
            this.m_gui.bt_closed.removeEventListener(MouseEvent.CLICK,this.OnCrossClicked,false);
         }
         else
         {
            this.m_gui.back.removeEventListener(MouseEvent.CLICK,this.OnCrossClicked,false);
         }
         this.m_gui.parent.removeChild(this.m_gui);
         this.m_gui = null;
         this.m_shape.parent.removeChild(this.m_shape);
         this.m_shape = null;
      }
   }
}

