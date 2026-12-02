package cx
{
   import nape.geom.GeomPoly;
   
   public class CxFastNode_GeomPoly
   {
      
      public var next:CxFastNode_GeomPoly;
      
      public var elt:GeomPoly;
      
      public function CxFastNode_GeomPoly()
      {
      }
      
      public function elem() : GeomPoly
      {
         return elt;
      }
   }
}

