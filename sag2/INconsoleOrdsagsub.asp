<!doctype html>
<html>

	<head>

	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 	<link type="text/css" href="css/south-street/jquery-ui-1.8.21.custom.css" rel="stylesheet" />
	<script type="text/javascript" src="js/jquery-1.7.2.min.js"></script>
	<script type="text/javascript" src="js/jquery-ui-1.8.21.custom.min.js"></script>
	<script type="text/javascript" src="js/i18n/jquery.ui.datepicker-it.js" ></script>
	<script type="text/javascript" src="js/sagweb2012.js"></script>

</head>

<style type="text/css">
	.rig_ordine {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:2px 2px 4px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_ordine: hover {
		background:#8ea52b;
		color:#ffffff
	}
	.rig_ordinepag {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#ff6600;
		color:#000000;
		padding:2px 2px 4px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_ordinepag:hover {
		background:#8ea52b;
		color:#ffffff
	}
</style>
<body>

<%
IDAz=session("IDAz")
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=webcom;Trusted_Connection=yes;" 
		conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
		'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=Sagweb;Trusted_Connection=yes;"	
		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=Sagweb;Trusted_Connection=yes;" 
		'conn = "Provider=sqloledb; Data Source=62.149.153.27; Initial Catalog=MSSql65765; User Id=MSSql65765; Password=14223cc0;"


Set rs = Server.CreateObject("ADODB.Recordset")


Artcodice=request.querystring("Artcodice")
IDordine=clng("0" & request.querystring("IDordine"))
newfat=cint("0" & request.querystring("newfat"))
if newfat=0 then
%>
<script type="text/javascript">
var strcod=$('#liscodmaga<%response.write(IDordine)%>', parent.document).val(); 
var maxsel=$('#vqta<%response.write(IDordine)%>', parent.document).val()*1; 
var totqta=$('#totqta', parent.document).val()*1; 
var totsele=$('#totsele', parent.document).val()*1; 


//var selcod=$('#selezliscod<%response.write(IDordine)%>', parent.document).val()*1; 
var arcod=strcod.split(",")
if (strcod!='') {
	var selcod=arcod.length;
}else{
	var selcod=0
}
//alert(totqta + ' -' + totsele+ '-' +strcod);

function scanrig(rig) {
	
	if (arcod.length>0) {
		for (xco=1; xco<rig+1; xco++) {
			//alert($('#cod'+xco).val());
			var xsel=false;
			for (x=0; x<arcod.length; x++) {
				//alert('xco:' + xco + '-cod:'+ $('#cod'+xco).val() + '-arcod:' + arcod[x] + '-x:' + x);

				if ($('#cod'+xco).val()==arcod[x]) {
				$('#rig'+xco).css('background','#66ffcc'); 
				$('#sel'+xco).val(1);
				}
			};
//			if (xsel) {
//				$('#rig'+xco).css('background','66ffcc');
//				alert('true');
//				$('#sel'+xco).val(1);
//			};
		};
	};
};

function clickcodi(codice,rig) {
if ($('#sel'+rig).val()==0) {
	if (maxsel>selcod) {
		if (strcod!='') {strcod=strcod+','};
		strcod=strcod+''+codice;
		//alert(strcod);
		$('#liscodmaga<%response.write(IDordine)%>', parent.document).val(strcod);
		selcod=selcod+1;
		totsele=totsele+1
		$('#selezliscod<%response.write(IDordine)%>', parent.document).val(selcod);
		$('#totsele', parent.document).val(totsele);
		$('#tdselezliscod<%response.write(IDordine)%>', parent.document).html(selcod);
		$('#rig'+rig).css('background','#66ffcc');
		$('#sel'+rig).val(1);
	};
} else {
	if (selcod>0) {
		strcod='';
		for (x=0; x<arcod.length; x++) {
			if (arcod[x]!=codice) {
				if (strcod!='') {strcod=strcod+','};
				strcod=strcod+arcod[x];
			};
		};
		arcod=strcod.split(",")
		$('#liscodmaga<%response.write(IDordine)%>', parent.document).val(strcod);
		selcod=selcod-1;
		totsele=totsele-1
		$('#selezliscod<%response.write(IDordine)%>', parent.document).val(selcod);	
		$('#totsele', parent.document).val(totsele);
		$('#tdselezliscod<%response.write(IDordine)%>', parent.document).html(selcod);
		$('#rig'+rig).css('background','#c9cf22');
		$('#sel'+rig).val(0);
	};
}
if (totqta==totsele) {
	$('#discontab', parent.document).css('display','none')
}else{
	$('#discontab', parent.document).css('display','block')
};
};


</script>

<div style="position:absolute; top:0px; left:0px; width: 450px; height: 20px;border: 1px solid #666666;padding:2px 5px 0px"><b>Elementi presenti in magazziono cod.Articolo :<%response.write(Artcodice)%></b></div>

<div style="position:absolute;  overflow: auto; top:25px;left:0px; width: 450px; height: 130px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">
	<table id="tableartsag" border="1" width="100%" cellspacing="1">
		<tr class="rig_ordine" style="pointer:cursor;padding:0px" onclick="clickcodi(<%response.write(1)%>,this)">
			<td style="text-align:center">Codice</td>
			<td style="text-align:center">Fornitore</td>
			<td style="text-align:center">Fattura</td>
			<td style="text-align:center">Data</td>
			<td style="text-align:center">Costo</td>
		</tr>

	<%
	sql="SELECT Merce.Codice, Merce.Importo, Ditte.Ditta, Fatture.NumeroFat, Fatture.Data FROM Ditte INNER JOIN Fatture ON Ditte.IDDitta = Fatture.IDDitta RIGHT OUTER JOIN Elementi INNER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento ON Fatture.IDMastro = Merce.IDFat WHERE (Elementi.ARTcodice = '"& Artcodice &"') AND (Merce.IDAz = "& IDAz &") AND (Merce.Posizione = 0)"
	'response.write(sql)
	rs.open sql,conn
	rig=0
	do while not rs.EOF
		rig=rig+1
		%>
		<tr class="rig_ordine" id="rig<%response.write(rig)%>" style="pointer:cursor;padding:0px" onclick="clickcodi(<%response.write(rs("Codice"))%>,<%response.write(rig)%>); //$('#liscodmaga<%response.write(IDordine)%>', parent.document).val('<%response.write(rs("Codice"))%>,')">
			<td><%response.write(rs("Codice"))%><input type="hidden" id="cod<%response.write(rig)%>" value="<%response.write(rs("Codice"))%>"><input type="hidden" id="sel<%response.write(rig)%>" value="0"></td>
			<td><%response.write(rs("Ditta"))%></td>
			<td><%response.write(rs("NumeroFat"))%></td>
			<td><%response.write(rs("Data"))%></td>
			<td style="text-align:right"><%response.write(formatnumber(csng(rs("Importo")),2))%></td>
		</tr>
		<%
		rs.movenext
	loop
	rs.close
	%>
	</table>
	<script type="text/javascript">scanrig(<%response.write(rig)%>)</script>

</div>
<%
else
	numprebolla=clng("0" & request.querystring("numprebolla"))
	idordine=clng("0" & request.querystring("idordine"))
	sql="SELECT ivabase FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
	rs.open sql,conn
	if not rs.EOF then
		ivabase=cint("0" & rs("ivabase"))
	else
		ivabase=0
	end if
	rs.close
%>
<script type="text/javascript">


function calciva2(ivabase,ope) {
	//alert(ope);
	if (ope==1) {
		
		if ($('#vimporto').val()==0) {
			var impo=''+ Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100
			$('#vimporto').val(impo.replace('.',','));
		}else{
			if (Math.round($('#vimporto').val().replace(',','.')*100)/100 != Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100){
				$('#vimporto').css('background','#FF3300');
			}
		};
	} else {
		if ($('#vimpnoiv').val()==0) {
			var impo=''+ Math.round($('#vimporto').val().replace(',','.')/((ivabase/100)+1)*100)/100
			$('#vimpnoiv').val(impo.replace('.',','));
		}else{
			if (Math.round($('#vimpnoiv').val().replace(',','.')*100)/100 != Math.round($('#vimporto').val().replace(',','.')/((ivabase/100)+1)*100)/100){
				$('#vimpnoiv').css('background','#FF3300');
			}
		};
	}
};
function calciva3(ivabase,ope) {
	//alert(ope);
	if (ope==1) {
		var impo=''+ Math.round($('#vimporto').val().replace(',','.')/((ivabase/100)+1)*100)/100
		$('#vimpnoiv').val(impo.replace('.',','));
		$('#vimpnoiv').css('background','#CCFF66');	
	} else {
		var impo=''+ Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100
		$('#vimporto').val(impo.replace('.',','));
		$('#vimporto').css('background','#CCFF66');	
	}
};

function cactotart(obj,rig) {
	
	var qta=$('#vqta'+rig).val()
	//alert(rig);
	var ximpo=Math.round(($(obj).val().replace(',','.')*1)*100)/100
	var timpo=ximpo + ""
	$(obj).val(timpo.replace('.',','));
	$('#qtapre'+rig).html(ximpo*qta);
	vtot=0;
	xblock=false;
	for (a=1; a<=totrig; a++){
		var xximpo=$('#impoart'+a).val().replace(',','.');
		if (xximpo>0) {} else {xblock=true};
		vtot=vtot+($('#vqta'+a).val()*xximpo)
	} 
	if (xblock) {$('#disconf').css('display','block')} else {$('#disconf').css('display','none')};
	$('#tdtotart').html('<b>'+vtot+'</b>')
};


</script>

<div style="position:absolute; top:0px; left:0px; width: 450px; height: 20px;border: 1px solid #666666;padding:2px 5px 0px"><b>Creazione nuova fattura acquisto</b></div>
<form method="POST" id="formFRfat" target="_top" action="index.asp?page=console&consoleact=21&idordine=<% response.write(idordine) %>&numprebolla=<% response.write(numprebolla) %>" style="font-family: Arial; font-size: 10px">

<div style="position:absolute; top:25px; left:0px; width: 750px; height: 50px;border: 1px solid #666666;padding:2px 5px 2px">
<div style="position:absolute; top:5px; left:5px; width: 100px; height: 20px;">Fornitore</div>
<div style="position:absolute; top:25px; left:5px; width: 200px; height: 20px;">
	<select name="ditta" size="1" style="font-family: Verdana; font-size: 10px;background-color:#CCFF66" >
	<%
	sql="SELECT Ditte.IDDitta, Ditte.Ditta, Ditte.Tipo, FatGenere.Genere, Ditte.IDAz FROM Ditte LEFT OUTER JOIN FatGenere ON Ditte.Tipo = FatGenere.IdFatGenere WHERE (Ditte.IDAz = " & IDAz & ") ORDER BY FatGenere.Genere, Ditte.Ditta"
	rs.open sql,conn
	do while not rs.EOF
		%>
		<option value="<%response.write(rs("IDDitta"))%>"><%response.write(rs("Ditta"))%></option>
		<%
		rs.movenext
	loop
	rs.close
	%>
	</select>
	
</div>
<div style="position:absolute; top:5px; left:320px; width: 100px; height: 20px;">Num.Fattura</div>
<div style="position:absolute; top:25px; left:320px; width: 100px; height: 20px;"><input type="text" name="numfat" value="" size="10" maxlength="10" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></div>
<div style="position:absolute; top:5px; left:400px; width: 100px; height: 20px;">Data.Fattura</div>
<div style="position:absolute; top:25px; left:400px; width: 100px; height: 20px;"><input type="text" name="datafat" value="<%response.write(date())%>" size="10" maxlength="10" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></div>
<div style="position:absolute; top:5px; left:500px; width: 100px; height: 20px;">Imponibile</div>
<div style="position:absolute; top:25px; left:500px; width: 100px; height: 20px;"><input type="text" id="vimpnoiv" name="vimpnoiv" value="0" size="10" maxlength="10"  onblur="$('#vimpnoiv').val($('#vimpnoiv').val().replace('.',','));calciva2($('#viva').val(),1);" onDblClick="calciva3($('#viva').val(),1);" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></div>
<div style="position:absolute; top:5px; left:600px; width: 100px; height: 20px;">Iva</div>
<div style="position:absolute; top:25px; left:600px; width: 100px; height: 20px;"><input type="text" id="viva" name="viva" value="<%response.write(ivabase)%>" onblur="calciva2($(this).val(),1); calciva2($(this).val(),2);" size="2" maxlength="2" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></div>
<div style="position:absolute; top:5px; left:650px; width: 100px; height: 20px;">Totale</div>
<div style="position:absolute; top:25px; left:650px; width: 100px; height: 20px;"><input type="text" id="vimporto" name="vimporto" value="0" size="10" maxlength="10" onblur="$('#vimporto').val($('#vimporto').val().replace('.',',')); calciva2($('#viva').val(),2);" onDblClick="calciva3($('#viva').val(),2);" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></div>
</div>
<div style="position:absolute;  overflow: auto; top:75px;left:0px; width: 750px; height: 130px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">

<table border="1" width="100%" id="table1" cellspacing="1">
	<%
	sql="SELECT webordinidet.idordinedet, webordinidet.orcodice, webordinidet.ordesc, webordinidet.orbrand, webordinidet.orqta, webordinidet.orprezzo FROM webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet WHERE (webprebolladet.numprebolla = " & numprebolla &")"
	'response.write(sql)
	rs.open sql,conn
	'totpreb=0
	rig=1
	do while not rs.EOF
		%>

	<tr>
			<td><%response.write(rs("orcodice"))%><input type="hidden" name="vArtcodice<%response.write(rig)%>" value="<%response.write(trim(rs("orcodice")))%>"><input type="hidden" name="idordinedet<%response.write(rig)%>" value="<%response.write(rs("idordinedet"))%>"></td>
			<td><%response.write(rs("ordesc"))%><input type="hidden" name="vdescrizione<%response.write(rig)%>" value="<%response.write(trim(rs("ordesc")))%>"></td>
			<td><%response.write(rs("orbrand"))%></td>
			<td width="30" ><%response.write(rs("orqta"))%><input type="hidden" id="vqta<%response.write(rig)%>" name="vqta<%response.write(rig)%>" value="<%response.write(rs("orqta"))%>"></td>
			<td style="text-align:right" width="10"><input type="text" id="impoart<%response.write(rig)%>" name="impoart<%response.write(rig)%>" value="0" onblur=" cactotart(this,<%response.write(rig)%>);" size="10" maxlength="10" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></td>
			<td style="text-align:right" width="50" id="qtapre<%response.write(rig)%>">0</td>

	</tr>
		<%
		'totpreb=totpreb+cint("0" & rs("orqta")) * csng(rs("orprezzo"))
		rig=rig+1
		rs.movenext
	loop
	rs.close
	%>
	<tr>
			<td colspan="6" style="text-align:right" id="tdtotart"><b>0</b></td>
	</tr>

</table>
<script type="text/javascript">totrig=<%response.write(rig-1)%>;</script>

</div>
<div class="rig_ordine" style="position:absolute; top:210px; left:460px; width: 110px; height: 18px;border: 1px solid #666666;padding:2px 5px 0px"  onclick="formFRfat.submit();">Conferma creazione</div>
<div id="disconf" style="display:block; position:absolute; filter: alpha(opacity=70); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:210px; left:460px; width: 110px; height: 18px;border: 1px solid #666666;padding:2px 5px 0px"></div>
<input type="hidden" name="vrig" value="<%response.write(rig-1)%>">
<input type="hidden" id="vgenere" name="vgenere" value="0">
<input type="hidden" name="newfat" value="ok">
</form>
<%
end if
%>
</body>

</html>
