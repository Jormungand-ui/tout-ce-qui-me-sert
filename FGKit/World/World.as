package FGKit.World
{
   import FGKit.InputManager;
   import FGKit.Messages.Message;
   import FGKit.Physics.ContactListener;
   import FGKit.Physics.PhysicalWorld;
   import FGKit.Physics.PhysicalWorldNape;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Sounds.FGSoundContext;
   import FGKit.Utils;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class World extends ObjectWithProperties implements IEventDispatcher
   {
      
      private var m_entities:Array;
      
      private var m_collider:WorldCollider;
      
      private var m_inputManager:InputManager = new InputManager();
      
      private var m_width:int;
      
      private var m_height:int;
      
      private var m_sectorMap:SectorMap;
      
      private var m_tileSize:Point = new Point(14,14);
      
      private var m_soundContext:FGSoundContext;
      
      private var m_parallaxes:Array;
      
      private var m_updatableEntities:Array = new Array();
      
      private var m_updatableEntitiesSorted:Boolean = true;
      
      private var m_entityTemplatesManager:EntityTemplatesManager;
      
      private var m_physicalWorld:PhysicalWorld;
      
      private var m_physicsSteps:int = 1;
      
      private var m_physicalWorldDemandGravity:Point = null;
      
      private var m_currentlyUpdating:Boolean = false;
      
      private var m_addedWhileUpdating:Array = [];
      
      private var m_removedWhileUpdating:Array = [];
      
      private var m_dispatcher:EventDispatcher;
      
      public function World(param1:int, param2:int)
      {
         super();
         this.m_width = param1;
         this.m_height = param2;
         this.m_entities = new Array();
         this.m_collider = new WorldCollider(this);
         if(this.m_width != 0 && this.m_height != 0)
         {
            this.m_sectorMap = new SectorMap(this.m_width,this.m_height,160,160,80,80);
         }
         this.m_parallaxes = [];
         this.m_dispatcher = new EventDispatcher(this);
      }
      
      public function OnEntityUpdatableChanged(param1:Entity) : void
      {
         var _loc2_:Boolean = this.m_updatableEntities.indexOf(param1) == -1;
         if(param1.IsUpdatable() && !_loc2_)
         {
            this.AddUpdatableEntity(param1);
         }
         else if(!param1.IsUpdatable() && _loc2_)
         {
            this.RemoveUpdatableEntity(param1);
         }
      }
      
      private function AddUpdatableEntity(param1:Entity) : void
      {
         if(this.m_currentlyUpdating)
         {
            this.m_addedWhileUpdating.push(param1);
         }
         else
         {
            this.m_updatableEntities.push(param1);
            this.m_updatableEntitiesSorted = false;
         }
      }
      
      private function RemoveUpdatableEntity(param1:Entity) : void
      {
         if(this.m_currentlyUpdating)
         {
            this.m_removedWhileUpdating.push(param1);
         }
         else
         {
            Utils.ArrayRemove(this.m_updatableEntities,param1);
         }
      }
      
      public function AddEntity(param1:Entity) : void
      {
         if(param1.GetWorld() != null)
         {
            throw "Entity is already in the world";
         }
         this.m_entities.push(param1);
         this.m_sectorMap.AddEntity(param1);
         param1.OnAddedToWorld(this);
         if(param1.IsUpdatable())
         {
            this.AddUpdatableEntity(param1);
         }
      }
      
      public function RemoveEntity(param1:Entity) : void
      {
         if(param1.GetWorld() != this)
         {
            throw "Entity is not in this world";
         }
         if(!Utils.ArrayRemove(this.m_entities,param1))
         {
            throw "Entity is not in the array";
         }
         Utils.ArrayRemove(this.m_entities,param1);
         this.m_sectorMap.RemoveEntity(param1);
         param1.OnRemovedFromWorld(this);
         if(param1.IsUpdatable())
         {
            this.RemoveUpdatableEntity(param1);
         }
      }
      
      internal function OnEntityMoved(param1:Point, param2:Entity) : void
      {
         this.m_sectorMap.MoveEntity(param1,param2);
      }
      
      public function GetEntityCount() : int
      {
         return this.m_entities.length;
      }
      
      public function GetEntity(param1:int) : Entity
      {
         return this.m_entities[param1];
      }
      
      public function GetEntities() : Array
      {
         return this.m_entities;
      }
      
      public function FindEntityByName(param1:String) : Entity
      {
         var _loc2_:Entity = null;
         for each(_loc2_ in this.m_entities)
         {
            if(_loc2_.GetName() == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function GetEntitiesAtPoint(param1:Point, param2:int, param3:int) : Array
      {
         return this.GetEntitiesInRect(new Rectangle(param1.x,param1.y),param2,param3);
      }
      
      public function GetEntitiesInRect(param1:Rectangle, param2:int, param3:int) : Array
      {
         if(param1.width == 0 || param1.height == 0)
         {
            param1 = new Rectangle(param1.left,param1.top,Math.max(param1.width,1),Math.max(param1.height,1));
         }
         return this.m_sectorMap.GetEntitiesInRect(param1,param2,param3);
      }
      
      public function GetCollider() : WorldCollider
      {
         return this.m_collider;
      }
      
      public function GetInputManager() : InputManager
      {
         return this.m_inputManager;
      }
      
      public function GetWidth() : int
      {
         return this.m_width;
      }
      
      public function GetHeight() : int
      {
         return this.m_height;
      }
      
      public function SetSize(param1:int, param2:int) : void
      {
         var _loc3_:Entity = null;
         this.m_width = param1;
         this.m_height = param2;
         this.m_sectorMap = new SectorMap(this.m_width,this.m_height,160,160,80,80);
         for each(_loc3_ in this.m_entities)
         {
            this.m_sectorMap.AddEntity(_loc3_);
         }
      }
      
      public function GetTileSize() : Point
      {
         return this.m_tileSize;
      }
      
      public function SetTileSize(param1:Point) : void
      {
         this.m_tileSize = param1;
      }
      
      public function BroadcastMessage(param1:Message) : void
      {
         var _loc2_:Entity = null;
         for each(_loc2_ in this.m_entities)
         {
            _loc2_.AcceptMessage(param1);
         }
      }
      
      public function GetParallaxes() : Array
      {
         return this.m_parallaxes;
      }
      
      public function SetParallaxes(param1:Array) : void
      {
         this.m_parallaxes = param1;
      }
      
      public function GetParallaxScaleForLayer(param1:int) : Point
      {
         var _loc2_:Parallax = null;
         for each(_loc2_ in this.m_parallaxes)
         {
            if(_loc2_.MaxLayer >= param1)
            {
               return _loc2_.Scale;
            }
         }
         return new Point(1,1);
      }
      
      private function SortByUpdateOrder(param1:Entity, param2:Entity) : int
      {
         return param1.GetUpdateOrder() - param2.GetUpdateOrder();
      }
      
      public function Update(param1:Number) : void
      {
         var _loc2_:Entity = null;
         var _loc3_:Entity = null;
         var _loc4_:Entity = null;
         var _loc5_:int = 0;
         var _loc6_:Entity = null;
         this.m_currentlyUpdating = true;
         if(this.m_collider != null)
         {
            this.m_collider.Update();
         }
         if(!this.m_updatableEntitiesSorted)
         {
            this.m_updatableEntities.sort(this.SortByUpdateOrder);
            this.m_updatableEntitiesSorted = true;
         }
         if(this.m_physicalWorld != null)
         {
            _loc5_ = 0;
            while(_loc5_ < this.m_physicsSteps)
            {
               for each(_loc6_ in this.m_updatableEntities)
               {
                  _loc6_.OnPhysicsStep(param1 / this.m_physicsSteps);
               }
               this.m_physicalWorld.Update(param1 / this.m_physicsSteps,7);
               _loc5_++;
            }
         }
         for each(_loc2_ in this.m_updatableEntities)
         {
            _loc2_.Update(param1);
         }
         this.m_currentlyUpdating = false;
         for each(_loc3_ in this.m_addedWhileUpdating)
         {
            if(_loc3_.GetWorld() == this)
            {
               this.m_updatableEntities.push(_loc3_);
               this.m_updatableEntitiesSorted = false;
            }
         }
         for each(_loc4_ in this.m_removedWhileUpdating)
         {
            if(_loc4_.GetWorld() != this)
            {
               Utils.ArrayRemove(this.m_updatableEntities,_loc4_);
            }
         }
         this.m_addedWhileUpdating.length = 0;
         this.m_removedWhileUpdating.length = 0;
      }
      
      public function GetEntityTemplates() : EntityTemplatesManager
      {
         return this.m_entityTemplatesManager;
      }
      
      public function SetEntityTemplates(param1:EntityTemplatesManager) : void
      {
         this.m_entityTemplatesManager = param1;
      }
      
      public function GetSoundContext() : FGSoundContext
      {
         return this.m_soundContext;
      }
      
      public function SetSoundContext(param1:FGSoundContext) : void
      {
         this.m_soundContext = param1;
      }
      
      public function RegisterContactListener(param1:ContactListener) : void
      {
      }
      
      public function CreatePhysicalWorld(param1:Point) : void
      {
         this.m_physicalWorldDemandGravity = param1;
      }
      
      public function GetPhysicalWorld() : PhysicalWorld
      {
         if(this.m_physicalWorld == null && this.m_physicalWorldDemandGravity != null)
         {
            this.m_physicalWorld = new PhysicalWorldNape(new Rectangle(-100,-100,this.m_width + 100,this.m_height + 100),this.m_physicalWorldDemandGravity);
         }
         return this.m_physicalWorld;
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
      
      public function SetPhysicsSteps(param1:int) : void
      {
         this.m_physicsSteps = param1;
      }
   }
}

