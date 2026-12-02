package FGKit.Serializers
{
   import FGKit.Graphics.ParticleData;
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Properties.Property;
   import FGKit.Shapes.AxisAlignedBoxShape;
   import FGKit.Shapes.CircleShape;
   import FGKit.Shapes.PolygonShape;
   import FGKit.Shapes.Shape;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Collision;
   import FGKit.World.Entity;
   import FGKit.World.EntityTemplate;
   import FGKit.World.Graphic;
   import FGKit.World.Parallax;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import flash.xml.XMLDocument;
   import flash.xml.XMLNode;
   
   public class WorldXmlSerializer
   {
      
      public function WorldXmlSerializer()
      {
         super();
      }
      
      public function SerializeParticlesData(param1:Dictionary) : XMLDocument
      {
         var _loc4_:String = null;
         var _loc5_:XMLNode = null;
         var _loc6_:ParticleData = null;
         var _loc2_:XMLDocument = new XMLDocument();
         var _loc3_:XMLNode = new XMLNode(1,"particles");
         _loc2_.appendChild(_loc3_);
         for(_loc4_ in param1)
         {
            _loc5_ = new XMLNode(1,"particle");
            _loc5_.attributes._name = _loc4_;
            _loc6_ = param1[_loc4_];
            this.SerializeParticleData(_loc5_,_loc6_);
            _loc3_.appendChild(_loc5_);
         }
         return _loc2_;
      }
      
      public function SerializeParticleData(param1:XMLNode, param2:ParticleData) : void
      {
         param1.attributes.gravity = Utils.PointToString(param2.gravity);
         param1.attributes.interval = param2.interval;
         param1.attributes.duration = param2.duration;
         param1.attributes.minLifeTime = param2.minLifeTime;
         param1.attributes.maxLifeTime = param2.maxLifeTime;
         param1.attributes.minBaseScale = param2.minBaseScale;
         param1.attributes.maxBaseScale = param2.maxBaseScale;
         param1.attributes.scale = Utils.NumberArrayToString(param2.scale);
         param1.attributes.alpha = Utils.NumberArrayToString(param2.alpha);
         param1.attributes.bitmaps = Utils.StringArrayToString(param2.bitmaps);
         param1.attributes.minSpin = param2.minSpin;
         param1.attributes.maxSpin = param2.maxSpin;
         param1.attributes.randomAngle = param2.randomAngle;
         param1.attributes.rotateForward = param2.rotateForward;
         param1.attributes.positionMinRadius = param2.positionMinRadius;
         param1.attributes.positionMaxRadius = param2.positionMaxRadius;
         param1.attributes.positionMinAngle = param2.positionMinAngle;
         param1.attributes.positionMaxAngle = param2.positionMaxAngle;
         param1.attributes.speedMinRadius = param2.speedMinRadius;
         param1.attributes.speedMaxRadius = param2.speedMaxRadius;
         param1.attributes.speedMinAngle = param2.speedMinAngle;
         param1.attributes.speedMaxAngle = param2.speedMaxAngle;
         param1.attributes.friction = param2.friction;
         param1.attributes.blendMode = param2.blendMode;
      }
      
      public function SerializeEntityTemplates(param1:Array) : XMLDocument
      {
         var _loc4_:EntityTemplate = null;
         var _loc5_:XMLNode = null;
         var _loc2_:XMLDocument = new XMLDocument();
         var _loc3_:XMLNode = new XMLNode(1,"templates");
         _loc2_.appendChild(_loc3_);
         for each(_loc4_ in param1)
         {
            _loc5_ = new XMLNode(1,"template");
            this.SerializeEntityTemplate(_loc5_,_loc4_);
            _loc3_.appendChild(_loc5_);
         }
         return _loc2_;
      }
      
      public function SerializeEntityTemplate(param1:XMLNode, param2:EntityTemplate) : void
      {
         var _loc4_:Behaviour = null;
         var _loc5_:Collision = null;
         var _loc6_:XMLNode = null;
         var _loc7_:XMLNode = null;
         var _loc8_:XMLNode = null;
         param1.attributes.name = param2.GetName();
         if(param2.GetGroup() != null)
         {
            param1.attributes.group = param2.GetGroup();
         }
         if(param2.GetFriendlyName() != null)
         {
            param1.attributes.friendlyName = param2.GetFriendlyName();
         }
         if(param2.GetEntityName() != null)
         {
            param1.attributes.entityName = param2.GetEntityName();
         }
         if(param2.GetLayer() != 0)
         {
            param1.attributes.layer = param2.GetLayer();
         }
         if(param2.GetUpdateOrder() != 0)
         {
            param1.attributes.updateOrder = param2.GetUpdateOrder();
         }
         if(param2.IsSharedGraphic())
         {
            param1.attributes.sharedGraphic = true;
         }
         if(param2.IsSharedCollision())
         {
            param1.attributes.sharedCollision = true;
         }
         if(!param2.IsVisible())
         {
            param1.attributes.visible = false;
         }
         var _loc3_:XMLNode = new XMLNode(1,"properties");
         if(this.SerializeEntityProperties(_loc3_,param2,new (Utils.GetClass(param2))()))
         {
            param1.appendChild(_loc3_);
         }
         if(param2.GetGraphic() != null)
         {
            _loc6_ = new XMLNode(1,"graphic");
            this.SerializeGraphic(_loc6_,param2.GetGraphic());
            param1.appendChild(_loc6_);
         }
         for each(_loc4_ in param2.GetBehaviours())
         {
            _loc7_ = new XMLNode(1,"behaviour");
            this.SerializeBehaviour(_loc7_,_loc4_);
            param1.appendChild(_loc7_);
         }
         for each(_loc5_ in param2.GetCollisions())
         {
            _loc8_ = new XMLNode(1,"collision");
            this.SerializeCollision(_loc8_,_loc5_);
            param1.appendChild(_loc8_);
         }
      }
      
      public function SerializeWorld(param1:World) : XMLDocument
      {
         var _loc7_:XMLNode = null;
         var _loc8_:XMLNode = null;
         var _loc2_:Array = this.GetEntityBatches(param1);
         var _loc3_:XMLDocument = new XMLDocument();
         var _loc4_:XMLNode = new XMLNode(1,"world");
         _loc3_.appendChild(_loc4_);
         _loc4_.attributes.width = param1.GetWidth();
         _loc4_.attributes.height = param1.GetHeight();
         _loc4_.attributes.tileSize = Utils.PointToString(param1.GetTileSize());
         _loc4_.attributes.parallaxes = this.SerializeParallaxes(param1.GetParallaxes());
         if(param1.GetProperties().length > 0)
         {
            _loc7_ = new XMLNode(1,"properties");
            _loc4_.appendChild(_loc7_);
            this.SerializeProperties(_loc7_,param1);
         }
         var _loc5_:XMLNode = new XMLNode(1,"entities");
         _loc4_.appendChild(_loc5_);
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc8_ = new XMLNode(1,"entity");
            this.SerializeEntityBatch(_loc8_,_loc2_[_loc6_]);
            _loc5_.appendChild(_loc8_);
            _loc6_++;
         }
         return _loc3_;
      }
      
      private function SerializeParallaxes(param1:Array) : String
      {
         var _loc3_:Parallax = null;
         var _loc2_:String = "";
         for each(_loc3_ in param1)
         {
            if(_loc2_ != "")
            {
               _loc2_ += ",";
            }
            _loc2_ += _loc3_.Scale.x + " " + _loc3_.Scale.y + " " + _loc3_.MaxLayer;
         }
         return _loc2_;
      }
      
      public function SerializeEntityBatch(param1:XMLNode, param2:Batch) : void
      {
         var _loc7_:XMLNode = null;
         var _loc8_:XMLNode = null;
         var _loc3_:Entity = param2.GetEntity();
         var _loc4_:EntityTemplate = _loc3_.GetTemplate();
         param1.attributes.template = _loc4_.GetName();
         if(_loc3_.GetName() != _loc3_.GetTemplate().GetEntityName())
         {
            param1.attributes.name = _loc3_.GetName();
         }
         if(_loc3_.IsVisible() != _loc4_.IsVisible())
         {
            param1.attributes.visible = _loc3_.IsVisible();
         }
         if(!_loc3_.GetScale().equals(_loc4_.GetScale()))
         {
            param1.attributes.scale = Utils.PointToString(_loc3_.GetScale());
         }
         if(_loc3_.GetRotation() != _loc4_.GetRotation())
         {
            param1.attributes.rotation = _loc3_.GetRotation().toString();
         }
         if(_loc3_.GetLayer() != _loc4_.GetLayer())
         {
            param1.attributes.layer = _loc3_.GetLayer().toString();
         }
         param1.attributes.positions = Utils.PointArrayToString(param2.GetPositions());
         var _loc5_:XMLNode = new XMLNode(1,"properties");
         if(this.SerializeEntityProperties(_loc5_,_loc3_,_loc4_))
         {
            param1.appendChild(_loc5_);
         }
         if(_loc3_.GetGraphic() != null)
         {
            _loc7_ = new XMLNode(1,"graphic");
            if(this.SerializeEntityGraphic(_loc7_,_loc3_.GetGraphic(),_loc4_.GetGraphic()))
            {
               param1.appendChild(_loc7_);
            }
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.GetBehaviourCount())
         {
            _loc8_ = new XMLNode(1,"behaviour");
            _loc8_.attributes.behaviourPos = _loc6_;
            if(this.SerializeEntityBehaviour(_loc8_,_loc3_.GetBehaviourAt(_loc6_),_loc4_.GetBehaviourAt(_loc6_)))
            {
               param1.appendChild(_loc8_);
            }
            _loc6_++;
         }
      }
      
      public function SerializeGraphic(param1:XMLNode, param2:Graphic) : void
      {
         param1.attributes.className = getQualifiedClassName(param2);
         var _loc3_:XMLNode = new XMLNode(1,"properties");
         if(this.SerializeEntityProperties(_loc3_,param2,new (Utils.GetClass(param2))()))
         {
            param1.appendChild(_loc3_);
         }
      }
      
      public function SerializeCollision(param1:XMLNode, param2:Collision) : void
      {
         var _loc3_:XMLNode = null;
         var _loc4_:Shape = null;
         if(!(param2.GetShape() is AxisAlignedBoxShape))
         {
            param1.attributes.shapeClassName = getQualifiedClassName(param2.GetShape());
         }
         if(param2.GetTypeMask() != Collision.WALL)
         {
            param1.attributes.typeMask = param2.GetTypeMask();
         }
         if(!param2.IsCreatedFromGraphic())
         {
            _loc3_ = new XMLNode(1,"properties");
            _loc4_ = param2.GetShape();
            if(_loc4_ is CircleShape)
            {
               _loc3_.attributes.radius = (_loc4_ as CircleShape).GetRadius();
            }
            else if(_loc4_ is PolygonShape)
            {
               _loc3_.attributes.points = Utils.PointArrayToString((_loc4_ as PolygonShape).GetPoints());
            }
            else if(_loc4_ is AxisAlignedBoxShape)
            {
               _loc3_.attributes.rect = Utils.RectToString((_loc4_ as AxisAlignedBoxShape).GetRectangle());
            }
            param1.appendChild(_loc3_);
         }
      }
      
      public function SerializeBehaviour(param1:XMLNode, param2:Behaviour) : void
      {
         param1.attributes.className = getQualifiedClassName(param2);
         if(!param2.IsActive())
         {
            param1.attributes.active = "false";
         }
         if(param2.GetName() != null && param2.GetName() != "")
         {
            param1.attributes.name = param2.GetName();
         }
         var _loc3_:XMLNode = new XMLNode(1,"properties");
         if(this.SerializeEntityProperties(_loc3_,param2,new (Utils.GetClass(param2))()))
         {
            param1.appendChild(_loc3_);
         }
      }
      
      public function SerializeEntityGraphic(param1:XMLNode, param2:Graphic, param3:Graphic) : Boolean
      {
         if(Utils.GetClass(param2) != Utils.GetClass(param3))
         {
            throw new IllegalOperationError("Different classes for template graphic is not supported yet");
         }
         var _loc4_:XMLNode = new XMLNode(1,"properties");
         if(this.SerializeEntityProperties(_loc4_,param2,param3))
         {
            param1.appendChild(_loc4_);
            return true;
         }
         return false;
      }
      
      public function SerializeEntityBehaviour(param1:XMLNode, param2:Behaviour, param3:Behaviour) : Boolean
      {
         if(Utils.GetClass(param2) != Utils.GetClass(param3))
         {
            throw new IllegalOperationError("Different classes for template behaviour is not supported yet");
         }
         var _loc4_:Boolean = false;
         if(param2.IsActive() != param3.IsActive())
         {
            param1.attributes.active = param2.IsActive() ? "true" : "false";
            _loc4_ = true;
         }
         var _loc5_:XMLNode = new XMLNode(1,"properties");
         if(this.SerializeEntityProperties(_loc5_,param2,param3))
         {
            param1.appendChild(_loc5_);
            _loc4_ = true;
         }
         return _loc4_;
      }
      
      public function SerializeProperties(param1:XMLNode, param2:ObjectWithProperties) : void
      {
         var _loc4_:Property = null;
         var _loc3_:int = 0;
         while(_loc3_ < param2.GetPropertyCount())
         {
            _loc4_ = param2.GetPropertyAt(_loc3_);
            param1.attributes[_loc4_.GetName()] = _loc4_.GetStringValue();
            _loc3_++;
         }
      }
      
      public function SerializeEntityProperties(param1:XMLNode, param2:ObjectWithProperties, param3:ObjectWithProperties) : Boolean
      {
         var _loc6_:Property = null;
         var _loc7_:Property = null;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         while(_loc5_ < param2.GetPropertyCount())
         {
            _loc6_ = param2.GetPropertyAt(_loc5_);
            _loc7_ = param3.GetProperty(_loc6_.GetName());
            if(_loc7_ == null)
            {
               throw new IllegalOperationError("Serializing object properties, which are missing in template is not implemented yet");
            }
            if(Utils.GetClass(_loc6_) != Utils.GetClass(_loc7_))
            {
               throw new IllegalOperationError("Serializing object properties, which are having another class in template is not implemented yet");
            }
            if(_loc6_.GetStringValue() != _loc7_.GetStringValue())
            {
               param1.attributes[_loc6_.GetName()] = _loc6_.GetStringValue();
               _loc4_ = true;
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function GetEntityBatches(param1:World) : Array
      {
         var _loc4_:Entity = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:Array = new Array();
         var _loc3_:int = 0;
         while(_loc3_ < param1.GetEntityCount())
         {
            _loc4_ = param1.GetEntity(_loc3_);
            _loc5_ = false;
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(_loc2_[_loc6_].AllowsEntity(_loc4_))
               {
                  _loc2_[_loc6_].AddEntity(_loc4_);
                  _loc5_ = true;
                  break;
               }
               _loc6_++;
            }
            if(!_loc5_)
            {
               _loc2_.push(new Batch(_loc4_));
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

