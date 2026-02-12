	<style type="text/css">
  BODY {
scrollbar-face-color: #313030;
scrollbar-highlight-color: #b8b8b8;
scrollbar-3dlight-color: #313030;
scrollbar-darkshadow-color: #000000;
scrollbar-shadow-color: #272727;
scrollbar-arrow-color: #b8b8b8;
scrollbar-track-color: #626161;

 font-family: Arial;
 font-size: 10px;
 }    
    #tastobase {
      cursor: pointer;
      color="#FFFFFF";
      face="Arial";
      position:absolute;
      
    }

    #tastobase a{
	  text-decoration : none;
	  font-size: 12;
      display: block;
 	  width: 75px;
 	  height: 25px;
 	  background: url(images/tastobasedx.jpg) no-repeat top left;
	  line-height: 25px;
    }
    
    #tastobase a:hover {
	  background-position: top right;
	}
    .tastoprno {
      cursor: pointer;
      color="#FFFFFF";
      face="Arial";
      position:absolute;
      
    }

    .tastoprno a{
	  text-decoration : none;
	  font-size: 12;
      display: block;
 	  width: 75px;
 	  height: 25px;
 	  background: url(images/tastobasedx.jpg) no-repeat top left;
	  line-height: 25px;
    }
    
    .tastoprno a:hover {
	  background-position: top right;
	}
.highLightInput{
	background-color: #FFFF66;

}
     .tastobasesx100 {
      cursor: pointer;
      color="#FFFFFF";
      face="Arial";
      position:absolute;
      
    }

    .tastobasesx100 a{
	  text-decoration : none;
	  font-size: 12;
      display: block;
 	  width: 99px;
 	  height: 25px;
 	  background: url(images/tastobasesx100.jpg) no-repeat top left;
	  line-height: 25px;
    }
    
    .tastobasesx100 a:hover {
	  background-position: top right;
    }
    
    .grid_tr {
      cursor: pointer;
    }
   	.grid_tr a{
	  text-decoration : none;
      display: block;
    }
    .grid_tr a:hover {
	  font-size: 14;
	  background: #626161;
    }
    .grid_trsel{
      cursor: pointer;
    }
    .grid_trsel a{
	  text-decoration : none;
      display: block;
      background: #336600;
    }
    .grid_trsel a:hover {
	  font-size: 14;
	  background: #626161;
    }

    </style>
 <script src="http://code.jquery.com/jquery-latest.js"></script>
 
<link rel="stylesheet" href="js/base/jquery.ui.all.css">
<script src="js/jquery-1.6.2.js"></script>
<script src="js/jquery.ui.core.js"></script>
<script src="js/jquery.ui.widget.js"></script>
<script src="js/jquery.ui.datepicker.js"></script>
<script src="js/jquery.ui.datepicker-it.js"></script>



<script src="sagweb.js"></script>
<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function


if session("sute")="" then
	%>
	<script language=javascript>top.location='index.asp';</script>
	<%
end if
if session("TypeDB")=1 then
	'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
	conn=session("conn")
else
	conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=syssagweb;Trusted_Connection=yes;" 
end if
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")
IDSel=clng("0" & request.querystring("IDSel"))
IDselRel=clng("0" & request.querystring("IDselRel"))

if request.form("vmodconf")="attiva" and IDselRel>0 then

'**** connessione access	
	Set connaccess = Server.CreateObject("ADODB.Connection")
	'response.write("asda")
	connaccess.Open "Provider=Microsoft.Jet.OLEDB.4.0; Data Source="& server.MapPath("\mdb-database\salvamdb.mdb")&"; Persist Security Info = False"	
	

	sql="SELECT IDClienti, Cognome, Nome, Indirizzo, Citta, Provincia, Telefono, Annotazioni, Rivendi, Riv, RivPiva, IDPoint, IDAz FROM Anagrafico "
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO Anagrafico( Cognome, Nome, Indirizzo, Citta, Provincia, Telefono, Annotazioni, Rivendi, Riv, RivPiva, IDPoint, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & "" & rs("Cognome"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & "" & rs("Nome"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Indirizzo"),"'","''"))  & "',"
		sql=sql & "'" & trim(replace("" & rs("Citta"),"'","''"))  & "',"
		sql=sql & "'" & trim(replace("" & rs("Provincia"),"'","''"))  & "',"
		sql=sql & "'" & trim(replace("" & rs("Telefono"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Annotazioni"),"'","''"))  & "',"
		sql=sql & "'" & trim(replace("" & rs("Rivendi"),"'","''"))  & "',"
		sql=sql & "0,"
		sql=sql & "'" & trim(replace("" & rs("RivPiva"),"'","''"))  & "',"
		sql=sql & "" & cint("0" & rs("IDPoint")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn	

		sql="SELECT MAX(IDClienti) AS Mmax FROM Anagrafico"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDCliente"
		vIDold=clng(rs("IDClienti"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IdArchdocu, DataArchDocu, DescrArchDocu, IDAz FROM ArchDocu "
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO ArchDocu ( DataArchDocu, DescrArchDocu, IDAz) VALUES ("
		sql=sql & "'" & DateForSQL(cdate(rs("DataArchDocu"))) & "',"
		sql=sql & "'" & trim(replace("" & "" & rs("DescrArchDocu"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn
		
		sql="SELECT MAX(IdArchdocu) AS Mmax FROM ArchDocu "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IdArchdocu"
		vIDold=clng(rs("IdArchdocu"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess
			
		rs.movenext
	loop
	rs.close

	sql="SELECT IDBanca, Banca, [C/C], Telefono, PrNo , IDAz FROM Banca "
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO Banca ( Banca, [C/C], Telefono, PrNo, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("Banca"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("C/C"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Telefono"),"'","''")) & "',"
		if rs("PrNo") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & IDselRel & ")"
	 	rs2.open sql,conn

		sql="SELECT MAX(IDBanca) AS Mmax FROM Banca"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDBanca"
		vIDold=clng(rs("IDBanca"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDDipendente, Dipendente, CodMansione, Vendita, Stipendio, IDAz FROM Dipendenti "
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO Dipendenti( Dipendente, CodMansione, Vendita, Stipendio, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("Dipendente"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("CodMansione")) & ","
		if rs("Vendita") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & clng("0" & rs("Stipendio")) & ","
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn
	
		sql="SELECT MAX(IDDipendente) AS Mmax FROM Dipendenti"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDDipendente"
		vIDold=clng(rs("IDDipendente"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IdFatGenere, Genere, IDAz FROM FatGenere"
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO FatGenere( Genere, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("Genere"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn
		
		sql="SELECT MAX(IdFatGenere) AS Mmax FROM FatGenere"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IdFatGenere"
		vIDold=clng(rs("IdFatGenere"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDFinanziaria, Finanziaria, PrNo, IDAz FROM Finanziarie"
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO Finanziarie( Finanziaria, PrNo, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("Finanziaria"),"'","''")) & "',"
		if rs("PrNo") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn
	
		sql="SELECT MAX(IDFinanziaria) AS Mmax FROM Finanziarie"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDFinanziaria"
		vIDold=clng(rs("IDFinanziaria"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDMarca, Marca, IDAz FROM Marca"
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO Marca ( Marca, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("Marca"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn
	
		sql="SELECT MAX(IDMarca) AS Mmax FROM Marca"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDMarca"
		vIDold=clng(rs("IDMarca"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDTIPO, TIPO, IDAz FROM Tipo"
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO Tipo (  TIPO, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("TIPO"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn	
	
		sql="SELECT MAX(IDTIPO) AS Mmax FROM Tipo "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDTipo"
		vIDold=clng(rs("IDTIPO"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDDitta, Ditta, Para1, Para2, Para3, Para4, Tipo, Telef1, Telef2, Fax, CodFisc, PIVA, Indirizzo, Citta, Rapporti, IDAz FROM Ditte "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("Tipo")) & ") AND ((Idname)='IDFatgenere'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO Ditte ( Ditta, Para1, Para2, Para3, Para4, Tipo, Telef1, Telef2, Fax, CodFisc, PIVA, Indirizzo, Citta, Rapporti, IDAz) VALUES ("
		sql=sql & "'" & trim(replace("" & rs("Ditta"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("Para1")) & ","
		sql=sql & "" & clng("0" & rs("Para2")) & ","
		sql=sql & "" & clng("0" & rs("Para3")) & ","
		sql=sql & "" & clng("0" & rs("Para4")) & ","
		sql=sql & "" & idnew & ","
		sql=sql & "'" & trim(replace("" & rs("Telef1"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Telef2"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Fax"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("CodFisc"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("PIVA"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Indirizzo"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Citta"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Rapporti"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn

		sql="SELECT MAX(IDDitta) AS Mmax FROM Ditte "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDDitta"
		vIDold=clng(rs("IDDitta"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

		
	sql="SELECT IDELEMENTO, IDTIPO, ELEMENTO, OKRIV, NoCod, OKLIS, OKINT, IDMarca, OKOBS,  volume, IDAz FROM Elementi "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDTIPO")) & ") AND ((Idname)='IDTipo'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
		
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDMarca")) & ") AND ((Idname)='IDMarca'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
		
		sql="INSERT INTO Elementi( IDTIPO, ELEMENTO, OKRIV, NoCod, OKLIS, OKINT, IDMarca, OKOBS, volume, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & trim(replace("" & rs("ELEMENTO"),"'","''")) & "',"
		if rs("OKRIV") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		if rs("NoCod") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		if rs("OKLIS") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		if rs("OKINT") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & idnew2 & ","
		if rs("OKOBS") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & clng("0" & rs("volume")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
	 		
		sql="SELECT MAX(IDELEMENTO) AS Mmax FROM Elementi "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDElemento"
		vIDold=clng(rs("IDELEMENTO"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess
	 		
		rs.movenext
	loop
	rs.close

	sql="SELECT IdRiga, IDCliente, Numero, Data, Operazione, Impnoiv, Dare, [Note Ordine], noteriga, IDDipendente, Genere, IDAz FROM Scheda "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDipendente")) & ") AND ((Idname)='IDDipendente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO Scheda( IDCliente, Numero, Data, Operazione, Impnoiv, Dare, [Note Ordine], noteriga, IDDipendente, Genere, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "" & clng("0" & rs("Numero")) & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & clng("0" & rs("Operazione")) & ","
		sql=sql & "" & replace((int((csng(rs("Impnoiv"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Dare"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & trim(replace("" & rs("Note Ordine"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("noteriga"),"'","''")) & "',"
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & clng("0" & rs("Genere")) & ","
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn	
	
		sql="SELECT MAX(IdRiga) AS Mmax FROM Scheda "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDRiga"
		vIDold=clng(rs("IdRiga"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDFat, IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDAz FROM FatClie1 "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDOrd")) & ") AND ((Idname)='IDRiga'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO FatClie1( IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & trim(replace("" & rs("Intestazione"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Intriga2"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Intriga3"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Intriga4"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Documento"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("PIva"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Pagamento"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("Numero")) & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & replace((int((csng(rs("ScontoApp"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("SpeseVarie"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Acconto"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data Scontrino"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Numero Scontrino"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo Scontrino"))/1.2)*100)/100),",",".") & ","
		if rs("Trasferito") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "'" & trim(replace("" & rs("BeniAsp"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("BeniColli")) & ","
		sql=sql & "'" & trim(replace("" & rs("BeniConducente"),"'","''")) & "',"
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn
	
		sql="SELECT MAX(IDFat) AS Mmax FROM FatClie1"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDFat"
		vIDold=clng(rs("IDFat"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess
	
		rs.movenext
	loop
	rs.close

	sql="SELECT IDMastro, IDDitta, Data, NumeroFat, Importo, Impnoiv, Descrizione, Mark, Genere, IDAz FROM Fatture"
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDitta")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("Genere")) & ") AND ((Idname)='IDFatgenere'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO Fatture( IDDitta, Data, NumeroFat, Importo, Impnoiv, Descrizione, Mark, Genere, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("NumeroFat"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Impnoiv"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		if rs("Mark") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		
		sql="SELECT MAX(IDMastro) AS Mmax FROM Fatture"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDMastro"
		vIDold=clng(rs("IDMastro"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess
		
		rs.movenext
	loop
	rs.close

	sql="SELECT IDProt, IDBanca, IDDitta, Data, Importo, Descrizione, Mark, IDAz FROM Protesti "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDBanca")) & ") AND ((Idname)='IDBanca'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDitta")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO Protesti ( IDBanca, IDDitta, Data, Importo, Descrizione, Mark, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "" & idnew2 & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		if rs("Mark") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn

		sql="SELECT MAX(IDProt) AS Mmax FROM Protesti "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDProt"
		vIDold=clng(rs("IDProt"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess

		rs.movenext
	loop
	rs.close

	sql="SELECT IDDaAv, IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero,  IDCesDit, IDCesBan, IDProt, Ced, IDAz FROM DaAv "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCesDit")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCesBan")) & ") AND ((Idname)='IDBanca'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew3=0
		else
			idnew3=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDProt")) & ") AND ((Idname)='IDProt'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew4=0
		else
			idnew4=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO DaAv( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero, IDCesDit, IDCesBan, IDProt, Ced, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & rs("Operazione") & ","
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("Dare"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Avere"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data Scadenza"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Banca Appoggio"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Firmatario"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("CC"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Numero"),"'","''")) & "',"
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & idnew3 & ","
		sql=sql & "" & idnew4 & ","
		sql=sql & "'" & trim(replace("" & rs("Ced"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		
		sql="SELECT MAX(IDDaAv) AS Mmax FROM DaAv"
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDDaAv"
		vIDold=clng(rs("IDDaAv"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess
		
		rs.movenext
	loop
	rs.close

	sql="SELECT IDDDT, IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDFat, IDAz FROM DDTClie1 "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDOrd")) & ") AND ((Idname)='IDRiga'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDFat")) & ") AND ((Idname)='IDFat'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew3=0
		else
			idnew3=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO DDTClie1 ( IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDFat, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & trim(replace("" & rs("Intestazione"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Intriga2"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Intriga3"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Intriga4"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Documento"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("PIva"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("Pagamento"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("Operazione")) & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & replace((int((csng(rs("ScontoApp"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("SpeseVarie"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Acconto"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data Scontrino"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Numero Scontrino"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo Scontrino"))/1.2)*100)/100),",",".") & ","
		if rs("Trasferito") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "'" & trim(replace("" & rs("BeniAsp"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("BeniColli")) & ","
		sql=sql & "'" & trim(replace("" & rs("BeniConducente"),"'","''")) & "',"
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & idnew3 & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		
		sql="SELECT MAX(IDDDT) AS Mmax FROM DDTClie1 "
		rs2.open sql,conn
		vIDnew=clng(rs2("Mmax"))
  		vIDname="IDDDT"
		vIDold=clng(rs("IDDDT"))
		rs2.close
			
		sql="INSERT INTO xxidcomve ( Idname, idold, idnew) VALUES ('"& vIDname &"'," & vIDold & "," & vIDnew & ")"
 		rs2.open sql,connaccess
		rs.movenext
	loop
	rs.close

	sql="SELECT IDBanca1, IDBanca, Data, Descrizione, Operazione, Dare, Avere, OrdBan, IDAz FROM Banca1 "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDBanca")) & ") AND ((Idname)='IDBanca'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO Banca1 ( IDBanca, Data, Descrizione, Operazione, Dare, Avere, OrdBan, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "" & rs("Operazione") & ","
		sql=sql & "" & replace((int((csng(rs("Dare"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Avere"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("OrdBan")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		rs.movenext
	loop
	rs.close

	sql="SELECT IDBanca2, IDBanca, Data, Descrizione, Operazione, DataEmissione, Importo, Numero, IDDitta, Estratto, Mark, OrdBan, IDAz FROM Banca2 "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDBanca")) & ") AND ((Idname)='IDBanca'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDitta")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO Banca2( IDBanca, Data, Descrizione, Operazione, DataEmissione, Importo, Numero, IDDitta, Estratto, Mark, OrdBan, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "" & rs("Operazione") & ","
		sql=sql & "'" & DateForSQL(cdate(rs("DataEmissione"))) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & trim(replace("" & rs("Numero"),"'","''")) & "',"
		sql=sql & "" & idnew2 & ","
		if rs("Estratto") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		if rs("Mark") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & clng("0" & rs("OrdBan")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn	
		rs.movenext
	loop
	rs.close

	sql="SELECT IDCesDit, IDDitta, Data, Descrizione, Mark, IDAz FROM CesDitte "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDitta")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO CesDitte (  IDDitta, Data, Descrizione, Mark, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForAccess(cdate(rs("Data"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		if rs("Mark") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn	
		rs.movenext
	loop
	rs.close

	sql="SELECT IdChiusure, DataChiu, Rep1, Rep2, Rep3, Rep4, IDAz FROM ChiusureFiscali "
	rs.open sql,connaccess
	do while not rs.EOF
		sql="INSERT INTO ChiusureFiscali ( DataChiu, Rep1, Rep2, Rep3, Rep4, IDAz) VALUES ("
		sql=sql & "'" & DateForSQL(cdate(rs("DataChiu"))) & "',"
		sql=sql & "" & replace((int((csng(rs("Rep1"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Rep2"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Rep3"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Rep4"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & IDselRel & ")"
	 	rs2.open sql,conn	
		rs.movenext
	loop
	rs.close

	sql="SELECT IDDDT2, IDDDT, Descrizione, Qta, Prezzo, importo, Iva, IDAz FROM DDTClie2 "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDDT")) & ") AND ((Idname)='IDDDT'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO DDTClie2 ( IDDDT, Descrizione, Qta, Prezzo, importo, Iva, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("Qta")) & ","
		sql=sql & "" & replace((int((csng(rs("Prezzo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("importo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("Iva")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn	
		rs.movenext
	loop
	rs.close

	sql="SELECT IDDiscoSerata, DataSerata, IDRiga, nf1, nf2, nf3, nf4, nf5, nf6, nf7, nf8, nf9, nf10, nf11, nf12, nf13, nf14, nf15, nf16, nf17, nf18, nf19, nf20, nftx1, nftx2, nftx3, nftx4," 
    sql=sql & "nftx5, nftx6, nftx7, nftx8, nftx9, nftx10, nftx11, nftx12, nftx13, nftx14, nftx15, nftx16, nftx17, nftx18, nftx19, nftx20, ft1, ft2, ft3, ft4, ft5, ft6, ft7, ft8, ft9, ft10, ft11, ft12, ft13, "
    sql=sql & "ft14, ft15, ft16, ft17, ft18, ft19, ft20, fttx1, fttx2, fttx3, fttx4, fttx5, fttx6, fttx7, fttx8, fttx9, fttx10, fttx11, fttx12, fttx13, fttx14, fttx15, fttx16, fttx17, fttx18, fttx19, fttx20, ingtot, "
    sql=sql & "ingsiae, bartot, barfis, barpos, staint, starid, staoma, stain2, stari2, stagua, staass, IDAz FROM DiscoGenerale "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDRiga")) & ") AND ((Idname)='IDRiga'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
		
		sql="INSERT INTO DiscoGenerale( DataSerata, IDRiga, nf1, nf2, nf3, nf4, nf5, nf6, nf7, nf8, nf9, nf10, nf11, nf12, nf13, nf14, nf15, nf16, nf17, nf18, nf19, nf20, nftx1, nftx2, nftx3, nftx4, "
        sql=sql & "nftx5, nftx6, nftx7, nftx8, nftx9, nftx10, nftx11, nftx12, nftx13, nftx14, nftx15, nftx16, nftx17, nftx18, nftx19, nftx20, ft1, ft2, ft3, ft4, ft5, ft6, ft7, ft8, ft9, ft10, ft11, ft12, ft13, "
       	sql=sql & "ft14, ft15, ft16, ft17, ft18, ft19, ft20, fttx1, fttx2, fttx3, fttx4, fttx5, fttx6, fttx7, fttx8, fttx9, fttx10, fttx11, fttx12, fttx13, fttx14, fttx15, fttx16, fttx17, fttx18, fttx19, fttx20, ingtot, "
       	sql=sql & "ingsiae, bartot, barfis, barpos, staint, starid, staoma, stain2, stari2, stagua, staass, IDAz ) VALUES ("
		sql=sql & "'" & DateForSQL(cdate(rs("DataSerata"))) & "',"
		sql=sql & "" & idnew & ","
		sql=sql & "" & replace((int((csng(rs("nf1"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf2"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf3"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf4"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf5"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf6"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf7"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf8"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf9"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf10"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf11"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf12"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf13"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf14"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf15"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf16"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf17"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf18"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf19"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("nf20"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & trim(replace("" & rs("nftx1"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx2"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx3"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx4"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx5"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx6"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx7"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx8"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx9"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx10"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx11"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx12"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx13"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx14"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx15"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx16"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx17"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx18"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx19"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("nftx20"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("ft1"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft2"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft3"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft4"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft5"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft6"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft7"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft8"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft9"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft10"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft11"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft12"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft13"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft14"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft15"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft16"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft17"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft18"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft19"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ft20"))/1.2)*100)/100),",",".") & ","
		sql=sql & "'" & trim(replace("" & rs("fttx1"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx2"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx3"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx4"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx5"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx6"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx7"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx8"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx9"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx10"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx11"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx12"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx13"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx14"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx15"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx16"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx17"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx18"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx19"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("fttx20"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("ingtot"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("ingsiae"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("bartot"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("barfis"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("barpos"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("staint")) & ","
		sql=sql & "" & clng("0" & rs("starid")) & ","
		sql=sql & "" & clng("0" & rs("staoma")) & ","
		sql=sql & "" & clng("0" & rs("stain2")) & ","
		sql=sql & "" & clng("0" & rs("stari2")) & ","
		sql=sql & "" & clng("0" & rs("stagua")) & ","
		sql=sql & "" & clng("0" & rs("staass")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn	
		rs.movenext
	loop
	rs.close

		sql="SELECT DiscoSerataOrga1, DiscoSerataOrga2, DiscoSerataOrga3, DiscoSerataOrga4, DiscoSerataOrga5, DiscoSerataOrga6, DiscoSerataOrga7, DiscoSerataOrga8, DiscoSerataOrga9, DiscoSerataOrga10, DiscoSerataImma1, DiscoSerataImma2, DiscoSerataImma3, DiscoSerataImma4, DiscoSerataImma5, DiscoSerataConso1, DiscoSerataConso2, DiscoSerataConso3, DiscoSerataConso4, DiscoSerataConso5, DiscoSerataConso6, DiscoSerataConso7, DiscoSerataConso8, DiscoSerataConso9, DiscoSerataConso10, DiscoSerataCassa1, DiscoSerataCassa2, DiscoSerataCassa3, DiscoSerataCassa4, DiscoSerataCassa5, DiscoSerataCassa6, DiscoSerataCassa7, DiscoSerataCassa8, DiscoSerataCassa9, DiscoSerataCassa10, DiscoSerataCassaEx1, DiscoSerataCassaEx2, DiscoSerataCassaEx3, DiscoSerataCassaEx4, DiscoSerataCassaEx5, CasConsDefault1, CasConsDefault2, CasConsDefault3, CasConsDefault4, CasConsDefault5, CasConsDefault6, CasConsDefault7, CasConsDefault8, CasConsDefault9, CasConsDefault10, IDAz FROM DiscoSerataParametri "
		rs.open sql,connaccess
		do while not rs.EOF
			sql="INSERT INTO DiscoSerataParametri( DiscoSerataOrga1, DiscoSerataOrga2, DiscoSerataOrga3, DiscoSerataOrga4, DiscoSerataOrga5, DiscoSerataOrga6, DiscoSerataOrga7, DiscoSerataOrga8, DiscoSerataOrga9, DiscoSerataOrga10, DiscoSerataImma1, DiscoSerataImma2, DiscoSerataImma3, DiscoSerataImma4, DiscoSerataImma5, DiscoSerataConso1, DiscoSerataConso2, DiscoSerataConso3, DiscoSerataConso4, DiscoSerataConso5, DiscoSerataConso6, DiscoSerataConso7, DiscoSerataConso8, DiscoSerataConso9, DiscoSerataConso10, DiscoSerataCassa1, DiscoSerataCassa2, DiscoSerataCassa3, DiscoSerataCassa4, DiscoSerataCassa5, DiscoSerataCassa6, DiscoSerataCassa7, DiscoSerataCassa8, DiscoSerataCassa9, DiscoSerataCassa10, DiscoSerataCassaEx1, DiscoSerataCassaEx2, DiscoSerataCassaEx3, DiscoSerataCassaEx4, DiscoSerataCassaEx5, CasConsDefault1, CasConsDefault2, CasConsDefault3, CasConsDefault4, CasConsDefault5, CasConsDefault6, CasConsDefault7, CasConsDefault8, CasConsDefault9, CasConsDefault10, IDAz) VALUES ("
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga1"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga2"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga3"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga4"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga5"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga6"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga7"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga8"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga9"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataOrga10"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataImma1"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataImma2"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataImma3"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataImma4"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataImma5"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso1"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso2"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso3"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso4"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso5"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso6"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso7"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso8"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso9"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataConso10"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa1"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa2"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa3"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa4"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa5"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa6"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa7"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa8"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa9"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassa10"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassaEx1"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassaEx2"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassaEx3"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassaEx4"),"'","''")) & "',"
			sql=sql & "'" & trim(replace("" & rs("DiscoSerataCassaEx5"),"'","''")) & "',"
			sql=sql & "" & replace((int((csng(rs("CasConsDefault1"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault2"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault3"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault4"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault5"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault6"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault7"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault8"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault9"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & replace((int((csng(rs("CasConsDefault10"))/1.2)*100)/100),",",".") & ","
			sql=sql & "" & IDselRel & ")"
	 		rs2.open sql,conn
			rs.movenext
		loop
		rs.close

	sql="SELECT IDFat2, IDFat, Descrizione, Qta, Prezzo, Sconto, Iva, IDAz FROM FatClie2 "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDFat")) & ") AND ((Idname)='IDFat'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="INSERT INTO FatClie2( IDFat, Descrizione, Qta, Prezzo, Sconto, Iva, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("Qta")) & ","
		sql=sql & "" & replace((int((csng(rs("Prezzo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Sconto"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("Iva")) & ","
		sql=sql & "" & IDselRel & ")"
		rs2.open sql,conn	
		rs.movenext
	loop
	rs.close

	sql="SELECT IDFinanziamento, IDCliente, Data, Importo, Rate, Note, Ok, Operazione, IDFinanziaria, IDAz FROM Finanziamenti "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDFinanziaria")) & ") AND ((Idname)='IDFinanziaria'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO Finanziamenti (  IDCliente, Data, Importo, Rate, Note, Ok, Operazione, IDFinanziaria, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("Rate")) & ","
		sql=sql & "'" & trim(replace("" & rs("Note"),"'","''")) & "',"
		if rs("Ok") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & clng("0" & rs("Operazione")) & ","
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		rs.movenext
	loop
	rs.close

	sql="SELECT IDLISTINI, IDDITTA, IDTIPO, IDELEMENTO, PREZZO, VARIAZIONE, LOGICO, MinQta, IDAz FROM Listini "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDITTA")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDTIPO")) & ") AND ((Idname)='IDTipo'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDELEMENTO")) & ") AND ((Idname)='IDElemento'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew3=0
		else
			idnew3=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO Listini( IDDITTA, IDTIPO, IDELEMENTO, PREZZO, VARIAZIONE, LOGICO, MinQta, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & idnew3 & ","
		sql=sql & "" & replace((int((csng(rs("PREZZO"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("VARIAZIONE")) & ","
		sql=sql & "" & replace((int((csng(rs("LOGICO"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & clng("0" & rs("MinQta")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		rs.movenext
	loop
	rs.close

	sql="SELECT IDMastro, IDDitta, Data, Descrizione, Operazione, Dare, Avere, Mark, IDAz FROM Mastro "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDITTA")) & ") AND ((Idname)='IDDitta'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO Mastro ( IDDitta, Data, Descrizione, Operazione, Dare, Avere, Mark, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "" & clng("0" & rs("Operazione")) & ","
		sql=sql & "" & replace((int((csng(rs("Dare"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & replace((int((csng(rs("Avere"))/1.2)*100)/100),",",".") & ","
		if rs("Mark") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		rs.movenext
	loop
	rs.close

	sql="SELECT IDmagazzino, Codice, TIPO, ELEMENTO, Importo, IDFat, IDTipo, IDElemento, Posizione, IDCliente, CodTra, DataTra, IDOrdine, Bilancio, DataBila, CodAssi, DataAssi, DesAssi, IntOK, IDPoint, IDBolTra, IDAz FROM Merce "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDFat")) & ") AND ((Idname)='IDMastro'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDTipo")) & ") AND ((Idname)='IDTipo'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDElemento")) & ") AND ((Idname)='IDElemento'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew3=0
		else
			idnew3=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew4=0
		else
			idnew4=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDOrdine")) & ") AND ((Idname)='IDRiga'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew5=0
		else
			idnew5=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
	
		sql="INSERT INTO Merce ( Codice, TIPO, ELEMENTO, Importo, IDFat, IDTipo, IDElemento, Posizione, IDCliente, CodTra, DataTra, IDOrdine, Bilancio, DataBila, CodAssi, DataAssi, DesAssi, IntOK, IDPoint, IDBolTra, IDAz) VALUES ("
		sql=sql & "" & clng("0" & rs("Codice")) & ","
		sql=sql & "'" & trim(replace("" & rs("TIPO"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("ELEMENTO"),"'","''")) & "',"
		sql=sql & "" & replace((int((csng(rs("Importo"))/1.2)*100)/100),",",".") & ","
		sql=sql & "" & idnew & ","
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & idnew3 & ","
		sql=sql & "" & clng("0" & rs("Posizione")) & ","
		sql=sql & "" & idnew4 & ","
		sql=sql & "" & clng("0" & rs("CodTra")) & ","
		sql=sql & "'" & DateForSQL(cdate(rs("DataTra"))) & "',"
		sql=sql & "" & idnew5 & ","
		if rs("Bilancio") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "'" & DateForSQL(cdate(rs("DataBila"))) & "',"
		sql=sql & "" & clng("0" & rs("CodAssi")) & ","
		sql=sql & "'" & DateForSQL(cdate(rs("DataAssi"))) & "',"
		sql=sql & "'" & trim(replace("" & rs("DesAssi"),"'","''")) & "',"
		if rs("IntOK") then
			sql=sql & "1,"
		else
			sql=sql & "0,"
		end if
		sql=sql & "" & clng("0" & rs("IDPoint")) & ","
		sql=sql & "" & clng("0" & rs("IDBolTra")) & ","
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn
		rs.movenext
	loop
	rs.close

	sql="SELECT IDMovCli, IDCliente, Data, Operazione, Descrizione, NoteBolla, IDAz FROM MovCli "
	rs.open sql,connaccess
	do while not rs.EOF

		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDCliente")) & ") AND ((Idname)='IDCliente'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO MovCli ( IDCliente, Data, Operazione, Descrizione, NoteBolla, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "'" & DateForSQL(cdate(rs("Data"))) & "',"
		sql=sql & "" & clng("0" & rs("Operazione")) & ","
		sql=sql & "'" & trim(replace("" & rs("Descrizione"),"'","''")) & "',"
		sql=sql & "'" & trim(replace("" & rs("NoteBolla"),"'","''")) & "',"
		sql=sql & "" & IDselRel & ")"
 		rs2.open sql,conn	
		rs.movenext
	loop
	rs.close


	sql = "UPDATE Proggressivi SET "
	sql=sql & "Proggressivi.CodMaga=" & rs("CodMaga") & ","
	sql=sql & "Proggressivi.NumAssistenza=" & rs("NumAssistenza") & ","
	sql=sql & "Proggressivi.NumOrdine=" & rs("NumOrdine") & ","
	sql=sql & "Proggressivi.OrdBanc=" & rs("OrdBanc") & ","
	sql=sql & "Proggressivi.Trasferimento=" & rs("Trasferimento") & ","
	sql=sql & "Proggressivi.ricarico=" & rs("ricarico") & ","
	sql=sql & "Proggressivi.PredBanca=" & rs("PredBanca") & ","
	sql=sql & "Proggressivi.PredFina=" & rs("PredFina") & ","
	sql=sql & "Proggressivi.tipovistafat=" & rs("tipovistafat") & ","
	sql=sql & "Proggressivi.tipovistafat2=" & rs("tipovistafat2") & ","
	sql=sql & "Proggressivi.ivabase=" & rs("ivabase") & ","
	sql=sql & "Proggressivi.CodMaga=" & rs("CodMaga") & ","
	sql=sql & "Proggressivi.CodMaga=" & rs("CodMaga") & ","
	sql=sql &" WHERE ((Proggressivi.IDAz)=" & IDselRel & ")"

'	sql="SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase, IDAz FROM Proggressivi "
	rs.open sql,connaccess
'	do while not rs.EOF
'		sql="INSERT INTO Proggressivi ( CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase, IDAz) VALUES ("
'		sql=sql & "" & rs("CodMaga") & ","
'		sql=sql & "" & rs("NumAssistenza") & ","
'		sql=sql & "" & rs("NumOrdine") & ","
'		sql=sql & "" & rs("OrdBanc") & ","
'		sql=sql & "" & rs("Trasferimento") & ","
'		sql=sql & "" & rs("ricarico") & ","
'		sql=sql & "" & rs("PredBanca") & ","
'		sql=sql & "" & rs("PredFina") & ","
'		sql=sql & "" & rs("tipovistafat") & ","
'		sql=sql & "" & rs("tipovistafat2") & ","
'		sql=sql & "" & rs("ivabase") & ","
'		sql=sql & "" & IDselRel & ")"
'	 	rs2.open sql,conn
'		rs.movenext
'	loop
'	rs.close

	sql="SELECT IDRelFat, IDDaAv, IDFat1, IDAz FROM RelFat "
	rs.open sql,connaccess
	do while not rs.EOF
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDDaAv")) & ") AND ((Idname)='IDDaAv'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew=0
		else
			idnew=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="SELECT idnew FROM xxidcomve WHERE (((idold)=" & clng("0" & rs("IDFat1")) & ") AND ((Idname)='IDFat'));"
		rs2.open sql,connaccess
		if rs2.EOF then
			idnew2=0
		else
			idnew2=clng("0" & rs2("idnew"))
		end if
		rs2.close
	
		sql="INSERT INTO RelFat ( IDDaAv, IDFat1, IDAz) VALUES ("
		sql=sql & "" & idnew & ","
		sql=sql & "" & idnew2 & ","
		sql=sql & "" & IDselRel & ")"
	 	rs2.open sql,conn
		rs.movenext
	loop



	path = Request.ServerVariables("APPL_PHYSICAL_PATH")
	set fso=server.CreateObject("scripting.filesystemobject")
	Set fs = Server.CreateObject("Scripting.FileSystemObject")
	
	If not fso.FolderExists(path&"images\archfat\az" & IDselRel) then 
    	fso.CreateFolder(path&"images\archfat\az" & IDselRel) 
	End If 
	
	sql="SELECT idold, idnew FROM xxidcomve WHERE (((xxidcomve.Idname)='IDMastro'));"
	rs.open sql,connaccess
	do while not rs.EOF
		pagfoto=1
		do while fso.FileExists(server.MapPath("bkimage\f" & trim(rs("idold")) & "P" & pagfoto & ".jpg"))=true 
			fs.CopyFile path&"bkimage\f" & trim(rs("idold")) & "P" & pagfoto & ".jpg", path&"images\archfat\az" & IDselRel & "\f" & trim(rs("idnew")) & "P" & pagfoto & ".jpg" 
			pagfoto=pagfoto+1
		loop
		rs.movenext
	loop
	rs.close
	set fso = nothing
	set fs = nothing











end if

sql="SELECT IDSysConn, SysConn, SysConnName, IDAz FROM SysConn WHERE (IDSysConn = " & IDselRel & ")"
rs.open sql,conn
if not rs.EOF then
	vSysConnName=trim(rs("SysConnName"))
	vSysConn=clng("0" & rs("SysConn"))
end if
rs.close
response.write(sql)
	grid_top=0
	grid_left=0
	grid_width=600
	grid_height=300
	grid_hint=0
	grid_scrol=0
	%><!-- #INCLUDE FILE="funINgrid.asp" -->
	

<%if IDselRel>0 then%>

<div style="position:absolute; overflow: auto; top:5px; left:5px; width: 595; height: 295px;">
<font color="#FFFFFF">
	<div style="position:absolute; top:10px; left:10px; width: 320px;">File MDB presente in directory : mdb-database</div>
	<div style="position:absolute; top:25px; left:10px; width: 320px;">Destinazione Database SQL : <%response.write(vSysConnName)%></div>
	<div style="position:absolute; top:40px; left:10px; width: 320px;">Destinazione cod.IDAz : <%response.write(vSysConn)%></div>
	<form method="POST" action="ADMconsole1sub3.asp?IDsel=<% response.write(IDsel) %>&IDselRel=<% response.write(IDselRel) %>">
		<div style="position:absolute; top:60px; left:10px; width: 320px;">inserire codice RUN (attiva)</div>
		<div style="position:absolute; top:60px; left:190px;"><input type="text" id="vmodconf" name="vmodconf"  size="20" style="padding:0; font-size: 6pt; font-family: Arial; height:14" value=""></div>
		<div style="position:absolute; top:60px; left:290px;"><input type="submit" value="Invia" name="B1" style="font-family: Arial; font-size: 10px"></div>
	</form>

</font>
</div>
<script language=javascript>defpermis('<%response.write(vaccesstxt)%>');</script>
<%end if%>