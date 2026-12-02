package FGKit
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.errors.IllegalOperationError;
   import flash.events.EventDispatcher;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class InputManager extends EventDispatcher
   {
      
      public static var ACTION_UP:int = 1;
      
      public static var ACTION_DOWN:int = 2;
      
      public static var ACTION_LEFT:int = 3;
      
      public static var ACTION_RIGHT:int = 4;
      
      public static var ACTION_RUN:int = 5;
      
      public static var ACTION_FIRE:int = 6;
      
      public static var ACTION_ACTIVATED:String = "actionActivated";
      
      public static var ACTION_DEACTIVATED:String = "actionDeactivated";
      
      private var m_keyMap:Array = new Array();
      
      private var m_mouseAction:int = 0;
      
      private var m_root:DisplayObjectContainer;
      
      private var m_enabled:Boolean = true;
      
      protected var m_activeActions:Dictionary = new Dictionary();
      
      public function InputManager()
      {
         super();
      }
      
      public function Init(param1:DisplayObjectContainer) : void
      {
         if(this.m_root != null)
         {
            throw new IllegalOperationError("Input manager is already initialized");
         }
         this.m_root = param1;
         param1.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
         param1.addEventListener(KeyboardEvent.KEY_UP,this.OnKeyUp,false,0,true);
         param1.addEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown,false,0,true);
         param1.addEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp,false,0,true);
      }
      
      public function Uninit() : void
      {
         this.m_root.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
         this.m_root.removeEventListener(KeyboardEvent.KEY_UP,this.OnKeyUp);
         this.m_root.removeEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown);
         this.m_root.removeEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp);
         this.m_root = null;
      }
      
      public function RegisterKeyboardAction(param1:int, param2:int) : void
      {
         this.m_keyMap[param2] = param1;
      }
      
      public function RegisterMouseAction(param1:int) : void
      {
         this.m_mouseAction = param1;
      }
      
      public function IsActionActive(param1:int) : Boolean
      {
         return this.m_activeActions[param1] > 0;
      }
      
      private function OnMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.m_enabled && !(param1.target is SimpleButton))
         {
            _loc2_ = this.m_mouseAction;
            if(_loc2_ != 0 && this.m_activeActions[_loc2_] != 1)
            {
               this.m_activeActions[_loc2_] = 1;
               dispatchEvent(new ActionEvent(ACTION_ACTIVATED,_loc2_));
            }
         }
      }
      
      private function OnMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.m_enabled)
         {
            _loc2_ = this.m_mouseAction;
            if(_loc2_ != 0)
            {
               this.m_activeActions[_loc2_] = 0;
               dispatchEvent(new ActionEvent(ACTION_DEACTIVATED,_loc2_));
            }
         }
      }
      
      private function OnKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         if(this.m_enabled)
         {
            _loc2_ = int(this.m_keyMap[param1.keyCode]);
            if(_loc2_ != 0 && this.m_activeActions[_loc2_] != 1)
            {
               this.m_activeActions[_loc2_] = 1;
               dispatchEvent(new ActionEvent(ACTION_ACTIVATED,_loc2_));
            }
         }
      }
      
      private function OnKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         if(this.m_enabled)
         {
            _loc2_ = int(this.m_keyMap[param1.keyCode]);
            if(_loc2_ != 0)
            {
               this.m_activeActions[_loc2_] = 0;
               dispatchEvent(new ActionEvent(ACTION_DEACTIVATED,_loc2_));
            }
         }
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         this.m_enabled = param1;
         if(param1)
         {
            this.m_activeActions = new Dictionary();
         }
      }
   }
}

