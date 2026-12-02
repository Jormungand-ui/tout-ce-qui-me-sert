package FGKit
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class CrossFader
   {
      
      private var m_bitmap:Bitmap;
      
      private var m_delegate:Function;
      
      private var m_time:Number = NaN;
      
      private var m_length:Number;
      
      private var m_color:int;
      
      public function CrossFader(param1:int)
      {
         super();
         MainTimer.Instance().AddHandler(this);
         this.m_color = param1;
      }
      
      public function CrossFade(param1:Number, param2:Function) : void
      {
         var _loc3_:MainWindow = null;
         this.m_delegate = param2;
         this.m_length = param1;
         this.m_time = 0;
         if(this.m_bitmap == null)
         {
            _loc3_ = Application.Instance().GetMainWindow();
            this.m_bitmap = new Bitmap(new BitmapData(_loc3_.GetWidth(),_loc3_.GetHeight(),false,this.m_color));
         }
         this.m_bitmap.alpha = 0;
      }
      
      public function IsCrossFading() : Boolean
      {
         return !isNaN(this.m_time);
      }
      
      public function Stop() : void
      {
         if(this.m_bitmap != null && this.m_bitmap.parent != null)
         {
            this.m_bitmap.parent.removeChild(this.m_bitmap);
         }
         this.m_time = Number.NaN;
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         var _loc2_:MainWindow = null;
         var _loc3_:Number = NaN;
         if(!isNaN(this.m_time))
         {
            _loc2_ = Application.Instance().GetMainWindow();
            _loc3_ = this.m_length * 0.5;
            if(this.m_delegate != null)
            {
               if(this.m_bitmap.alpha == 1)
               {
                  this.m_delegate();
                  this.m_delegate = null;
                  this.m_time = 0;
               }
               else
               {
                  this.m_bitmap.alpha = Math.min(this.m_time / _loc3_,1);
               }
            }
            else
            {
               if(this.m_bitmap.alpha == 0)
               {
                  this.Stop();
                  return;
               }
               this.m_bitmap.alpha = Math.max(1 - this.m_time / _loc3_,0);
            }
            if(this.m_bitmap.parent == _loc2_ && _loc2_.getChildIndex(this.m_bitmap) != _loc2_.numChildren - 1)
            {
               _loc2_.removeChild(this.m_bitmap);
            }
            if(this.m_bitmap.parent == null)
            {
               _loc2_.addChild(this.m_bitmap);
            }
            this.m_time += param1;
         }
      }
   }
}

