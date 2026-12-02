package FGKit.Graphics
{
   import Box2D.Common.Math.b2Vec2;
   import Box2D.Dynamics.Contacts.b2ContactResult;
   import FGKit.Messages.CollisionMessage;
   import FGKit.Messages.Message;
   import FGKit.Properties.IntProperty;
   import FGKit.Properties.PointArrayProperty;
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   import FGKit.World.Collision;
   import FGKit.World.Entity;
   import FGKit.World.Graphic;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class JellyShapeGraphic extends Graphic
   {
      
      private var m_localBounds:Rectangle = new Rectangle(Number.NaN);
      
      private var m_basePointPositions:Array;
      
      private var m_currentPointPositions:Array;
      
      private var m_pointSpeeds:Array;
      
      private var m_prevEntityTransform:Matrix;
      
      public function JellyShapeGraphic()
      {
         super();
         AddProperty(PointArrayProperty.Create("points",[]));
         AddProperty(IntProperty.Create("fillColor",4291611852));
      }
      
      override public function IsUpdatable() : Boolean
      {
         return true;
      }
      
      override public function OnPropertyChanged(param1:String) : void
      {
         var _loc2_:int = 0;
         if(param1 == "points")
         {
            this.m_localBounds.x = Number.NaN;
            this.m_basePointPositions = Utils.CloneArrayDeep(GetArrayPropertyValue("points"));
            this.m_currentPointPositions = null;
            this.m_pointSpeeds = [];
            _loc2_ = 0;
            while(_loc2_ < this.m_basePointPositions.length)
            {
               this.m_pointSpeeds.push(new Point());
               _loc2_++;
            }
            dispatchEvent(new Event(Graphic.SHAPE_CHANGED));
         }
      }
      
      override public function GetWidth() : int
      {
         return this.GetLocalBounds().width;
      }
      
      override public function GetHeight() : int
      {
         return this.GetLocalBounds().height;
      }
      
      private function UpdateLocalBounds() : void
      {
         var _loc1_:Array = GetArrayPropertyValue("points");
         Utils.GetPolygonBounds(_loc1_,this.m_localBounds);
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         if(isNaN(this.m_localBounds.x))
         {
            this.UpdateLocalBounds();
         }
         return this.m_localBounds;
      }
      
      private function CalcForce(param1:Point, param2:Point, param3:Number, param4:Number, param5:Number) : Point
      {
         var _loc6_:Number = Utils.Distance(param1,param2);
         var _loc7_:Number = _loc6_ / param3;
         var _loc8_:Point = param2.subtract(param1);
         if(_loc8_.length <= 0.001)
         {
            return new Point(0,0);
         }
         if(_loc7_ > 1)
         {
            _loc8_.x *= _loc7_ * param4;
            _loc8_.y *= _loc7_ * param4;
         }
         else if(_loc7_ > 0)
         {
            _loc8_.x *= param5 / -_loc7_;
            _loc8_.y *= param5 / -_loc7_;
         }
         return _loc8_;
      }
      
      override public function AcceptMessage(param1:Message) : Boolean
      {
         var _loc2_:b2ContactResult = null;
         var _loc3_:Entity = null;
         var _loc4_:Point = null;
         var _loc5_:b2Vec2 = null;
         var _loc6_:Point = null;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         if(this.m_currentPointPositions == null)
         {
            return false;
         }
         if(param1 is CollisionMessage)
         {
            _loc2_ = (param1 as CollisionMessage).GetContacts()[0];
            _loc3_ = (_loc2_.shape1.GetBody().GetUserData() as Behaviour).GetEntity();
            _loc4_ = new Point(_loc2_.normal.x,_loc2_.normal.y);
            _loc5_ = _loc2_.shape1.GetBody().GetLinearVelocity().Copy();
            _loc5_.Subtract(_loc2_.shape2.GetBody().GetLinearVelocity());
            if(_loc3_ != GetEntity())
            {
               _loc5_ = _loc5_.Negative();
            }
            _loc6_ = new Point(_loc5_.x,_loc5_.y);
            Utils.Project(_loc6_.clone(),_loc4_,_loc6_);
            if(Utils.Dot(_loc6_,GetEntity().GetPosition().subtract(new Point(_loc2_.position.x / Utils.PhysicsScale,_loc2_.position.y / Utils.PhysicsScale))) < 0)
            {
               return true;
            }
            (param1 as CollisionMessage).GetSender().GetGraphic() is JellyShapeGraphic;
            _loc6_.x *= 0.5;
            _loc6_.y *= 0.5;
            _loc7_ = 0;
            while(_loc7_ < this.m_currentPointPositions.length)
            {
               _loc8_ = Utils.Distance(this.m_currentPointPositions[_loc7_],new Point(_loc2_.position.x / Utils.PhysicsScale,_loc2_.position.y / Utils.PhysicsScale));
               _loc9_ = 1 - _loc8_ * 0.02;
               if(_loc9_ > 0)
               {
               }
               _loc7_++;
            }
            return true;
         }
         return false;
      }
      
      private function Step(param1:Number) : void
      {
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc4_:Point = new Point(0,10);
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < this.m_currentPointPositions.length)
         {
            _loc5_.push(new Point());
            _loc6_++;
         }
         var _loc7_:Array = [];
         GetEntity().GetWorld().GetCollider().GetEntityContacts(GetEntity(),GetEntity().GetCollisionAt(0),Collision.WALL,_loc7_);
         _loc6_ = 0;
         while(_loc6_ < this.m_currentPointPositions.length)
         {
            _loc8_ = GetEntity().GetTransform().transformPoint(this.m_basePointPositions[_loc6_]);
            _loc9_ = _loc8_.subtract(this.m_currentPointPositions[_loc6_]);
            _loc9_.normalize(Utils.DistanceSq(_loc8_,this.m_currentPointPositions[_loc6_]));
            _loc10_ = _loc9_.clone();
            _loc10_.normalize(1);
            _loc11_ = this.m_basePointPositions[_loc6_].clone();
            _loc11_.normalize(1);
            _loc12_ = (Utils.Dot(_loc10_,_loc11_) + 1) * 0.5;
            _loc13_ = 10 + 10 * _loc12_ * 5;
            _loc9_.x *= _loc13_;
            _loc9_.y *= _loc13_;
            _loc5_[_loc6_].x += _loc9_.x;
            _loc5_[_loc6_].y += _loc9_.y;
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < this.m_currentPointPositions.length)
         {
            _loc9_ = _loc5_[_loc6_];
            this.m_pointSpeeds[_loc6_].x += _loc9_.x * param1;
            this.m_pointSpeeds[_loc6_].y += _loc9_.y * param1;
            this.m_pointSpeeds[_loc6_].x *= 0.97;
            this.m_pointSpeeds[_loc6_].y *= 0.97;
            this.m_currentPointPositions[_loc6_].x += this.m_pointSpeeds[_loc6_].x * param1;
            this.m_currentPointPositions[_loc6_].y += this.m_pointSpeeds[_loc6_].y * param1;
            _loc6_++;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc4_:Point = null;
         if(this.m_currentPointPositions == null)
         {
            this.m_currentPointPositions = [];
            for each(_loc4_ in this.m_basePointPositions)
            {
               this.m_currentPointPositions.push(GetEntity().GetTransform().transformPoint(_loc4_));
            }
         }
         var _loc3_:int = 0;
         while(_loc3_ < 15)
         {
            this.Step(param1 / 15);
            _loc3_++;
         }
      }
      
      override public function Render(param1:BitmapData, param2:Matrix, param3:Matrix) : void
      {
         if(this.m_currentPointPositions == null)
         {
            Helper.RenderPolygon(param1,this.m_basePointPositions,4278190080,GetIntPropertyValue("fillColor"),3,null,Utils.Concat(param2,param3),true);
         }
         else
         {
            Helper.RenderPolygon(param1,this.m_currentPointPositions,4278190080,GetIntPropertyValue("fillColor"),3,null,param3);
         }
      }
   }
}

