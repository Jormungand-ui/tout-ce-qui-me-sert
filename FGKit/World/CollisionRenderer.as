package FGKit.World
{
   import FGKit.Camera.Camera;
   import FGKit.Shapes.ShapeRenderer;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CollisionRenderer
   {
      
      private static var interactionColor:int = 1275068671;
      
      private static var damageColor:int = 1291780096;
      
      private static var wallColor:int = 1275133696;
      
      public function CollisionRenderer()
      {
         super();
      }
      
      public function Render(param1:World, param2:BitmapData, param3:Camera) : void
      {
         var _loc4_:Entity = null;
         var _loc5_:Point = null;
         var _loc6_:int = 0;
         var _loc7_:Collision = null;
         for each(_loc4_ in param3.GetVisibleEntities(param1))
         {
            _loc5_ = _loc4_.GetParallaxScale();
            _loc6_ = 0;
            while(_loc6_ < _loc4_.GetCollisionCount())
            {
               _loc7_ = _loc4_.GetCollisionAt(_loc6_);
               if(_loc7_.GetTypeMask() & Collision.WALL)
               {
                  ShapeRenderer.RenderShape(param2,param3,_loc4_.GetCollisionAt(_loc6_).GetShape(),_loc4_.GetTransform(),_loc5_,wallColor);
               }
               if(_loc7_.GetTypeMask() & Collision.PLAYER_DAMAGE)
               {
                  ShapeRenderer.RenderShape(param2,param3,_loc4_.GetCollisionAt(_loc6_).GetShape(),_loc4_.GetTransform(),_loc5_,damageColor);
               }
               if(_loc7_.GetTypeMask() & (Collision.PLAYER_INTERACTION | Collision.PLAYER))
               {
                  ShapeRenderer.RenderShape(param2,param3,_loc4_.GetCollisionAt(_loc6_).GetShape(),_loc4_.GetTransform(),_loc5_,interactionColor);
               }
               _loc6_++;
            }
         }
      }
   }
}

