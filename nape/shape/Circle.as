package nape.shape
{
   import flash.Boot;
   import nape.geom.AABB;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   
   public class Circle extends Shape
   {
      
      public var rolling:Boolean;
      
      public var r:Number;
      
      public var offset:Vec2;
      
      public var centre:Vec2;
      
      public function Circle(param1:Number = 0, param2:Vec2 = undefined, param3:Material = undefined, param4:int = 16777215, param5:int = 0)
      {
         if(!Boot.skip_constructor)
         {
            super(0,param3,param4,param5);
            circle = this;
            r = param1;
            if(param2 == null)
            {
               offset = new Vec2(0,0);
            }
            else
            {
               offset = new Vec2(param2.px,param2.py);
            }
            var _loc6_:Vec2 = offset;
            centre = new Vec2(_loc6_.px,_loc6_.py);
            rolling = true;
            area = Math.PI * r * r;
         }
      }
      
      public function update() : void
      {
         var _loc1_:Vec2 = offset;
         var _loc2_:Vec2 = centre;
         var _temp_2:* = _loc2_;
         var _temp_1:* = body.px;
         var _loc3_:Body = body;
         _temp_2.px = _temp_1 + (_loc1_.px * _loc3_.roty - _loc1_.py * _loc3_.rotx);
         var _temp_4:* = _loc2_;
         var _temp_3:* = body.py;
         _loc3_ = body;
         _temp_4.py = _temp_3 + (_loc1_.px * _loc3_.rotx + _loc1_.py * _loc3_.roty);
         var _loc4_:AABB = aabb;
         _loc1_ = centre;
         var _loc5_:Number = r;
         var _loc6_:Number = r;
         _loc4_.minx = _loc1_.px - _loc5_;
         _loc4_.miny = _loc1_.py - _loc6_;
         _loc4_.maxx = _loc1_.px + _loc5_;
         _loc4_.maxy = _loc1_.py + _loc6_;
         _loc4_ = body.aabb;
         var _loc7_:AABB = aabb;
         if(_loc7_.minx < _loc4_.minx)
         {
            _loc4_.minx = _loc7_.minx;
         }
         if(_loc7_.maxx > _loc4_.maxx)
         {
            _loc4_.maxx = _loc7_.maxx;
         }
         if(_loc7_.miny < _loc4_.miny)
         {
            _loc4_.miny = _loc7_.miny;
         }
         if(_loc7_.maxy > _loc4_.maxy)
         {
            _loc4_.maxy = _loc7_.maxy;
         }
      }
      
      public function shift(param1:Vec2) : void
      {
         offset.px += param1.px;
         offset.py += param1.py;
         var _loc2_:Vec2 = offset;
         var _loc3_:Vec2 = centre;
         var _temp_4:* = _loc3_;
         var _temp_3:* = body.px;
         var _loc4_:Body = body;
         _temp_4.px = _temp_3 + (_loc2_.px * _loc4_.roty - _loc2_.py * _loc4_.rotx);
         var _temp_6:* = _loc3_;
         var _temp_5:* = body.py;
         _loc4_ = body;
         _temp_6.py = _temp_5 + (_loc2_.px * _loc4_.rotx + _loc2_.py * _loc4_.roty);
         var _loc5_:AABB = aabb;
         _loc2_ = centre;
         var _loc6_:Number = r;
         var _loc7_:Number = r;
         _loc5_.minx = _loc2_.px - _loc6_;
         _loc5_.miny = _loc2_.py - _loc7_;
         _loc5_.maxx = _loc2_.px + _loc6_;
         _loc5_.maxy = _loc2_.py + _loc7_;
         _loc5_ = body.aabb;
         var _loc8_:AABB = aabb;
         if(_loc8_.minx < _loc5_.minx)
         {
            _loc5_.minx = _loc8_.minx;
         }
         if(_loc8_.maxx > _loc5_.maxx)
         {
            _loc5_.maxx = _loc8_.maxx;
         }
         if(_loc8_.miny < _loc5_.miny)
         {
            _loc5_.miny = _loc8_.miny;
         }
         if(_loc8_.maxy > _loc5_.maxy)
         {
            _loc5_.maxy = _loc8_.maxy;
         }
      }
      
      public function inertia() : Number
      {
         var _temp_1:* = r * r * 0.5;
         var _loc1_:Vec2 = offset;
         return _temp_1 + (_loc1_.px * _loc1_.px + _loc1_.py * _loc1_.py);
      }
   }
}

