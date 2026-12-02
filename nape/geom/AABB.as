package nape.geom
{
   import flash.Boot;
   
   public class AABB
   {
      
      public var miny:Number;
      
      public var minx:Number;
      
      public var maxy:Number;
      
      public var maxx:Number;
      
      public function AABB(param1:Number = 0, param2:Number = 0, param3:Number = 0, param4:Number = 0)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         minx = param1;
         miny = param2;
         maxx = param3;
         maxy = param4;
      }
      
      public function width() : Number
      {
         return maxx - minx;
      }
      
      public function setRange(param1:Vec2, param2:Vec2) : void
      {
         minx = param1.px;
         miny = param1.py;
         maxx = param2.px;
         maxy = param2.py;
      }
      
      public function setExtents2(param1:Vec2, param2:Number, param3:Number) : void
      {
         minx = param1.px - param2;
         miny = param1.py - param3;
         maxx = param1.px + param2;
         maxy = param1.py + param3;
      }
      
      public function setExtents(param1:Vec2, param2:Vec2) : void
      {
         minx = param1.px - param2.px;
         miny = param1.py - param2.py;
         maxx = param1.px + param2.px;
         maxy = param1.py + param2.py;
      }
      
      public function intersectH(param1:AABB) : Boolean
      {
         return !(param1.minx > maxx || minx > param1.maxx);
      }
      
      public function intersect(param1:AABB) : Boolean
      {
         return !(param1.miny > maxy || miny > param1.maxy || param1.minx > maxx || minx > param1.maxx);
      }
      
      public function height() : Number
      {
         return maxy - miny;
      }
      
      public function contains2(param1:Number, param2:Number) : Boolean
      {
         return !(param2 < miny || param2 > maxy || param1 < minx || param1 > maxx);
      }
      
      public function contains(param1:Vec2) : Boolean
      {
         return !(param1.py < miny || param1.py > maxy || param1.px < minx || param1.px > maxx);
      }
      
      public function combine(param1:AABB) : void
      {
         if(param1.minx < minx)
         {
            minx = param1.minx;
         }
         if(param1.maxx > maxx)
         {
            maxx = param1.maxx;
         }
         if(param1.miny < miny)
         {
            miny = param1.miny;
         }
         if(param1.maxy > maxy)
         {
            maxy = param1.maxy;
         }
      }
   }
}

