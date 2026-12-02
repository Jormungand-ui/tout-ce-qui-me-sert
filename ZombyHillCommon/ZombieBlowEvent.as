package ZombyHillCommon
{
   import flash.events.Event;
   
   public class ZombieBlowEvent extends Event
   {
      
      public var Count:int = 0;
      
      public function ZombieBlowEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.Count = param2;
      }
   }
}

