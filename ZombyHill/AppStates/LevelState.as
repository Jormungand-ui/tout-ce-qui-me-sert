package ZombyHill.AppStates
{
   import FGKit.AppStates.AppState;
   import FGKit.MainTimer;
   import FGKit.MainWindow;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Serializers.WorldXmlDeserializer;
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.World;
   import ZombyHill.Application;
   import ZombyHillCommon.ProgressManager;
   import ZombyHillCommon.UpgradeDesc;
   import ZombyHillCommon.ZombyHillGameLogic;
   import flash.geom.Point;
   import flash.xml.XMLDocument;
   
   public class LevelState extends AppState
   {
      
      public static const Level_xml:Class = LevelState_Level_xml;
      
      private var m_gameLogic:ZombyHillGameLogic;
      
      public function LevelState()
      {
         super();
      }
      
      override public function OnEnter(param1:ObjectWithProperties) : void
      {
         var _loc2_:MainWindow = Application.Instance().GetMainWindow();
         var _loc3_:WorldXmlDeserializer = new WorldXmlDeserializer(EntityTemplatesManager.Instance());
         var _loc4_:World = new World(0,0);
         var _loc5_:UpgradeDesc = ProgressManager.Instance().Progress().upgrades;
         var _loc6_:Boolean = _loc5_.Chasis == 2 && _loc5_.Wheels == 2;
         _loc4_.CreatePhysicalWorld(new Point(0,_loc6_ ? 600 : 500));
         _loc3_.DeserializeWorld(new XMLDocument(Level_xml.data),_loc4_);
         this.m_gameLogic = new ZombyHillGameLogic();
         this.m_gameLogic.m_upgradeDesc = _loc5_;
         this.m_gameLogic.m_failHandler = this.OnFail;
         this.m_gameLogic.Initialize(_loc2_,_loc4_,new Point(_loc2_.GetWidth(),_loc2_.GetHeight() - 45));
         MainTimer.Instance().AddHandler(this);
         _loc2_.stage.focus = _loc2_.stage;
      }
      
      private function OnFail() : void
      {
         Application.Instance().ChangeState("garage",null);
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         this.m_gameLogic.Update(param1);
         if(this.m_gameLogic != null)
         {
            this.m_gameLogic.Render();
         }
      }
      
      override public function OnLeave() : void
      {
         MainTimer.Instance().RemoveHandler(this);
         this.m_gameLogic.Destroy();
         this.m_gameLogic = null;
      }
   }
}

