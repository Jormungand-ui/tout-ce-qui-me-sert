package FGKit.Graphics
{
   import FGKit.Temp;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapGraphic extends Graphic
   {
      
      private var m_pivot:Point = new Point(Number.NaN);
      
      private var m_localBounds:Rectangle = new Rectangle(Number.NaN);
      
      public function BitmapGraphic()
      {
         super();
      }
      
      override public function GetWidth() : int
      {
         return this.GetBitmap().GetWidth();
      }
      
      override public function GetHeight() : int
      {
         return this.GetBitmap().GetHeight();
      }
      
      protected function GetBitmap() : Bitmap
      {
         throw new IllegalOperationError("Abstract function called");
      }
      
      protected function OnDimensionsChanged() : void
      {
         this.m_localBounds.x = Number.NaN;
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         Temp.matrix.identity();
         Temp.matrix.translate(-this.m_pivot.x,-this.m_pivot.y);
         Temp.matrix.concat(param2);
         Temp.matrix.concat(param3);
         this.GetBitmap().RenderTransformed(param1,Temp.matrix,null);
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         if(isNaN(this.m_localBounds.x))
         {
            this.m_localBounds.left = -this.GetPivot().x;
            this.m_localBounds.top = -this.GetPivot().y;
            this.m_localBounds.right = this.m_localBounds.left + this.GetWidth();
            this.m_localBounds.bottom = this.m_localBounds.top + this.GetHeight();
         }
         return this.m_localBounds;
      }
      
      public function GetPivot() : Point
      {
         if(isNaN(this.m_pivot.x))
         {
            this.m_pivot.x = this.GetWidth() / 2;
            this.m_pivot.y = this.GetHeight() / 2;
         }
         return this.m_pivot;
      }
      
      public function SetPivot(param1:Point) : void
      {
         this.m_pivot = param1;
      }
   }
}

