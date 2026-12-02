package nape.dynamics
{
   import cx.Allocator;
   import cx.CxFastList_Arbiter_true_true_true_true_Shape_Shape;
   import cx.CxFastList_Contact;
   import cx.CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
   import cx.CxFastNode_Contact;
   import flash.Boot;
   import nape.phys.Body;
   import nape.phys.PhysObj;
   import nape.shape.Shape;
   
   public class Arbiter_true_true_true_true_Shape_Shape extends Arbiter
   {
      
      public var next:Arbiter_true_true_true_true_Shape_Shape;
      
      public var _s2:Shape;
      
      public var _s1:Shape;
      
      public function Arbiter_true_true_true_true_Shape_Shape()
      {
         if(!Boot.skip_constructor)
         {
            super();
         }
      }
      
      public function retire() : void
      {
         var _loc1_:* = null as CxFastList_Arbiter_true_true_true_true_Shape_Shape;
         var _loc2_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         var _loc3_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         var _loc4_:Boolean = false;
         var _loc5_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         var _loc6_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         var _loc7_:* = null as Allocator;
         var _loc9_:* = null as Contact;
         var _loc10_:* = null as CxFastList_Contact;
         var _loc11_:* = null as CxFastNode_Contact;
         if(p1 != null)
         {
            _loc1_ = p1.p_arbiters_true_true_true_true_Shape_Shape;
            _loc2_ = null;
            _loc3_ = _loc1_.head;
            _loc4_ = false;
            while(_loc3_ != null)
            {
               if(_loc3_.elt == this)
               {
                  _loc6_ = _loc3_;
                  _loc5_ = _loc6_.next;
                  if(_loc2_ == null)
                  {
                     _loc1_.head = _loc5_;
                  }
                  else
                  {
                     _loc2_.next = _loc5_;
                  }
                  _loc7_ = _loc1_.alloc;
                  _loc6_.next = _loc7_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
                  _loc7_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc6_;
                  _loc3_ = _loc5_;
                  _loc4_ = true;
                  break;
               }
               _loc2_ = _loc3_;
               _loc3_ = _loc3_.next;
            }
            _loc4_;
            _loc1_ = p2.p_arbiters_true_true_true_true_Shape_Shape;
            _loc2_ = null;
            _loc3_ = _loc1_.head;
            _loc4_ = false;
            while(_loc3_ != null)
            {
               if(_loc3_.elt == this)
               {
                  _loc6_ = _loc3_;
                  _loc5_ = _loc6_.next;
                  if(_loc2_ == null)
                  {
                     _loc1_.head = _loc5_;
                  }
                  else
                  {
                     _loc2_.next = _loc5_;
                  }
                  _loc7_ = _loc1_.alloc;
                  _loc6_.next = _loc7_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
                  _loc7_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc6_;
                  _loc3_ = _loc5_;
                  _loc4_ = true;
                  break;
               }
               _loc2_ = _loc3_;
               _loc3_ = _loc3_.next;
            }
            _loc4_;
         }
         live = false;
         woken = true;
         updated = false;
         ignore = false;
         p2 = null;
         p1 = null;
         while(contacts.head != null)
         {
            _loc9_ = contacts.head.elt;
            _loc10_ = contacts;
            _loc11_ = _loc10_.head;
            _loc10_.head = _loc11_.next;
            _loc7_ = _loc10_.alloc;
            _loc11_.next = _loc7_.pool_CxFastNode_Contact;
            _loc7_.pool_CxFastNode_Contact = _loc11_;
            _loc7_ = alloc;
            _loc9_.next = _loc7_.pool_Contact;
            _loc7_.pool_Contact = _loc9_;
         }
         _loc7_ = alloc;
         next = _loc7_.pool_Arbiter_true_true_true_true_Shape_Shape;
         _loc7_.pool_Arbiter_true_true_true_true_Shape_Shape = this;
         stamp = 0;
      }
      
      public function preStep() : void
      {
         var _loc4_:* = null as Contact;
         var _loc5_:* = null as CxFastList_Contact;
         var _loc6_:* = null as CxFastNode_Contact;
         var _loc7_:* = null as CxFastNode_Contact;
         var _loc8_:* = null as Allocator;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc1_:Number = p1.smass + p2.smass;
         var _loc2_:CxFastNode_Contact = null;
         var _loc3_:CxFastNode_Contact = contacts.head;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.elt;
            if(!_loc4_.updated)
            {
               _loc5_ = contacts;
               _loc7_ = _loc3_;
               _loc6_ = _loc7_.next;
               if(_loc2_ == null)
               {
                  _loc5_.head = _loc6_;
               }
               else
               {
                  _loc2_.next = _loc6_;
               }
               _loc8_ = _loc5_.alloc;
               _loc7_.next = _loc8_.pool_CxFastNode_Contact;
               _loc8_.pool_CxFastNode_Contact = _loc7_;
               _loc3_ = _loc6_;
               _loc8_ = alloc;
               _loc4_.next = _loc8_.pool_Contact;
               _loc8_.pool_Contact = _loc4_;
            }
            else
            {
               _loc4_.updated = false;
               _loc9_ = _loc1_;
               _loc10_ = _loc1_;
               _loc4_.r1x = _loc4_.px - p1.px;
               _loc4_.r1y = _loc4_.py - p1.py;
               _loc11_ = _loc4_.r1x * _loc4_.ny - _loc4_.r1y * _loc4_.nx;
               _loc12_ = _loc4_.r1x * _loc4_.nx + _loc4_.r1y * _loc4_.ny;
               _loc9_ += b1.smoment * _loc11_ * _loc11_;
               _loc10_ += b1.smoment * _loc12_ * _loc12_;
               _loc4_.r2x = _loc4_.px - p2.px;
               _loc4_.r2y = _loc4_.py - p2.py;
               _loc11_ = _loc4_.r2x * _loc4_.ny - _loc4_.r2y * _loc4_.nx;
               _loc12_ = _loc4_.r2x * _loc4_.nx + _loc4_.r2y * _loc4_.ny;
               _loc9_ += b2.smoment * _loc11_ * _loc11_;
               _loc10_ += b2.smoment * _loc12_ * _loc12_;
               _loc4_.nMass = _loc9_ < 1e-99 ? 0 : 1 / _loc9_;
               _loc4_.tMass = _loc10_ < 1e-99 ? 0 : 1 / _loc10_;
               _loc11_ = _loc4_.r1y * b1.w - _loc4_.r2y * b2.w - p1.vx + p2.vx;
               _loc12_ = _loc4_.r2x * b2.w - _loc4_.r1x * b1.w - p1.vy + p2.vy;
               _loc13_ = _loc4_.nx * _loc11_ + _loc4_.ny * _loc12_;
               _loc4_.bias = _loc4_.dist + 0.5;
               _loc14_ = 0.75 - 0.65 / (1 + 0.0004 * _loc13_ * _loc13_ - _loc4_.bias * 0.005);
               if(_loc4_.sBias == -1)
               {
                  _loc4_.sBias = _loc14_;
               }
               else
               {
                  _loc4_.sBias = 0.85 * _loc4_.sBias + (1 - 0.85) * _loc14_;
               }
               if(_loc4_.bias > 0)
               {
                  _loc4_.bias = 0;
               }
               else
               {
                  _loc4_.bias = -_loc4_.sBias * _loc4_.bias;
               }
               _loc4_.jBias = 0;
               if(_loc4_.cb_rest != -1)
               {
                  _loc4_.bounce = _loc13_ * _loc4_.cb_rest;
               }
               else
               {
                  _loc4_.bounce = _loc13_ * restitution;
               }
               _loc13_ = _loc4_.nx * _loc12_ - _loc4_.ny * _loc11_;
               if(_loc13_ * _loc13_ > 4)
               {
                  if(_loc4_.cb_dyn != -1)
                  {
                     _loc4_.friction = _loc4_.cb_dyn;
                  }
                  else
                  {
                     _loc4_.friction = dyn_fric;
                  }
               }
               else if(_loc4_.cb_stat != -1)
               {
                  _loc4_.friction = _loc4_.cb_stat;
               }
               else
               {
                  _loc4_.friction = stat_fric;
               }
               _loc4_.cb_rest = _loc4_.cb_dyn = Number(_loc4_.cb_stat = -1);
               _loc2_ = _loc3_;
               _loc3_ = _loc3_.next;
            }
         }
      }
      
      public function injectContact(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:int) : void
      {
         var _loc8_:* = null as CxFastNode_Contact;
         var _loc9_:* = null as Contact;
         var _loc10_:* = null as Allocator;
         var _loc11_:Number = NaN;
         var _loc12_:* = null as CxFastList_Contact;
         var _loc13_:* = null as CxFastNode_Contact;
         var _loc14_:* = null as CxFastNode_Contact;
         var _loc7_:Contact = null;
         _loc8_ = contacts.head;
         while(_loc8_ != null)
         {
            _loc9_ = _loc8_.elt;
            if(param6 == _loc9_.hash)
            {
               _loc7_ = _loc9_;
               break;
            }
            _loc8_ = _loc8_.next;
         }
         if(_loc7_ == null)
         {
            _loc10_ = alloc;
            _loc7_ = _loc10_.pool_Contact == null ? new Contact() : (_loc9_ = _loc10_.pool_Contact,_loc10_.pool_Contact = _loc9_.next,_loc9_);
            _loc7_.cb_rest = _loc7_.cb_dyn = Number(_loc7_.cb_stat = -1);
            _loc7_.hash = param6;
            _loc7_.jnAcc = _loc7_.jtAcc = 0;
            _loc7_.sBias = -1;
            _loc7_.fresh = true;
            _loc12_ = contacts;
            _loc10_ = _loc12_.alloc;
            _loc13_ = _loc10_.pool_CxFastNode_Contact == null ? new CxFastNode_Contact() : (_loc14_ = _loc10_.pool_CxFastNode_Contact,_loc10_.pool_CxFastNode_Contact = _loc14_.next,_loc14_);
            _loc13_.elt = _loc7_;
            _loc8_ = _loc13_;
            _loc8_.next = _loc12_.head;
            _loc12_.head = _loc8_;
         }
         else
         {
            _loc7_.fresh = false;
         }
         _loc7_.px = param1;
         _loc7_.py = param2;
         _loc7_.nx = param3;
         _loc7_.ny = param4;
         _loc7_.dist = param5;
         _loc7_.updated = true;
      }
      
      public function calcProperties() : void
      {
         restitution = Math.sqrt(_s1.material.eCoef * _s2.material.eCoef);
         dyn_fric = Math.sqrt(_s1.material.dyn_fric * _s2.material.dyn_fric);
         stat_fric = Math.sqrt(_s1.material.stat_fric * _s2.material.stat_fric);
      }
      
      public function assign(param1:Shape, param2:Shape, param3:int) : void
      {
         var _loc9_:* = null as CxFastNode_Arbiter_true_true_true_true_Shape_Shape;
         p1 = b1 = param1.body;
         p2 = b2 = param2.body;
         _s1 = param1;
         _s2 = param2;
         id = param3;
         var _loc5_:CxFastList_Arbiter_true_true_true_true_Shape_Shape = p1.p_arbiters_true_true_true_true_Shape_Shape;
         var _loc8_:Allocator = _loc5_.alloc;
         var _loc7_:CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc8_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape == null ? new CxFastNode_Arbiter_true_true_true_true_Shape_Shape() : (_loc9_ = _loc8_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape,_loc8_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc9_.next,_loc9_);
         _loc7_.elt = this;
         var _loc6_:CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc7_;
         _loc6_.next = _loc5_.head;
         _loc5_.head = _loc6_;
         _loc5_ = p2.p_arbiters_true_true_true_true_Shape_Shape;
         _loc8_ = _loc5_.alloc;
         _loc7_ = _loc8_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape == null ? new CxFastNode_Arbiter_true_true_true_true_Shape_Shape() : (_loc9_ = _loc8_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape,_loc8_.pool_CxFastNode_Arbiter_true_true_true_true_Shape_Shape = _loc9_.next,_loc9_);
         _loc7_.elt = this;
         _loc6_ = _loc7_;
         _loc6_.next = _loc5_.head;
         _loc5_.head = _loc6_;
         restitution = Math.sqrt(_s1.material.eCoef * _s2.material.eCoef);
         dyn_fric = Math.sqrt(_s1.material.dyn_fric * _s2.material.dyn_fric);
         stat_fric = Math.sqrt(_s1.material.stat_fric * _s2.material.stat_fric);
         live = false;
         woken = true;
      }
      
      public function applyImpulseVel() : void
      {
         var _loc2_:* = null as Contact;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc1_:CxFastNode_Contact = contacts.head;
         while(_loc1_ != null)
         {
            _loc2_ = _loc1_.elt;
            _loc3_ = _loc2_.r1y * b1.bw - _loc2_.r2y * b2.bw - p1.bvx + p2.bvx;
            _loc4_ = _loc2_.r2x * b2.bw - _loc2_.r1x * b1.bw - p1.bvy + p2.bvy;
            _loc5_ = (_loc2_.bias - (_loc3_ * _loc2_.nx + _loc4_ * _loc2_.ny)) * _loc2_.nMass;
            _loc6_ = _loc2_.jBias;
            _loc7_ = _loc6_ + _loc5_;
            if(_loc7_ < 0)
            {
               _loc7_ = 0;
            }
            _loc8_ = _loc7_ - _loc6_;
            _loc2_.jBias = _loc7_;
            _loc9_ = _loc2_.nx * _loc8_ - _loc2_.ny * 0;
            _loc10_ = _loc2_.ny * _loc8_ + _loc2_.nx * 0;
            p1.bvx -= _loc9_ * p1.imass;
            p1.bvy -= _loc10_ * p1.imass;
            p2.bvx += _loc9_ * p2.imass;
            p2.bvy += _loc10_ * p2.imass;
            b1.bw -= b1.imoment * (_loc2_.r1x * _loc10_ - _loc2_.r1y * _loc9_);
            b2.bw += b2.imoment * (_loc2_.r2x * _loc10_ - _loc2_.r2y * _loc9_);
            _loc3_ = _loc2_.r1y * b1.w - _loc2_.r2y * b2.w - p1.vx + p2.vx;
            _loc4_ = _loc2_.r2x * b2.w - _loc2_.r1x * b1.w - p1.vy + p2.vy;
            _loc9_ = (_loc2_.bounce + (_loc2_.nx * _loc3_ + _loc2_.ny * _loc4_)) * _loc2_.nMass;
            _loc10_ = _loc2_.jnAcc;
            _loc11_ = _loc10_ - _loc9_;
            if(_loc11_ < 0)
            {
               _loc11_ = 0;
            }
            _loc9_ = _loc11_ - _loc10_;
            _loc2_.jnAcc = _loc11_;
            _loc12_ = (_loc2_.nx * _loc4_ - _loc2_.ny * _loc3_) * _loc2_.tMass;
            _loc13_ = _loc2_.friction * _loc2_.jnAcc;
            _loc14_ = _loc2_.jtAcc;
            _loc15_ = _loc14_ - _loc12_;
            if(_loc15_ > _loc13_)
            {
               _loc15_ = _loc13_;
            }
            else if(_loc15_ < -_loc13_)
            {
               _loc15_ = -_loc13_;
            }
            _loc12_ = _loc15_ - _loc14_;
            _loc2_.jtAcc = _loc15_;
            _loc16_ = _loc2_.nx * _loc9_ - _loc2_.ny * _loc12_;
            _loc17_ = _loc2_.ny * _loc9_ + _loc2_.nx * _loc12_;
            p1.vx -= _loc16_ * p1.imass;
            p1.vy -= _loc17_ * p1.imass;
            p2.vx += _loc16_ * p2.imass;
            p2.vy += _loc17_ * p2.imass;
            b1.w -= b1.imoment * (_loc2_.r1x * _loc17_ - _loc2_.r1y * _loc16_);
            b2.w += b2.imoment * (_loc2_.r2x * _loc17_ - _loc2_.r2y * _loc16_);
            _loc1_ = _loc1_.next;
         }
      }
      
      public function applyImpulsePos() : void
      {
         var _loc2_:* = null as Contact;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc1_:CxFastNode_Contact = contacts.head;
         while(_loc1_ != null)
         {
            _loc2_ = _loc1_.elt;
            _loc3_ = _loc2_.r1y * b1.bw - _loc2_.r2y * b2.bw - p1.bvx + p2.bvx;
            _loc4_ = _loc2_.r2x * b2.bw - _loc2_.r1x * b1.bw - p1.bvy + p2.bvy;
            _loc5_ = (_loc2_.bias - (_loc3_ * _loc2_.nx + _loc4_ * _loc2_.ny)) * _loc2_.nMass;
            _loc6_ = _loc2_.jBias;
            _loc7_ = _loc6_ + _loc5_;
            if(_loc7_ < 0)
            {
               _loc7_ = 0;
            }
            _loc8_ = _loc7_ - _loc6_;
            _loc2_.jBias = _loc7_;
            _loc9_ = _loc2_.nx * _loc8_ - _loc2_.ny * 0;
            _loc10_ = _loc2_.ny * _loc8_ + _loc2_.nx * 0;
            p1.bvx -= _loc9_ * p1.imass;
            p1.bvy -= _loc10_ * p1.imass;
            p2.bvx += _loc9_ * p2.imass;
            p2.bvy += _loc10_ * p2.imass;
            b1.bw -= b1.imoment * (_loc2_.r1x * _loc10_ - _loc2_.r1y * _loc9_);
            b2.bw += b2.imoment * (_loc2_.r2x * _loc10_ - _loc2_.r2y * _loc9_);
            _loc3_ = _loc2_.r1y * b1.w - _loc2_.r2y * b2.w - p1.vx + p2.vx;
            _loc4_ = _loc2_.r2x * b2.w - _loc2_.r1x * b1.w - p1.vy + p2.vy;
            _loc9_ = (_loc2_.nx * _loc3_ + _loc2_.ny * _loc4_) * _loc2_.nMass;
            _loc10_ = _loc2_.jnAcc;
            _loc11_ = _loc10_ - _loc9_;
            if(_loc11_ < 0)
            {
               _loc11_ = 0;
            }
            _loc9_ = _loc11_ - _loc10_;
            _loc2_.jnAcc = _loc11_;
            _loc12_ = (_loc2_.nx * _loc4_ - _loc2_.ny * _loc3_) * _loc2_.tMass;
            _loc13_ = _loc2_.friction * _loc2_.jnAcc;
            _loc14_ = _loc2_.jtAcc;
            _loc15_ = _loc14_ - _loc12_;
            if(_loc15_ > _loc13_)
            {
               _loc15_ = _loc13_;
            }
            else if(_loc15_ < -_loc13_)
            {
               _loc15_ = -_loc13_;
            }
            _loc12_ = _loc15_ - _loc14_;
            _loc2_.jtAcc = _loc15_;
            _loc16_ = _loc2_.nx * _loc9_ - _loc2_.ny * _loc12_;
            _loc17_ = _loc2_.ny * _loc9_ + _loc2_.nx * _loc12_;
            p1.vx -= _loc16_ * p1.imass;
            p1.vy -= _loc17_ * p1.imass;
            p2.vx += _loc16_ * p2.imass;
            p2.vy += _loc17_ * p2.imass;
            b1.w -= b1.imoment * (_loc2_.r1x * _loc17_ - _loc2_.r1y * _loc16_);
            b2.w += b2.imoment * (_loc2_.r2x * _loc17_ - _loc2_.r2y * _loc16_);
            _loc1_ = _loc1_.next;
         }
      }
      
      public function applyImpulseCache() : void
      {
         var _loc2_:* = null as Contact;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:CxFastNode_Contact = contacts.head;
         while(_loc1_ != null)
         {
            _loc2_ = _loc1_.elt;
            _loc2_.pjnAcc = _loc2_.jnAcc;
            _loc2_.pjtAcc = _loc2_.jtAcc;
            _loc2_.pjBias = _loc2_.jBias;
            _loc3_ = _loc2_.nx * _loc2_.jnAcc - _loc2_.ny * _loc2_.jtAcc;
            _loc4_ = _loc2_.ny * _loc2_.jnAcc + _loc2_.nx * _loc2_.jtAcc;
            p1.vx -= _loc3_ * p1.imass;
            p1.vy -= _loc4_ * p1.imass;
            p2.vx += _loc3_ * p2.imass;
            p2.vy += _loc4_ * p2.imass;
            b1.w -= b1.imoment * (_loc2_.r1x * _loc4_ - _loc2_.r1y * _loc3_);
            b2.w += b2.imoment * (_loc2_.r2x * _loc4_ - _loc2_.r2y * _loc3_);
            _loc1_ = _loc1_.next;
         }
      }
   }
}

