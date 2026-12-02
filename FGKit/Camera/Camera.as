package FGKit.Camera
{
   import FGKit.World.Parallax;
   import FGKit.World.World;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Camera
   {
      
      private static var s_tempRect:Rectangle = new Rectangle();
      
      private static var tempPoint1:Point = new Point();
      
      private static var tempPoint2:Point = new Point();
      
      private var m_position:Point;
      
      private var m_scale:Point;
      
      private var m_screenShift:Point;
      
      protected var m_width:int;
      
      protected var m_height:int;
      
      public function Camera(param1:int, param2:int)
      {
         super();
         this.m_scale = new Point(1,1);
         this.m_screenShift = new Point(param1 / 2,param2 / 2);
         this.m_position = this.m_screenShift.clone();
         this.m_width = param1;
         this.m_height = param2;
      }
      
      public function SetPositionXY(param1:Number, param2:Number) : void
      {
         this.m_position.x = param1;
         this.m_position.y = param2;
      }
      
      public function SetPosition(param1:Point) : void
      {
         this.m_position.x = param1.x;
         this.m_position.y = param1.y;
      }
      
      public function GetWidth() : int
      {
         return this.m_width;
      }
      
      public function SetScreenShift(param1:Point) : void
      {
         this.m_screenShift = param1;
      }
      
      public function GetScreenShift() : Point
      {
         return this.m_screenShift;
      }
      
      public function GetHeight() : int
      {
         return this.m_height;
      }
      
      public function SetWidth(param1:int) : void
      {
         this.m_width = param1;
         this.m_screenShift.x = param1 / 2;
      }
      
      public function SetHeight(param1:int) : void
      {
         this.m_height = param1;
         this.m_screenShift.y = param1 / 2;
      }
      
      public function SetScale(param1:Number, param2:Number) : void
      {
         this.m_scale.x = param1;
         this.m_scale.y = param2;
      }
      
      public function GetPosition() : Point
      {
         return this.m_position;
      }
      
      public function GetScale() : Point
      {
         return this.m_scale;
      }
      
      public function RectScreenToWorld(param1:Rectangle, param2:Rectangle, param3:Point) : void
      {
         this.PointScreenToWorld(param1.topLeft,tempPoint1,param3);
         this.PointScreenToWorld(param1.bottomRight,tempPoint2,param3);
         param2.left = tempPoint1.x;
         param2.top = tempPoint1.y;
         param2.right = tempPoint2.x;
         param2.bottom = tempPoint2.y;
      }
      
      public function RectWorldToScreen(param1:Rectangle, param2:Rectangle, param3:Point) : void
      {
         this.PointWorldToScreen(param1.topLeft,tempPoint1,param3);
         this.PointWorldToScreen(param1.bottomRight,tempPoint2,param3);
         param2.left = tempPoint1.x;
         param2.top = tempPoint1.y;
         param2.right = tempPoint2.x;
         param2.bottom = tempPoint2.y;
      }
      
      public function PointScreenToWorld(param1:Point, param2:Point, param3:Point) : void
      {
         param2.x = (param1.x - this.m_screenShift.x) / this.m_scale.x + this.m_position.x * param3.x;
         param2.y = (param1.y - this.m_screenShift.y) / this.m_scale.y + this.m_position.y * param3.y;
      }
      
      public function PointWorldToScreen(param1:Point, param2:Point, param3:Point) : void
      {
         param2.x = (param1.x - this.m_position.x * param3.x) * this.m_scale.x + this.m_screenShift.x;
         param2.y = (param1.y - this.m_position.y * param3.y) * this.m_scale.y + this.m_screenShift.y;
      }
      
      public function GetViewMatrix(param1:Point) : Matrix
      {
         var _loc2_:Matrix = new Matrix();
         _loc2_.a = this.m_scale.x;
         _loc2_.d = this.m_scale.y;
         _loc2_.tx = -this.m_position.x * param1.x * this.m_scale.x + this.m_screenShift.x;
         _loc2_.ty = -this.m_position.y * param1.y * this.m_scale.y + this.m_screenShift.y;
         return _loc2_;
      }
      
      public function GetInvViewMatrix(param1:Point) : Matrix
      {
         var _loc2_:Matrix = this.GetViewMatrix(param1);
         _loc2_.invert();
         return _loc2_;
      }
      
      public function GetVisibleEntitiesUnderPoint(param1:World, param2:Point) : Array
      {
         var _loc3_:Rectangle = new Rectangle(param2.x,param2.y,0,0);
         return this.GetVisibleEntities(param1,_loc3_);
      }
      
      public function GetVisibleEntities(param1:World, param2:Rectangle = null) : Array
      {
         var _loc5_:Parallax = null;
         if(param2 == null)
         {
            param2 = new Rectangle(0,0,this.m_width,this.m_height);
         }
         var _loc3_:Array = new Array();
         var _loc4_:int = int.MIN_VALUE;
         for each(_loc5_ in param1.GetParallaxes())
         {
            this.RectScreenToWorld(param2,s_tempRect,_loc5_.Scale);
            _loc3_ = _loc3_.concat(param1.GetEntitiesInRect(s_tempRect,_loc4_,_loc5_.MaxLayer));
            _loc4_ = _loc5_.MaxLayer + 1;
         }
         return _loc3_;
      }
   }
}

