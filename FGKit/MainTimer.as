package FGKit
{
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.system.Capabilities;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class MainTimer
   {
      
      private static var m_instance:MainTimer;
      
      private var m_step:int = 0;
      
      private var m_diff:int = 0;
      
      private var m_handlers:Array = [];
      
      private var m_prevTime:int = 0;
      
      private var m_globalTime:Number = 0;
      
      private var m_fixedDt:Number;
      
      private var m_useTimer:Boolean = false;
      
      private var m_useFixedDt:Boolean = false;
      
      public function MainTimer()
      {
         var _loc1_:Timer = null;
         super();
         this.m_fixedDt = 1 / Application.Instance().GetMainWindow().stage.frameRate;
         this.m_useTimer = false;
         if(this.m_useTimer)
         {
            _loc1_ = new Timer(this.m_fixedDt * 1000);
            _loc1_.addEventListener(TimerEvent.TIMER,this.OnEnterFrame);
            _loc1_.start();
         }
         else
         {
            Application.Instance().GetMainWindow().addEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
         }
      }
      
      public static function Instance() : MainTimer
      {
         if(m_instance == null)
         {
            m_instance = new MainTimer();
         }
         return m_instance;
      }
      
      public function UseFixedDt(param1:Boolean) : void
      {
         this.m_useFixedDt = param1;
      }
      
      public function AddHandler(param1:Object) : void
      {
         if(Capabilities.isDebugger)
         {
            if(this.m_handlers.indexOf(param1) != -1)
            {
               throw new IllegalOperationError("Handler already attached to timer");
            }
         }
         this.m_handlers.push(param1);
      }
      
      public function RemoveHandler(param1:Object) : Boolean
      {
         return Utils.ArrayRemove(this.m_handlers,param1);
      }
      
      public function GetGlobalTime() : Number
      {
         return this.m_globalTime;
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         if(this.m_useFixedDt)
         {
            _loc2_ = this.m_fixedDt;
         }
         else
         {
            this.m_step = (this.m_step + 1) % 20;
            if(this.m_step == 0)
            {
               _loc4_ = getTimer();
               this.m_diff = this.m_prevTime != 0 ? int((_loc4_ - this.m_prevTime) / 20) : 0;
               this.m_prevTime = _loc4_;
            }
            _loc2_ = this.m_diff / 1000;
            _loc2_ = Utils.Clamp(_loc2_,0.0001,0.1);
         }
         this.m_globalTime += _loc2_;
         for each(_loc3_ in this.m_handlers)
         {
            _loc3_.OnMainTimer(_loc2_);
         }
      }
   }
}

