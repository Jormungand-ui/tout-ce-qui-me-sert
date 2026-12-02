package nape.geom
{
   import flash.Boot;
   
   public class Ray
   {
      
      public var vy:Number;
      
      public var vx:Number;
      
      public var ay:Number;
      
      public var ax:Number;
      
      public function Ray(param1:Vec2 = undefined, param2:Vec2 = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         ax = param1.px;
         ay = param1.py;
         vx = param2.px;
         vy = param2.py;
      }
   }
}

