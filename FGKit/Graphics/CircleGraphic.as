package FGKit.Graphics
{
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CircleGraphic extends Graphic
   {
      
      private static var s_tempMatrix:Matrix = new Matrix();
      
      private var m_localBounds:Rectangle = new Rectangle();
      
      public function CircleGraphic()
      {
         super();
         AddProperty(PointProperty.Create("radius",100,100));
         AddProperty(IntProperty.Create("lineColor",4278190080));
         AddProperty(IntProperty.Create("fillColor",4292730333));
         this.UpdateLocalBounds();
      }
      
      override public function GetWidth() : int
      {
         return GetPointPropertyValue("radius").x * 2;
      }
      
      override public function GetHeight() : int
      {
         return GetPointPropertyValue("radius").y * 2;
      }
      
      private function UpdateLocalBounds() : void
      {
         var _loc1_:Point = GetPointPropertyValue("radius");
         this.m_localBounds.x = -_loc1_.x;
         this.m_localBounds.y = -_loc1_.y;
         this.m_localBounds.width = _loc1_.x * 2;
         this.m_localBounds.height = _loc1_.y * 2;
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         if(param1 == "radius")
         {
            this.UpdateLocalBounds();
            dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         return this.m_localBounds;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _loc4_:Point = GetPointPropertyValue("radius");
         Helper.RenderEllipse(param1,new Point(0,0),new Point(_loc4_.x,_loc4_.y),GetIntPropertyValue("lineColor"),null,GetIntPropertyValue("fillColor"),1,Utils.Concat(param2,param3));
      }
   }
}

