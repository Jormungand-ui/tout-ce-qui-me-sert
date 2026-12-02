package nape.phys
{
   import flash.Boot;
   import nape.Config;
   
   public class Particle extends PhysObj
   {
      
      public var sensor:int;
      
      public var material:Material;
      
      public var group:int;
      
      public function Particle(param1:Number = 0, param2:Number = 0, param3:Number = 1, param4:Number = 0, param5:Number = 0, param6:Material = undefined, param7:int = -1, param8:int = 0, param9:Properties = undefined)
      {
         if(!Boot.skip_constructor)
         {
            super(param1,param2,false,param9);
            group = param7;
            sensor = param8;
            vx = param4;
            vy = param5;
            particle = this;
            mass = gmass = param3;
            if(param3 > 1.0e+99)
            {
               imass = 0;
            }
            else
            {
               imass = 1 / param3;
            }
            cmass = smass = imass;
            cmoment = smoment = Number(imoment = 0);
            moment = Number(Math.POSITIVE_INFINITY);
            w = t = 0;
            rotx = 0;
            roty = 1;
            material = param6 == null ? Config.DEFAULT_MATERIAL : param6;
         }
      }
      
      public function updateVelocity(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         evslp = -1;
         if(smass != 0)
         {
            _loc2_ = param1 * imass;
            vx *= properties.lfdt;
            vy *= properties.lfdt;
            vx += fx * _loc2_;
            vy += fy * _loc2_;
         }
         fx = 0;
         fy = 0;
      }
      
      public function updatePosition(param1:Number) : void
      {
         pre_px = px;
         pre_py = py;
         if(smass != 0)
         {
            px += vx * param1;
            py += vy * param1;
            px += bvx;
            py += bvy;
            bvx = 0;
            bvy = 0;
         }
         if(hasGraphic)
         {
            if(isBody)
            {
               graphic.x = px + (graphic_deltax * roty - graphic_deltay * rotx);
               graphic.y = py + (graphic_deltax * rotx + graphic_deltay * roty);
            }
            else
            {
               graphic.x = px;
               graphic.y = py;
               graphic.x += graphic_deltax;
               graphic.y += graphic_deltay;
            }
         }
         aabb.minx = px - 1.5;
         aabb.miny = py - 1.5;
         aabb.maxx = px + 1.5;
         aabb.maxy = py + 1.5;
      }
      
      override public function update() : void
      {
         pre_px = px;
         pre_py = py;
         if(smass != 0)
         {
            px += vx * 0;
            py += vy * 0;
            px += bvx;
            py += bvy;
            bvx = 0;
            bvy = 0;
         }
         if(hasGraphic)
         {
            if(isBody)
            {
               graphic.x = px + (graphic_deltax * roty - graphic_deltay * rotx);
               graphic.y = py + (graphic_deltax * rotx + graphic_deltay * roty);
            }
            else
            {
               graphic.x = px;
               graphic.y = py;
               graphic.x += graphic_deltax;
               graphic.y += graphic_deltay;
            }
         }
         aabb.minx = px - 1.5;
         aabb.miny = py - 1.5;
         aabb.maxx = px + 1.5;
         aabb.maxy = py + 1.5;
      }
   }
}

