package nape.util
{
   import nape.space.UniformSleepCell;
   
   public class Array2_nape_space_UniformSleepCell
   {
      
      public var width:int;
      
      public var height:int;
      
      public var data:Array;
      
      public function Array2_nape_space_UniformSleepCell(param1:int = 0, param2:int = 0)
      {
         data = new Array(param1 * param2);
         width = param1;
         height = param2;
      }
      
      public function shift_resize(param1:int, param2:int, param3:int = 0, param4:int = 0) : void
      {
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:Array = new Array(param1 * param2);
         var _loc6_:int = -param3;
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         if(_loc6_ >= param1)
         {
            _loc6_ = param1;
         }
         var _loc7_:int = -param4;
         if(_loc7_ < 0)
         {
            _loc7_ = 0;
         }
         if(_loc7_ >= param2)
         {
            _loc7_ = param2;
         }
         var _loc8_:* = width - param3;
         if(_loc8_ < 0)
         {
            _loc8_ = 0;
         }
         if(_loc8_ >= param1)
         {
            _loc8_ = param1;
         }
         var _loc9_:* = height - param4;
         if(_loc9_ < 0)
         {
            _loc9_ = 0;
         }
         if(_loc9_ >= param2)
         {
            _loc9_ = param2;
         }
         var _loc10_:int = _loc7_;
         while(_loc10_ < _loc9_)
         {
            _loc11_ = _loc10_++;
            _loc12_ = _loc6_;
            while(_loc12_ < _loc8_)
            {
               _loc13_ = _loc12_++;
               _loc5_[_loc13_ * param2 + _loc11_] = data[(_loc13_ + param3) * height + (_loc11_ + param4)];
            }
         }
         data = _loc5_;
         width = param1;
         height = param2;
      }
      
      public function set(param1:int, param2:int, param3:UniformSleepCell) : void
      {
         data[param1 * height + param2] = param3;
      }
      
      public function index(param1:int, param2:int) : int
      {
         return param1 * height + param2;
      }
      
      public function get(param1:int, param2:int) : UniformSleepCell
      {
         return data[param1 * height + param2];
      }
   }
}

