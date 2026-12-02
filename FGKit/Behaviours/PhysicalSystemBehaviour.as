package FGKit.Behaviours
{
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   import FGKit.World.World;
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   
   public class PhysicalSystemBehaviour extends Behaviour
   {
      
      private static var s_tempPoint:Point = new Point();
      
      public function PhysicalSystemBehaviour()
      {
         super();
      }
      
      override public function OnAddedToEntity(param1:Entity) : void
      {
         super.OnAddedToEntity(param1);
         this.CheckCreateBodies();
      }
      
      override public function OnRemovedFromEntity(param1:Entity) : void
      {
         super.OnRemovedFromEntity(param1);
         this.CheckDestroyBodies();
      }
      
      override public function OnAddedToWorld(param1:World) : void
      {
         super.OnAddedToWorld(param1);
         this.CheckCreateBodies();
      }
      
      override public function OnRemovedFromWorld(param1:World) : void
      {
         super.OnRemovedFromWorld(param1);
         this.CheckDestroyBodies();
      }
      
      override public function SetActive(param1:Boolean) : void
      {
         super.SetActive(param1);
         if(param1)
         {
            this.CheckCreateBodies();
         }
         else
         {
            this.CheckDestroyBodies();
         }
      }
      
      protected function CheckCreateBodies() : void
      {
         if(GetEntity() != null && GetEntity().GetWorld() != null && IsActive() && !this.BodiesCreated())
         {
            this.CreateBodies();
         }
      }
      
      protected function CheckDestroyBodies() : void
      {
         if(this.BodiesCreated())
         {
            this.DestroyBodies();
         }
      }
      
      protected function BodiesCreated() : Boolean
      {
         throw new IllegalOperationError();
      }
      
      protected function CreateBodies() : void
      {
         throw new IllegalOperationError();
      }
      
      protected function DestroyBodies() : void
      {
         throw new IllegalOperationError();
      }
   }
}

