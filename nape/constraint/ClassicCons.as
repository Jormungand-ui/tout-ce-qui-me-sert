package nape.constraint
{
   import flash.Boot;
   import nape.geom.Vec2;
   import nape.phys.PhysObj;
   
   public class ClassicCons extends TwoConstraint
   {
      
      public var r2y:Number;
      
      public var r2x:Number;
      
      public var r1y:Number;
      
      public var r1x:Number;
      
      public var a2y:Number;
      
      public var a2x:Number;
      
      public var a1y:Number;
      
      public var a1x:Number;
      
      public function ClassicCons(param1:PhysObj = undefined, param2:PhysObj = undefined, param3:Vec2 = undefined, param4:Vec2 = undefined)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2);
            var _loc5_:Number = param3.px - b1.px;
            var _loc6_:Number = param3.py - b1.py;
            a1x = _loc5_ * b1.roty + _loc6_ * b1.rotx;
            a1y = _loc6_ * b1.roty - _loc5_ * b1.rotx;
            _loc5_ = param4.px - b2.px;
            _loc6_ = param4.py - b2.py;
            a2x = _loc5_ * b2.roty + _loc6_ * b2.rotx;
            a2y = _loc6_ * b2.roty - _loc5_ * b2.rotx;
         }
      }
   }
}

