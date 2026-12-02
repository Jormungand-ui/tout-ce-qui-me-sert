package ZombyHillCommon
{
   import FGKit.Graphics.Helper;
   import FGKit.Graphics.ShapeGraphic;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class LandscapeGraphic extends ShapeGraphic
   {
      
      public var RenderControlPoints:Boolean = true;
      
      public function LandscapeGraphic()
      {
         super();
      }
      
      override protected function BuildSpline(param1:Array, param2:Number, param3:Boolean) : Array
      {
         var _loc4_:Array = super.BuildSpline(param1,param2,false);
         var _loc5_:int = param1.length - 1;
         _loc4_.push(new Point(param1[_loc5_].x,param1[_loc5_].y + 400));
         _loc4_.push(new Point(param1[0].x,param1[0].y + 400));
         return _loc4_;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _loc4_:Matrix = null;
         var _loc5_:Point = null;
         super.Render(param1,param2,param3);
         if(this.RenderControlPoints)
         {
            _loc4_ = Utils.Concat(param2,param3);
            for each(_loc5_ in m_renderPoints)
            {
               Helper.RenderEllipse(param1,_loc4_.transformPoint(_loc5_),new Point(2,2),1996488704,null,1996488704,0,null);
            }
         }
      }
   }
}

