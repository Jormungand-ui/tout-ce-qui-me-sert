package FGKit.AppStates
{
   import FGKit.Properties.ObjectWithProperties;
   
   public class StateManager
   {
      
      private var m_currentState:AppState;
      
      private var m_states:Object = new Object();
      
      public function StateManager()
      {
         super();
      }
      
      public function AddState(param1:String, param2:AppState) : void
      {
         if(this.m_states[param1] != null)
         {
            throw new ArgumentError("State with this name already added: " + param1);
         }
         this.m_states[param1] = param2;
         param2.OnAttachedToManager(this);
      }
      
      public function SetCurrentState(param1:String, param2:ObjectWithProperties) : void
      {
         var _loc3_:AppState = this.m_states[param1];
         if(_loc3_ == null)
         {
            throw new ArgumentError("State with this name does not exist: " + param1);
         }
         if(this.m_currentState != null)
         {
            this.m_currentState.OnLeave();
         }
         this.m_currentState = _loc3_;
         this.m_currentState.OnEnter(param2);
      }
   }
}

