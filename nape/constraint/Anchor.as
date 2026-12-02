package nape.constraint
{
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   
   public class Anchor
   {
      
      public var pa:Vec2;
      
      public var la:Vec2;
      
      public var b:PhysObj;
      
      public function Anchor(param1:Vec2 = undefined, param2:Vec2 = undefined, param3:PhysObj = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         la = param1;
         pa = param2;
         b = param3;
      }
   }
}

