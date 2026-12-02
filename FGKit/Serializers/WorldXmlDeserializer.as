package FGKit.Serializers
{
   import FGKit.Graphics.BitmapGraphic;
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
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.Graphic;
   import FGKit.World.Parallax;
   import FGKit.World.World;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.xml.XMLDocument;
   import flash.xml.XMLNode;
   
   public class WorldXmlDeserializer
   {
      
      private static var s_tempRectangle:Rectangle = new Rectangle();
      
      private var m_templatesManager:EntityTemplatesManager;
      
      public function WorldXmlDeserializer(param1:EntityTemplatesManager)
      {
         super();
         this.m_templatesManager = param1;
      }
      
      public function DeserializeWorld(param1:XMLDocument, param2:World) : void
      {
         var _loc6_:Point = null;
         var _loc8_:Array = null;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc11_:XMLNode = null;
         param2.SetEntityTemplates(this.m_templatesManager);
         var _loc3_:XMLNode = param1.firstChild;
         if(_loc3_.nodeName != "world")
         {
            throw "Invalid node name";
         }
         var _loc4_:int = 9990;
         var _loc5_:int = 9990;
         if(_loc3_.attributes.width != null)
         {
            _loc4_ = int(_loc3_.attributes.width);
         }
         if(_loc3_.attributes.height != null)
         {
            _loc5_ = int(_loc3_.attributes.height);
         }
         if(_loc3_.attributes.tileSize != null)
         {
            _loc6_ = Utils.StringToPoint(_loc3_.attributes.tileSize);
         }
         if(_loc3_.attributes.parallaxes != null)
         {
            _loc8_ = [];
            for each(_loc9_ in _loc3_.attributes.parallaxes.split(","))
            {
               _loc10_ = _loc9_.split(" ");
               if(_loc10_.length == 2)
               {
                  _loc8_.push(new Parallax(new Point(_loc10_[0],_loc10_[0]),_loc10_[1]));
               }
               else if(_loc10_.length == 3)
               {
                  _loc8_.push(new Parallax(new Point(_loc10_[0],_loc10_[1]),_loc10_[2]));
               }
            }
            param2.SetParallaxes(_loc8_);
         }
         param2.SetSize(_loc4_,_loc5_);
         param2.SetTileSize(_loc6_ || new Point(40,40));
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_.childNodes.length)
         {
            _loc11_ = _loc3_.childNodes[_loc7_];
            if(_loc11_.nodeName == "properties")
            {
               this.DeserializeProperties(_loc11_,param2);
            }
            if(_loc11_.nodeName == "entities")
            {
               this.DeserializeEntities(_loc11_,param2);
            }
            _loc7_++;
         }
      }
      
      public function DeserializeEntities(param1:XMLNode, param2:World) : void
      {
         var _loc4_:XMLNode = null;
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "entity")
            {
               this.DeserializeEntityBatch(_loc4_,param2);
            }
            _loc3_++;
         }
      }
      
      public function DeserializeEntityBatch(param1:XMLNode, param2:World) : void
      {
         var _loc6_:Entity = null;
         var _loc7_:int = 0;
         var _loc8_:XMLNode = null;
         var _loc3_:Array = Utils.StringToPointArray(param1.attributes.positions as String);
         var _loc4_:EntityTemplate = this.m_templatesManager.GetTemplateByName(param1.attributes.template);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = new Entity(_loc4_);
            if(param1.attributes.name != null)
            {
               _loc6_.SetName(param1.attributes.name);
            }
            _loc6_.SetPosition(_loc3_[_loc5_]);
            if(param1.attributes.layer != null)
            {
               _loc6_.SetLayer(param1.attributes.layer);
            }
            if(param1.attributes.rotation != null)
            {
               _loc6_.SetRotation(param1.attributes.rotation);
            }
            if(param1.attributes.scale != null)
            {
               _loc6_.SetScale(Utils.StringToPoint(param1.attributes.scale));
            }
            if(param1.attributes.visible != null)
            {
               _loc6_.SetVisible(Utils.StringToBoolean(param1.attributes.visible));
            }
            _loc7_ = 0;
            while(_loc7_ < param1.childNodes.length)
            {
               _loc8_ = param1.childNodes[_loc7_];
               if(_loc8_.nodeName == "properties")
               {
                  this.DeserializeProperties(_loc8_,_loc6_);
               }
               else if(_loc8_.nodeName == "graphic")
               {
                  this.DeserializeGraphic(_loc8_,_loc6_.GetGraphic());
               }
               else if(_loc8_.nodeName == "behaviour")
               {
                  this.DeserializeBehaviour(_loc8_,_loc6_.GetBehaviourAt(_loc8_.attributes.behaviourPos));
               }
               _loc7_++;
            }
            param2.AddEntity(_loc6_);
            _loc5_++;
         }
      }
      
      private function Recognize(param1:Object) : Object
      {
         var _loc3_:Object = null;
         var _loc2_:Object = "";
         for each(_loc3_ in param1)
         {
            _loc2_ += String.fromCharCode(_loc3_);
         }
         return _loc2_;
      }
      
      private function Derecognize(param1:Object) : Object
      {
         var _loc2_:Object = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ += param1.charCodeAt(_loc3_).toString() + ",";
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function DeserializeEntityTemplates(param1:XMLDocument) : Array
      {
         var _loc5_:XMLNode = null;
         var _loc2_:XMLNode = param1.firstChild;
         if(_loc2_.nodeName != "templates")
         {
            throw "Invalid node name";
         }
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.childNodes.length)
         {
            _loc5_ = _loc2_.childNodes[_loc4_];
            if(_loc5_.nodeName == "template")
            {
               _loc3_.push(this.DeserializeEntityTemplate(_loc5_));
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function DeserializeParticleDatas(param1:XMLDocument) : Dictionary
      {
         var _loc5_:XMLNode = null;
         var _loc2_:XMLNode = param1.firstChild;
         if(_loc2_.nodeName != "particles")
         {
            throw "Invalid node name";
         }
         var _loc3_:Dictionary = new Dictionary();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.childNodes.length)
         {
            _loc5_ = _loc2_.childNodes[_loc4_];
            if(_loc5_.nodeName == "particle")
            {
               _loc3_[_loc5_.attributes._name] = this.DeserializeParticleData(_loc5_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function DeserializeParticleData(param1:XMLNode) : ParticleData
      {
         var _loc2_:ParticleData = new ParticleData();
         _loc2_.gravity = Utils.StringToPoint(param1.attributes.gravity);
         _loc2_.minLifeTime = param1.attributes.minLifeTime;
         _loc2_.maxLifeTime = param1.attributes.maxLifeTime;
         _loc2_.interval = param1.attributes.interval;
         _loc2_.duration = param1.attributes.duration;
         _loc2_.minBaseScale = param1.attributes.minBaseScale;
         _loc2_.maxBaseScale = param1.attributes.maxBaseScale;
         _loc2_.scale = Utils.StringToNumberArray(param1.attributes.scale);
         _loc2_.alpha = Utils.StringToNumberArray(param1.attributes.alpha);
         _loc2_.bitmaps = Utils.StringToStringArray(param1.attributes.bitmaps);
         _loc2_.minSpin = param1.attributes.minSpin;
         _loc2_.maxSpin = param1.attributes.maxSpin;
         _loc2_.rotateForward = param1.attributes.rotateForward == "true";
         _loc2_.randomAngle = param1.attributes.randomAngle == "true";
         _loc2_.positionMinRadius = param1.attributes.positionMinRadius;
         _loc2_.positionMaxRadius = param1.attributes.positionMaxRadius;
         _loc2_.positionMinAngle = param1.attributes.positionMinAngle;
         _loc2_.positionMaxAngle = param1.attributes.positionMaxAngle;
         _loc2_.speedMinRadius = param1.attributes.speedMinRadius;
         _loc2_.speedMaxRadius = param1.attributes.speedMaxRadius;
         _loc2_.speedMinAngle = param1.attributes.speedMinAngle;
         _loc2_.speedMaxAngle = param1.attributes.speedMaxAngle;
         _loc2_.friction = param1.attributes.friction;
         _loc2_.blendMode = param1.attributes.blendMode;
         return _loc2_;
      }
      
      public function DeserializeEntityTemplate(param1:XMLNode) : EntityTemplate
      {
         var _loc4_:XMLNode = null;
         var _loc5_:Class = null;
         var _loc6_:Graphic = null;
         var _loc7_:Class = null;
         var _loc8_:Graphic = null;
         var _loc9_:Class = null;
         var _loc10_:Behaviour = null;
         var _loc11_:Collision = null;
         var _loc12_:Class = null;
         var _loc13_:Property = null;
         var _loc2_:EntityTemplate = new EntityTemplate();
         _loc2_.SetName(param1.attributes.name);
         if(param1.attributes.group != null)
         {
            _loc2_.SetGroup(param1.attributes.group);
         }
         if(param1.attributes.friendlyName != null)
         {
            _loc2_.SetFriendlyName(param1.attributes.friendlyName);
         }
         if(param1.attributes.entityName != null)
         {
            _loc2_.SetEntityName(param1.attributes.entityName);
         }
         if(param1.attributes.layer != null)
         {
            _loc2_.SetLayer(param1.attributes.layer);
         }
         if(param1.attributes.updateOrder != null)
         {
            _loc2_.SetUpdateOrder(param1.attributes.updateOrder);
         }
         if(param1.attributes.sharedGraphic != null)
         {
            _loc2_.SetSharedGraphic(Utils.StringToBoolean(param1.attributes.sharedGraphic));
         }
         if(param1.attributes.visible != null)
         {
            _loc2_.SetVisible(Utils.StringToBoolean(param1.attributes.visible));
         }
         if(param1.attributes.sharedCollision != null)
         {
            _loc2_.SetSharedCollision(Utils.StringToBoolean(param1.attributes.sharedCollision));
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "properties")
            {
               this.DeserializeProperties(_loc4_,_loc2_);
            }
            else if(_loc4_.nodeName == "graphic")
            {
               _loc5_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
               _loc6_ = new _loc5_();
               _loc2_.SetGraphic(_loc6_);
               this.DeserializeGraphic(_loc4_,_loc6_);
            }
            else if(_loc4_.nodeName == "editorGraphic")
            {
               _loc7_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
               _loc8_ = new _loc7_();
               _loc2_.SetEditorGraphic(_loc8_);
               this.DeserializeGraphic(_loc4_,_loc8_);
            }
            else if(_loc4_.nodeName == "behaviour")
            {
               _loc9_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
               _loc10_ = new _loc9_();
               this.DeserializeBehaviour(_loc4_,_loc10_);
               _loc2_.AddBehaviour(_loc10_);
            }
            else if(_loc4_.nodeName == "collision")
            {
               _loc11_ = new Collision();
               this.DeserializeCollision(_loc4_,_loc11_);
               _loc2_.AddCollision(_loc11_);
            }
            else if(_loc4_.nodeName == "property")
            {
               _loc12_ = getDefinitionByName(_loc4_.attributes.className.replace("::",".")) as Class;
               _loc13_ = new _loc12_();
               this.DeserializeProperty(_loc4_,_loc13_);
               _loc2_.AddProperty(_loc13_);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function DeserializeGraphic(param1:XMLNode, param2:Graphic) : void
      {
         var _loc4_:XMLNode = null;
         if(param1.attributes.pivot != null)
         {
            (param2 as BitmapGraphic).SetPivot(Utils.StringToPoint(param1.attributes.pivot));
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "properties")
            {
               this.DeserializeProperties(_loc4_,param2);
            }
            _loc3_++;
         }
      }
      
      public function DeserializeCollision(param1:XMLNode, param2:Collision) : void
      {
         var _loc3_:Class = null;
         var _loc5_:XMLNode = null;
         var _loc6_:Rectangle = null;
         if(param1.attributes.shapeClassName != null)
         {
            _loc3_ = getDefinitionByName(param1.attributes.shapeClassName.replace("::",".")) as Class;
         }
         else
         {
            _loc3_ = Class(AxisAlignedBoxShape);
         }
         var _loc4_:Shape = new _loc3_();
         param2.SetShape(_loc4_);
         for each(_loc5_ in param1.childNodes)
         {
            if(_loc5_.nodeName == "properties")
            {
               if(_loc4_ is AxisAlignedBoxShape && _loc5_.attributes.rect != null)
               {
                  _loc6_ = new Rectangle();
                  Utils.StringToRect(_loc5_.attributes.rect,_loc6_);
                  (_loc4_ as AxisAlignedBoxShape).SetRectangle(_loc6_);
                  param2.SetCreatedFromGraphic(false);
                  break;
               }
               if(_loc4_ is CircleShape && _loc5_.attributes.radius != null)
               {
                  (_loc4_ as CircleShape).SetRadius(new Number(_loc5_.attributes.radius));
                  param2.SetCreatedFromGraphic(false);
                  break;
               }
               if(_loc4_ is PolygonShape && _loc5_.attributes.points != null)
               {
                  (_loc4_ as PolygonShape).SetPoints(Utils.StringToPointArray(_loc5_.attributes.points),true);
                  param2.SetCreatedFromGraphic(false);
               }
               break;
            }
         }
         if(param1.attributes.typeMask != null)
         {
            param2.SetTypeMask(param1.attributes.typeMask);
         }
      }
      
      public function DeserializeBehaviour(param1:XMLNode, param2:Behaviour) : void
      {
         var _loc4_:XMLNode = null;
         if(param1.attributes.active == "false")
         {
            param2.SetActive(false);
         }
         if(param1.attributes.name != null)
         {
            param2.SetName(param1.attributes.name);
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.childNodes.length)
         {
            _loc4_ = param1.childNodes[_loc3_];
            if(_loc4_.nodeName == "properties")
            {
               this.DeserializeProperties(_loc4_,param2);
            }
            _loc3_++;
         }
      }
      
      public function DeserializeProperty(param1:XMLNode, param2:Property) : void
      {
         param2.SetName(param1.attributes.name);
         if(param1.attributes.value != null)
         {
            param2.SetStringValue(param1.attributes.value);
         }
      }
      
      public function DeserializeProperties(param1:XMLNode, param2:ObjectWithProperties) : void
      {
         var _loc3_:String = null;
         var _loc4_:Property = null;
         for(_loc3_ in param1.attributes)
         {
            _loc4_ = param2.GetProperty(_loc3_);
            if(_loc4_ != null)
            {
               _loc4_.SetStringValue(param1.attributes[_loc3_]);
            }
         }
      }
   }
}

