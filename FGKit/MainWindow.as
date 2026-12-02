package FGKit
{
   import flash.display.Sprite;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   
   public class MainWindow extends Sprite
   {
      
      public function MainWindow()
      {
         super();
         if(stage != null)
         {
            this.Initialize();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this.OnAddedToStage);
         }
      }
      
      public function GetWidth() : int
      {
         return stage.stageWidth;
      }
      
      public function GetHeight() : int
      {
         return stage.stageHeight;
      }
      
      protected function CreateApplication() : Application
      {
         throw new IllegalOperationError("Should be overriden in subclass");
      }
      
      private function Initialize() : void
      {
         this.CreateApplication().Initialize();
      }
      
      private function OnAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.OnAddedToStage);
         this.Initialize();
      }
   }
}

