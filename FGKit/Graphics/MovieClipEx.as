package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MovieClipEx
   {
      
      private static var m_tempMatrix:Matrix = new Matrix();
      
      private var m_frameBitmaps:Array = [];
      
      private var m_frameShifts:Array = [];
      
      private var m_movieClip:MovieClip;
      
      private var m_localBounds:Rectangle;
      
      public function MovieClipEx(param1:MovieClip)
      {
         super();
         this.m_movieClip = param1;
      }
      
      public function GetRawClip() : MovieClip
      {
         return this.m_movieClip;
      }
      
      public function GetLocalBounds() : Rectangle
      {
         var _loc1_:int = 0;
         var _loc2_:Rectangle = null;
         if(this.m_localBounds == null)
         {
            _loc1_ = 1;
            while(_loc1_ <= this.m_movieClip.totalFrames)
            {
               this.EnsureBitmapExists(_loc1_);
               _loc2_ = this.m_frameBitmaps[_loc1_ - 1].getColorBoundsRect(4294967295,0,false);
               _loc2_.x += this.m_frameShifts[_loc1_ - 1].x;
               _loc2_.y += this.m_frameShifts[_loc1_ - 1].y;
               this.m_localBounds = _loc1_ == 1 ? _loc2_ : this.m_localBounds.union(_loc2_);
               _loc1_++;
            }
         }
         return this.m_localBounds;
      }
      
      private function EnsureBitmapExists(param1:int) : void
      {
         if(this.m_frameBitmaps[param1 - 1] != null)
         {
            return;
         }
         this.m_movieClip.gotoAndStop(param1);
         this.m_frameShifts[param1 - 1] = new Point();
         this.m_frameBitmaps[param1 - 1] = Utils.RenderMCToBitmapData(this.m_movieClip,this.m_frameShifts[param1 - 1]);
      }
      
      public function Render(param1:BitmapData, param2:int, param3:Matrix, param4:Boolean, param5:ColorTransform = null, param6:String = null) : void
      {
         if(param4)
         {
            this.EnsureBitmapExists(param2);
            m_tempMatrix.identity();
            m_tempMatrix.tx = this.m_frameShifts[param2 - 1].x;
            m_tempMatrix.ty = this.m_frameShifts[param2 - 1].y;
            m_tempMatrix.concat(param3);
            Helper.RenderBitmap(param1,this.m_frameBitmaps[param2 - 1],m_tempMatrix,param5,param6);
         }
         else
         {
            this.m_movieClip.gotoAndStop(param2);
            param1.draw(this.m_movieClip,param3,param5,param6,null,true);
         }
      }
   }
}

