package nape.space
{
   import cx.Allocator;
   import cx.CxFastList_Body;
   import cx.CxFastList_Particle;
   import cx.CxFastList_Shape;
   import cx.CxFastNode_Body;
   import cx.CxFastNode_Particle;
   import cx.CxFastNode_Shape;
   import flash.Boot;
   
   public class UniformSleepCell
   {
      
      public var tosleep:Boolean;
      
      public var statics:CxFastList_Body;
      
      public var static_shapes:CxFastList_Shape;
      
      public var stamp:int;
      
      public var sleept:int;
      
      public var sleep:Boolean;
      
      public var particles:CxFastList_Particle;
      
      public var live:Boolean;
      
      public var dynamics:CxFastList_Body;
      
      public var dynamic_shapes:CxFastList_Shape;
      
      public var broad:Boolean;
      
      public function UniformSleepCell(param1:Allocator = undefined)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         stamp = 0;
         broad = false;
         static_shapes = new CxFastList_Shape(param1);
         dynamic_shapes = new CxFastList_Shape(param1);
         particles = new CxFastList_Particle(param1);
         dynamics = new CxFastList_Body(param1);
         statics = new CxFastList_Body(param1);
         sleept = 0;
         sleep = true;
         live = false;
         tosleep = true;
      }
      
      public function clear() : void
      {
         var _loc2_:* = null as CxFastNode_Shape;
         var _loc3_:* = null as Allocator;
         var _loc5_:* = null as CxFastNode_Particle;
         var _loc7_:* = null as CxFastNode_Body;
         var _loc1_:CxFastList_Shape = dynamic_shapes;
         while(_loc1_.head != null)
         {
            _loc2_ = _loc1_.head;
            _loc1_.head = _loc2_.next;
            _loc3_ = _loc1_.alloc;
            _loc2_.next = _loc3_.pool_CxFastNode_Shape;
            _loc3_.pool_CxFastNode_Shape = _loc2_;
         }
         var _loc4_:CxFastList_Particle = particles;
         while(_loc4_.head != null)
         {
            _loc5_ = _loc4_.head;
            _loc4_.head = _loc5_.next;
            _loc3_ = _loc4_.alloc;
            _loc5_.next = _loc3_.pool_CxFastNode_Particle;
            _loc3_.pool_CxFastNode_Particle = _loc5_;
         }
         var _loc6_:CxFastList_Body = dynamics;
         while(_loc6_.head != null)
         {
            _loc7_ = _loc6_.head;
            _loc6_.head = _loc7_.next;
            _loc3_ = _loc6_.alloc;
            _loc7_.next = _loc3_.pool_CxFastNode_Body;
            _loc3_.pool_CxFastNode_Body = _loc7_;
         }
      }
   }
}

