package FGKit.World
{
   import FGKit.Graphics.BitmapGraphic;
   import FGKit.Messages.Message;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class Graphic extends ObjectWithProperties implements IEventDispatcher
   {
      
      public static var SHAPE_CHANGED:String = "shapeChanged";
      
      public static var UPDATABLE_CHANGED:String = "shapeChanged";
      
      private var m_entity:Entity;
      
      private var m_dispatcher:EventDispatcher;
      
      public function Graphic()
      {
         super();
         this.m_dispatcher = new EventDispatcher(this);
      }
      
      public function Update(param1:Number) : void
      {
      }
      
      public function IsUpdatable() : Boolean
      {
         return false;
      }
      
      public function GetLocalBounds() : Rectangle
      {
         throw "Abstract function called";
      }
      
      public function GetWidth() : int
      {
         throw "Abstract function called";
      }
      
      public function GetHeight() : int
      {
         throw "Abstract function called";
      }
      
      public function AcceptMessage(param1:Message) : Boolean
      {
         return false;
      }
      
      public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         throw "Abstract function called";
      }
      
      public function OnSetToEntity(param1:Entity) : void
      {
         this.m_entity = param1;
      }
      
      public function OnRemovedFromEntity() : void
      {
         this.m_entity = null;
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function Clone() : Graphic
      {
         var _loc1_:Graphic = new (Utils.GetClass(this))();
         if(this is BitmapGraphic)
         {
            (_loc1_ as BitmapGraphic).SetPivot((this as BitmapGraphic).GetPivot());
         }
         _loc1_.m_entity = this.m_entity;
         CopyProperties(_loc1_);
         return _loc1_;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         this.m_dispatcher.addEventListener(param1,param2,param3,param4);
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return this.m_dispatcher.dispatchEvent(param1);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return this.m_dispatcher.hasEventListener(param1);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         this.m_dispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return this.m_dispatcher.willTrigger(param1);
      }
   }
}

