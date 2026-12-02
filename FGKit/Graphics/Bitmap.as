package FGKit.Graphics
{
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Bitmap
   {
      
      public static var MOD_FLIPY:int = 2;
      
      public static var MOD_FLIPX:int = 1;
      
      private var m_rectangle:Rectangle;
      
      private var m_bitmapData:BitmapData;
      
      public function Bitmap(param1:BitmapData, param2:Rectangle = null, param3:int = 0)
      {
         var _loc5_:Matrix = null;
         super();
         if(param2 == null)
         {
            param2 = new Rectangle(0,0,param1.width,param1.height);
         }
         var _loc4_:BitmapData = new BitmapData(param2.width,param2.height,param1.transparent);
         _loc4_.copyPixels(param1,param2,new Point(0,0));
         if(param3 == 0)
         {
            this.m_bitmapData = _loc4_;
         }
         else
         {
            this.m_bitmapData = new BitmapData(_loc4_.width,_loc4_.height,_loc4_.transparent);
            _loc5_ = new Matrix();
            _loc5_.identity();
            _loc5_.scale((param3 & MOD_FLIPX) == 0 ? 1 : -1,(param3 & MOD_FLIPY) == 0 ? 1 : -1);
            _loc5_.translate((param3 & MOD_FLIPX) == 0 ? 0 : this.m_bitmapData.width,(param3 & MOD_FLIPY) == 0 ? 0 : this.m_bitmapData.height);
            this.m_bitmapData.fillRect(new Rectangle(0,0,this.m_bitmapData.width,this.m_bitmapData.height),0);
            this.m_bitmapData.draw(_loc4_,_loc5_,null,null,null);
         }
         this.m_rectangle = new Rectangle(0,0,this.m_bitmapData.width,this.m_bitmapData.height);
      }
      
      public function GetWidth() : int
      {
         return this.m_bitmapData.width;
      }
      
      public function GetHeight() : int
      {
         return this.m_bitmapData.height;
      }
      
      public function GetBitmapData() : BitmapData
      {
         return this.m_bitmapData;
      }
      
      public function Clone() : BitmapData
      {
         var _loc1_:BitmapData = new BitmapData(this.m_bitmapData.width,this.m_bitmapData.height,this.m_bitmapData.transparent);
         _loc1_.copyPixels(this.m_bitmapData,this.m_rectangle,new Point(0,0));
         return _loc1_;
      }
      
      public function RenderTransformed(param1:BitmapData, param2:Matrix, param3:ColorTransform = null, param4:String = null) : void
      {
         Helper.RenderBitmap(param1,this.m_bitmapData,param2,param3,param4);
      }
   }
}

