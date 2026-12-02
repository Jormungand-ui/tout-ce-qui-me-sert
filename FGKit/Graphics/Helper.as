package FGKit.Graphics
{
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   
   public class Helper
   {
      
      public static var ColorTrans:ColorTransform = null;
      
      private static var m_matrix:Matrix = new Matrix();
      
      private static var s_tempPoint:Point = new Point();
      
      private static var s_tempRect:Rectangle = new Rectangle();
      
      public static const SPM_DISTORTED:int = 1;
      
      public static const SPM_ALWAYS:int = 2;
      
      public static const SPM_AUTO:int = 3;
      
      public static var SubpixelPrecisionMode:int = SPM_DISTORTED;
      
      public static const SRM_NEVER:int = 1;
      
      public static const SRM_ALWAYS:int = 2;
      
      public static const SRM_DISTORTED:int = 3;
      
      public static var SmoothRenderMode:int = SRM_DISTORTED;
      
      public function Helper()
      {
         super();
      }
      
      public static function RenderBitmap(param1:BitmapData, param2:BitmapData, param3:Matrix, param4:ColorTransform = null, param5:String = null) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         switch(SubpixelPrecisionMode)
         {
            case SPM_ALWAYS:
               _loc7_ = true;
               break;
            case SPM_DISTORTED:
               _loc7_ = param3.a != 1 || param3.b != 0 || param3.c != 0 || param3.d != 1 || param4 != null || param5 != null || ColorTrans != null;
               break;
            case SPM_AUTO:
               _loc7_ = Math.floor(param3.tx) != param3.tx || Math.floor(param3.ty) != param3.ty || param3.a != 1 || param3.b != 0 || param3.c != 0 || param3.d != 1 || param4 != null || param5 != null || ColorTrans != null;
         }
         if(_loc7_)
         {
            switch(SmoothRenderMode)
            {
               case SRM_ALWAYS:
                  _loc8_ = true;
                  break;
               case SRM_DISTORTED:
                  _loc8_ = Math.abs(param3.a) != 1 || param3.b != 0 || param3.c != 0 || Math.abs(param3.d) != 1;
                  break;
               case SRM_NEVER:
                  _loc8_ = false;
            }
            param1.draw(param2,param3,param4 || ColorTrans,param5,null,_loc8_);
         }
         else
         {
            s_tempPoint.x = param3.tx;
            s_tempPoint.y = param3.ty;
            s_tempRect.x = 0;
            s_tempRect.y = 0;
            s_tempRect.width = param2.width;
            s_tempRect.height = param2.height;
            param1.copyPixels(param2,s_tempRect,s_tempPoint,null,null,param1.transparent);
         }
      }
      
      public static function RenderText(param1:BitmapData, param2:String, param3:TextFormat, param4:Number, param5:Number, param6:Number, param7:Number) : void
      {
         var _loc8_:Matrix = new Matrix(1,0,0,1,param4,param5);
         RenderTextEx(param1,param2,param3,_loc8_,param6,param7);
      }
      
      public static function RenderTextEx(param1:BitmapData, param2:String, param3:TextFormat, param4:Matrix, param5:Number, param6:Number) : void
      {
         var _loc7_:TextField = new TextField();
         if(param3 != null)
         {
            _loc7_.defaultTextFormat = param3;
         }
         _loc7_.width = param5;
         _loc7_.height = param6;
         _loc7_.autoSize = TextFieldAutoSize.NONE;
         _loc7_.multiline = true;
         _loc7_.wordWrap = true;
         _loc7_.transform.matrix = new Matrix();
         _loc7_.transform.matrix.scale(5,5);
         _loc7_.text = param2;
         param1.draw(_loc7_,param4);
      }
      
      public static function RenderThumb(param1:BitmapData, param2:Point, param3:int) : void
      {
         s_tempRect.x = param2.x - 2;
         s_tempRect.y = param2.y - 2;
         s_tempRect.width = 5;
         s_tempRect.height = 5;
         Helper.RenderRect(param1,s_tempRect,param3,param3,1);
      }
      
      public static function RenderEllipse(param1:BitmapData, param2:Point, param3:Point, param4:int, param5:BitmapData, param6:int, param7:int, param8:Matrix) : void
      {
         var _loc9_:Shape = new Shape();
         _loc9_.graphics.lineStyle(param7,Utils.GetRGB(param4),Utils.GetAlpha(param4) / 255);
         var _loc10_:int = Utils.GetAlpha(param6);
         if(param5 != null)
         {
            _loc9_.graphics.beginBitmapFill(param5);
         }
         else if(_loc10_ > 0)
         {
            _loc9_.graphics.beginFill(Utils.GetRGB(param6),_loc10_ / 255);
         }
         _loc9_.graphics.drawEllipse(param2.x - param3.x,param2.y - param3.y,param3.x * 2,param3.y * 2);
         if(param5 != null || _loc10_ > 0)
         {
            _loc9_.graphics.endFill();
         }
         param1.draw(_loc9_,param8);
      }
      
      public static function RenderAxisAlignedCross(param1:BitmapData, param2:Point, param3:int, param4:uint, param5:int = 1) : void
      {
         param1.fillRect(new Rectangle(param2.x,param2.y - param3,param5,param3 * 2),param4);
         param1.fillRect(new Rectangle(param2.x - param3,param2.y,param3 * 2,param5),param4);
      }
      
      public static function RenderAxisAlignedFrameRect(param1:BitmapData, param2:Rectangle, param3:uint, param4:int = 1) : void
      {
         param1.fillRect(new Rectangle(param2.x,param2.y,param2.width,param4),param3);
         param1.fillRect(new Rectangle(param2.x,param2.y + param2.height - (param4 - 1),param2.width,param4),param3);
         param1.fillRect(new Rectangle(param2.x,param2.y,param4,param2.height),param3);
         param1.fillRect(new Rectangle(param2.x + param2.width - (param4 - 1),param2.y,param4,param2.height),param3);
      }
      
      public static function RenderRect(param1:BitmapData, param2:Rectangle, param3:int, param4:int, param5:Number, param6:BitmapData = null, param7:Matrix = null) : void
      {
         var _loc8_:Array = [param2.topLeft,new Point(param2.right,param2.top),param2.bottomRight,new Point(param2.left,param2.bottom)];
         RenderPolygon(param1,_loc8_,param3,param4,param5,param6,param7);
      }
      
      public static function RenderPolygon(param1:BitmapData, param2:Array, param3:int, param4:int, param5:Number, param6:BitmapData = null, param7:Matrix = null, param8:Boolean = false, param9:BitmapData = null, param10:Matrix = null) : void
      {
         var _loc14_:int = 0;
         var _loc15_:Point = null;
         var _loc16_:Point = null;
         if(param2.length == 0)
         {
            return;
         }
         var _loc11_:Shape = new Shape();
         var _loc12_:int = Utils.GetAlpha(param4);
         if(param6 != null)
         {
            _loc11_.graphics.beginBitmapFill(param6,param10,true,true);
         }
         else if(_loc12_ > 0)
         {
            _loc11_.graphics.beginFill(Utils.GetRGB(param4),_loc12_ / 255);
         }
         _loc11_.graphics.lineStyle(param5,Utils.GetRGB(param3),Utils.GetAlpha(param3) / 255);
         if(param9 != null)
         {
            _loc11_.graphics.lineBitmapStyle(param9,param7,true,true);
         }
         var _loc13_:Point = param7 != null ? param7.transformPoint(param2[param2.length - 1]) : param2[param2.length - 1];
         _loc11_.graphics.moveTo(_loc13_.x,_loc13_.y);
         if(param8)
         {
            _loc14_ = 0;
            while(_loc14_ < param2.length)
            {
               _loc15_ = param7 != null ? param7.transformPoint(param2[_loc14_]) : param2[_loc14_];
               if(_loc14_ < param2.length - 1)
               {
                  _loc16_ = param7 != null ? param7.transformPoint(param2[_loc14_ + 1]) : param2[_loc14_ + 1];
               }
               else
               {
                  _loc16_ = _loc15_;
               }
               _loc11_.graphics.curveTo(_loc15_.x,_loc15_.y,_loc16_.x,_loc16_.y);
               _loc14_ += 2;
            }
         }
         else
         {
            _loc14_ = 0;
            while(_loc14_ < param2.length)
            {
               _loc15_ = param7 != null ? param7.transformPoint(param2[_loc14_]) : param2[_loc14_];
               _loc11_.graphics.lineTo(_loc15_.x,_loc15_.y);
               _loc14_++;
            }
         }
         if(param6 != null || _loc12_ > 0)
         {
            _loc11_.graphics.endFill();
         }
         param1.draw(_loc11_);
      }
      
      public static function RenderPolyLine(param1:BitmapData, param2:Array, param3:int, param4:Number, param5:Matrix = null, param6:Boolean = false) : void
      {
         var _loc9_:int = 0;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         if(param2.length == 0)
         {
            return;
         }
         var _loc7_:Shape = new Shape();
         _loc7_.graphics.lineStyle(param4,Utils.GetRGB(param3),Utils.GetAlpha(param3) / 255);
         var _loc8_:Point = param5 != null ? param5.transformPoint(param2[_loc9_]) : param2[_loc9_];
         _loc7_.graphics.moveTo(_loc8_.x,_loc8_.y);
         if(param6)
         {
            _loc9_ = 1;
            while(_loc9_ < param2.length)
            {
               _loc10_ = param5 != null ? param5.transformPoint(param2[_loc9_]) : param2[_loc9_];
               if(_loc9_ < param2.length - 1)
               {
                  _loc11_ = param5 != null ? param5.transformPoint(param2[_loc9_ + 1]) : param2[_loc9_ + 1];
               }
               else
               {
                  _loc11_ = _loc10_;
               }
               _loc7_.graphics.curveTo(_loc10_.x,_loc10_.y,_loc11_.x,_loc11_.y);
               _loc9_ += 2;
            }
         }
         else
         {
            _loc9_ = 1;
            while(_loc9_ < param2.length)
            {
               _loc10_ = param5 != null ? param5.transformPoint(param2[_loc9_]) : param2[_loc9_];
               _loc7_.graphics.lineTo(_loc10_.x,_loc10_.y);
               _loc9_++;
            }
         }
         param1.draw(_loc7_);
      }
      
      public static function RenderLine(param1:BitmapData, param2:Point, param3:Point, param4:int, param5:Number = 1, param6:Matrix = null) : void
      {
         RenderPolyLine(param1,[param2,param3],param4,param5,param6);
      }
   }
}

