package ZombyHillCommon
{
   import FGKit.Behaviours.MCPhysicalBodyBehaviour;
   import FGKit.Behaviours.PhysicalBodyBehaviour;
   import FGKit.Behaviours.PhysicalCollisionListenerBehaviour;
   import FGKit.Behaviours.RagdollBehaviour;
   import FGKit.Behaviours.RevoluteJointBehaviour;
   import FGKit.Behaviours.ShuttleBehaviour;
   import FGKit.Graphics.CircleGraphic;
   import FGKit.Graphics.DefaultParticleEmitterGraphic;
   import FGKit.Graphics.JellyShapeGraphic;
   import FGKit.Graphics.MCPhysicalBodyGraphic;
   import FGKit.Graphics.MovieClipGraphic;
   import FGKit.Graphics.ShapeGraphic;
   import FGKit.Graphics.StaticBitmapGraphic;
   import FGKit.RegisteredClasses;
   import FGKit.Shapes.AxisAlignedBoxShape;
   import FGKit.Shapes.CircleShape;
   import FGKit.Shapes.PolygonShape;
   
   public class RegisterClasses
   {
      
      public function RegisterClasses()
      {
         super();
      }
      
      public static function Do() : void
      {
         RegisteredClasses.Behaviours = [PhysicalBodyBehaviour,RevoluteJointBehaviour,PhysicalCollisionListenerBehaviour,CarBehaviour,RagdollBehaviour,WalkingZomby,CarSpawnerBehaviour,FlyingZombieBehaviour,CarWeaponBehaviour,ScoperBehaviour,FadeoutLifetimeBehaviour,GlideBehaviour,BloodBehaviour,ShuttleBehaviour,MCPhysicalBodyBehaviour,BreakableBehaviour,BreakThroughTrigger];
         RegisteredClasses.Graphics = [ShapeGraphic,CircleGraphic,MovieClipGraphic,JellyShapeGraphic,LandscapeGraphic,CarGraphic,MCPhysicalBodyGraphic,DefaultParticleEmitterGraphic,BloodParticleEmitter,StaticBitmapGraphic];
         RegisteredClasses.Collisions = [AxisAlignedBoxShape,CircleShape,PolygonShape];
      }
   }
}

