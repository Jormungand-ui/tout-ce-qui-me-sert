package FGKit.Messages
{
   import FGKit.World.Entity;
   
   public class DamageMessage extends Message
   {
      
      private var m_amount:Number;
      
      public function DamageMessage(param1:Entity, param2:Number)
      {
         super(param1);
         this.m_amount = param2;
      }
      
      public function GetAmount() : Number
      {
         return this.m_amount;
      }
   }
}

