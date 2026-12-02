package FGKit
{
   import Box2D.Dynamics.b2DebugDraw;
   import FGKit.Camera.Camera;
   import FGKit.Camera.CameraController;
   import FGKit.Physics.PhysicalWorldBox2D;
   import FGKit.World.CollisionRenderer;
   import FGKit.World.EntityTemplatesManager;
   import FGKit.World.World;
   import FGKit.World.WorldRenderer;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class DefaultGameLogic extends GameLogic
   {
      
      protected var m_world:World;
      
      protected var m_container:DisplayObjectContainer;
      
      protected var m_screen:Bitmap;
      
      protected var m_worldRenderer:WorldRenderer;
      
      protected var m_camera:Camera;
      
      protected var m_cameraController:CameraController;
      
      private var m_physicsDebugSprite:Sprite;
      
      private var m_collisionRenderer:CollisionRenderer;
      
      public function DefaultGameLogic()
      {
         super();
      }
      
      override public function Initialize(param1:DisplayObjectContainer, param2:World, param3:Point) : void
      {
         this.m_container = param1;
         this.m_world = param2;
         this.m_world.SetEntityTemplates(EntityTemplatesManager.Instance());
         this.m_screen = new Bitmap(new BitmapData(param3.x,param3.y,false));
         this.m_container.addChild(this.m_screen);
         this.m_worldRenderer = new WorldRenderer(false);
         this.m_camera = new Camera(this.m_screen.width,this.m_screen.height);
         this.InitKeyboardInput();
         this.InitMouseInput();
         this.InitGame();
         this.InitCameraController();
      }
      
      override public function Destroy() : void
      {
         this.DestroyGame();
         this.DestroyKeyboardInput();
         this.DestroyMouseInput();
         this.m_container.removeChild(this.m_screen);
         if(this.m_physicsDebugSprite != null)
         {
            this.m_container.removeChild(this.m_physicsDebugSprite);
            this.m_physicsDebugSprite = null;
         }
         this.m_screen = null;
         this.m_world = null;
         this.m_container = null;
      }
      
      protected function InitGame() : void
      {
      }
      
      protected function DestroyGame() : void
      {
      }
      
      protected function UpdateGame(param1:Number) : void
      {
      }
      
      protected function InitCameraController() : void
      {
      }
      
      protected function InitKeyboardInput() : void
      {
         this.m_world.GetInputManager().Init(this.m_container.stage);
         this.m_container.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
      }
      
      protected function DestroyKeyboardInput() : void
      {
         this.m_container.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
         this.m_world.GetInputManager().Uninit();
      }
      
      protected function InitMouseInput() : void
      {
         this.m_container.addEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown,false,0,true);
         this.m_container.addEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp,false,0,true);
         this.m_container.addEventListener(MouseEvent.MOUSE_MOVE,this.OnMouseMove,false,0,true);
      }
      
      protected function DestroyMouseInput() : void
      {
         this.m_container.removeEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown);
         this.m_container.removeEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp);
         this.m_container.removeEventListener(MouseEvent.MOUSE_MOVE,this.OnMouseMove);
      }
      
      protected function OnKeyDown(param1:KeyboardEvent) : void
      {
      }
      
      protected function OnMouseDown(param1:MouseEvent) : void
      {
      }
      
      protected function OnMouseUp(param1:MouseEvent) : void
      {
      }
      
      protected function OnMouseMove(param1:MouseEvent) : void
      {
      }
      
      override public function Update(param1:Number) : void
      {
         this.m_world.Update(param1);
         if(this.m_cameraController != null)
         {
            this.m_cameraController.Update(param1);
         }
         this.UpdateGame(param1);
      }
      
      protected function ClearScreen() : void
      {
         this.m_screen.bitmapData.fillRect(new Rectangle(0,0,this.m_screen.width,this.m_screen.height),16777215);
      }
      
      protected function RenderWorld() : void
      {
         this.m_worldRenderer.Render(this.m_world,this.m_screen.bitmapData,this.m_camera);
      }
      
      protected function RenderDebugInfo() : void
      {
         if(this.m_collisionRenderer != null)
         {
            this.m_collisionRenderer.Render(this.m_world,this.m_screen.bitmapData,this.m_camera);
         }
         this.m_world.GetCollider().RenderContacts(this.m_screen.bitmapData,this.m_camera);
      }
      
      override public function Render() : void
      {
         this.ClearScreen();
         this.RenderWorld();
         this.RenderDebugInfo();
      }
      
      protected function SetRenderPhysicsDebug(param1:Boolean) : void
      {
         var _loc2_:b2DebugDraw = null;
         if(param1 && this.m_physicsDebugSprite == null)
         {
            this.m_physicsDebugSprite = new Sprite();
            this.m_container.addChild(this.m_physicsDebugSprite);
            _loc2_ = new b2DebugDraw();
            _loc2_.m_sprite = this.m_physicsDebugSprite;
            _loc2_.m_drawScale = 1 / Utils.PhysicsScale;
            _loc2_.m_fillAlpha = 0;
            _loc2_.m_lineThickness = 1;
            _loc2_.m_drawFlags = b2DebugDraw.e_shapeBit | b2DebugDraw.e_jointBit;
            (this.m_world.GetPhysicalWorld() as PhysicalWorldBox2D).GetRawWorld().SetDebugDraw(_loc2_);
         }
         else if(!param1 && this.m_physicsDebugSprite != null)
         {
            this.m_container.removeChild(this.m_physicsDebugSprite);
            this.m_physicsDebugSprite = null;
         }
      }
      
      public function SetRenderCollisionsDebug(param1:Boolean) : void
      {
         this.m_collisionRenderer = param1 ? new CollisionRenderer() : null;
      }
      
      public function GetWorld() : World
      {
         return this.m_world;
      }
   }
}

