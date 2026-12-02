package com.touchmypixel.geom
{
   import Box2D.Common.b2Settings;
   import flash.geom.Point;
   
   public class Triangulator
   {
      
      public function Triangulator()
      {
         super();
      }
      
      public static function triangulatePolygon(param1:Array) : Array
      {
         var _loc4_:Point = null;
         var _loc2_:Array = new Array();
         var _loc3_:Array = new Array();
         for each(_loc4_ in param1)
         {
            _loc2_.push(_loc4_.x);
            _loc3_.push(_loc4_.y);
         }
         return triangulatePolygonFromFlatArray(_loc2_,_loc3_);
      }
      
      public static function triangulatePolygonFromFlatArray(param1:Array, param2:Array) : Array
      {
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:Triangle = null;
         if(param1.length < 3 || param2.length < 3 || param2.length != param1.length)
         {
            return null;
         }
         var _loc3_:int = 0;
         var _loc4_:* = int(param1.length);
         var _loc5_:Array = new Array();
         var _loc6_:int = 0;
         var _loc7_:Array = new Array();
         var _loc8_:Array = new Array();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc7_[_loc3_] = param1[_loc3_];
            _loc8_[_loc3_] = param2[_loc3_];
            _loc3_++;
         }
         while(_loc4_ > 3)
         {
            _loc11_ = -1;
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(isEar(_loc3_,_loc7_,_loc8_))
               {
                  _loc11_ = _loc3_;
                  break;
               }
               _loc3_++;
            }
            if(_loc11_ == -1)
            {
               return null;
            }
            _loc4_--;
            _loc12_ = new Array();
            _loc13_ = new Array();
            _loc14_ = 0;
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(_loc14_ == _loc11_)
               {
                  _loc14_++;
               }
               _loc12_[_loc3_] = _loc7_[_loc14_];
               _loc13_[_loc3_] = _loc8_[_loc14_];
               _loc14_++;
               _loc3_++;
            }
            _loc15_ = _loc11_ == 0 ? int(_loc7_.length - 1) : int(_loc11_ - 1);
            _loc16_ = _loc11_ == _loc7_.length - 1 ? 0 : int(_loc11_ + 1);
            _loc17_ = new Triangle(_loc7_[_loc11_],_loc8_[_loc11_],_loc7_[_loc16_],_loc8_[_loc16_],_loc7_[_loc15_],_loc8_[_loc15_]);
            _loc5_[_loc6_] = _loc17_;
            _loc6_++;
            _loc7_ = _loc12_;
            _loc8_ = _loc13_;
         }
         var _loc9_:Triangle = new Triangle(_loc7_[1],_loc8_[1],_loc7_[2],_loc8_[2],_loc7_[0],_loc8_[0]);
         _loc5_[_loc6_] = _loc9_;
         _loc6_++;
         var _loc10_:Array = new Array();
         _loc3_ = 0;
         while(_loc3_ < _loc6_)
         {
            _loc10_[_loc3_] = _loc5_[_loc3_];
            _loc3_++;
         }
         return _loc10_;
      }
      
      public static function polygonizeTriangles(param1:Array) : Array
      {
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         var _loc9_:Polygon = null;
         var _loc10_:Polygon = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 == null)
         {
            return null;
         }
         _loc2_ = new Array();
         _loc6_ = new Array();
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc6_[_loc4_] = false;
            _loc4_++;
         }
         _loc7_ = true;
         while(_loc7_)
         {
            _loc8_ = -1;
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               if(!_loc6_[_loc4_])
               {
                  _loc8_ = _loc4_;
                  break;
               }
               _loc4_++;
            }
            if(_loc8_ == -1)
            {
               _loc7_ = false;
            }
            else
            {
               _loc9_ = new Polygon(param1[_loc8_].x,param1[_loc8_].y);
               _loc6_[_loc8_] = true;
               _loc4_ = 0;
               while(_loc4_ < param1.length)
               {
                  if(!_loc6_[_loc4_])
                  {
                     _loc10_ = _loc9_.add(param1[_loc4_]);
                     if(_loc10_ != null)
                     {
                        if(_loc10_.isConvex())
                        {
                           _loc9_ = _loc10_;
                           _loc6_[_loc4_] = true;
                        }
                        if(_loc9_.nVertices >= b2Settings.b2_maxPolygonVertices)
                        {
                           break;
                        }
                     }
                  }
                  _loc4_++;
               }
               _loc2_[_loc3_] = _loc9_;
               _loc3_++;
            }
         }
         var _loc5_:Array = new Array();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_[_loc4_] = _loc2_[_loc4_];
            _loc4_++;
         }
         return _loc5_;
      }
      
      public static function isEar(param1:int, param2:Array, param3:Array) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         _loc4_ = _loc5_ = _loc6_ = _loc7_ = 0;
         if(param1 >= param2.length || param1 < 0 || param2.length < 3)
         {
            return false;
         }
         var _loc8_:int = param1 + 1;
         var _loc9_:int = param1 - 1;
         if(param1 == 0)
         {
            _loc4_ = param2[0] - param2[param2.length - 1];
            _loc5_ = param3[0] - param3[param3.length - 1];
            _loc6_ = param2[1] - param2[0];
            _loc7_ = param3[1] - param3[0];
            _loc9_ = param2.length - 1;
         }
         else if(param1 == param2.length - 1)
         {
            _loc4_ = param2[param1] - param2[param1 - 1];
            _loc5_ = param3[param1] - param3[param1 - 1];
            _loc6_ = param2[0] - param2[param1];
            _loc7_ = param3[0] - param3[param1];
            _loc8_ = 0;
         }
         else
         {
            _loc4_ = param2[param1] - param2[param1 - 1];
            _loc5_ = param3[param1] - param3[param1 - 1];
            _loc6_ = param2[param1 + 1] - param2[param1];
            _loc7_ = param3[param1 + 1] - param3[param1];
         }
         var _loc10_:Number = _loc4_ * _loc7_ - _loc6_ * _loc5_;
         if(_loc10_ < 0)
         {
            return false;
         }
         var _loc11_:Triangle = new Triangle(param2[param1],param3[param1],param2[_loc8_],param3[_loc8_],param2[_loc9_],param3[_loc9_]);
         var _loc12_:int = 0;
         while(_loc12_ < param2.length)
         {
            if(!(_loc12_ == param1 || _loc12_ == _loc9_ || _loc12_ == _loc8_))
            {
               if(_loc11_.isInside(param2[_loc12_],param3[_loc12_]))
               {
                  return false;
               }
            }
            _loc12_++;
         }
         return true;
      }
   }
}

