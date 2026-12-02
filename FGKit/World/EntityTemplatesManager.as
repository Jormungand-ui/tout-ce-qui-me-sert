package FGKit.World
{
   import FGKit.Serializers.WorldXmlDeserializer;
   import FGKit.Serializers.WorldXmlSerializer;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.xml.XMLDocument;
   
   public class EntityTemplatesManager extends EventDispatcher
   {
      
      private static var m_instance:EntityTemplatesManager;
      
      public static var TEMPLATE_CHANED:String = "templateChanged";
      
      private var m_templates:Array;
      
      public function EntityTemplatesManager()
      {
         super();
         this.m_templates = [];
      }
      
      public static function Instance() : EntityTemplatesManager
      {
         if(m_instance == null)
         {
            m_instance = new EntityTemplatesManager();
         }
         return m_instance;
      }
      
      public function Load(param1:XMLDocument) : void
      {
         var _loc2_:WorldXmlDeserializer = new WorldXmlDeserializer(this);
         this.m_templates = _loc2_.DeserializeEntityTemplates(param1);
      }
      
      public function Save() : XMLDocument
      {
         var _loc1_:WorldXmlSerializer = new WorldXmlSerializer();
         return _loc1_.SerializeEntityTemplates(this.m_templates);
      }
      
      public function AddTemplate(param1:EntityTemplate) : void
      {
         this.m_templates.push(param1);
         this.OnTemplateChanged();
      }
      
      public function ReplaceTemplate(param1:EntityTemplate, param2:EntityTemplate) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this.m_templates.length)
         {
            if(this.m_templates[_loc3_] == param1)
            {
               this.m_templates[_loc3_] = param2;
               this.OnTemplateChanged();
               return;
            }
            _loc3_++;
         }
         throw new IllegalOperationError();
      }
      
      private function OnTemplateChanged() : void
      {
         dispatchEvent(new Event(TEMPLATE_CHANED));
      }
      
      public function GetTemplateByName(param1:String) : EntityTemplate
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.m_templates.length)
         {
            if(this.m_templates[_loc2_].GetName() == param1)
            {
               return this.m_templates[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function GetTemplateByFriendlyName(param1:String) : EntityTemplate
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.m_templates.length)
         {
            if(this.m_templates[_loc2_].GetFriendlyName() == param1)
            {
               return this.m_templates[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function GetTemplatesCount() : int
      {
         return this.m_templates.length;
      }
      
      public function GetTemplateAt(param1:int) : EntityTemplate
      {
         return this.m_templates[param1];
      }
      
      public function GetTemplates() : Array
      {
         return this.m_templates;
      }
   }
}

