package nape.dynamics
{
   public class Contact
   {
      
      public var updated:Boolean;
      
      public var tMass:Number;
      
      public var sBias:Number;
      
      public var r2y:Number;
      
      public var r2x:Number;
      
      public var r1y:Number;
      
      public var r1x:Number;
      
      public var py:Number;
      
      public var px:Number;
      
      public var pjtAcc:Number;
      
      public var pjnAcc:Number;
      
      public var pjBias:Number;
      
      public var ny:Number;
      
      public var nx:Number;
      
      public var next:Contact;
      
      public var nMass:Number;
      
      public var jtAcc:Number;
      
      public var jnAcc:Number;
      
      public var jBias:Number;
      
      public var hash:int;
      
      public var friction:Number;
      
      public var fresh:Boolean;
      
      public var dist:Number;
      
      public var cb_stat:Number;
      
      public var cb_rest:Number;
      
      public var cb_dyn:Number;
      
      public var bounce:Number;
      
      public var bias:Number;
      
      public function Contact()
      {
      }
   }
}

