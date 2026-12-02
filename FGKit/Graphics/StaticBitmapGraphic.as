package FGKit.Graphics
{
   import FGKit.Properties.BoolProperty;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.StringProperty;
   import FGKit.Resources.BitmapResourceManager;
   
   public class StaticBitmapGraphic extends BitmapGraphic
   {
      
      private var m_bitmap:Bitmap = null;
      
      public function StaticBitmapGraphic()
      {
         super();
         AddProperty(StringProperty.Create("bitmap",""));
         AddProperty(IntProperty.Create("index",0));
         AddProperty(BoolProperty.Create("flip_x",false));
         AddProperty(BoolProperty.Create("flip_y",false));
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         this.m_bitmap = null;
         OnDimensionsChanged();
      }
      
      override protected function GetBitmap() : Bitmap
      {
         if(this.m_bitmap == null)
         {
            this.UpdateBitmap();
         }
         return this.m_bitmap;
      }
      
      private function UpdateBitmap() : void
      {
         var _loc1_:String = GetStringPropertyValue("bitmap");
         var _loc2_:int = (GetProperty("index") as IntProperty).GetValue();
         var _loc3_:int = 0;
         if((GetProperty("flip_x") as BoolProperty).GetValue())
         {
            _loc3_ |= Bitmap.MOD_FLIPX;
         }
         if((GetProperty("flip_y") as BoolProperty).GetValue())
         {
            _loc3_ |= Bitmap.MOD_FLIPY;
         }
         this.m_bitmap = BitmapResourceManager.Instance().GetResource(_loc1_,_loc2_,_loc3_);
      }
   }
}

