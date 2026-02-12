this.Header = function Header()
{
this.SetFillColor(180);
this.Image (xfoto,10,15,80,41);
this.Ln(5);
this.SetFont("Times","BI",11);
this.Cell(95);

this.Cell(90,5,"Spett.le",1,2,"L",1);
this.SetFont ("Arial","B",10);
this.Cell (90,9,xintestazione,"LR",2);
this.Cell (90,9,xIntriga2,"LR",2);
this.Cell (90,9,xIntriga3,"LR",2);
this.Cell (90,9,xIntriga4,"LRB",1);
this.Cell (70,5,"","T",1);

this.SetFont ("Times","BI",11);
this.Cell (15,5,"IDCli",1,0,"C",1);
this.Cell (2);
this.Cell (50,5,"Documento",1,0,"C",1);
this.Cell (2);
this.Cell (30,5,"Numero",1,0,"C",1);
this.Cell (2);
this.Cell (30,5,"Data",1,0,"C",1);
this.Cell (2);
this.Cell (52,5,"P.Iva Cliente",1,1,"C",1);
this.SetFont ("Arial","B",10);
this.Cell (15,5,xIDCliente,1,0,"C");
this.Cell (2);
this.Cell (50,5,xDocumento,1,0,"C");
this.Cell (2);
this.SetFillColor (210);
this.Cell (30,5,xnumero,1,0,"C",1);
this.Cell (2);
this.Cell (30,5,xdatax,1,0,"C",1);
this.Cell (2);
this.SetFillColor (180);
this.Cell (52,5,xpiva,1,1,"C");
this.Ln(2);
this.SetFont ("Times","BI",11);
this.Cell (99,5,"Descrizione",1,0,"C",1);
this.Cell (2);
this.Cell (12,5,"Q.tà",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Prezzo",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Sconto",1,0,"C",1);
this.Cell (2);
this.Cell (18,5,"Importo",1,0,"C",1);
this.Cell (2);
this.Cell (10,5,"Iva",1,1,"C",1);
this.Ln(1);

} 

this.Footer=function Footer()
{


this.SetY(-15);

this.SetFont('Arial','I',8);
this.Cell(0,10,'Page '+ this.PageNo()+ '/{nb}',0,0,'C');
}
