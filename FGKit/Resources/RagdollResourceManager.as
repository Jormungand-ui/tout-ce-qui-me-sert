package FGKit.Resources
{
   import flash.utils.Dictionary;
   
   public class RagdollResourceManager
   {
      
      private static var m_instance:RagdollResourceManager = new RagdollResourceManager();
      
      private var m_resources:Dictionary = new Dictionary();
      
      public function RagdollResourceManager()
      {
         super();
      }
      
      public static function Instance() : RagdollResourceManager
      {
         return m_instance;
      }
      
      public function RegisterResource(param1:String, param2:Ragdoll) : void
      {
         this.m_resources[param1] = param2;
      }
      
      public function GetResource(param1:String) : Ragdoll
      {
         return this.m_resources[param1];
      }
   }
}

