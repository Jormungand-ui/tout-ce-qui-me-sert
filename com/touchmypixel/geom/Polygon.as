package com.touchmypixel.geom
{
   public class Polygon
   {
      
      public var nVertices:int;
      
      public var x:Array = new Array();
      
      public var y:Array = new Array();
      
      public function Polygon(param1:Array, param2:Array = null)
      {
         super();
         if(param2 == null)
         {
            param2 = param1.y;
            param1 = param1.x;
         }
         this.nVertices = param1.length;
         var _loc3_:int = 0;
         while(_loc3_ < this.nVertices)
         {
            this.x[_loc3_] = param1[_loc3_];
            this.y[_loc3_] = param2[_loc3_];
            _loc3_++;
         }
      }
      
      public function set(param1:Polygon) : void
      {
         this.nVertices = param1.nVertices;
         this.x = new Array();
         this.y = new Array();
         var _loc2_:int = 0;
         while(_loc2_ < this.nVertices)
         {
            this.x[_loc2_] = param1.x[_loc2_];
            this.y[_loc2_] = param1.y[_loc2_];
            _loc2_++;
         }
      }
      
      public function isConvex() : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         while(_loc2_ < this.nVertices)
         {
            _loc3_ = _loc2_ == 0 ? int(this.nVertices - 1) : int(_loc2_ - 1);
            _loc4_ = _loc2_;
            _loc5_ = _loc2_ == this.nVertices - 1 ? 0 : int(_loc2_ + 1);
            _loc6_ = this.x[_loc4_] - this.x[_loc3_];
            _loc7_ = this.y[_loc4_] - this.y[_loc3_];
            _loc8_ = this.x[_loc5_] - this.x[_loc4_];
            _loc9_ = this.y[_loc5_] - this.y[_loc4_];
            _loc10_ = _loc6_ * _loc9_ - _loc8_ * _loc7_;
            _loc11_ = _loc10_ > 0 ? true : false;
            if(_loc2_ == 0)
            {
               _loc1_ = _loc11_;
            }
            else if(_loc1_ != _loc11_)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      public function add(param1:Triangle) : Polygon
      {
         var _loc2_:int = -1;
         var _loc3_:int = -1;
         var _loc4_:int = -1;
         var _loc5_:int = -1;
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this.nVertices)
         {
            if(param1.x[0] == this.x[_loc6_] && param1.y[0] == this.y[_loc6_])
            {
               if(_loc2_ == -1)
               {
                  _loc2_ = _loc6_;
                  _loc3_ = 0;
               }
               else
               {
                  _loc4_ = _loc6_;
                  _loc5_ = 0;
               }
            }
            else if(param1.x[1] == this.x[_loc6_] && param1.y[1] == this.y[_loc6_])
            {
               if(_loc2_ == -1)
               {
                  _loc2_ = _loc6_;
                  _loc3_ = 1;
               }
               else
               {
                  _loc4_ = _loc6_;
                  _loc5_ = 1;
               }
            }
            else if(param1.x[2] == this.x[_loc6_] && param1.y[2] == this.y[_loc6_])
            {
               if(_loc2_ == -1)
               {
                  _loc2_ = _loc6_;
                  _loc3_ = 2;
               }
               else
               {
                  _loc4_ = _loc6_;
                  _loc5_ = 2;
               }
            }
            _loc6_++;
         }
         if(_loc2_ == 0 && _loc4_ == this.nVertices - 1)
         {
            _loc2_ = this.nVertices - 1;
            _loc4_ = 0;
         }
         if(_loc4_ == -1)
         {
            return null;
         }
         var _loc7_:int = 0;
         if(_loc7_ == _loc3_ || _loc7_ == _loc5_)
         {
            _loc7_ = 1;
         }
         if(_loc7_ == _loc3_ || _loc7_ == _loc5_)
         {
            _loc7_ = 2;
         }
         var _loc8_:Array = new Array();
         var _loc9_:Array = new Array();
         var _loc10_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this.nVertices)
         {
            _loc8_[_loc10_] = this.x[_loc6_];
            _loc9_[_loc10_] = this.y[_loc6_];
            if(_loc6_ == _loc2_)
            {
               _loc10_++;
               _loc8_[_loc10_] = param1.x[_loc7_];
               _loc9_[_loc10_] = param1.y[_loc7_];
            }
            _loc10_++;
            _loc6_++;
         }
         return new Polygon(_loc8_,_loc9_);
      }
   }
}

