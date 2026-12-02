package ZombyHill
{
   import FGKit.Application;
   import FGKit.MainWindow;
   
   public class MainWindow extends FGKit.MainWindow
   {
      
      public function MainWindow()
      {
         super();
      }
      
      override protected function CreateApplication() : FGKit.Application
      {
         return new ZombyHill.Application(this);
      }
   }
}

