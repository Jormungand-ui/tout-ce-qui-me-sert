package FGKit.World
{
   import FGKit.Camera.Camera;
   import FGKit.Graphics.Helper;
   import FGKit.Shapes.Shape;
   import FGKit.Shapes.ShapeCollider;
   import FGKit.Shapes.ShapeContact;
   import FGKit.Utils;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   
   public class WorldCollider
   {
      
      private static var s_tempPoint:Point = new Point();
      
      private static var s_tempRect:Rectangle = new Rectangle();
      
      private static var s_tempMatrix:Matrix = new Matrix();
      
      private var s_rayCastNormal:Point = new Point();
      
      private var m_world:World;
      
      private var m_foundContacts:Array = new Array();
      
      public var IsRenderContacts:Boolean = false;
      
      public function WorldCollider(param1:World)
      {
         super();
         this.m_world = param1;
      }
      
      private function GetShapeVSEntityContacts(param1:Shape, param2:Matrix, param3:Entity, param4:int, param5:Array) : void
      {
         var _loc12_:Collision = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:ShapeContact = null;
         var _loc16_:EntityContact = null;
         var _loc6_:Vector.<ShapeContact> = new Vector.<ShapeContact>();
         var _loc7_:Matrix = param3.GetTransform();
         var _loc8_:Vector.<Collision> = param3.GetCollisions();
         var _loc9_:int = int(_loc8_.length);
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         while(_loc11_ < _loc9_)
         {
            _loc12_ = _loc8_[_loc11_];
            if(!(!_loc12_.enabled || (_loc12_.typeMask & param4) == 0))
            {
               ShapeCollider.Collide(param1,param2,_loc12_.GetShape(),_loc7_,_loc6_);
               _loc13_ = int(_loc6_.length);
               _loc14_ = _loc10_;
               while(_loc14_ < _loc13_)
               {
                  _loc15_ = _loc6_[_loc14_];
                  _loc15_.worldPosition = param2.transformPoint(_loc15_.position);
                  _loc16_ = new EntityContact();
                  _loc16_.collision = _loc12_;
                  _loc16_.entity = param3;
                  _loc16_.contact = _loc15_;
                  param5.push(_loc16_);
                  _loc14_++;
               }
               _loc10_ = _loc13_;
            }
            _loc11_++;
         }
      }
      
      private function GetShapeVsEntitiesContacts(param1:Entity, param2:Shape, param3:Matrix, param4:Array, param5:int, param6:Array) : void
      {
         var _loc7_:Entity = null;
         for each(_loc7_ in param4)
         {
            if(_loc7_ != param1)
            {
               this.GetShapeVSEntityContacts(param2,param3,_loc7_,param5,param6);
            }
         }
      }
      
      private function _GetMovingEntityContacts(param1:Entity, param2:Point, param3:Collision, param4:Array, param5:Array) : Number
      {
         var _loc8_:Point = null;
         var _loc9_:EntityContact = null;
         var _loc10_:EntityContact = null;
         var _loc6_:Shape = param3.GetShape();
         s_tempMatrix = param1.GetTransform();
         while(true)
         {
            _loc8_ = s_tempPoint;
            s_tempMatrix.tx = param1.GetX() + param2.x * 1;
            s_tempMatrix.ty = param1.GetY() + param2.y * 1;
            this.GetShapeVsEntitiesContacts(param1,_loc6_,s_tempMatrix,param4,4294967295,param5);
            if(param5.length <= 0)
            {
               break;
            }
            _loc9_ = param5[0];
            for each(_loc10_ in param5)
            {
               if(_loc10_.contact.depth > _loc9_.contact.depth)
               {
                  _loc9_ = _loc10_;
               }
            }
            if(_loc9_.contact.depth < 5)
            {
               return 1;
            }
         }
         return 1;
      }
      
      public function GetMovingEntityContacts(param1:Entity, param2:Point, param3:Collision, param4:Array) : Number
      {
         var _loc9_:EntityContact = null;
         var _loc5_:Rectangle = param1.GetWorldBounds();
         s_tempRect.left = _loc5_.left;
         s_tempRect.right = _loc5_.right;
         s_tempRect.bottom = _loc5_.bottom;
         s_tempRect.top = _loc5_.top;
         if(param2.x > 0)
         {
            s_tempRect.right += param2.x;
         }
         else
         {
            s_tempRect.left += param2.x;
         }
         if(param2.y > 0)
         {
            s_tempRect.bottom += param2.y;
         }
         else
         {
            s_tempRect.top += param2.y;
         }
         var _loc6_:int = param1.GetLayer();
         var _loc7_:Array = this.m_world.GetEntitiesInRect(s_tempRect,int.MIN_VALUE,int.MAX_VALUE);
         var _loc8_:Number = this._GetMovingEntityContacts(param1,param2,param3,_loc7_,param4);
         if(this.IsRenderContacts)
         {
            for each(_loc9_ in param4)
            {
               this.m_foundContacts.push(_loc9_);
            }
         }
         return _loc8_;
      }
      
      public function GetShapeContacts(param1:Shape, param2:Matrix, param3:int, param4:Array) : void
      {
         var _loc7_:EntityContact = null;
         var _loc5_:Rectangle = s_tempRect;
         Utils.TransformAABB(param1.GetLocalBounds(),param2,s_tempRect);
         var _loc6_:Array = this.m_world.GetEntitiesInRect(_loc5_,int.MIN_VALUE,int.MAX_VALUE);
         this.GetShapeVsEntitiesContacts(null,param1,param2,_loc6_,param3,param4);
         if(this.IsRenderContacts)
         {
            for each(_loc7_ in param4)
            {
               this.m_foundContacts.push(_loc7_);
            }
         }
      }
      
      public function GetEntityContacts(param1:Entity, param2:Collision, param3:int, param4:Array) : void
      {
         var _loc8_:EntityContact = null;
         var _loc5_:Shape = param2.GetShape();
         var _loc6_:Rectangle = param1.GetWorldBounds();
         var _loc7_:Array = this.m_world.GetEntitiesInRect(_loc6_,int.MIN_VALUE,int.MAX_VALUE);
         this.GetShapeVsEntitiesContacts(param1,param2.GetShape(),param1.GetTransform(),_loc7_,param3,param4);
         if(this.IsRenderContacts)
         {
            for each(_loc8_ in param4)
            {
               this.m_foundContacts.push(_loc8_);
            }
         }
      }
      
      public function TestPoint(param1:Point, param2:int, param3:Entity, param4:Array) : void
      {
         var _loc6_:Entity = null;
         var _loc7_:Collision = null;
         s_tempRect.x = param1.x;
         s_tempRect.y = param1.y;
         s_tempRect.width = 1;
         s_tempRect.height = 1;
         var _loc5_:Array = this.m_world.GetEntitiesInRect(s_tempRect,int.MIN_VALUE,int.MAX_VALUE);
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_ != param3)
            {
               for each(_loc7_ in _loc6_.GetCollisions())
               {
                  if(!(!_loc7_.IsEnabled() || (_loc7_.GetTypeMask() & param2) == 0))
                  {
                     if(ShapeCollider.TestPoint(_loc7_.GetShape(),_loc6_.GetTransform(),param1))
                     {
                        param4.push(_loc6_);
                        break;
                     }
                  }
               }
            }
         }
      }
      
      public function CastRay(param1:Point, param2:Point, param3:int, param4:Entity, param5:Point = null) : Number
      {
         var _loc8_:Entity = null;
         var _loc9_:Collision = null;
         var _loc10_:Number = NaN;
         var _loc6_:Number = Number.MAX_VALUE;
         Utils.GetPolygonBounds([param1,param2],s_tempRect);
         var _loc7_:Array = this.m_world.GetEntitiesInRect(s_tempRect,int.MIN_VALUE,int.MAX_VALUE);
         for each(_loc8_ in _loc7_)
         {
            if(_loc8_ != param4)
            {
               for each(_loc9_ in _loc8_.GetCollisions())
               {
                  if(!(!_loc9_.IsEnabled() || (_loc9_.GetTypeMask() & param3) == 0))
                  {
                     _loc10_ = ShapeCollider.CastRay(_loc9_.GetShape(),_loc8_.GetTransform(),param1,param2,this.s_rayCastNormal);
                     if(_loc10_ < _loc6_)
                     {
                        _loc6_ = _loc10_;
                        if(param5 != null)
                        {
                           param5.x = this.s_rayCastNormal.x;
                           param5.y = this.s_rayCastNormal.y;
                        }
                     }
                  }
               }
            }
         }
         return _loc6_;
      }
      
      public function Update() : void
      {
         this.m_foundContacts.length = 0;
      }
      
      public function RenderContacts(param1:BitmapData, param2:Camera) : void
      {
         var _loc3_:EntityContact = null;
         var _loc4_:Point = null;
         var _loc5_:ShapeContact = null;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         var _loc8_:TextFormat = null;
         if(this.IsRenderContacts)
         {
            for each(_loc3_ in this.m_foundContacts)
            {
               _loc4_ = _loc3_.entity.GetParallaxScale();
               _loc5_ = _loc3_.contact;
               param2.PointWorldToScreen(_loc5_.worldPosition,s_tempPoint,_loc4_);
               _loc6_ = _loc5_.normal.clone();
               _loc6_.normalize(20);
               param2.PointWorldToScreen(_loc5_.worldPosition.add(_loc6_),_loc6_,_loc4_);
               _loc7_ = _loc5_.normal.clone();
               _loc7_.normalize(_loc5_.depth);
               param2.PointWorldToScreen(_loc5_.worldPosition.add(_loc7_),_loc7_,_loc4_);
               Helper.RenderLine(param1,s_tempPoint,_loc6_,4294901760,2);
               Helper.RenderLine(param1,s_tempPoint,_loc7_,4278255615,2);
               _loc8_ = new TextFormat();
               _loc8_.size = 12;
               Helper.RenderText(param1,_loc3_.contact.depth.toString(),_loc8_,_loc6_.x,_loc6_.y,100,20);
            }
         }
      }
   }
}

