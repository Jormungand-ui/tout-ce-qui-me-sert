package FGKit.World
{
   import FGKit.Camera.Camera;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class WorldRenderer
   {
      
      private static var s_scale:Point = new Point();
      
      private static var s_position:Point = new Point();
      
      private static var s_tempMatrix:Matrix = new Matrix();
      
      private static var nanParallaxScale:Point = new Point(Number.NaN,Number.NaN);
      
      private var m_editorMode:Boolean = false;
      
      private var m_renderHiddenEntities:Boolean = false;
      
      public function WorldRenderer(param1:Boolean)
      {
         super();
         this.m_editorMode = param1;
      }
      
      private function SortByLayer(param1:Entity, param2:Entity) : int
      {
         var _loc3_:int = param1.GetLayer() - param2.GetLayer();
         if(_loc3_ != 0)
         {
            return _loc3_;
         }
         var _loc4_:int = (param1.GetY() - param2.GetY()) * 100;
         if(_loc4_ != 0)
         {
            return _loc4_;
         }
         return param1.GetX() - param2.GetX();
      }
      
      public function IsRenderHiddenEntities() : Boolean
      {
         return this.m_renderHiddenEntities;
      }
      
      public function SetRenderHiddenEntities(param1:Boolean) : void
      {
         this.m_renderHiddenEntities = param1;
      }
      
      public function Render(param1:World, param2:BitmapData, param3:Camera) : void
      {
         var _loc7_:Entity = null;
         var _loc8_:Graphic = null;
         var _loc9_:Point = null;
         var _loc4_:Array = param3.GetVisibleEntities(param1);
         _loc4_.sort(this.SortByLayer);
         var _loc5_:Point = nanParallaxScale;
         var _loc6_:Matrix = null;
         for each(_loc7_ in _loc4_)
         {
            if(!(!this.m_renderHiddenEntities && !_loc7_.IsVisible()))
            {
               _loc8_ = _loc7_.GetGraphic();
               if(this.m_editorMode && _loc7_.GetTemplate().GetEditorGraphic() != null)
               {
                  _loc8_ = _loc7_.GetTemplate().GetEditorGraphic();
               }
               if(_loc8_ != null)
               {
                  _loc9_ = _loc7_.GetParallaxScale();
                  if(!_loc9_.equals(_loc5_))
                  {
                     _loc5_ = _loc9_;
                     _loc6_ = param3.GetViewMatrix(_loc9_);
                  }
                  _loc8_.Render(param2,_loc7_.GetTransform(),_loc6_);
               }
            }
         }
      }
   }
}

