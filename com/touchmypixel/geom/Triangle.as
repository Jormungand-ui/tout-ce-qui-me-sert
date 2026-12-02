package com.touchmypixel.geom
{
   public class Triangle
   {
      
      public var x:Array = new Array();
      
      public var y:Array = new Array();
      
      public function Triangle(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number)
      {
         super();
         var _loc7_:Number = param3 - param1;
         var _loc8_:Number = param5 - param1;
         var _loc9_:Number = param4 - param2;
         var _loc10_:Number = param6 - param2;
         var _loc11_:Number = _loc7_ * _loc10_ - _loc8_ * _loc9_;
         var _loc12_:Boolean = _loc11_ > 0;
         if(_loc12_)
         {
            this.x[0] = param1;
            this.x[1] = param3;
            this.x[2] = param5;
            this.y[0] = param2;
            this.y[1] = param4;
            this.y[2] = param6;
         }
         else
         {
            this.x[0] = param1;
            this.x[1] = param5;
            this.x[2] = param3;
            this.y[0] = param2;
            this.y[1] = param6;
            this.y[2] = param4;
         }
      }
      
      public function isInside(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:Number = param1 - this.x[0];
         var _loc4_:Number = param2 - this.y[0];
         var _loc5_:Number = this.x[1] - this.x[0];
         var _loc6_:Number = this.y[1] - this.y[0];
         var _loc7_:Number = this.x[2] - this.x[0];
         var _loc8_:Number = this.y[2] - this.y[0];
         var _loc9_:Number = _loc7_ * _loc7_ + _loc8_ * _loc8_;
         var _loc10_:Number = _loc7_ * _loc5_ + _loc8_ * _loc6_;
         var _loc11_:Number = _loc7_ * _loc3_ + _loc8_ * _loc4_;
         var _loc12_:Number = _loc5_ * _loc5_ + _loc6_ * _loc6_;
         var _loc13_:Number = _loc5_ * _loc3_ + _loc6_ * _loc4_;
         var _loc14_:Number = 1 / (_loc9_ * _loc12_ - _loc10_ * _loc10_);
         var _loc15_:Number = (_loc12_ * _loc11_ - _loc10_ * _loc13_) * _loc14_;
         var _loc16_:Number = (_loc9_ * _loc13_ - _loc10_ * _loc11_) * _loc14_;
         return _loc15_ >= 0 && _loc16_ >= 0 && _loc15_ + _loc16_ <= 1;
      }
   }
}

