package FGKit.Graphics
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.NumberProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.MovieClipResourceManager;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class MovieClipGraphic extends Graphic
   {
      
      private static var s_colorTransform:ColorTransform = new ColorTransform();
      
      private var m_localBounds:Rectangle;
      
      protected var m_movieClip:MovieClipEx;
      
      private var s_matrix:Matrix = new Matrix();
      
      protected var m_playProperty:BoolProperty;
      
      protected var m_flipProperty:BoolProperty;
      
      protected var m_frameProperty:IntProperty;
      
      protected var m_cacheProperty:BoolProperty;
      
      protected var m_alphaProperty:NumberProperty;
      
      protected var m_blendModeProperty:StringProperty;
      
      public function MovieClipGraphic()
      {
         super();
         AddProperty(StringProperty.Create("movieClip",""));
         AddProperty(BoolProperty.Create("cyclic",true));
         this.m_flipProperty = BoolProperty.Create("flip_x",false);
         AddProperty(this.m_flipProperty);
         this.m_playProperty = BoolProperty.Create("play",false);
         AddProperty(this.m_playProperty);
         this.m_frameProperty = IntProperty.Create("frame",1);
         AddProperty(this.m_frameProperty);
         this.m_cacheProperty = BoolProperty.Create("cacheAsBitmap",true);
         AddProperty(this.m_cacheProperty);
         this.m_alphaProperty = NumberProperty.Create("alpha",1);
         AddProperty(this.m_alphaProperty);
         this.m_blendModeProperty = StringProperty.Create("blendMode",null);
         AddProperty(this.m_blendModeProperty);
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      protected function UpdateMovieClip() : void
      {
         if(this.m_movieClip == null)
         {
            this.m_movieClip = MovieClipResourceManager.Instance().GetResource(GetStringPropertyValue("movieClip"));
            if(this.m_movieClip == null)
            {
               this.m_movieClip = MovieClipResourceManager.Instance().GetNotFoundStub();
            }
            dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
         }
      }
      
      public function GotoAndStop(param1:int) : void
      {
         SetIntPropertyValue("frame",param1);
         SetBoolPropertyValue("play",false);
      }
      
      public function GotoAndPlay(param1:int) : void
      {
         SetIntPropertyValue("frame",param1);
         SetBoolPropertyValue("play",true);
      }
      
      public function GetTotalFrames() : int
      {
         this.UpdateMovieClip();
         return this.m_movieClip.GetRawClip().totalFrames;
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         var _loc2_:MovieClipEx = null;
         if(param1 == "movieClip")
         {
            _loc2_ = this.m_movieClip;
            this.m_movieClip = null;
            this.m_localBounds = null;
            if(_loc2_ != null)
            {
               dispatchEvent(new Event(Graphic.UPDATABLE_CHANGED));
               dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
            }
         }
         else if(param1 == "flip_x")
         {
            this.m_localBounds = null;
            dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
         }
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         if(this.m_localBounds == null)
         {
            this.UpdateMovieClip();
            this.m_localBounds = this.m_movieClip.GetLocalBounds().clone();
            if(GetBoolPropertyValue("flip_x"))
            {
               this.m_localBounds.x = -this.m_localBounds.right;
            }
         }
         return this.m_localBounds;
      }
      
      override public function IsUpdatable() : Boolean
      {
         this.UpdateMovieClip();
         return this.m_movieClip.GetRawClip().totalFrames > 1;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.m_playProperty.GetValue())
         {
            this.UpdateMovieClip();
            _loc2_ = this.m_movieClip.GetRawClip().totalFrames;
            if(_loc2_ > 1)
            {
               _loc3_ = this.m_frameProperty.GetValue();
               if(_loc3_ >= _loc2_)
               {
                  if(GetBoolPropertyValue("cyclic"))
                  {
                     this.m_frameProperty.SetValue(1);
                  }
                  else
                  {
                     this.m_playProperty.SetValue(false);
                  }
               }
               else
               {
                  this.m_frameProperty.SetValue(_loc3_ + 1);
               }
            }
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         var _loc4_:ColorTransform = null;
         var _loc5_:Number = this.m_alphaProperty.GetValue();
         if(_loc5_ != 1)
         {
            if(_loc5_ == 0)
            {
               return;
            }
            _loc4_ = s_colorTransform;
            _loc4_.alphaMultiplier = _loc5_;
         }
         this.UpdateMovieClip();
         this.s_matrix.identity();
         this.s_matrix.concat(param2);
         this.s_matrix.concat(param3);
         if(this.m_flipProperty.GetValue())
         {
            this.s_matrix.a = -this.s_matrix.a;
            this.s_matrix.b = -this.s_matrix.b;
         }
         this.m_movieClip.Render(param1,this.m_frameProperty.GetValue(),this.s_matrix,this.m_cacheProperty.GetValue(),_loc4_,this.m_blendModeProperty.GetValue());
      }
   }
}

