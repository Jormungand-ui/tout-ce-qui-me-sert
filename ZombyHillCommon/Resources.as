package ZombyHillCommon
{
   import FGKit.Resources.BitmapResourceManager;
   import FGKit.Resources.MovieClipResourceManager;
   import ZombyHill.Objects.Base_1;
   import ZombyHill.Objects.Base_2;
   import ZombyHill.Objects.Base_3;
   import ZombyHill.Objects.Car1;
   import ZombyHill.Objects.Car2;
   import ZombyHill.Objects.Car3;
   import ZombyHill.Objects.Power_lines_1;
   import ZombyHill.Objects.Power_lines_1_angle;
   import ZombyHill.Objects.Power_lines_2;
   import ZombyHill.Objects.Power_lines_2_angle;
   import ZombyHill.Objects.Power_lines_3;
   import ZombyHill.Objects.Power_lines_3_angle;
   import ZombyHill.Objects.Wheel_1;
   import ZombyHill.Objects.Wheel_2;
   import ZombyHill.Objects.Wheel_3;
   import ZombyHill.Objects.Zombie;
   import ZombyHill.Objects.Zombie_anim;
   import ZombyHill.Objects.Zombie_v3;
   import ZombyHill.Objects.Zombie_v3_anim;
   import ZombyHill.Objects.background;
   import ZombyHill.Objects.background_sky_sunset;
   import ZombyHill.Objects.cactus_1;
   import ZombyHill.Objects.cactus_1_medium;
   import ZombyHill.Objects.cactus_1_small;
   import ZombyHill.Objects.cactus_2;
   import ZombyHill.Objects.cactus_2_medium;
   import ZombyHill.Objects.cactus_2_small;
   import ZombyHill.Objects.cactus_3;
   import ZombyHill.Objects.cactus_3_medium;
   import ZombyHill.Objects.cactus_3_small;
   import ZombyHill.Objects.fence_1;
   import ZombyHill.Objects.fence_2;
   import ZombyHill.Objects.grass_1;
   import ZombyHill.Objects.grass_2;
   import ZombyHill.Objects.ground_1;
   import ZombyHill.Objects.heli;
   import ZombyHill.Objects.stone_1;
   import ZombyHill.Objects.stone_1_2;
   import ZombyHill.Objects.stone_2;
   import ZombyHill.Objects.stone_2_1;
   import ZombyHill.Objects.stone_3;
   import ZombyHill.Objects.w_box;
   import ZombyHill.Objects.water_tower;
   
   public class Resources
   {
      
      public function Resources()
      {
         super();
      }
      
      public static function Register() : void
      {
         MovieClipResourceManager.Instance().RegisterResource("background_sky_sunset",background_sky_sunset);
         MovieClipResourceManager.Instance().RegisterResource("background",background);
         MovieClipResourceManager.Instance().RegisterResource("ground_1",ground_1);
         MovieClipResourceManager.Instance().RegisterResource("stone_1",stone_1);
         MovieClipResourceManager.Instance().RegisterResource("stone_2",stone_2);
         MovieClipResourceManager.Instance().RegisterResource("stone_3",stone_3);
         MovieClipResourceManager.Instance().RegisterResource("stone_2_1",stone_2_1);
         MovieClipResourceManager.Instance().RegisterResource("stone_1_2",stone_1_2);
         MovieClipResourceManager.Instance().RegisterResource("cactus_1",cactus_1);
         MovieClipResourceManager.Instance().RegisterResource("cactus_1_medium",cactus_1_medium);
         MovieClipResourceManager.Instance().RegisterResource("cactus_1_small",cactus_1_small);
         MovieClipResourceManager.Instance().RegisterResource("cactus_2",cactus_2);
         MovieClipResourceManager.Instance().RegisterResource("cactus_2_medium",cactus_2_medium);
         MovieClipResourceManager.Instance().RegisterResource("cactus_2_small",cactus_2_small);
         MovieClipResourceManager.Instance().RegisterResource("cactus_3",cactus_3);
         MovieClipResourceManager.Instance().RegisterResource("cactus_3_medium",cactus_3_medium);
         MovieClipResourceManager.Instance().RegisterResource("cactus_3_small",cactus_3_small);
         MovieClipResourceManager.Instance().RegisterResource("grass_1",grass_1);
         MovieClipResourceManager.Instance().RegisterResource("grass_2",grass_2);
         MovieClipResourceManager.Instance().RegisterResource("Power_lines_1",Power_lines_1);
         MovieClipResourceManager.Instance().RegisterResource("Power_lines_1_angle",Power_lines_1_angle);
         MovieClipResourceManager.Instance().RegisterResource("Power_lines_2",Power_lines_2);
         MovieClipResourceManager.Instance().RegisterResource("Power_lines_2_angle",Power_lines_2_angle);
         MovieClipResourceManager.Instance().RegisterResource("Power_lines_3",Power_lines_3);
         MovieClipResourceManager.Instance().RegisterResource("Power_lines_3_angle",Power_lines_3_angle);
         MovieClipResourceManager.Instance().RegisterResource("water_tower",water_tower);
         MovieClipResourceManager.Instance().RegisterResource("fence_1",fence_1);
         MovieClipResourceManager.Instance().RegisterResource("fence_2",fence_2);
         MovieClipResourceManager.Instance().RegisterResource("heli",heli);
         MovieClipResourceManager.Instance().RegisterResource("w_box",w_box);
         BitmapResourceManager.Instance().RegisterResource("Blood",new Embeds.Blood_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("Blood_small",new Embeds.Blood_small_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("Blood_big",new Embeds.Blood_big_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("tile_ground",new Embeds.tile_ground_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("line_tile_ground",new Embeds.line_tile_ground_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_1",new Embeds.gcrack_1_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_2",new Embeds.gcrack_2_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_3",new Embeds.gcrack_3_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_4",new Embeds.gcrack_4_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_5",new Embeds.gcrack_5_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_6",new Embeds.gcrack_6_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_7",new Embeds.gcrack_7_png().bitmapData);
         BitmapResourceManager.Instance().RegisterResource("gcrack_8",new Embeds.gcrack_8_png().bitmapData);
         MovieClipResourceManager.Instance().RegisterResource("Zombie",Zombie);
         MovieClipResourceManager.Instance().RegisterResource("Zombie_anim",Zombie_anim);
         MovieClipResourceManager.Instance().RegisterResource("Zombie_v3",Zombie_v3);
         MovieClipResourceManager.Instance().RegisterResource("Zombie_v3_anim",Zombie_v3_anim);
         MovieClipResourceManager.Instance().RegisterResource("CarBase1",Base_1);
         MovieClipResourceManager.Instance().RegisterResource("CarBase2",Base_2);
         MovieClipResourceManager.Instance().RegisterResource("CarBase3",Base_3);
         MovieClipResourceManager.Instance().RegisterResource("Car1",Car1);
         MovieClipResourceManager.Instance().RegisterResource("Car2",Car2);
         MovieClipResourceManager.Instance().RegisterResource("Car3",Car3);
         MovieClipResourceManager.Instance().RegisterResource("Wheel1",Wheel_1);
         MovieClipResourceManager.Instance().RegisterResource("Wheel2",Wheel_2);
         MovieClipResourceManager.Instance().RegisterResource("Wheel3",Wheel_3);
      }
   }
}

