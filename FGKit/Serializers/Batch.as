package FGKit.Serializers
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import flash.geom.Point;
   
   public class Batch
   {
      
      private var m_entity:Entity;
      
      private var m_positions:Array = new Array();
      
      public function Batch(param1:Entity)
      {
         super();
         this.m_entity = param1;
         this.m_positions.push(param1.GetPosition());
      }
      
      public function AddEntity(param1:Entity) : void
      {
         this.m_positions.push(param1.GetPosition());
      }
      
      public function GetEntity() : Entity
      {
         return this.m_entity;
      }
      
      public function GetPositionCount() : int
      {
         return this.m_positions.length;
      }
      
      public function GetPositions() : Array
      {
         return this.m_positions;
      }
      
      public function GetPositionAt(param1:int) : Point
      {
         return this.m_positions[param1];
      }
      
      public function AllowsEntity(param1:Entity) : Boolean
      {
         if(this.m_entity.GetName() != param1.GetName())
         {
            return false;
         }
         if(this.m_entity.IsVisible() != param1.IsVisible())
         {
            return false;
         }
         if(!this.m_entity.GetScale().equals(param1.GetScale()))
         {
            return false;
         }
         if(this.m_entity.GetRotation() != param1.GetRotation())
         {
            return false;
         }
         if(this.m_entity.GetLayer() != param1.GetLayer())
         {
            return false;
         }
         if(this.m_entity.GetTemplate() != param1.GetTemplate())
         {
            return false;
         }
         if(!this.m_entity.HasEqualProperties(param1))
         {
            return false;
         }
         if(this.m_entity.GetGraphic() != null && param1.GetGraphic() != null)
         {
            if(Utils.GetClass(this.m_entity.GetGraphic()) != Utils.GetClass(param1.GetGraphic()))
            {
               return false;
            }
            if(!this.m_entity.GetGraphic().HasEqualProperties(param1.GetGraphic()))
            {
               return false;
            }
         }
         else if(this.m_entity.GetGraphic() != null || param1.GetGraphic() != null)
         {
            return false;
         }
         if(this.m_entity.GetBehaviourCount() != param1.GetBehaviourCount())
         {
            return false;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.m_entity.GetBehaviourCount())
         {
            if(Utils.GetClass(this.m_entity.GetBehaviourAt(_loc2_)) != Utils.GetClass(param1.GetBehaviourAt(_loc2_)))
            {
               return false;
            }
            if(this.m_entity.GetBehaviourAt(_loc2_).IsActive() != param1.GetBehaviourAt(_loc2_).IsActive())
            {
               return false;
            }
            if(!this.m_entity.GetBehaviourAt(_loc2_).HasEqualProperties(param1.GetBehaviourAt(_loc2_)))
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
   }
}

