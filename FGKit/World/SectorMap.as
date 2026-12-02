package FGKit.World
{
   import flash.errors.IllegalOperationError;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SectorMap
   {
      
      private var m_sectorWidth:int;
      
      private var m_sectorHeight:int;
      
      private var m_sectorCountX:int;
      
      private var m_sectorCountY:int;
      
      private var m_tresholdX:Number;
      
      private var m_tresholdY:Number;
      
      private var m_sectors:Vector.<Vector.<Entity>>;
      
      private var m_oversizedEntities:Vector.<Entity>;
      
      public function SectorMap(param1:Number, param2:Number, param3:int, param4:int, param5:Number, param6:Number)
      {
         super();
         this.m_sectorWidth = param3;
         this.m_sectorHeight = param4;
         this.m_tresholdX = param5;
         this.m_tresholdY = param6;
         this.m_sectorCountX = Math.ceil(param1 / this.m_sectorWidth);
         this.m_sectorCountY = Math.ceil(param2 / this.m_sectorHeight);
         this.m_sectors = new Vector.<Vector.<Entity>>(this.m_sectorCountX * this.m_sectorCountY);
         var _loc7_:int = 0;
         while(_loc7_ < this.m_sectors.length)
         {
            this.m_sectors[_loc7_] = new Vector.<Entity>();
            _loc7_++;
         }
         this.m_oversizedEntities = new Vector.<Entity>();
      }
      
      private function GetSector(param1:int, param2:int) : Vector.<Entity>
      {
         return this.m_sectors[param1 + param2 * this.m_sectorCountX];
      }
      
      private function GetSectorX(param1:Number) : int
      {
         var _loc2_:int = int(param1) / this.m_sectorWidth;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ >= this.m_sectorCountX)
         {
            _loc2_ = this.m_sectorCountX - 1;
         }
         return _loc2_;
      }
      
      private function GetSectorY(param1:Number) : int
      {
         var _loc2_:int = int(param1) / this.m_sectorHeight;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ >= this.m_sectorCountY)
         {
            _loc2_ = this.m_sectorCountY - 1;
         }
         return _loc2_;
      }
      
      private function IsEntityFitsSector(param1:int, param2:int, param3:Entity) : Boolean
      {
         var _loc4_:Rectangle = param3.GetWorldBounds();
         var _loc5_:int = param1 * this.m_sectorWidth;
         var _loc6_:int = param2 * this.m_sectorHeight;
         return _loc4_.x >= _loc5_ - this.m_tresholdX && _loc4_.x + _loc4_.width < _loc5_ + this.m_sectorWidth + this.m_tresholdX && _loc4_.y >= _loc6_ - this.m_tresholdY && _loc4_.y + _loc4_.height < _loc6_ + this.m_sectorHeight + this.m_tresholdY;
      }
      
      public function AddEntity(param1:Entity) : void
      {
         var _loc2_:int = this.GetSectorX(param1.GetX());
         var _loc3_:int = this.GetSectorY(param1.GetY());
         var _loc4_:Vector.<Entity> = this.IsEntityFitsSector(_loc2_,_loc3_,param1) ? this.GetSector(_loc2_,_loc3_) : this.m_oversizedEntities;
         _loc4_.push(param1);
      }
      
      private function RemoveEntityFromV(param1:Vector.<Entity>, param2:Entity) : Boolean
      {
         var _loc3_:int = param1.indexOf(param2);
         if(_loc3_ >= 0)
         {
            param1.splice(_loc3_,1);
            return true;
         }
         return false;
      }
      
      public function RemoveEntity(param1:Entity) : void
      {
         var _loc2_:int = this.GetSectorX(param1.GetX());
         var _loc3_:int = this.GetSectorY(param1.GetY());
         var _loc4_:Vector.<Entity> = this.GetSector(_loc2_,_loc3_);
         if(!this.RemoveEntityFromV(_loc4_,param1))
         {
            if(!this.RemoveEntityFromV(this.m_oversizedEntities,param1))
            {
               throw new IllegalOperationError("Entity is not in the array");
            }
         }
      }
      
      public function MoveEntity(param1:Point, param2:Entity) : void
      {
         var _loc3_:int = this.GetSectorX(param1.x);
         var _loc4_:int = this.GetSectorY(param1.y);
         var _loc5_:Vector.<Entity> = this.GetSector(_loc3_,_loc4_);
         if(_loc5_.indexOf(param2) < 0)
         {
            _loc5_ = this.m_oversizedEntities;
         }
         var _loc6_:int = this.GetSectorX(param2.GetX());
         var _loc7_:int = this.GetSectorY(param2.GetY());
         var _loc8_:Vector.<Entity> = this.IsEntityFitsSector(_loc6_,_loc7_,param2) ? this.GetSector(_loc6_,_loc7_) : this.m_oversizedEntities;
         if(_loc5_ != _loc8_)
         {
            if(!this.RemoveEntityFromV(_loc5_,param2))
            {
               throw new IllegalOperationError("Entity movement invalid");
            }
            _loc8_.push(param2);
         }
      }
      
      public function GetEntitiesInRect(param1:Rectangle, param2:int, param3:int) : Array
      {
         var _loc13_:int = 0;
         var _loc14_:Vector.<Entity> = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:Entity = null;
         var _loc18_:int = 0;
         var _loc19_:Rectangle = null;
         var _loc20_:Entity = null;
         var _loc21_:int = 0;
         var _loc22_:Rectangle = null;
         var _loc4_:Array = new Array();
         var _loc5_:int = this.GetSectorX(param1.x - this.m_tresholdX - 1);
         var _loc6_:int = this.GetSectorX(param1.x + param1.width + this.m_tresholdX + 1);
         var _loc7_:int = this.GetSectorY(param1.y - this.m_tresholdY - 1);
         var _loc8_:int = this.GetSectorY(param1.y + param1.height + this.m_tresholdY + 1);
         var _loc9_:int = this.m_sectorCountX * _loc7_;
         var _loc10_:int = _loc7_;
         while(_loc10_ <= _loc8_)
         {
            _loc13_ = _loc5_;
            while(_loc13_ <= _loc6_)
            {
               _loc14_ = this.m_sectors[_loc9_ + _loc13_];
               _loc15_ = int(_loc14_.length);
               _loc16_ = 0;
               while(_loc16_ < _loc15_)
               {
                  _loc17_ = _loc14_[_loc16_];
                  _loc18_ = _loc17_.m_layer;
                  _loc19_ = _loc17_.GetWorldBounds();
                  if(_loc18_ >= param2 && _loc18_ <= param3 && _loc19_.x + _loc19_.width >= param1.x && _loc19_.x <= param1.x + param1.width && _loc19_.y + _loc19_.height >= param1.y && _loc19_.y <= param1.y + param1.height)
                  {
                     _loc4_.push(_loc17_);
                  }
                  _loc16_++;
               }
               _loc13_++;
            }
            _loc9_ += this.m_sectorCountX;
            _loc10_++;
         }
         var _loc11_:int = int(this.m_oversizedEntities.length);
         var _loc12_:int = 0;
         while(_loc12_ < _loc11_)
         {
            _loc20_ = this.m_oversizedEntities[_loc12_];
            _loc21_ = _loc20_.m_layer;
            _loc22_ = _loc20_.GetWorldBounds();
            if(_loc21_ >= param2 && _loc21_ <= param3 && _loc22_.x + _loc22_.width >= param1.x && _loc22_.x <= param1.x + param1.width && _loc22_.y + _loc22_.height >= param1.y && _loc22_.y <= param1.y + param1.height)
            {
               _loc4_.push(_loc20_);
            }
            _loc12_++;
         }
         return _loc4_;
      }
   }
}

