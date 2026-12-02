package nape.constraint
{
   import flash.Boot;
   
   public class MPConsPair
   {
      
      public var ny:Number;
      
      public var nx:Number;
      
      public var coef:Number;
      
      public var a2:Anchor;
      
      public var a1:Anchor;
      
      public function MPConsPair(param1:Anchor = undefined, param2:Anchor = undefined, param3:Number = 0)
      {
         if(Boot.skip_constructor)
         {
            return;
         }
         a1 = param1;
         a2 = param2;
         coef = param3;
      }
   }
}

