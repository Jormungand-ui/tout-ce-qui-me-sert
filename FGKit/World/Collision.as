package FGKit.World
{
   import FGKit.Graphics.ShapeGraphic;
   import FGKit.Shapes.AxisAlignedBoxShape;
   import FGKit.Shapes.CircleShape;
   import FGKit.Shapes.PolygonShape;
   import FGKit.Shapes.Shape;
   import flash.errors.IllegalOperationError;
   
   public class Collision
   {
      
      public static var WALL:int = 1;
      
      public static var PLAYER_DAMAGE:int = 2;
      
      public static var PLAYER_INTERACTION:int = 4;
      
      public static var PLAYER:int = 8;
      
      public static var FLOOR:int = 128;
      
      private var m_shape:Shape;
      
      public var typeMask:int = WALL;
      
      private var m_createFromGraphic:Boolean = true;
      
      public var enabled:Boolean = true;
      
      public function Collision()
      {
         super();
      }
      
      public function SetTypeMask(param1:int) : void
      {
         this.typeMask = param1;
      }
      
      public function GetTypeMask() : int
      {
         return this.typeMask;
      }
      
      public function SetShape(param1:Shape) : void
      {
         this.m_shape = param1;
      }
      
      public function GetShape() : Shape
      {
         return this.m_shape;
      }
      
      public function IsCreatedFromGraphic() : Boolean
      {
         return this.m_createFromGraphic;
      }
      
      public function SetCreatedFromGraphic(param1:Boolean) : void
      {
         this.m_createFromGraphic = param1;
      }
      
      public function OnGraphicShapeChanged(param1:Graphic) : void
      {
         if(!this.m_createFromGraphic)
         {
            return;
         }
         if(this.m_shape is PolygonShape)
         {
            if(param1 is ShapeGraphic)
            {
               (this.m_shape as PolygonShape).SetPoints((param1 as ShapeGraphic).GetRenderPoints(),true);
            }
            else
            {
               (this.m_shape as PolygonShape).SetRectangle(param1.GetLocalBounds());
            }
         }
         else if(this.m_shape is CircleShape)
         {
            (this.m_shape as CircleShape).SetRadius(param1.GetWidth() / 2);
         }
         else
         {
            if(!(this.m_shape is AxisAlignedBoxShape))
            {
               throw new IllegalOperationError("Unknown shape class");
            }
            (this.m_shape as AxisAlignedBoxShape).SetRectangle(param1.GetLocalBounds());
         }
      }
      
      public function Clone() : Collision
      {
         var _loc1_:Collision = new Collision();
         _loc1_.m_shape = this.m_shape.Clone();
         _loc1_.typeMask = this.typeMask;
         _loc1_.m_createFromGraphic = this.m_createFromGraphic;
         _loc1_.enabled = this.enabled;
         return _loc1_;
      }
      
      public function IsEnabled() : Boolean
      {
         return this.enabled;
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         this.enabled = param1;
      }
   }
}

