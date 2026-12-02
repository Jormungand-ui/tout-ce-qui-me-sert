package FGKit
{
   import Box2D.Common.Math.b2XForm;
   import Box2D.Dynamics.b2Body;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.errors.IllegalOperationError;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.LocalConnection;
   import flash.system.Capabilities;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getQualifiedSuperclassName;
   import flash.xml.XMLDocument;
   
   public class Utils
   {
      
      private static var m_digitMultiplers:Array = [1,10,100,1000,10000,100000,1000000];
      
      private static var s_tempPoint:Point = new Point();
      
      private static var s_gvbMatrix:Matrix = new Matrix();
      
      public static var PhysicsScale:Number = 0.1;
      
      public static var ZeroPoint:Point = new Point(0,0);
      
      public function Utils()
      {
         super();
      }
      
      public static function Clone(param1:Object) : Object
      {
         if(param1.clone != null)
         {
            return param1.clone();
         }
         throw new IllegalOperationError();
      }
      
      public static function GetClass(param1:Object) : Class
      {
         return param1.constructor;
      }
      
      public static function GetSuperClass(param1:Class) : Class
      {
         var _loc2_:String = getQualifiedSuperclassName(param1 as Object);
         if(_loc2_ != null)
         {
            return getDefinitionByName(_loc2_) as Class;
         }
         return null;
      }
      
      public static function Xor(param1:Boolean, param2:Boolean) : Boolean
      {
         return !(param1 && param2) && (param1 || param2);
      }
      
      public static function StringToBoolean(param1:String) : Boolean
      {
         return param1 == "true";
      }
      
      public static function BooleanToSting(param1:Boolean) : String
      {
         return param1 ? "true" : "false";
      }
      
      public static function StringToDictionary(param1:String) : Dictionary
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc2_:Dictionary = new Dictionary();
         for each(_loc3_ in param1.split(";"))
         {
            _loc4_ = _loc3_.split("=");
            if(_loc4_.length == 2)
            {
               _loc2_[_loc4_[0]] = _loc4_[1];
            }
         }
         return _loc2_;
      }
      
      public static function DictionaryToString(param1:Dictionary) : String
      {
         var _loc3_:String = null;
         var _loc2_:String = "";
         for(_loc3_ in param1)
         {
            if(_loc2_ != "")
            {
               _loc2_ += ";";
            }
            _loc2_ += _loc3_ + "=" + param1[_loc3_];
         }
         return _loc2_;
      }
      
      public static function StringToPoint(param1:String) : Point
      {
         var _loc2_:Array = param1.split(" ");
         if(_loc2_.length != 2)
         {
            return null;
         }
         var _loc3_:Number = Number(_loc2_[0]);
         var _loc4_:Number = Number(_loc2_[1]);
         if(isNaN(_loc3_) && _loc2_[0] != "NaN" || isNaN(_loc4_) && _loc2_[1] != "NaN")
         {
            return null;
         }
         return new Point(_loc3_,_loc4_);
      }
      
      public static function RectToString(param1:Rectangle) : String
      {
         return param1.left.toString() + " " + param1.top.toString() + " " + param1.right.toString() + " " + param1.bottom.toString();
      }
      
      public static function StringToRect(param1:String, param2:Rectangle) : Boolean
      {
         var _loc3_:Array = param1.split(" ");
         if(_loc3_.length != 4)
         {
            return false;
         }
         var _loc4_:Number = Number(_loc3_[0]);
         var _loc5_:Number = Number(_loc3_[1]);
         var _loc6_:Number = Number(_loc3_[2]);
         var _loc7_:Number = Number(_loc3_[3]);
         if(isNaN(_loc4_) || isNaN(_loc5_) || isNaN(_loc6_) || isNaN(_loc7_))
         {
            return false;
         }
         param2.left = _loc4_;
         param2.top = _loc5_;
         param2.right = _loc6_;
         param2.bottom = _loc7_;
         return true;
      }
      
      public static function PointToString(param1:Point) : String
      {
         return param1.x + " " + param1.y;
      }
      
      public static function PointArrayToString(param1:Array) : String
      {
         var _loc3_:Point = null;
         var _loc2_:String = "";
         for each(_loc3_ in param1)
         {
            if(_loc2_ != "")
            {
               _loc2_ += ",";
            }
            _loc2_ += PointToString(_loc3_);
         }
         return _loc2_;
      }
      
      public static function NumberArrayToString(param1:Array) : String
      {
         return param1.join(",");
      }
      
      public static function StringArrayToString(param1:Array) : String
      {
         return param1.join(",");
      }
      
      public static function StringToPointArray(param1:String) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1.split(","))
         {
            _loc2_.push(Utils.StringToPoint(_loc3_));
         }
         return _loc2_;
      }
      
      public static function StringToNumberArray(param1:String) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1.split(","))
         {
            _loc2_.push(new Number(_loc3_));
         }
         return _loc2_;
      }
      
      public static function StringToStringArray(param1:String) : Array
      {
         return param1.split(",");
      }
      
      public static function Deg2Rad(param1:Number) : Number
      {
         return param1 * Math.PI / 180;
      }
      
      public static function Rad2Deg(param1:Number) : Number
      {
         return param1 * 180 / Math.PI;
      }
      
      public static function GetShortClassName(param1:Object) : String
      {
         var _loc2_:String = getQualifiedClassName(param1);
         return _loc2_.slice(_loc2_.lastIndexOf("::") + 2);
      }
      
      public static function ExtractFileName(param1:String) : String
      {
         var _loc2_:int = param1.replace(new RegExp("\\\\","g"),"/").lastIndexOf("/");
         return param1.substr(_loc2_ + 1);
      }
      
      public static function BuildTransformMatrix(param1:Point, param2:Number, param3:Point, param4:Matrix) : void
      {
         param4.identity();
         if(param3.x != 1 || param3.y != 1)
         {
            param4.scale(param3.x,param3.y);
         }
         if(param2 != 0)
         {
            param4.rotate(param2);
         }
         param4.translate(param1.x,param1.y);
      }
      
      public static function MatrixTob2Matrix(param1:Matrix, param2:b2XForm) : void
      {
         param2.position.x = param1.tx;
         param2.position.y = param1.ty;
         param2.R.col1.x = param1.a;
         param2.R.col1.y = param1.b;
         param2.R.col2.x = param1.c;
         param2.R.col2.y = param1.d;
      }
      
      public static function Dot(param1:Point, param2:Point) : Number
      {
         return param1.x * param2.x + param1.y * param2.y;
      }
      
      public static function Project(param1:Point, param2:Point, param3:Point) : void
      {
         param3.x = param2.x;
         param3.y = param2.y;
         param3.normalize(1);
         var _loc4_:Number = Dot(param1,param3);
         param3.normalize(_loc4_);
      }
      
      public static function AdvanceNumber(param1:Number, param2:Number, param3:Number) : Number
      {
         if(param2 > param1 + param3)
         {
            return param1 + param3;
         }
         if(param2 < param1 - param3)
         {
            return param1 - param3;
         }
         return param2;
      }
      
      public static function AdvanceAngle(param1:Number, param2:Number, param3:Number) : Number
      {
         var _loc4_:Number = Utils.NormalizeAngle(param2 - param1);
         if(_loc4_ > param3)
         {
            return param1 + param3;
         }
         if(_loc4_ < -param3)
         {
            return param1 - param3;
         }
         return param2;
      }
      
      public static function AdvancePoint(param1:Point, param2:Point, param3:Number) : Boolean
      {
         s_tempPoint.x = param2.x - param1.x;
         s_tempPoint.y = param2.y - param1.y;
         var _loc4_:Number = s_tempPoint.length;
         if(_loc4_ <= param3)
         {
            param1.x = param2.x;
            param1.y = param2.y;
            return true;
         }
         param1.x += s_tempPoint.x * param3 / _loc4_;
         param1.y += s_tempPoint.y * param3 / _loc4_;
         return false;
      }
      
      public static function ArrayRemove(param1:Array, param2:Object) : Boolean
      {
         var _loc3_:int = param1.indexOf(param2);
         if(_loc3_ >= 0)
         {
            param1.splice(_loc3_,1);
            return true;
         }
         return false;
      }
      
      public static function IsInt(param1:Number, param2:Number) : Boolean
      {
         return Math.abs(param1 - Math.round(param1)) < param2;
      }
      
      public static function UnionRects(param1:Rectangle, param2:Rectangle, param3:Rectangle) : void
      {
         param3.left = Math.min(param1.x,param2.x);
         param3.top = Math.min(param1.y,param2.y);
         param3.right = Math.max(param1.right,param2.right);
         param3.bottom = Math.max(param1.bottom,param2.bottom);
      }
      
      public static function Clamp(param1:Number, param2:Number, param3:Number) : Number
      {
         return Math.max(param2,Math.min(param1,param3));
      }
      
      public static function InterpolatePoint(param1:Point, param2:Point, param3:Number, param4:Point) : void
      {
         param4.x = param1.x * (1 - param3) + param2.x * param3;
         param4.y = param1.y * (1 - param3) + param2.y * param3;
      }
      
      public static function NormalizeAngle(param1:Number) : Number
      {
         while(param1 > Math.PI)
         {
            param1 -= 2 * Math.PI;
         }
         while(param1 < -Math.PI)
         {
            param1 += 2 * Math.PI;
         }
         return param1;
      }
      
      public static function ExpandString(param1:Number, param2:int, param3:int) : String
      {
         var _loc4_:String = param1.toString();
         var _loc5_:int = _loc4_.indexOf(".");
         if(_loc5_ == -1)
         {
            _loc5_ = _loc4_.length;
         }
         var _loc6_:int = _loc5_;
         while(_loc6_ < param2)
         {
            _loc4_ = " " + _loc4_;
            _loc6_++;
         }
         while(_loc4_.length < param3)
         {
            _loc4_ += " ";
         }
         return _loc4_.substr(0,param3);
      }
      
      public static function Round(param1:Number, param2:int) : Number
      {
         var _loc3_:Number = Number(m_digitMultiplers[param2]);
         return Math.round(param1 * _loc3_) / _loc3_;
      }
      
      public static function GetBlue(param1:int) : int
      {
         return param1 & 0xFF;
      }
      
      public static function GetGreen(param1:int) : int
      {
         return param1 >> 8 & 0xFF;
      }
      
      public static function GetRed(param1:int) : int
      {
         return param1 >> 16 & 0xFF;
      }
      
      public static function GetAlpha(param1:int) : int
      {
         return param1 >> 24 & 0xFF;
      }
      
      public static function GetRGB(param1:int) : int
      {
         return param1 & 0xFFFFFF;
      }
      
      public static function ReverseArray(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:* = int(param1.length - 1);
         while(_loc3_ >= 0)
         {
            _loc2_.push(param1[_loc3_]);
            _loc3_--;
         }
         return _loc2_;
      }
      
      public static function TransformAABB(param1:Rectangle, param2:Matrix, param3:Rectangle) : void
      {
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         if(param2.a == 1 && param2.b == 0 && param2.c == 0 && param2.d == 1)
         {
            param3.left = param1.left + param2.tx;
            param3.right = param1.right + param2.tx;
            param3.top = param1.top + param2.ty;
            param3.bottom = param1.bottom + param2.ty;
         }
         else
         {
            _loc4_ = param2.transformPoint(param1.topLeft);
            _loc5_ = param2.transformPoint(new Point(param1.right,param1.top));
            _loc6_ = param2.transformPoint(new Point(param1.left,param1.bottom));
            _loc7_ = param2.transformPoint(param1.bottomRight);
            param3.left = Math.min(_loc4_.x,_loc5_.x,_loc6_.x,_loc7_.x);
            param3.right = Math.max(_loc4_.x,_loc5_.x,_loc6_.x,_loc7_.x);
            param3.top = Math.min(_loc4_.y,_loc5_.y,_loc6_.y,_loc7_.y);
            param3.bottom = Math.max(_loc4_.y,_loc5_.y,_loc6_.y,_loc7_.y);
         }
      }
      
      public static function Random(param1:Number, param2:Number) : Number
      {
         return Math.random() * (param2 - param1) + param1;
      }
      
      public static function RandomInt(param1:int, param2:int) : int
      {
         return int(Math.random() * (param2 - param1 + 0.999)) + param1;
      }
      
      public static function Lerp(param1:Number, param2:Number, param3:Number) : Number
      {
         return param1 + (param2 - param1) * param3;
      }
      
      public static function DegToRad(param1:Number) : Number
      {
         return param1 * Math.PI / 180;
      }
      
      public static function Distance(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      }
      
      public static function DistanceSq(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return _loc3_ * _loc3_ + _loc4_ * _loc4_;
      }
      
      public static function IsLocalRun() : Boolean
      {
         return new LocalConnection().domain == "localhost";
      }
      
      public static function CheckDomains(param1:Array) : Boolean
      {
         var _loc2_:String = new LocalConnection().domain;
         var _loc3_:int = _loc2_.lastIndexOf(".");
         if(_loc3_ != -1)
         {
            _loc3_ = _loc2_.lastIndexOf(".",_loc3_ - 1);
            if(_loc3_ != -1)
            {
               _loc2_ = _loc2_.substr(_loc3_ + 1);
            }
         }
         return param1.indexOf(_loc2_) != -1;
      }
      
      public static function SecondsToTimeString(param1:int) : String
      {
         var _loc2_:int = param1 / 60;
         var _loc3_:int = param1 % 60;
         var _loc4_:String = _loc3_ >= 10 ? _loc3_.toString() : "0" + _loc3_.toString();
         return _loc2_.toString() + ":" + _loc4_;
      }
      
      public static function GetEngineVersion() : String
      {
         return "0.9";
      }
      
      public static function IsAir() : Boolean
      {
         return Capabilities.playerType == "Desktop";
      }
      
      public static function IsADL() : Boolean
      {
         return Capabilities.playerType == "Desktop" && Capabilities.isDebugger;
      }
      
      public static function GetCatmullRomNumber(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         return 0.5 * (2 * param2 + (-param1 + param3) * param5 + (2 * param1 - 5 * param2 + 4 * param3 - param4) * param5 * param5 + (-param1 + 3 * param2 - 3 * param3 + param4) * param5 * param5 * param5);
      }
      
      public static function GetCatmullRomNumberSlide(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         return 0.5 * (-param1 + param3 + 2 * (2 * param1 - 5 * param2 + 4 * param3 - param4) * param5 + 3 * (-param1 + 3 * param2 - 3 * param3 + param4) * param5 * param5);
      }
      
      public static function GetCatmullRomPoint(param1:Point, param2:Point, param3:Point, param4:Point, param5:Number, param6:Point) : void
      {
         param6.x = GetCatmullRomNumber(param1.x,param2.x,param3.x,param4.x,param5);
         param6.y = GetCatmullRomNumber(param1.y,param2.y,param3.y,param4.y,param5);
      }
      
      public static function GetCatmullRomPointSlide(param1:Point, param2:Point, param3:Point, param4:Point, param5:Number, param6:Point) : void
      {
         param6.x = GetCatmullRomNumberSlide(param1.x,param2.x,param3.x,param4.x,param5);
         param6.y = GetCatmullRomNumberSlide(param1.y,param2.y,param3.y,param4.y,param5);
         param6.normalize(1);
      }
      
      public static function NormalizePointIndex(param1:int, param2:int, param3:Boolean) : int
      {
         if(param1 < 0)
         {
            param1 = param3 ? int(param1 + param2) : 0;
         }
         if(param1 > param2 - 1)
         {
            param1 = param3 ? int(param1 - param2) : int(param2 - 1);
         }
         return param1;
      }
      
      public static function GetCatmullRomPointInArray(param1:Array, param2:int, param3:Number, param4:Point, param5:Boolean) : void
      {
         var _loc6_:Point = param1[NormalizePointIndex(param2 - 1,param1.length,param5)];
         var _loc7_:Point = param1[NormalizePointIndex(param2,param1.length,param5)];
         var _loc8_:Point = param1[NormalizePointIndex(param2 + 1,param1.length,param5)];
         var _loc9_:Point = param1[NormalizePointIndex(param2 + 1,param1.length,param5)];
         return GetCatmullRomPoint(_loc6_,_loc7_,_loc8_,_loc9_,param3,param4);
      }
      
      public static function FormatString(param1:String, ... rest) : String
      {
         var _loc3_:int = 0;
         while(_loc3_ < rest.length)
         {
            param1 = param1.replace("{" + _loc3_ + "}",rest[_loc3_]);
            _loc3_++;
         }
         return param1;
      }
      
      public static function ProjectPointToLine(param1:Point, param2:Point, param3:Point) : Point
      {
         var _loc4_:Point = new Point(param3.x - param2.x,param3.y - param2.y);
         var _loc5_:int = _loc4_.length;
         _loc4_.normalize(1);
         var _loc6_:Point = new Point(param1.x - param2.x,param1.y - param2.y);
         var _loc7_:Number = Dot(_loc4_,_loc6_);
         if(_loc7_ < 0 || _loc7_ > _loc5_)
         {
            return null;
         }
         _loc4_.x *= _loc7_;
         _loc4_.y *= _loc7_;
         _loc4_.x += param2.x;
         _loc4_.y += param2.y;
         return _loc4_;
      }
      
      public static function FindNearestLineSegment(param1:Array, param2:Point, param3:Number, param4:Boolean) : int
      {
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc12_:Number = NaN;
         var _loc5_:int = -1;
         var _loc6_:Number = Number.MAX_VALUE;
         var _loc7_:int = param4 ? int(param1.length) : int(param1.length - 1);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = param1[_loc8_];
            _loc10_ = _loc8_ == param1.length - 1 ? param1[0] : param1[_loc8_ + 1];
            _loc11_ = ProjectPointToLine(param2,_loc9_,_loc10_);
            if(_loc11_ != null)
            {
               _loc12_ = new Point(param2.x - _loc11_.x,param2.y - _loc11_.y).length;
               if(_loc12_ < _loc6_)
               {
                  _loc6_ = _loc12_;
                  _loc5_ = _loc8_;
               }
            }
            _loc8_++;
         }
         return _loc6_ < param3 ? _loc5_ : -1;
      }
      
      public static function FindNearestPoint(param1:Array, param2:Point, param3:Number) : int
      {
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc4_:int = -1;
         var _loc5_:Number = Number.MAX_VALUE;
         var _loc6_:int = 0;
         while(_loc6_ < param1.length)
         {
            _loc7_ = param1[_loc6_];
            _loc8_ = param2.x - _loc7_.x;
            _loc9_ = param2.y - _loc7_.y;
            _loc10_ = _loc8_ * _loc8_ + _loc9_ * _loc9_;
            if(_loc10_ < _loc5_)
            {
               _loc5_ = _loc10_;
               _loc4_ = _loc6_;
            }
            _loc6_++;
         }
         return _loc5_ < param3 * param3 ? _loc4_ : -1;
      }
      
      public static function CloneArray(param1:Array) : Array
      {
         var _loc3_:Object = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public static function CloneArrayDeep(param1:Array) : Array
      {
         var _loc3_:Object = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            _loc2_.push(Clone(_loc3_));
         }
         return _loc2_;
      }
      
      public static function GetContourPointNormal(param1:Array, param2:int) : Point
      {
         var _loc3_:int = param2 > 0 ? int(param2 - 1) : int(param1.length - 1);
         var _loc4_:int = param2 < param1.length - 1 ? int(param2 + 1) : 0;
         var _loc5_:Point = new Point(param1[param2].y - param1[_loc3_].y,param1[_loc3_].x - param1[param2].x);
         var _loc6_:Point = new Point(param1[_loc4_].y - param1[param2].y,param1[param2].x - param1[_loc4_].x);
         _loc5_.normalize(1);
         _loc6_.normalize(1);
         var _loc7_:Point = _loc5_.add(_loc6_);
         _loc7_.normalize(1);
         return _loc7_;
      }
      
      public static function IsContourClockwise(param1:Array) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Number = 0;
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = _loc3_ < param1.length - 1 ? int(_loc3_ + 1) : 0;
            _loc2_ += (param1[_loc4_].x - param1[_loc3_].x) * (param1[_loc3_].y + param1[_loc4_].y) / 2;
            _loc3_++;
         }
         return _loc2_ < 0;
      }
      
      public static function GetSegmentAndContourIntersectionPoint(param1:Array, param2:Point, param3:Point) : Point
      {
         var _loc5_:int = 0;
         var _loc6_:Point = null;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = _loc4_ < param1.length - 1 ? int(_loc4_ + 1) : 0;
            _loc6_ = GetSegmentsIntersectionPoint(param1[_loc4_],param1[_loc5_],param2,param3);
            if(_loc6_ != null)
            {
               return _loc6_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public static function GetSegmentsIntersectionPoint(param1:Point, param2:Point, param3:Point, param4:Point) : Point
      {
         var _loc5_:Number = (param1.x - param2.x) * (param4.y - param3.y) - (param1.y - param2.y) * (param4.x - param3.x);
         if(_loc5_ == 0)
         {
            return null;
         }
         var _loc6_:Number = ((param1.x - param3.x) * (param4.y - param3.y) - (param1.y - param3.y) * (param4.x - param3.x)) / _loc5_;
         if(_loc6_ < 0 || _loc6_ > 1)
         {
            return null;
         }
         var _loc7_:Number = ((param1.x - param2.x) * (param1.y - param3.y) - (param1.y - param2.y) * (param1.x - param3.x)) / _loc5_;
         if(_loc7_ < 0 || _loc7_ > 1)
         {
            return null;
         }
         return new Point(param1.x + _loc6_ * (param2.x - param1.x),param1.y + _loc6_ * (param2.y - param1.y));
      }
      
      public static function GetSpaces(param1:int) : String
      {
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1)
         {
            _loc2_ += "\t";
            _loc3_++;
         }
         return _loc2_;
      }
      
      private static function _FormatXml(param1:XML, param2:int) : String
      {
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc7_:XML = null;
         var _loc3_:String = "";
         _loc3_ += GetSpaces(param2) + "<" + param1.name();
         var _loc4_:Array = [];
         for each(_loc5_ in param1.attributes())
         {
            _loc4_.push({
               "name":_loc5_.name(),
               "value":_loc5_.toXMLString()
            });
         }
         _loc4_.sortOn("name");
         for each(_loc6_ in _loc4_)
         {
            _loc3_ += " " + _loc6_.name + "=\"" + _loc6_.value + "\"";
         }
         if(param1.children().length() == 0)
         {
            return _loc3_ + " />\n";
         }
         _loc3_ += ">\n";
         for each(_loc7_ in param1.children())
         {
            _loc3_ += _FormatXml(_loc7_,param2 + 1);
         }
         _loc3_ += param1.text();
         return _loc3_ + (GetSpaces(param2) + "</" + param1.name() + ">\n");
      }
      
      public static function FormatXml(param1:XMLDocument) : String
      {
         var _loc2_:XML = new XML(param1);
         return _FormatXml(_loc2_,0);
      }
      
      public static function Concat(param1:Matrix, param2:Matrix) : Matrix
      {
         var _loc3_:Matrix = param1.clone();
         _loc3_.concat(param2);
         return _loc3_;
      }
      
      public static function RenderMCToBitmapData(param1:DisplayObject, param2:Point) : BitmapData
      {
         var _loc3_:Rectangle = param1.getBounds(null);
         param2.x = Math.floor(_loc3_.left);
         param2.y = Math.floor(_loc3_.top);
         var _loc4_:int = Math.ceil(_loc3_.right) - param2.x;
         var _loc5_:int = Math.ceil(_loc3_.bottom) - param2.y;
         if(_loc4_ == 0 || _loc5_ == 0)
         {
            return new BitmapData(1,1,true,0);
         }
         var _loc6_:BitmapData = new BitmapData(_loc4_,_loc5_,true,0);
         s_gvbMatrix.tx = -param2.x;
         s_gvbMatrix.ty = -param2.y;
         _loc6_.draw(param1,s_gvbMatrix,null,null,null,true);
         return _loc6_;
      }
      
      public static function BuildParabola(param1:Point, param2:Point, param3:Point) : Array
      {
         if(param2.x == param1.x)
         {
            return null;
         }
         var _loc4_:Number = param3.y - (param3.x * (param2.y - param1.y) + param2.x * param1.y - param1.x * param2.y) / (param2.x - param1.x);
         var _loc5_:Number = param3.x * (param3.x - param1.x - param2.x) + param1.x * param2.x;
         if(_loc5_ == 0)
         {
            return null;
         }
         var _loc6_:Number = _loc4_ / _loc5_;
         var _loc7_:Number = (param2.y - param1.y) / (param2.x - param1.x) - _loc6_ * (param1.x + param2.x);
         var _loc8_:Number = (param2.x * param1.y - param1.x * param2.y) / (param2.x - param1.x) + _loc6_ * param1.x * param2.x;
         return [_loc6_,_loc7_,_loc8_];
      }
      
      public static function GetPolygonBounds(param1:Array, param2:Rectangle) : void
      {
         var _loc3_:Point = null;
         if(param1.length > 0)
         {
            param2.x = param1[0].x;
            param2.y = param1[0].y;
            param2.width = 0;
            param2.height = 0;
            for each(_loc3_ in param1)
            {
               param2.x = Math.min(param2.x,_loc3_.x);
               param2.y = Math.min(param2.y,_loc3_.y);
               param2.right = Math.max(param2.right,_loc3_.x);
               param2.bottom = Math.max(param2.bottom,_loc3_.y);
            }
         }
         else
         {
            param2.x = 0;
            param2.y = 0;
            param2.width = 0;
            param2.height = 0;
         }
      }
      
      public static function Getb2BodyTransform(param1:b2Body) : Matrix
      {
         var _loc2_:Matrix = new Matrix();
         _loc2_.rotate(param1.GetAngle());
         _loc2_.translate(param1.GetPosition().x / Utils.PhysicsScale,param1.GetPosition().y / Utils.PhysicsScale);
         return _loc2_;
      }
      
      public static function RotateVector(param1:Point, param2:Number, param3:Point) : void
      {
         var _loc4_:Number = Math.sin(param2);
         var _loc5_:Number = Math.cos(param2);
         param3.x = param1.x * _loc5_ - param1.y * _loc4_;
         param3.y = param1.x * _loc4_ + param1.y * _loc5_;
      }
      
      public static function ReverseString(param1:String) : String
      {
         var _loc2_:String = "";
         var _loc3_:* = int(param1.length - 1);
         while(_loc3_ >= 0)
         {
            _loc2_ += param1.charAt(_loc3_);
            _loc3_--;
         }
         return _loc2_;
      }
   }
}

