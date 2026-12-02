package nape
{
   import flash.display.DisplayObjectContainer;
   import nape.phys.Material;
   import nape.phys.PhysObj;
   import nape.phys.Properties;
   
   public class Config
   {
      
      public static var PARTICLE_RADIUS:Number = 1.5;
      
      public static var DEFAULT_ELASTIC:int = 4;
      
      public static var DEFAULT_ITERATIONS:int = 4;
      
      public static var OVERLAP:Number = 0.5;
      
      public static var MIN_BIAS_COEF:Number = 0.1;
      
      public static var MAX_BIAS_COEF:Number = 0.75;
      
      public static var VEL_BIAS_COEF:Number = 0.0004;
      
      public static var BIAS_PEN_COEF:Number = 0.005;
      
      public static var INT_BIAS_COEF:Number = 0.85;
      
      public static var STATIC_VELSQ:int = 4;
      
      public static var ROLLING_FRICTION:Number = 0.025;
      
      public static var DEFAULT_CONSTRAINT_BIAS:Number = 0.1;
      
      public static var SLEEP_DELAY:int = 20;
      
      public static var REST_LINEAR:Number = 0.35;
      
      public static var REST_BIAS_LINEAR:Number = 1;
      
      public static var REST_ANGULAR:Number = 0.35;
      
      public static var REST_BIAS_ANGULAR:Number = 1;
      
      public static var DEL_BIAS_COEF:Number = 0.65;
      
      public static var DEFAULT_MATERIAL:Material = new Material(0.1,0.5,0.8,1);
      
      public static var DEFAULT_PROPERTIES:Properties = new Properties(0.99,0.99);
      
      public static var SUB_BIAS_COEF:Number = 1 - 0.85;
      
      public function Config()
      {
      }
      
      public static function DEFAULT_CB_SLEEP(param1:PhysObj) : void
      {
         if(param1.hasGraphic)
         {
            param1.graphic.cacheAsBitmap = true;
         }
      }
      
      public static function DEFAULT_CB_WAKE(param1:PhysObj) : void
      {
         if(param1.hasGraphic)
         {
            param1.graphic.cacheAsBitmap = false;
         }
      }
      
      public static function DEFAULT_CB_OUTOFBOUNDS(param1:PhysObj) : void
      {
         if(param1.hasGraphic && param1.graphic.parent != null && param1.graphic.parent.contains(param1.graphic))
         {
            param1.graphic.parent.removeChild(param1.graphic);
         }
      }
      
      public static function DEFAULT_CB_SHOW(param1:PhysObj) : void
      {
         if(param1.hasGraphic)
         {
            param1.graphic.visible = true;
         }
      }
      
      public static function DEFAULT_CB_HIDE(param1:PhysObj) : void
      {
         if(param1.hasGraphic)
         {
            param1.graphic.visible = false;
         }
      }
   }
}

