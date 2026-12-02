package FGKit
{
   public class Application
   {
      
      private static var m_instance:Application;
      
      private var m_mainWindow:MainWindow;
      
      public function Application(param1:MainWindow)
      {
         super();
         m_instance = this;
         this.m_mainWindow = param1;
      }
      
      public static function Instance() : Application
      {
         return m_instance;
      }
      
      public function Initialize() : void
      {
      }
      
      public function GetAppName() : String
      {
         return "";
      }
      
      public function GetAppVersion() : String
      {
         return "";
      }
      
      public function GetMainWindow() : MainWindow
      {
         return this.m_mainWindow;
      }
   }
}

