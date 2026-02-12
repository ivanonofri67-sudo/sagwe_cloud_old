this.Header = function Header()
{
this.SetFillColor(180);

this.SetFont("Times","BI",10);
this.Cell(185,5,xintestazione,1,2,"L",1);
this.Cell(185,5,xintriga2,1,2,"L",1);
this.SetFont ("Arial","B",8);
this.Ln(1);
this.Cell (20,5,"Data",1,0,"C",1);
this.Cell (2);
this.Cell (112,5,"Descrizione",1,0,"C",1);
this.Cell (2);
this.Cell (20,5,"Dare",1,0,"C",1);
this.Cell (2);
this.Cell (20,5,"Avere",1,0,"C",1);
this.Cell (2);
this.Cell (5,5,"C/C",1,1,"C",1);




this.Ln(1);

} 

this.Footer=function Footer()
{


this.SetY(-15);

this.SetFont('Arial','I',8);
this.Cell(0,10,'Page '+ this.PageNo()+ '/{nb}',0,0,'C');
}
