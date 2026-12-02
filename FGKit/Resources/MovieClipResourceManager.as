package FGKit.Resources
{
   import FGKit.Application;
   import FGKit.Graphics.MovieClipEx;
   import FGKit.Utils;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   
   public class MovieClipResourceManager
   {
      
      private static var m_instance:MovieClipResourceManager = new MovieClipResourceManager();
      
      private var m_resources:Dictionary = new Dictionary();
      
      private var m_resourcesArray:Vector.<MovieClipEx> = new Vector.<MovieClipEx>();
      
      private var m_movieClipContainer:MovieClip;
      
      private var m_notFoundMC:MovieClipEx;
      
      public function MovieClipResourceManager()
      {
         super();
         if(Utils.IsAir())
         {
            this.m_movieClipContainer = new MovieClip();
            this.m_movieClipContainer.visible = false;
            Application.Instance().GetMainWindow().addChild(this.m_movieClipContainer);
         }
      }
      
      public static function Instance() : MovieClipResourceManager
      {
         return m_instance;
      }
      
      public function RegisterResource(param1:String, param2:Class) : void
      {
         var _loc3_:MovieClip = new param2() as MovieClip;
         this.RegisterResourceObject(param1,_loc3_);
      }
      
      public function RegisterResourceObject(param1:String, param2:MovieClip) : void
      {
         param2.stop();
         var _loc3_:MovieClipEx = new MovieClipEx(param2);
         this.m_resources[param1] = _loc3_;
         this.m_resourcesArray.push(_loc3_);
         if(Utils.IsAir())
         {
         }
      }
      
      public function GetResource(param1:String) : MovieClipEx
      {
         return this.m_resources[param1];
      }
      
      public function GetNotFoundStub() : MovieClipEx
      {
         var _loc1_:MovieClip = null;
         var _loc2_:TextField = null;
         if(this.m_notFoundMC == null)
         {
            _loc1_ = new MovieClip();
            _loc2_ = new TextField();
            _loc2_.multiline = true;
            _loc2_.text = "MovieClip resource not found";
            _loc2_.width = 70;
            _loc2_.height = 70;
            _loc2_.backgroundColor = 4291611852;
            _loc2_.opaqueBackground = true;
            _loc2_.background = true;
            _loc2_.wordWrap = true;
            _loc2_.border = false;
            _loc1_.addChild(_loc2_);
            this.m_notFoundMC = new MovieClipEx(_loc1_);
         }
         return this.m_notFoundMC;
      }
      
      public function GetAllResources() : Dictionary
      {
         return this.m_resources;
      }
      
      public function GetResourcesArray() : Vector.<MovieClipEx>
      {
         return this.m_resourcesArray;
      }
   }
}

