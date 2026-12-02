package FGKit.Resources
{
   import FGKit.Graphics.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class BitmapResourceManager
   {
      
      private static var m_instance:BitmapResourceManager;
      
      private static const ResourceNotFound_png:Class = BitmapResourceManager_ResourceNotFound_png;
      
      private var m_resources:Dictionary;
      
      private var m_resourceNotFound:Bitmap;
      
      public function BitmapResourceManager()
      {
         super();
         this.m_resources = new Dictionary();
         this.m_resourceNotFound = new Bitmap(new ResourceNotFound_png().bitmapData);
      }
      
      public static function Instance() : BitmapResourceManager
      {
         if(m_instance == null)
         {
            m_instance = new BitmapResourceManager();
         }
         return m_instance;
      }
      
      public function RegisterResource(param1:String, param2:BitmapData, param3:Rectangle = null, param4:int = 0) : void
      {
         this.RegisterResourceArray(param1,param2,param3,1);
      }
      
      public function RegisterResourceArray(param1:String, param2:BitmapData, param3:Rectangle, param4:int, param5:int = 0, param6:int = 0) : void
      {
         var _loc8_:Bitmap = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < param4)
         {
            _loc8_ = new Bitmap(param2,param3,param5);
            _loc9_ = param1.toLowerCase() + "#" + (_loc7_ + param6) + "#" + param5;
            this.m_resources[_loc9_] = _loc8_;
            if(param3 != null)
            {
               _loc10_ = param3.width;
               param3.left += _loc10_;
               param3.right += _loc10_;
            }
            _loc7_++;
         }
      }
      
      public function GetResource(param1:String, param2:int = 0, param3:int = 0) : Bitmap
      {
         var _loc6_:String = null;
         var _loc7_:Bitmap = null;
         var _loc8_:Bitmap = null;
         var _loc4_:String = param1.toLowerCase() + "#" + param2 + "#" + param3;
         var _loc5_:Bitmap = this.m_resources[_loc4_];
         if(_loc5_ == null)
         {
            _loc6_ = param1.toLowerCase() + "#" + param2 + "#0";
            _loc7_ = this.m_resources[_loc6_];
            if(_loc7_ != null)
            {
               _loc8_ = new Bitmap(_loc7_.GetBitmapData(),null,param3);
               this.m_resources[_loc4_] = _loc8_;
               return _loc8_;
            }
         }
         return _loc5_ || this.m_resourceNotFound;
      }
   }
}

