this.Header = function Header()
{
this.SetFillColor(180);

this.SetFont("Times","BI",10);
this.Cell(185,5,xintestazione,1,2,"L",1);
this.SetFont ("Arial","B",10);



this.Ln(1);

} 

this.Footer=function Footer()
{


this.SetY(-15);

this.SetFont('Arial','I',8);
this.Cell(0,10,'Page '+ this.PageNo()+ '/{nb}',0,0,'C');
}
