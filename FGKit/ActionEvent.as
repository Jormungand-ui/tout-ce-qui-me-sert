package FGKit
{
   import flash.events.Event;
   
   public class ActionEvent extends Event
   {
      
      private var m_action:int;
      
      public function ActionEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.m_action = param2;
      }
      
      override public function clone() : Event
      {
         return new ActionEvent(type,this.m_action,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("ActionEvent","type","bubbles","cancelable","eventPhase");
      }
      
      public function GetAction() : int
      {
         return this.m_action;
      }
   }
}

