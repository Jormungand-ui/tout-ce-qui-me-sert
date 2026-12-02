package ZombyHill
{
   import ZombyHill.Objects.Car1;
   import ZombyHill.Objects.Car2;
   import ZombyHill.Objects.Car3;
   import ZombyHillCommon.UpgradeDesc;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.errors.IllegalOperationError;
   
   public class SlotCarBuilder
   {
      
      public function SlotCarBuilder()
      {
         super();
      }
      
      public static function BuildCar(param1:UpgradeDesc) : MovieClip
      {
         var _loc2_:MovieClip = null;
         var _loc13_:MovieClip = null;
         var _loc14_:int = 0;
         var _loc15_:MovieClip = null;
         var _loc16_:MovieClip = null;
         var _loc17_:DisplayObject = null;
         switch(param1.Chasis)
         {
            case -1:
               return null;
            case 0:
               _loc2_ = new Car1();
               _loc2_.scaleX = 1;
               _loc2_.scaleY = 1;
               _loc2_.x = -10;
               break;
            case 1:
               _loc2_ = new Car2();
               _loc2_.scaleX = 0.8;
               _loc2_.scaleY = 0.8;
               _loc2_.x = -15;
               break;
            case 2:
               _loc2_ = new Car3();
               _loc2_.scaleX = 0.6;
               _loc2_.scaleY = 0.6;
               break;
            default:
               throw new IllegalOperationError();
         }
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         while(!_loc3_)
         {
            _loc3_ = true;
            _loc13_ = _loc2_.getChildByName("gun" + _loc4_) as MovieClip;
            if(_loc13_ != null)
            {
               _loc13_.gotoAndStop(1);
               _loc13_.visible = _loc4_ > 0 && param1.Weapon == _loc4_;
               _loc3_ = false;
            }
            _loc14_ = 0;
            while(_loc14_ < 3)
            {
               _loc16_ = _loc2_.getChildByName("wheel" + _loc4_ + "_" + _loc14_) as MovieClip;
               if(_loc16_ != null)
               {
                  _loc16_.visible = param1.Wheels == _loc4_;
                  _loc3_ = false;
               }
               _loc14_++;
            }
            _loc15_ = _loc2_.getChildByName("boost" + _loc4_) as MovieClip;
            if(_loc15_ != null)
            {
               _loc15_.gotoAndStop(1);
               _loc15_.visible = _loc4_ > 0 && param1.Boost == _loc4_;
               _loc3_ = false;
            }
            _loc4_++;
         }
         var _loc5_:MovieClip = _loc2_.getChildByName("fueltank") as MovieClip;
         if(_loc5_ != null)
         {
            _loc5_.visible = false;
         }
         var _loc6_:MovieClip = _loc2_.getChildByName("transmission") as MovieClip;
         if(_loc6_ != null)
         {
            _loc6_.visible = false;
         }
         var _loc7_:MovieClip = _loc2_.getChildByName("engine") as MovieClip;
         if(_loc7_ != null)
         {
            _loc7_.visible = false;
         }
         var _loc8_:MovieClip = _loc2_.getChildByName("wheel") as MovieClip;
         if(_loc8_ != null)
         {
            _loc8_.visible = false;
         }
         var _loc9_:MovieClip = _loc2_.getChildByName("boost") as MovieClip;
         if(_loc9_ != null)
         {
            _loc9_.visible = false;
         }
         var _loc10_:MovieClip = _loc2_.getChildByName("gun") as MovieClip;
         if(_loc10_ != null)
         {
            _loc10_.visible = false;
         }
         var _loc11_:DisplayObject = _loc2_.getChildByName("driver");
         if(_loc11_ != null)
         {
            _loc11_.visible = false;
         }
         var _loc12_:int = 0;
         while(_loc12_ < _loc2_.numChildren)
         {
            _loc17_ = _loc2_.getChildAt(_loc12_);
            if(_loc17_.name.indexOf("dummy") == 0 || _loc17_.name.indexOf("bar_up") == 0)
            {
               _loc17_.visible = false;
            }
            _loc12_++;
         }
         return _loc2_;
      }
   }
}

