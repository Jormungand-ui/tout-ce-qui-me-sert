package FGKit.Behaviours
{
   import FGKit.Physics.PhysicalBody;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class MCphysicalBodyBehaviourBase extends PhysicalSystemBehaviour
   {
      
      protected var m_parts:Dictionary;
      
      protected var m_rootBody:PhysicalBody;
      
      protected var m_rotationShift:Number;
      
      protected var m_positionShift:Point;
      
      public function MCphysicalBodyBehaviourBase()
      {
         super();
      }
      
      override protected function DestroyBodies() : void
      {
         var _loc1_:PhysicalBody = null;
         for each(_loc1_ in this.m_parts)
         {
            _loc1_.Dispose();
         }
         this.m_parts = null;
         this.m_rootBody = null;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:Matrix = null;
         var _loc3_:Point = null;
         if(this.m_rootBody != null)
         {
            _loc2_ = this.m_rootBody.GetTransform();
            _loc3_ = _loc2_.transformPoint(this.m_positionShift);
            GetEntity().SetPosition(_loc3_);
            GetEntity().SetRotation(this.m_rootBody.GetRotation() + this.m_rotationShift);
         }
      }
      
      override protected function BodiesCreated() : Boolean
      {
         return this.m_parts != null;
      }
      
      public function GetParts() : Dictionary
      {
         return this.m_parts;
      }
      
      public function GetRootBody() : PhysicalBody
      {
         return this.m_rootBody;
      }
   }
}

