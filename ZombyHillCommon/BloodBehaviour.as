package ZombyHillCommon
{
   import FGKit.Physics.PhysicalBody;
   import FGKit.World.Behaviour;
   import flash.geom.Point;
   
   public class BloodBehaviour extends Behaviour
   {
      
      private var m_body:PhysicalBody;
      
      private var m_shift:Point;
      
      public function BloodBehaviour()
      {
         super();
      }
      
      public function Init(param1:PhysicalBody, param2:Point) : void
      {
         this.m_body = param1;
         this.m_shift = param2;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Point = null;
         if(this.m_body.IsInWorld())
         {
            _loc2_ = this.m_body.GetTransform().transformPoint(this.m_shift);
            GetEntity().SetPosition(_loc2_);
         }
      }
   }
}

