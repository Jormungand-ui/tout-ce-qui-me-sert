package ZombyHillCommon
{
   import FGKit.*;
   import FGKit.Sounds.*;
   import ZombyHill.Sounds.*;
   import flash.geom.*;
   
   public class Sounds
   {
      
      public static var m_box:Array = [new FGSound(new Box1()),new FGSound(new Box2()),new FGSound(new Box3()),new FGSound(new Box4())];
      
      public static var m_scream:Array = [new FGSound(new Scream1()),new FGSound(new Scream2()),new FGSound(new Scream3()),new FGSound(new Scream4())];
      
      public static var m_hit:Array = [new FGSound(new Hit1()),new FGSound(new Hit2()),new FGSound(new Hit3()),new FGSound(new Hit4())];
      
      public static var m_newHatchEngine:Array = [new FGSound(new Hatch100()),new FGSound(new Hatch200()),new FGSound(new Hatch300()),new FGSound(new Hatch400()),new FGSound(new Hatch500()),new FGSound(new Hatch600()),new FGSound(new Hatch700()),new FGSound(new Hatch800())];
      
      public static var m_newPickupEngine:Array = [new FGSound(new Pickup100()),new FGSound(new Pickup200()),new FGSound(new Pickup300()),new FGSound(new Pickup400()),new FGSound(new Pickup500()),new FGSound(new Pickup600()),new FGSound(new Pickup700()),new FGSound(new Pickup800()),new FGSound(new Pickup900()),new FGSound(new Pickup950()),new FGSound(new Pickup980()),new FGSound(new Pickup990()),new FGSound(new Pickup995())];
      
      public static var m_newTruckEngine:Array = [new FGSound(new Truck050()),new FGSound(new Truck100()),new FGSound(new Truck200()),new FGSound(new Truck300()),new FGSound(new Truck400()),new FGSound(new Truck500()),new FGSound(new Truck600()),new FGSound(new Truck700()),new FGSound(new Truck800()),new FGSound(new Truck900()),new FGSound(new Truck950())];
      
      public static var m_pickupStail:FGSound = new FGSound(new PickupStail());
      
      public static var m_truckStail:FGSound = new FGSound(new TruckStail());
      
      public static var m_hatchStail:FGSound = new FGSound(new HatchStail());
      
      public static var m_brains:Array = [new FGSound(new Brains1()),new FGSound(new Brains2())];
      
      public static var m_boost1:FGSound = new FGSound(new Boost1());
      
      public static var m_boost2:FGSound = new FGSound(new Boost2());
      
      public static var m_boost3:FGSound = new FGSound(new Boost3());
      
      public static var m_guns:Array = [new FGSound(new Gun1()),new FGSound(new Gun2()),new FGSound(new Gun3())];
      
      public static var m_buy:FGSound = new FGSound(new Buy());
      
      private static var m_enabled:Boolean = true;
      
      public static var m_menuSoundContext:FGSoundContext = new FGSoundContext();
      
      public function Sounds()
      {
         super();
      }
      
      public static function Toggle() : void
      {
         SetEnabled(!m_enabled);
      }
      
      public static function IsEnabled() : Boolean
      {
         return m_enabled;
      }
      
      public static function SetEnabled(param1:Boolean) : void
      {
         m_menuSoundContext.SetEnabled(param1);
         m_enabled = param1;
      }
      
      public static function PlayBoxHit(param1:FGSoundContext, param2:Point, param3:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:int = Math.min(4 + param3 / 100,10);
         if(param1.GetActiveChannelsCount() < _loc4_)
         {
            _loc5_ = param3 * 0.001;
            param1.PlaySound(m_box[Utils.RandomInt(0,m_box.length - 1)],param2,1,_loc5_);
         }
      }
      
      public static function PlayScream(param1:FGSoundContext, param2:Point, param3:Number) : FGSoundChannel
      {
         if(param3 > 100)
         {
            return param1.PlaySound(m_scream[Utils.RandomInt(0,m_scream.length - 1)],param2,1,1);
         }
         return null;
      }
      
      public static function PlayHit(param1:FGSoundContext, param2:Point, param3:Number) : FGSoundChannel
      {
         var _loc4_:Number = NaN;
         if(param3 > 100)
         {
            _loc4_ = param3 * 0.001;
            return param1.PlaySound(m_hit[Utils.RandomInt(0,m_hit.length - 1)],param2,1,_loc4_);
         }
         return null;
      }
      
      public static function PlayBrains(param1:FGSoundContext, param2:Point) : FGSoundChannel
      {
         return param1.PlaySound(m_brains[Utils.RandomInt(0,m_brains.length - 1)],param2,1,1);
      }
   }
}

