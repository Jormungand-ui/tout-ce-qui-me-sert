package ZombyHillCommon
{
   public class Embeds_Templates_xml
   {
      
      public static var data:XML = <templates>
	<template entityName="player" friendlyName="Car1" group="Common" layer="102" name="t1">
		<graphic className="ZombyHillCommon::CarGraphic">
			<properties movieClip="Car1"/>
		</graphic>
		<behaviour className="ZombyHillCommon::CarBehaviour">
			<properties adjustTorque="15000" boostForce="1 0" brakeDamping="1" bumperCollision="60.067627991830136 -6.68872655803338,56.435767941077074 -1.7615877479207145,36.87959843702174 -1.304430538735005,36.54942934149892 -23.24797657964902,51.45783388549921 -20.759009551860142" chasisAngularDamping="0.9999" chasisCollision="0 0,-50.48748293126988 -1.2348657259899485,-54.12881201638595 -10.793354574419652,-21.812016385980854 -36.737824305871584,12.325443786982277 -36.737824305871584,30.532089212562596 -23.99317250796537,36.493943409090775 -23.197700461592547,36.879598437021855 -1.3298281614675602" chasisDamping="0.05" chasisDensity="5" chasisRestitution="0.01" motorSpeed="100" motorTorque="2500" soundSet="1" suspensionDamping="100" suspensionLength="20" suspensionStiffness="40000" wheelDamping="0.99" wheelDensity="10" wheelFriction="100" wheelRadius="10" wheelRestitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::CarWeaponBehaviour">
			<properties bulletCount="20" damage="1.5" reloadTime="0.75"/>
		</behaviour>
	</template>
	<template friendlyName="Landscape" group="Common" layer="90" name="t2">
		<graphic className="ZombyHillCommon::LandscapeGraphic">
			<properties cacheAsBitmap="false" fillColor="-13312" points="0 0,200 0,400 0,600 0,800 0,1000 0,1200 0,1400 0,1600 0,1800 0,2000 0" splineTreshold="0.99"/>
		</graphic>
		<behaviour className="FGKit.Behaviours::PhysicalBodyBehaviour">
			<properties damping="0.001" friction="1" maskBits="-1" restitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
	</template>
	<template friendlyName="" group="Background" layer="74" name="background_sky_sunset" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="background_sky_sunset"/>
		</graphic>
	</template>
	<template friendlyName="" group="Decor" layer="99" name="cactus_1" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_1"/>
		</graphic>
	</template>
	<template entityName="car" friendlyName="Dirt" group="Common" layer="103" name="t3">
		<graphic className="FGKit.Graphics::ShapeGraphic">
			<properties fillColor="-6711040" points="0 0,100 0,100 20,0 20"/>
		</graphic>
		<behaviour className="FGKit.Behaviours::PhysicalBodyBehaviour">
			<properties categoryBits="-1" damping="0.5" density="100" friction="1" maskBits="-1" restitution="0"/>
		</behaviour>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
	</template>
	<template friendlyName="cactus_2" group="Decor" layer="99" name="t4" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_2"/>
		</graphic>
	</template>
	<template friendlyName="cactus_3" group="Decor" layer="99" name="t5" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_3"/>
		</graphic>
	</template>
	<template friendlyName="Zombie" group="Common" layer="110" name="i6">
		<graphic className="FGKit.Graphics::MCPhysicalBodyGraphic">
			<properties movieClip="Zombie"/>
		</graphic>
		<behaviour className="ZombyHillCommon::FlyingZombieBehaviour">
			<properties breakForce="25000" density="5" friction="0.5" minTimeout="0.5" movieClip="Zombie" ragdollResource="Zombie1" restitution="0" triggerDistance="400"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::FadeoutLifetimeBehaviour"/>
	</template>
	<template friendlyName="Power_lines_1" group="Decor" layer="98" name="t6">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Power_lines_1"/>
		</graphic>
	</template>
	<template friendlyName="Power_lines_2" group="Decor" layer="98" name="t7">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Power_lines_2"/>
		</graphic>
	</template>
	<template friendlyName="Power_lines_3" group="Decor" layer="98" name="t8">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Power_lines_3"/>
		</graphic>
	</template>
	<template entityName="carSpawner" friendlyName="CarSpawner" group="Common" layer="100" name="t9" visible="false">
		<graphic className="FGKit.Graphics::CircleGraphic">
			<properties fillColor="-16711783"/>
		</graphic>
		<behaviour className="ZombyHillCommon::CarSpawnerBehaviour"/>
	</template>
	<template entityName="player" friendlyName="Car2" group="Common" layer="102" name="t10">
		<graphic className="ZombyHillCommon::CarGraphic">
			<properties movieClip="Car2"/>
		</graphic>
		<behaviour className="ZombyHillCommon::CarBehaviour">
			<properties adjustTorque="50000" boostForce="10000 0" boostPoint="0 -7" brakeDamping="1" bumperCollision="57.62477854710119 -26.708734646082007,72.90131299741836 -25.671439096986376,80.44528062720451 -21.99375487746559,83.08566929762969 -12.280896554115884,84.12296484672527 -2.0965402539045215,80.06808224571523 0.44954882114831207,57.38930855155627 -0.10620500719986126" chasisAngularDamping="0.9999" chasisCollision="-71.15910949000528 0.33768530706095135,-78.96805898278771 -4.602670494495271,-79.60552424750466 -11.45542209020232,-77.21502950481616 -12.092887354919242,-75.78073265920307 -30.42001371553107,-17.612027253782912 -30.579380031710315,-11.874839871330494 -43.64741795840746,26.532442327864715 -41.57565584807742,45.17830132083503 -26.91395475958788,57.51482521889716 -26.836293708742176,57.24549614455418 -0.172715348794668" chasisDamping="0.05" chasisDensity="5" drivingWheels="2" motorSpeed="70" motorTorque="5000" suspensionDamping="100" suspensionLength="25" suspensionStiffness="50000" wheelDamping="0.05" wheelDensity="10" wheelFriction="100" wheelRadius="13" wheelRestitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::CarWeaponBehaviour">
			<properties bulletCount="20" damage="1.5" reloadTime="0.75" sound="1"/>
		</behaviour>
	</template>
	<template entityName="player" friendlyName="Car3" group="Common" layer="102" name="t11">
		<graphic className="ZombyHillCommon::CarGraphic">
			<properties movieClip="Car3"/>
		</graphic>
		<behaviour className="ZombyHillCommon::CarBehaviour">
			<properties adjustTorque="80000" boostForce="25000 0" boostPoint="0 -25" brakeDamping="1" bumperCollision="97.53773948155606 -37.8295503621224,68.37370362075637 -44.36356932547096,68.37370362075637 -2.9283271188702997,100.08760054042376 -3.5657923835872225,102.47809528311222 -9.940445030756564,99.6095015918861 -35.12032298707544" chasisAngularDamping="0.99" chasisCollision="68.25494355939907 -2.7920095584890987,-87.41187482931275 -0.9713450159310923,-141.00521527050842 -1.5951181953978448,-138.2742184566705 -14.339769993304344,-123.87892580791991 -17.75238962221215,-81.54847519344565 -47.33818843878021,-44.50999451493226 -83.5250226105095,-35.40667180214223 -88.98701623818351,31.957916272505827 -81.70435806795149,44.247401934771915 -70.3252046769635,56.08172146139805 -48.93239630190692,68.37370362075637 -44.52293564165018" chasisDamping="0.05" chasisDensity="4" chasisRestitution="0.01" drivingWheels="3" motorSpeed="50" motorTorque="10000" soundSet="3" suspensionDamping="250" suspensionLength="25" suspensionStiffness="60000" wheelDamping="0.1" wheelDensity="10" wheelFriction="100" wheelRadius="17" wheelRestitution="0.05"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::CarWeaponBehaviour">
			<properties bulletCount="20" damage="1.5" reloadTime="0.75" sound="2"/>
		</behaviour>
	</template>
	<template friendlyName="WalkingZombie" group="Common" layer="110" name="WalkingZombie">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Zombie_anim" play="true"/>
		</graphic>
		<behaviour active="false" className="ZombyHillCommon::WalkingZomby"/>
		<behaviour active="false" className="ZombyHillCommon::GlideBehaviour">
			<properties shift="-30" speed="-40"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision>
			<properties rect="-20 -35 20 50"/>
		</collision>
	</template>
	<template entityName="player" friendlyName="Car1_W3" group="Common" layer="100" name="Car1_W3">
		<graphic className="ZombyHillCommon::CarGraphic">
			<properties movieClip="CarBase1"/>
		</graphic>
		<behaviour className="ZombyHillCommon::CarBehaviour">
			<properties adjustTorque="15000" boostForce="20000 0" chasisCollision="0 0,-50.48748293126988 -1.2348657259899485,-54.12881201638595 -10.793354574419652,-21.812016385980854 -36.737824305871584,12.325443786982277 -36.737824305871584,30.532089212562596 -23.99317250796537,51.46973145198001 -20.8070095584888,60.117888029130654 -6.696859353664081,56.476558944014585 -1.6900318616294498" chasisDensity="5" chasisRestitution="0.01" motorSpeed="100" motorTorque="5000" suspensionDamping="100" suspensionStiffness="5000" wheelDamping="0" wheelDensity="2" wheelFriction="100" wheelRadius="17" wheelRestitution="0.01"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::CarWeaponBehaviour"/>
	</template>
	<template friendlyName="background" group="Background" layer="100" name="background">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="background"/>
		</graphic>
	</template>
	<template entityName="car" friendlyName="stone" group="Common" layer="103" name="stone" visible="false">
		<graphic className="FGKit.Graphics::ShapeGraphic">
			<properties fillColor="-6711040" points="31.507231316130856 13.33607702286008,43.41157640208712 12.985949226214416,51.64792409229358 17.44856202513938,59.17159763313611 56.02044746332422,21.007667798746752 57.420958649907334,25.34999999999991 18.58999999999992"/>
		</graphic>
		<behaviour active="false" className="FGKit.Behaviours::PhysicalBodyBehaviour">
			<properties damping="0.5" friction="1" maskBits="-1" restitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
	</template>
	<template friendlyName="Power_lines_1_angle" group="Decor" layer="98" name="Power_lines_1_angle">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Power_lines_1_angle"/>
		</graphic>
	</template>
	<template friendlyName="Power_lines_2_angle" group="Decor" layer="98" name="Power_lines_2_angle">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Power_lines_2_angle"/>
		</graphic>
	</template>
	<template friendlyName="Power_lines_3_angle" group="Decor" layer="98" name="Power_lines_3_angle">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Power_lines_3_angle"/>
		</graphic>
	</template>
	<template friendlyName="blood" group="Common" layer="120" name="blood">
		<graphic className="ZombyHillCommon::BloodParticleEmitter">
			<properties autoDestroy="true" particleData="blood"/>
		</graphic>
		<behaviour className="ZombyHillCommon::BloodBehaviour"/>
	</template>
	<template friendlyName="testparticles" group="Common" layer="100" name="testparticles">
		<graphic className="FGKit.Graphics::DefaultParticleEmitterGraphic">
			<properties particleData="test"/>
		</graphic>
		<behaviour className="FGKit.Behaviours::ShuttleBehaviour"/>
	</template>
	<template entityName="car" friendlyName="stone_BIG" group="Common" layer="103" name="stone_BIG" visible="false">
		<graphic className="FGKit.Graphics::ShapeGraphic">
			<properties fillColor="-6711040" points="35.37408250522003 11.424376664487228,44.07793515808589 8.604818762854393,47.65991361994611 15.539521037601844,56.70465097844044 15.102060884007642,60.014566776008905 8.849997710822663,71.66177136903389 11.746644211527837,79.32729117725512 18.37628296458388,84.38079899163176 44.11610237736795,26.2595847484331 43.765974580722286,31.32862986374721 16.695724045800034"/>
		</graphic>
		<behaviour active="false" className="FGKit.Behaviours::PhysicalBodyBehaviour">
			<properties damping="0.5" friction="1" maskBits="-1" restitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
	</template>
	<template entityName="car" friendlyName="boxt" group="Common" layer="103" name="boxt">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="w_box"/>
		</graphic>
		<behaviour active="false" className="ZombyHillCommon::BreakableBehaviour">
			<properties breakImpulse="700" categoryBits="8" damping="0.5" density="2" friction="1" maskBits="31" restitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
	</template>
	<template entityName="car" friendlyName="stone_BIG_2" group="Common" layer="103" name="stone_BIG_2" visible="false">
		<graphic className="FGKit.Graphics::ShapeGraphic">
			<properties fillColor="-6711040" points="34.10439166235574 8.127682125141291,40.160311677166646 8.127682125141291,46.056865375798225 1.9123957941510523,59.12490330249557 1.9123957941510523,63.746526471693414 7.330850544245095,72.03357491301358 7.490216860423971,79.52379177343755 14.821067404669066,85.78131017821534 58.471342039844785,24.859073561850437 57.771086446553,28.68593691226215 13.54613687523488"/>
		</graphic>
		<behaviour active="false" className="FGKit.Behaviours::PhysicalBodyBehaviour">
			<properties damping="0.5" friction="1" maskBits="-1" restitution="0"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision shapeClassName="FGKit.Shapes::PolygonShape"/>
	</template>
	<template friendlyName="big_Zombie_ragdoll" group="Common" layer="110" name="big_Zombie_ragdoll">
		<graphic className="FGKit.Graphics::MCPhysicalBodyGraphic">
			<properties movieClip="Zombie_v3"/>
		</graphic>
		<behaviour className="ZombyHillCommon::FlyingZombieBehaviour">
			<properties breakForce="130000" density="30" friction="0.5" minTimeout="0.5" movieClip="Zombie_v3" ragdollResource="Zombie_v3_r" restitution="0" triggerDistance="400"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::FadeoutLifetimeBehaviour"/>
	</template>
	<template friendlyName="big_WalkingZombie" group="Common" layer="110" name="big_WalkingZombie">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Zombie_v3_anim" play="true"/>
		</graphic>
		<behaviour active="false" className="ZombyHillCommon::WalkingZomby">
			<properties ragdollTemplate="big_Zombie_ragdoll"/>
		</behaviour>
		<behaviour active="false" className="ZombyHillCommon::GlideBehaviour">
			<properties shift="-55" speed="-40"/>
		</behaviour>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<collision>
			<properties rect="-20 -35 20 50"/>
		</collision>
	</template>
	<template friendlyName="BrokenBox" group="Common" layer="103" name="BrokenBox">
		<graphic className="FGKit.Graphics::MCPhysicalBodyGraphic">
			<properties movieClip="w_box"/>
		</graphic>
		<behaviour className="FGKit.Behaviours::MCPhysicalBodyBehaviour">
			<properties categoryBits="16" maskBits="1" movieClip="w_box"/>
		</behaviour>
	</template>
	<template friendlyName="grass_1" group="Decor" layer="100" name="grass_1">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="grass_1"/>
		</graphic>
	</template>
	<template friendlyName="cactus_1_small" group="Decor" layer="99" name="cactus_1_small" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_1_small"/>
		</graphic>
	</template>
	<template friendlyName="cactus_2_small" group="Decor" layer="99" name="cactus_2_small" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_2_small"/>
		</graphic>
	</template>
	<template friendlyName="cactus_3_small" group="Decor" layer="99" name="cactus_3_small" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_3_small"/>
		</graphic>
	</template>
	<template friendlyName="cactus_1_medium" group="Decor" layer="99" name="cactus_1_medium" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_1_medium"/>
		</graphic>
	</template>
	<template friendlyName="cactus_2_medium" group="Decor" layer="99" name="cactus_2_medium" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_2_medium"/>
		</graphic>
	</template>
	<template friendlyName="cactus_3_medium" group="Decor" layer="99" name="cactus_3_medium" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="cactus_3_medium"/>
		</graphic>
	</template>
	<template friendlyName="grass_2" group="Decor" layer="100" name="grass_2">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="grass_2"/>
		</graphic>
	</template>
	<template friendlyName="ground_1" group="Decor" layer="99" name="ground_1">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="ground_1"/>
		</graphic>
	</template>
	<template friendlyName="stone_1" group="Decor" layer="104" name="stone_1">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="stone_1"/>
		</graphic>
	</template>
	<template friendlyName="stone_1_2" group="Decor" layer="104" name="stone_1_2">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="stone_1_2"/>
		</graphic>
	</template>
	<template friendlyName="stone_2" group="Decor" layer="104" name="stone_2">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="stone_2"/>
		</graphic>
	</template>
	<template friendlyName="stone_2_1" group="Decor" layer="104" name="stone_2_1">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="stone_2_1"/>
		</graphic>
	</template>
	<template friendlyName="stone_3" group="Decor" layer="104" name="stone_3">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="stone_3"/>
		</graphic>
	</template>
	<template friendlyName="water_tower" group="Decor" layer="99" name="water_tower" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="water_tower"/>
		</graphic>
	</template>
	<template friendlyName="fence_1" group="Decor" layer="99" name="fence_1" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="fence_1"/>
		</graphic>
	</template>
	<template friendlyName="fence_2" group="Decor" layer="99" name="fence_2" sharedCollision="true" sharedGraphic="true">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="fence_2"/>
		</graphic>
	</template>
	<template friendlyName="heli" group="Decor" layer="104" name="heli">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="heli"/>
		</graphic>
	</template>
	<template friendlyName="Goal" group="Common" layer="100" name="Goal" visible="false">
		<graphic className="FGKit.Graphics::CircleGraphic">
			<properties fillColor="-256"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_1" group="Decor" layer="102" name="gcrack_1">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_1"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_2" group="Decor" layer="102" name="gcrack_2">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_2"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_3" group="Decor" layer="102" name="gcrack_3">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_3"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_4" group="Decor" layer="102" name="gcrack_4">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_4"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_5" group="Decor" layer="102" name="gcrack_5">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_5"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_6" group="Decor" layer="102" name="gcrack_6">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_6"/>
		</graphic>
	</template>
	<template friendlyName="gcrack_7" group="Decor" layer="102" name="gcrack_7">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_7"/>
		</graphic>
	</template>
	<template friendlyName="Breakthrough" group="Common" layer="120" name="Breakthrough" visible="false">
		<graphic className="FGKit.Graphics::CircleGraphic">
			<properties fillColor="-65536" radius="20 20"/>
		</graphic>
		<behaviour className="ZombyHillCommon::ScoperBehaviour"/>
		<behaviour active="false" className="ZombyHillCommon::BreakThroughTrigger"/>
	</template>
	<template friendlyName="gcrack_8" group="Decor" layer="102" name="gcrack_8">
		<graphic className="FGKit.Graphics::StaticBitmapGraphic">
			<properties bitmap="gcrack_8"/>
		</graphic>
	</template>
</templates>;
      
      public function Embeds_Templates_xml()
      {
         super();
      }
   }
}

