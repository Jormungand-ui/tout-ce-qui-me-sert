package FGKit.Graphics
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.PointArrayProperty;
   import FGKit.Properties.PointProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.BitmapResourceManager;
   import FGKit.Temp;
   import FGKit.Utils;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ShapeGraphic extends Graphic
   {
      
      private static var m_sFillTramsform:Matrix = new Matrix();
      
      private var m_localBounds:Rectangle = new Rectangle();
      
      private var m_bitmapData:BitmapData = null;
      
      protected var m_renderPoints:Array = [];
      
      public function ShapeGraphic()
      {
         super();
         AddProperty(PointArrayProperty.Create("points",[]));
         AddProperty(IntProperty.Create("fillColor",4291611852));
         AddProperty(StringProperty.Create("fillBitmap",""));
         AddProperty(IntProperty.Create("lineColor",4278190080));
         AddProperty(NumberProperty.Create("lineWidth",1));
         AddProperty(BoolProperty.Create("lineOnly",false));
         AddProperty(NumberProperty.Create("splineTreshold",0));
         AddProperty(BoolProperty.Create("cacheAsBitmap",true));
         AddProperty(StringProperty.Create("lineBitmap",""));
         AddProperty(PointProperty.Create("fillShift",0,0));
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      private function Split(param1:Point, param2:Point, param3:Point, param4:Point, param5:Point, param6:Point, param7:Number, param8:Number, param9:Array, param10:Number) : void
      {
         var _loc11_:Point = new Point();
         Utils.GetCatmullRomPoint(param1,param2,param3,param4,param7 + param8,_loc11_);
         var _loc12_:Point = new Point();
         var _loc13_:Point = new Point();
         var _loc14_:Point = new Point();
         Utils.GetCatmullRomPointSlide(param1,param2,param3,param4,param7,_loc12_);
         Utils.GetCatmullRomPointSlide(param1,param2,param3,param4,param7 + param8,_loc13_);
         Utils.GetCatmullRomPointSlide(param1,param2,param3,param4,param7 + param8 * 2,_loc14_);
         var _loc15_:Boolean = Utils.DistanceSq(param2,param3) > 10 && (Utils.Dot(_loc12_,_loc13_) < param10 || Utils.Dot(_loc13_,_loc14_) < param10);
         if(_loc15_)
         {
            this.Split(param1,param2,param3,param4,param5,_loc11_,param7,param8 * 0.5,param9,param10);
            param9.push(_loc11_);
            this.Split(param1,param2,param3,param4,_loc11_,param6,param7 + param8,param8 * 0.5,param9,param10);
         }
      }
      
      protected function BuildSpline(param1:Array, param2:Number, param3:Boolean) : Array
      {
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc4_:Array = [];
         var _loc5_:int = param3 ? int(param1.length) : int(param1.length - 1);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_.push(param1[_loc6_].clone());
            _loc8_ = param1[Utils.NormalizePointIndex(_loc6_ - 1,param1.length,param3)];
            _loc9_ = param1[Utils.NormalizePointIndex(_loc6_,param1.length,param3)];
            _loc10_ = param1[Utils.NormalizePointIndex(_loc6_ + 1,param1.length,param3)];
            _loc11_ = param1[Utils.NormalizePointIndex(_loc6_ + 2,param1.length,param3)];
            this.Split(_loc8_,_loc9_,_loc10_,_loc11_,_loc9_,_loc10_,0,0.5,_loc4_,param2);
            _loc6_++;
         }
         var _loc7_:int = param3 ? 0 : int(param1.length - 1);
         _loc4_.push(param1[_loc7_]);
         return _loc4_;
      }
      
      private function UpdateRenderPoints() : void
      {
         var _loc1_:Array = GetArrayPropertyValue("points");
         var _loc2_:Number = GetNumberPropertyValue("splineTreshold");
         if(_loc2_ > 0)
         {
            this.m_renderPoints = this.BuildSpline(_loc1_,_loc2_,!GetBoolPropertyValue("lineOnly"));
         }
         else
         {
            this.m_renderPoints = _loc1_;
         }
      }
      
      private function UpdateLocalBounds() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Point = null;
         if(this.m_renderPoints == null)
         {
            this.UpdateRenderPoints();
         }
         if(this.m_renderPoints.length > 0)
         {
            this.m_localBounds.x = this.m_renderPoints[0].x;
            this.m_localBounds.y = this.m_renderPoints[0].y;
            this.m_localBounds.width = 0;
            this.m_localBounds.height = 0;
            _loc1_ = GetNumberPropertyValue("lineWidth") * 0.5;
            for each(_loc2_ in this.m_renderPoints)
            {
               this.m_localBounds.x = Math.min(this.m_localBounds.left,_loc2_.x - _loc1_);
               this.m_localBounds.y = Math.min(this.m_localBounds.top,_loc2_.y - _loc1_);
               this.m_localBounds.right = Math.max(this.m_localBounds.right,_loc2_.x + _loc1_);
               this.m_localBounds.bottom = Math.max(this.m_localBounds.bottom,_loc2_.y + _loc1_);
            }
         }
         else
         {
            this.m_localBounds.x = 0;
            this.m_localBounds.y = 0;
            this.m_localBounds.width = 0;
            this.m_localBounds.height = 0;
         }
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         if(param1 == "splineTreshold" || param1 == "points")
         {
            this.m_renderPoints = null;
            dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
         }
         if(param1 == "splineTreshold" || param1 == "lineWidth" || param1 == "points")
         {
            this.m_localBounds.x = Number.NaN;
         }
         this.m_bitmapData = null;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         if(isNaN(this.m_localBounds.x))
         {
            this.UpdateLocalBounds();
         }
         return this.m_localBounds;
      }
      
      public function GetRenderPoints() : Array
      {
         if(this.m_renderPoints == null)
         {
            this.UpdateRenderPoints();
         }
         return this.m_renderPoints;
      }
      
      private function RenderTo(param1:BitmapData, param2:Matrix) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:BitmapData = null;
         var _loc9_:String = null;
         var _loc10_:BitmapData = null;
         var _loc11_:Point = null;
         var _loc12_:Matrix = null;
         var _loc13_:Bitmap = null;
         var _loc14_:Bitmap = null;
         if(this.m_renderPoints == null)
         {
            this.UpdateRenderPoints();
         }
         if(this.m_renderPoints.length == 0)
         {
            return;
         }
         var _loc3_:int = GetIntPropertyValue("lineColor");
         var _loc4_:Boolean = GetBoolPropertyValue("lineOnly");
         var _loc5_:Number = GetNumberPropertyValue("lineWidth");
         if(_loc4_)
         {
            Helper.RenderPolyLine(param1,this.m_renderPoints,_loc3_,_loc5_,param2,false);
         }
         else
         {
            _loc6_ = GetIntPropertyValue("fillColor");
            _loc7_ = GetStringPropertyValue("fillBitmap");
            if(_loc7_ != "")
            {
               _loc13_ = BitmapResourceManager.Instance().GetResource(_loc7_);
               _loc8_ = _loc13_.GetBitmapData();
            }
            _loc9_ = GetStringPropertyValue("lineBitmap");
            if(_loc9_ != "")
            {
               _loc14_ = BitmapResourceManager.Instance().GetResource(_loc9_);
               _loc10_ = _loc14_.GetBitmapData();
            }
            _loc11_ = GetPointPropertyValue("fillShift");
            if(_loc11_.x == 0 && _loc11_.y == 0)
            {
               _loc12_ = param2;
            }
            else
            {
               m_sFillTramsform.tx = _loc11_.x;
               m_sFillTramsform.ty = _loc11_.y;
               _loc12_ = Utils.Concat(m_sFillTramsform,param2);
            }
            Helper.RenderPolygon(param1,this.m_renderPoints,_loc3_,_loc6_,_loc5_,_loc8_,param2,false,_loc10_,_loc12_);
         }
      }
      
      private function UpdateBitmap() : void
      {
         if(isNaN(this.m_localBounds.x))
         {
            this.UpdateLocalBounds();
         }
         var _loc1_:int = Math.floor(this.m_localBounds.x);
         var _loc2_:int = Math.ceil(this.m_localBounds.right);
         var _loc3_:int = Math.floor(this.m_localBounds.y);
         var _loc4_:int = Math.ceil(this.m_localBounds.bottom);
         var _loc5_:Matrix = new Matrix();
         _loc5_.tx = -_loc1_;
         _loc5_.ty = -_loc3_;
         this.m_bitmapData = new BitmapData(_loc2_ - _loc1_ + 1,_loc4_ - _loc3_ + 1,true,0);
         this.RenderTo(this.m_bitmapData,_loc5_);
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         if(GetBoolPropertyValue("cacheAsBitmap"))
         {
            if(this.m_bitmapData == null)
            {
               this.UpdateBitmap();
            }
            if(isNaN(this.m_localBounds.x))
            {
               this.UpdateLocalBounds();
            }
            Temp.matrix.identity();
            Temp.matrix.translate(Math.floor(this.m_localBounds.x),Math.floor(this.m_localBounds.y));
            Temp.matrix.concat(param2);
            Temp.matrix.concat(param3);
            Helper.RenderBitmap(param1,this.m_bitmapData,Temp.matrix,null,null);
         }
         else
         {
            this.RenderTo(param1,Utils.Concat(param2,param3));
         }
      }
   }
}

