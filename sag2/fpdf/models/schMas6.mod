this.Header = function Header()
{
this.SetFillColor(180);

this.SetFont("Times","BI",10);
this.Cell(185,5,"Riepilogo Mastro",1,2,"L",1);
this.SetFont ("Arial","B",10);
this.Cell (185,5,xintestazione,"LR",2);
this.SetFont ("Arial","",8);
this.Cell (185,3,xIntriga2,"LR",2);
this.Cell (185,3,xIntriga3,"LR",2);
this.Cell (185,3,xIntriga4,"LRB",1);
this.Cell (185,3,"","T",1);

this.Ln(2);
this.SetFont ("Times","BI",10);
this.Cell (20,5,"Data",1,0,"C",1);
this.Cell (2);
this.Cell (115,5,"Descrizione",1,0,"C",1);
this.Cell (2);
this.Cell (20,5,"Dare",1,0,"C",1);
this.Cell (2);
this.Cell (20,5,"Avere",1,0,"C",1);
this.Cell (2);
this.Cell (2,5,"",1,1,"C",1);
this.Ln(1);

} 

this.Footer=function Footer()
{


this.SetY(-15);

this.SetFont('Arial','I',8);
this.Cell(0,10,'Page '+ this.PageNo()+ '/{nb}',0,0,'C');
}
