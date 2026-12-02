package FGKit.World
{
   import FGKit.Messages.Message;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Utils;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Entity extends ObjectWithProperties
   {
      
      private static var s_tempPoint:Point = new Point();
      
      private static var s_tempRect:Rectangle = new Rectangle();
      
      private var m_graphic:Graphic;
      
      private var m_behaviours:Array = [];
      
      private var m_collisions:Vector.<Collision> = new Vector.<Collision>();
      
      private var m_position:Point = new Point(0,0);
      
      private var m_scale:Point = new Point(1,1);
      
      private var m_rotation:Number = 0;
      
      internal var m_layer:Number = 0;
      
      private var m_world:World;
      
      private var m_name:String;
      
      private var m_template:EntityTemplate;
      
      private var m_transform:Matrix = new Matrix(Number.MIN_VALUE);
      
      private var m_worldBounds:Rectangle = new Rectangle(Number.MIN_VALUE);
      
      private var m_updateOrder:int = 0;
      
      private var m_visible:Boolean = true;
      
      public function Entity(param1:EntityTemplate)
      {
         var _loc3_:Behaviour = null;
         var _loc4_:Collision = null;
         var _loc5_:Graphic = null;
         var _loc6_:Collision = null;
         super();
         if(param1 == null)
         {
            return;
         }
         this.m_scale.x = param1.GetScale().x;
         this.m_scale.y = param1.GetScale().y;
         this.m_rotation = param1.GetRotation();
         this.m_layer = param1.GetLayer();
         this.m_updateOrder = param1.GetUpdateOrder();
         this.m_name = param1.GetEntityName();
         this.m_visible = param1.IsVisible();
         this.m_template = param1;
         param1.CopyProperties(this);
         var _loc2_:Graphic = param1.GetGraphic();
         if(_loc2_ != null)
         {
            _loc5_ = param1.IsSharedGraphic() ? _loc2_ : _loc2_.Clone();
            this.SetGraphic(_loc5_);
         }
         for each(_loc3_ in param1.GetBehaviours())
         {
            this.AddBehaviour(_loc3_.Clone());
         }
         for each(_loc4_ in param1.GetCollisions())
         {
            _loc6_ = param1.IsSharedCollision() ? _loc4_ : _loc4_.Clone();
            this.AddCollision(_loc6_);
         }
      }
      
      public function Clone() : Entity
      {
         var _loc2_:Behaviour = null;
         var _loc3_:Collision = null;
         var _loc4_:Graphic = null;
         var _loc5_:Collision = null;
         var _loc1_:Entity = new Entity(null);
         _loc1_.m_template = this.m_template;
         _loc1_.SetName(this.m_name);
         _loc1_.SetPosition(this.m_position);
         _loc1_.SetScale(this.m_scale);
         _loc1_.SetRotation(this.m_rotation);
         _loc1_.SetLayer(this.m_layer);
         _loc1_.SetVisible(this.m_visible);
         _loc1_.SetUpdateOrder(this.m_updateOrder);
         CopyProperties(_loc1_);
         if(this.m_graphic != null)
         {
            _loc4_ = this.m_template.IsSharedGraphic() ? this.m_graphic : this.m_graphic.Clone();
            _loc1_.SetGraphic(_loc4_);
         }
         for each(_loc2_ in this.m_behaviours)
         {
            _loc1_.AddBehaviour(_loc2_.Clone());
         }
         for each(_loc3_ in this.m_collisions)
         {
            _loc5_ = this.m_template.IsSharedCollision() ? _loc3_ : _loc3_.Clone();
            _loc1_.AddCollision(_loc5_);
         }
         return _loc1_;
      }
      
      public function GetName() : String
      {
         return this.m_name;
      }
      
      public function SetName(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function GetX() : Number
      {
         return this.m_position.x;
      }
      
      public function GetY() : Number
      {
         return this.m_position.y;
      }
      
      public function GetTransformNoScale() : Matrix
      {
         var _loc1_:Matrix = new Matrix();
         _loc1_.rotate(this.m_rotation);
         _loc1_.translate(this.m_position.x,this.m_position.y);
         return _loc1_;
      }
      
      public function GetTransform() : Matrix
      {
         if(this.m_transform.a == Number.MIN_VALUE)
         {
            Utils.BuildTransformMatrix(this.m_position,this.m_rotation,this.m_scale,this.m_transform);
         }
         return this.m_transform;
      }
      
      public function GetPosition() : Point
      {
         return this.m_position;
      }
      
      public function SetPosition(param1:Point) : void
      {
         this.SetPositionXY(param1.x,param1.y);
      }
      
      public function SetY(param1:Number) : void
      {
         this.SetPositionXY(this.m_position.x,param1);
      }
      
      public function SetX(param1:Number) : void
      {
         this.SetPositionXY(param1,this.m_position.y);
      }
      
      public function SetPositionXY(param1:Number, param2:Number) : void
      {
         if(this.m_position.x != param1 || this.m_position.y != param2)
         {
            s_tempPoint.x = this.m_position.x;
            s_tempPoint.y = this.m_position.y;
            this.m_position.x = param1;
            this.m_position.y = param2;
            if(this.m_transform.a != Number.MIN_VALUE)
            {
               this.m_transform.tx += param1 - s_tempPoint.x;
               this.m_transform.ty += param2 - s_tempPoint.y;
            }
            if(this.m_worldBounds.x != Number.MIN_VALUE)
            {
               this.m_worldBounds.x += param1 - s_tempPoint.x;
               this.m_worldBounds.y += param2 - s_tempPoint.y;
            }
            if(this.m_world != null)
            {
               this.m_world.OnEntityMoved(s_tempPoint,this);
            }
         }
      }
      
      public function RemoveFromWorld() : void
      {
         if(this.m_world != null)
         {
            this.m_world.RemoveEntity(this);
         }
      }
      
      public function GetScale() : Point
      {
         return this.m_scale;
      }
      
      public function GetScaleX() : Number
      {
         return this.m_scale.x;
      }
      
      public function GetScaleY() : Number
      {
         return this.m_scale.y;
      }
      
      public function SetScaleXY(param1:Number, param2:Number) : void
      {
         if(this.m_scale.x != param1 || this.m_scale.y != param2)
         {
            this.m_scale.x = param1;
            this.m_scale.y = param2;
            this.m_transform.a = Number.MIN_VALUE;
            this.m_worldBounds.x = Number.MIN_VALUE;
            if(this.m_world != null)
            {
               this.m_world.OnEntityMoved(this.m_position,this);
            }
         }
      }
      
      public function SetScale(param1:Point) : void
      {
         this.SetScaleXY(param1.x,param1.y);
      }
      
      public function GetRotation() : Number
      {
         return this.m_rotation;
      }
      
      public function SetRotation(param1:Number) : void
      {
         while(param1 < 0)
         {
            param1 += Math.PI * 2;
         }
         while(param1 >= Math.PI * 2)
         {
            param1 -= Math.PI * 2;
         }
         if(this.m_rotation != param1)
         {
            this.m_rotation = param1;
            this.m_transform.a = Number.MIN_VALUE;
            this.m_worldBounds.x = Number.MIN_VALUE;
            if(this.m_world != null)
            {
               this.m_world.OnEntityMoved(this.m_position,this);
            }
         }
      }
      
      public function GetLayer() : Number
      {
         return this.m_layer;
      }
      
      public function SetLayer(param1:Number) : void
      {
         this.m_layer = param1;
      }
      
      private function SetGraphic(param1:Graphic) : void
      {
         var _loc2_:Collision = null;
         if(this.m_graphic != null)
         {
            this.m_graphic.removeEventListener(Graphic.SHAPE_CHANGED,this.OnGraphicShapeChanged,false);
            this.m_graphic.removeEventListener(Graphic.UPDATABLE_CHANGED,this.OnGraphicUpdatableChanged,false);
            this.m_graphic.OnRemovedFromEntity();
         }
         this.m_graphic = param1;
         this.m_graphic.addEventListener(Graphic.SHAPE_CHANGED,this.OnGraphicShapeChanged,false,0,true);
         this.m_graphic.addEventListener(Graphic.SHAPE_CHANGED,this.OnGraphicUpdatableChanged,false,0,true);
         if(!this.m_template.IsSharedGraphic())
         {
            this.m_graphic.OnSetToEntity(this);
         }
         this.m_worldBounds.x = Number.MIN_VALUE;
         if(!this.m_template.IsSharedCollision())
         {
            for each(_loc2_ in this.m_collisions)
            {
               _loc2_.OnGraphicShapeChanged(this.m_graphic);
            }
         }
      }
      
      public function GetGraphic() : Graphic
      {
         return this.m_graphic;
      }
      
      public function OnGraphicUpdatableChanged(param1:Event) : void
      {
         if(this.m_behaviours.length == 0 && this.m_world != null)
         {
            this.m_world.OnEntityUpdatableChanged(this);
         }
      }
      
      public function OnGraphicShapeChanged(param1:Event) : void
      {
         var _loc2_:Collision = null;
         this.m_worldBounds.x = Number.MIN_VALUE;
         if(!this.m_template.IsSharedCollision())
         {
            for each(_loc2_ in this.m_collisions)
            {
               _loc2_.OnGraphicShapeChanged(this.m_graphic);
            }
         }
      }
      
      public function GetWorldBounds() : Rectangle
      {
         var _loc1_:Rectangle = null;
         var _loc2_:Graphic = null;
         var _loc3_:Collision = null;
         var _loc4_:Rectangle = null;
         var _loc5_:Matrix = null;
         if(this.m_worldBounds.x == Number.MIN_VALUE)
         {
            _loc1_ = null;
            _loc2_ = this.GetGraphic();
            if(_loc2_ != null)
            {
               _loc1_ = _loc2_.GetLocalBounds();
            }
            for each(_loc3_ in this.m_collisions)
            {
               _loc4_ = _loc3_.GetShape().GetLocalBounds();
               if(_loc1_ == null)
               {
                  _loc1_ = _loc4_;
               }
               else
               {
                  Utils.UnionRects(_loc4_,_loc1_,s_tempRect);
                  _loc1_ = s_tempRect;
               }
            }
            if(_loc1_ == null)
            {
               throw new IllegalOperationError("Can not calculate bounds for entity without graphics and collisions");
            }
            if(this.m_rotation == 0)
            {
               this.m_worldBounds.x = _loc1_.x * this.m_scale.x + this.m_position.x;
               this.m_worldBounds.right = (_loc1_.x + _loc1_.width) * this.m_scale.x + this.m_position.x;
               this.m_worldBounds.y = _loc1_.y * this.m_scale.y + this.m_position.y;
               this.m_worldBounds.bottom = (_loc1_.y + _loc1_.height) * this.m_scale.y + this.m_position.y;
            }
            else
            {
               _loc5_ = this.GetTransform();
               Utils.TransformAABB(_loc1_,this.GetTransform(),this.m_worldBounds);
            }
         }
         return this.m_worldBounds;
      }
      
      private function AddBehaviour(param1:Behaviour) : void
      {
         if(param1.GetEntity() != null)
         {
            throw "Behaviour is already in the entity";
         }
         this.m_behaviours.push(param1);
         param1.OnAddedToEntity(this);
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
      
      public function GetBehaviourByClass(param1:Class) : Behaviour
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this.m_behaviours)
         {
            if(_loc2_ is param1)
            {
               return _loc2_ as Behaviour;
            }
         }
         return null;
      }
      
      public function GetBehaviourIndex(param1:Behaviour) : int
      {
         return this.m_behaviours.indexOf(param1);
      }
      
      private function RemoveBehaviourAt(param1:int) : void
      {
         this.m_behaviours[param1].OnRemovedFromEntity(this);
         this.m_behaviours.splice(param1,1);
      }
      
      public function GetBehaviourAt(param1:int) : Behaviour
      {
         return this.m_behaviours[param1];
      }
      
      public function FindBehaviourByName(param1:String) : Behaviour
      {
         var _loc2_:Behaviour = null;
         for each(_loc2_ in this.m_behaviours)
         {
            if(_loc2_.GetName() == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function GetBehaviours() : Array
      {
         return this.m_behaviours;
      }
      
      public function GetBehaviourCount() : int
      {
         return this.m_behaviours.length;
      }
      
      private function AddCollision(param1:Collision) : void
      {
         this.m_collisions.push(param1);
      }
      
      private function RemoveCollisionAt(param1:int) : void
      {
         this.m_collisions.splice(param1,1);
      }
      
      public function GetCollisionAt(param1:int) : Collision
      {
         return this.m_collisions[param1];
      }
      
      public function GetCollisions() : Vector.<Collision>
      {
         return this.m_collisions;
      }
      
      public function GetCollisionCount() : int
      {
         return this.m_collisions.length;
      }
      
      internal function OnAddedToWorld(param1:World) : void
      {
         var _loc2_:Behaviour = null;
         if(this.m_world != null)
         {
            throw new IllegalOperationError("Entity is already in the world");
         }
         this.m_world = param1;
         for each(_loc2_ in this.m_behaviours)
         {
            _loc2_.OnAddedToWorld(param1);
         }
      }
      
      internal function OnRemovedFromWorld(param1:World) : void
      {
         var _loc2_:Behaviour = null;
         if(this.m_world != param1)
         {
            throw new IllegalOperationError("Entity is not in this world");
         }
         for each(_loc2_ in this.m_behaviours)
         {
            _loc2_.OnRemovedFromWorld(param1);
         }
         this.m_world = null;
      }
      
      public function GetWorld() : World
      {
         return this.m_world;
      }
      
      public function OnPhysicsStep(param1:Number) : void
      {
         var _loc2_:int = int(this.m_behaviours.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.m_behaviours[_loc3_].m_active)
            {
               this.m_behaviours[_loc3_].OnPhysicsStep(param1);
            }
            _loc3_++;
         }
      }
      
      public function Update(param1:Number) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.m_behaviours.length)
         {
            if(this.m_behaviours[_loc2_].IsActive())
            {
               this.m_behaviours[_loc2_].Update(param1);
            }
            _loc2_++;
         }
         if(this.m_graphic != null)
         {
            this.m_graphic.Update(param1);
         }
      }
      
      public function GetTemplate() : EntityTemplate
      {
         return this.m_template;
      }
      
      public function AcceptMessage(param1:Message) : Boolean
      {
         var _loc3_:Behaviour = null;
         var _loc2_:Boolean = false;
         for each(_loc3_ in this.m_behaviours)
         {
            if(_loc3_.IsActive())
            {
               _loc2_ ||= _loc3_.AcceptMessage(param1);
            }
         }
         return _loc2_ || this.m_graphic.AcceptMessage(param1);
      }
      
      public function GetUpdateOrder() : int
      {
         return this.m_updateOrder;
      }
      
      public function SetUpdateOrder(param1:int) : void
      {
         this.m_updateOrder = param1;
      }
      
      public function GetParallaxScale() : Point
      {
         if(this.m_world != null)
         {
            return this.m_world.GetParallaxScaleForLayer(this.m_layer);
         }
         return new Point(1,1);
      }
      
      public function IsUpdatable() : Boolean
      {
         return this.m_behaviours.length > 0 || this.m_graphic != null && this.m_graphic.IsUpdatable();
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

