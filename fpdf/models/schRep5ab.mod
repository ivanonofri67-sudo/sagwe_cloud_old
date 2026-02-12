this.Header = function Header()
{
this.SetFillColor(180);

this.SetFont("Times","BI",10);
this.Cell(185,5,xintesta ,1,2,"L",1);


this.Ln(2);
this.SetFont ("Times","BI",8);
this.Cell (18,5,"Data",1,0,"C",1);
this.Cell (2);
this.Cell (85,5,"Descrizione",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Entrate Cassa",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Uscite Cassa",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Entrate Banca",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Uscite Banca",1,1,"C",1);

this.Ln(1);

} 

this.Footer=function Footer()
{


this.SetY(-15);

this.SetFont('Arial','I',8);
this.Cell(0,10,'Page '+ this.PageNo()+ '/{nb}',0,0,'C');
}
