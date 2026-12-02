package FGKit.World
{
   import FGKit.Properties.ObjectWithProperties;
   import flash.events.Event;
   import flash.geom.Point;
   
   public class EntityTemplate extends ObjectWithProperties
   {
      
      private var m_graphic:Graphic = null;
      
      private var m_editorGraphic:Graphic = null;
      
      private var m_behaviours:Array = [];
      
      private var m_name:String;
      
      private var m_entityName:String;
      
      private var m_friendlyName:String;
      
      private var m_group:String;
      
      private var m_scale:Point = new Point(1,1);
      
      private var m_rotation:Number = 0;
      
      private var m_layer:int = 0;
      
      private var m_collisions:Array = [];
      
      private var m_updateOrder:int = 0;
      
      private var m_visible:Boolean = true;
      
      private var m_sharedGraphic:Boolean = false;
      
      private var m_sharedCollision:Boolean = false;
      
      public function EntityTemplate()
      {
         super();
         this.m_graphic = null;
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function GetEntityName() : String
      {
         return this.m_entityName;
      }
      
      public function SetEntityName(param1:String) : void
      {
         this.m_entityName = param1;
      }
      
      public function GetFriendlyName() : String
      {
         return this.m_friendlyName;
      }
      
      public function SetFriendlyName(param1:String) : void
      {
         this.m_friendlyName = param1;
      }
      
      public function GetGroup() : String
      {
         return this.m_group;
      }
      
      public function SetGroup(param1:String) : void
      {
         this.m_group = param1;
      }
      
      public function GetScale() : Point
      {
         return this.m_scale;
      }
      
      public function GetRotation() : Number
      {
         return this.m_rotation;
      }
      
      public function GetLayer() : int
      {
         return this.m_layer;
      }
      
      public function SetLayer(param1:int) : void
      {
         this.m_layer = param1;
      }
      
      public function SetGraphic(param1:Graphic) : void
      {
         var _loc2_:Collision = null;
         if(this.m_graphic != null)
         {
            this.m_graphic.removeEventListener(Graphic.SHAPE_CHANGED,this.OnGraphicShapeChanged,false);
         }
         this.m_graphic = param1;
         this.m_graphic.addEventListener(Graphic.SHAPE_CHANGED,this.OnGraphicShapeChanged,false,0,true);
         for each(_loc2_ in this.m_collisions)
         {
            _loc2_.OnGraphicShapeChanged(param1);
         }
      }
      
      private function OnGraphicShapeChanged(param1:Event) : void
      {
         var _loc2_:Collision = null;
         for each(_loc2_ in this.m_collisions)
         {
            _loc2_.OnGraphicShapeChanged(this.m_graphic);
         }
      }
      
      public function GetGraphic() : Graphic
      {
         return this.m_graphic;
      }
      
      public function SetEditorGraphic(param1:Graphic) : void
      {
         this.m_editorGraphic = param1;
      }
      
      public function GetEditorGraphic() : Graphic
      {
         return this.m_editorGraphic;
      }
      
      public function AddBehaviour(param1:Behaviour) : void
      {
         if(param1.GetEntity() != null)
         {
            throw "Behaviour is already in the entity";
         }
         this.m_behaviours.push(param1);
      }
      
      public function GetBehaviourIndexByClass(param1:Class) : int
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.m_behaviours.length)
         {
            if(this.m_behaviours[_loc2_].constructor == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function GetBehaviourIndex(param1:Behaviour) : int
      {
         return this.m_behaviours.indexOf(param1);
      }
      
      public function RemoveBehaviourAt(param1:int) : void
      {
         this.m_behaviours.splice(param1,1);
      }
      
      public function GetBehaviourAt(param1:int) : Behaviour
      {
         return this.m_behaviours[param1];
      }
      
      public function GetBehaviourCount() : int
      {
         return this.m_behaviours.length;
      }
      
      public function GetBehaviours() : Array
      {
         return this.m_behaviours;
      }
      
      public function AddCollision(param1:Collision) : void
      {
         if(this.m_graphic != null)
         {
            param1.OnGraphicShapeChanged(this.m_graphic);
         }
         this.m_collisions.push(param1);
      }
      
      public function RemoveCollisionAt(param1:int) : void
      {
         this.m_collisions.splice(param1,1);
      }
      
      public function GetCollisionAt(param1:int) : Collision
      {
         return this.m_collisions[param1];
      }
      
      public function GetCollisionCount() : int
      {
         return this.m_collisions.length;
      }
      
      public function GetCollisions() : Array
      {
         return this.m_collisions;
      }
      
      public function GetUpdateOrder() : int
      {
         return this.m_updateOrder;
      }
      
      public function SetUpdateOrder(param1:int) : void
      {
         this.m_updateOrder = param1;
      }
      
      public function Clone() : EntityTemplate
      {
         var _loc2_:Behaviour = null;
         var _loc3_:Collision = null;
         var _loc1_:EntityTemplate = new EntityTemplate();
         _loc1_.m_name = this.m_name;
         _loc1_.m_visible = this.m_visible;
         _loc1_.m_entityName = this.m_entityName;
         _loc1_.m_friendlyName = this.m_friendlyName;
         _loc1_.m_group = this.m_group;
         _loc1_.m_scale = this.m_scale.clone();
         _loc1_.m_rotation = this.m_rotation;
         _loc1_.m_layer = this.m_layer;
         _loc1_.m_updateOrder = this.m_updateOrder;
         _loc1_.m_sharedGraphic = this.m_sharedGraphic;
         _loc1_.m_sharedCollision = this.m_sharedCollision;
         if(this.m_graphic != null)
         {
            _loc1_.SetGraphic(this.m_graphic.Clone());
         }
         if(this.m_editorGraphic != null)
         {
            _loc1_.SetEditorGraphic(this.m_editorGraphic.Clone());
         }
         for each(_loc2_ in this.m_behaviours)
         {
            _loc1_.AddBehaviour(_loc2_.Clone());
         }
         for each(_loc3_ in this.m_collisions)
         {
            _loc1_.AddCollision(_loc3_.Clone());
         }
         return _loc1_;
      }
      
      public function SetSharedGraphic(param1:Boolean) : void
      {
         this.m_sharedGraphic = param1;
      }
      
      public function IsSharedGraphic() : Boolean
      {
         return this.m_sharedGraphic;
      }
      
      public function SetSharedCollision(param1:Boolean) : void
      {
         this.m_sharedCollision = param1;
      }
      
      public function IsSharedCollision() : Boolean
      {
         return this.m_sharedCollision;
      }
      
      public function IsVisible() : Boolean
      {
         return this.m_visible;
      }
      
      public function SetVisible(param1:Boolean) : void
      {
         this.m_visible = param1;
      }
   }
}

