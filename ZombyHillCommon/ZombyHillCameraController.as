package ZombyHillCommon
{
   import FGKit.Camera.Camera;
   import FGKit.Camera.CameraController;
   import FGKit.Utils;
   import FGKit.World.Entity;
   import flash.geom.Point;
   
   public class ZombyHillCameraController extends CameraController
   {
      
      private static var m_output:Point = new Point();
      
      private static var m_p1:Point = new Point();
      
      private static var m_p2:Point = new Point();
      
      private var m_entity:Entity;
      
      private var m_logic:ZombyHillGameLogic;
      
      private var m_shift:Number = 0;
      
      private var m_speedY:Number = 0;
      
      private var m_heliFactor:Number = 0;
      
      private var m_heli:Entity;
      
      public function ZombyHillCameraController(param1:Camera, param2:Entity, param3:ZombyHillGameLogic, param4:Entity)
      {
         super(param1);
         this.m_entity = param2;
         this.m_heli = param4;
         this.m_logic = param3;
      }
      
      override public function Update(param1:Number) : void
      {
         m_output.y = this.m_entity.GetY();
         m_p1.x = this.m_entity.GetX();
         m_p1.y = this.m_entity.GetY() - 70;
         m_p2.x = this.m_entity.GetX();
         m_p2.y = this.m_entity.GetY() + 2000;
         this.m_logic.LandscapeRayTrace(m_p1,m_p2,m_output);
         var _loc2_:Number = (m_output.y - this.m_entity.GetY()) * 0.5 - 100;
         if(_loc2_ > 230)
         {
            _loc2_ = 230;
         }
         var _loc3_:Number = Math.abs(_loc2_ - this.m_shift) < 3 ? 0 : (_loc2_ < this.m_shift ? -70 : 70);
         this.m_speedY = Utils.AdvanceNumber(this.m_speedY,_loc3_,70 * param1);
         this.m_shift = Utils.AdvanceNumber(this.m_shift,_loc2_,Math.abs(this.m_speedY * param1));
         if(this.m_logic.m_state == ZombyHillGameLogic.STATE_WIN)
         {
            this.m_heliFactor = Utils.AdvanceNumber(this.m_heliFactor,0.5,param1 * 0.3);
         }
         m_camera.SetPositionXY(Utils.Lerp(this.m_entity.GetX() + 100,this.m_heli.GetX(),this.m_heliFactor),this.m_entity.GetY() + this.m_shift);
      }
   }
}

