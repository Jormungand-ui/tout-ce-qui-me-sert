package ZombyHillCommon
{
   import FGKit.Resources.Ragdoll;
   import FGKit.Resources.RagdollResourceManager;
   import flash.geom.Point;
   
   public class Ragdolls
   {
      
      public function Ragdolls()
      {
         super();
      }
      
      public static function Register() : void
      {
         var _loc1_:Ragdoll = new Ragdoll();
         _loc1_.AddJoint("pelvis","thigh_1",-60,130);
         _loc1_.AddJoint("thigh_1","calf_1",-140,0);
         _loc1_.AddJoint("pelvis","thigh_2",-60,130);
         _loc1_.AddJoint("thigh_2","calf_2",-140,0);
         _loc1_.AddJoint("torso","head",-15,15);
         _loc1_.AddJoint("torso","upperarm_1",-180,80);
         _loc1_.AddJoint("upperarm_1","forearm_1",0,160);
         _loc1_.AddJoint("torso","upperarm_2",-180,80);
         _loc1_.AddJoint("upperarm_2","forearm_2",0,160);
         _loc1_.AddJoint("torso","pelvis",-15,15);
         RagdollResourceManager.Instance().RegisterResource("Zombie1",_loc1_);
         var _loc2_:Ragdoll = new Ragdoll();
         _loc2_.AddJoint("pelvis_v2","thigh_1_v2",-60,130);
         _loc2_.AddJoint("thigh_1_v2","calf_1_v2",-140,0);
         _loc2_.AddJoint("pelvis_v2","thigh_2_v2",-60,130);
         _loc2_.AddJoint("thigh_2_v2","calf_2_v2",-140,0);
         _loc2_.AddJoint("torso_v2","head_v2",-15,15);
         _loc2_.AddJoint("torso_v2","upperarm_1_v2",-180,80);
         _loc2_.AddJoint("upperarm_1_v2","forearm_1_v2",0,160);
         _loc2_.AddJoint("torso_v2","upperarm_2_v2",-180,80);
         _loc2_.AddJoint("upperarm_2_v2","forearm_2_v2",0,160);
         _loc2_.AddJoint("torso_v2","pelvis_v2",-15,15);
         RagdollResourceManager.Instance().RegisterResource("Zombie_v3_r",_loc2_);
         var _loc3_:Ragdoll = new Ragdoll();
         _loc3_.AddJoint("top_left","top_right",0,0,new Point(10,4));
         _loc3_.AddJoint("top_left","bot_left",0,0,new Point(4,10));
         _loc3_.AddJoint("bot_left","bot_right",0,0,new Point(14,15));
         _loc3_.AddJoint("bot_right","top_right",0,0,new Point(19,10));
         RagdollResourceManager.Instance().RegisterResource("Box",_loc3_);
      }
   }
}

