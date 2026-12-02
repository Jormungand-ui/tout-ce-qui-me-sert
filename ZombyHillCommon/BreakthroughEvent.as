package ZombyHillCommon
{
   import flash.events.Event;
   
   public class BreakthroughEvent extends Event
   {
      
      public var Count:int;
      
      public function BreakthroughEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.Count = param2;
      }
   }
}

