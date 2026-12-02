package FGKit.Resources
{
   import FGKit.Graphics.ParticleData;
   import FGKit.Serializers.WorldXmlDeserializer;
   import FGKit.Serializers.WorldXmlSerializer;
   import flash.utils.Dictionary;
   import flash.xml.XMLDocument;
   
   public class ParticleDataResourceManager
   {
      
      private static var m_instance:ParticleDataResourceManager = new ParticleDataResourceManager();
      
      private var m_resources:Dictionary = new Dictionary();
      
      public function ParticleDataResourceManager()
      {
         super();
      }
      
      public static function Instance() : ParticleDataResourceManager
      {
         return m_instance;
      }
      
      public function RegisterResource(param1:String, param2:ParticleData) : void
      {
         this.m_resources[param1] = param2;
      }
      
      public function GetResource(param1:String) : ParticleData
      {
         return this.m_resources[param1];
      }
      
      public function GetAllResources() : Dictionary
      {
         return this.m_resources;
      }
      
      public function Load(param1:XMLDocument) : void
      {
         var _loc2_:WorldXmlDeserializer = new WorldXmlDeserializer(null);
         this.m_resources = _loc2_.DeserializeParticleDatas(param1);
      }
      
      public function Save() : XMLDocument
      {
         var _loc1_:WorldXmlSerializer = new WorldXmlSerializer();
         return _loc1_.SerializeParticlesData(this.m_resources);
      }
   }
}

