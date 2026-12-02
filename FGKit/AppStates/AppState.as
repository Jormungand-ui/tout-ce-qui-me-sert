package FGKit.AppStates
{
   import FGKit.Properties.ObjectWithProperties;
   import flash.errors.IllegalOperationError;
   
   public class AppState
   {
      
      private var m_manager:StateManager;
      
      public function AppState()
      {
         super();
      }
      
      public function OnAttachedToManager(param1:StateManager) : void
      {
         if(this.m_manager != null)
         {
            throw new IllegalOperationError("AppState is already attached to a manager");
         }
         this.m_manager = param1;
      }
      
      public function OnDetachedFromManager(param1:StateManager) : void
      {
         if(this.m_manager != param1)
         {
            throw new IllegalOperationError("AppState is already attached to a manager");
         }
         this.m_manager = null;
      }
      
      protected function GetManager() : StateManager
      {
         return this.m_manager;
      }
      
      public function OnEnter(param1:ObjectWithProperties) : void
      {
      }
      
      public function OnLeave() : void
      {
      }
   }
}

