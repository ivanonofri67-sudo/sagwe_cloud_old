<td id="main" valign="top">

<%
strmat="" & request.querystring("strmat")
strval="" & request.querystring("strval")
pagesize=cint("0" & request.querystring("pagesize"))
order=cint("0" & request.querystring("order"))
offerte=cint("0" & request.querystring("offerte"))
if selebasket=1 then
%>
 
<img src="images/tit-basket1.gif" alt="carrello" width="792" height="60" border="0" usemap="#carrello">
	
<script language="JavaScript" type="text/javascript"> 
var url_form_checkout = 'index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=2';
 
function checkout(form, arg) {
    document.getElementById('basket').action = url_form_checkout;
    document.getElementById('mv_nextpage').value = '1';
    if (arg)
        document.getElementById('mv_arg').value = arg;
    return 1;
}
function empty_basket(form) {
    form.mv_todo.value = 'emptycart';
    form.submit();
}
 
</script>

<form id="basket" action="index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=1" method="post">
<input type="hidden" id="mv_todo" name="mv_todo" value="refresh">
<input type="hidden" id="mv_nextpage" name="mv_nextpage" value="basket">
<input type="hidden" id="mv_arg" name="mv_arg" value="">
 
<!-- PRODOTTI NEL CARRELLO -->
<table border="0" cellspacing="0" id="results">
	<tr>
	<th>&nbsp;</th>
	<th>&nbsp;</th>
	<th>Descrizione</th>
	<th>Q</th>
	<th>Prezzo</th>
	<th>Subtotale</th>
	</tr>
<!-- -->
<%
xtotmerce=0
for xxtt=0 to ubound(arbkcodice)
xtotmerce=xtotmerce + csng("0" & arbkprezzo(xxtt))*cint("0" & arbkqta(xxtt))
%>
<tr class="odd"><td><a href="index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=1&baketdelete=<%response.write(xxtt+1)%>"><img src="images/trash.gif" alt="Elimina" border="0"></a></td><td style="color:#84A70D"><%response.write(arbkcodice(xxtt))%></td><td><a href="/v3/flypage.php?mv_arg=KN-5017"><%response.write(arbkdesc(xxtt))%></a></td><td><input type="text" name="mv_update_quantity<%response.write(xxtt)%>" value="<%response.write(cint("0" & arbkqta(xxtt)))%>" size="2" maxlength="3"></td><td class="results_price">&euro;<%response.write(formatnumber(csng("0" & arbkprezzo(xxtt)),2))%>*</td><td class="results_price_basket">&euro;<%response.write(formatnumber(csng("0" & arbkprezzo(xxtt))*cint("0" & arbkqta(xxtt)),2))%></td></tr>
<%next%> 
	<tr style="background-color:#CCCCCC; height: 20px;">
	<td colspan="4">&nbsp;</td>
	<td colspan="2" align="right" style="font-size: 12px; color: #666666;"> Prezzi IVA inclusa</td>
	</tr>
 
	<tr style="background-color:#0099FF; color: #FFFFFF; font-weight: bold; height: 30px;	line-height: 30px;">
	<td colspan="4" style="font-size: 14px; color: #FFFFFF;"><b>Totale merce:</b></td>
	<td colspan="2" align="right" style="font-size: 20px; color: #FFFFFF;">&euro;<%response.write(formatnumber(xtotmerce,2))%></td>
	</tr>
 
</table>
 
 
 
<!-- TOTALI 
<table id="basket_summary">
    <tr><td colspan="2" align="right"><b></b></td></tr>
    <tr><th>Totale merce:</th><td class="basket_price">&euro;12,00</td></tr>
    <tr><td>Trasporto:
		<ul>
            <li>Numero colli <b>1</b></li>
            <li>Trasporto non impostato</li>
            <li>Pagamento non impostato</li>
        </ul>
    </td><td class="basket_price">&euro;9,99</td></tr>
</table>
-->
<!-- AZIONI -->
<br><br>
<table width="100%" border="0" cellspacing="0" cellpadding="5">
<tr>
	<td><div align="left"><input type="button" value="Svuota Carrello" onclick="empty_basket(this.form)"></div></td>
	<td><div align="right">    <input type="submit" value="Aggiorna">
        &nbsp;&nbsp;&nbsp; <input type="submit" value="*Calcola Spese &raquo;" onclick="checkout(this.form, 'calcola')">
    &nbsp;&nbsp;&nbsp; <input type="submit" value="Ordina &raquo;" onclick="checkout(this.form)">
    </div></td>
</tr>
<tr>
	<td><div align="left">Cliccando "Svuota Carrello" verranno eliminati tutti i prodotti nell'elenco.<br>Per togliere un singolo prodotto cliccare sul simbolo <img src="images/trash.gif" alt="" border="0"></div></td>
	<td><div align="right">*  Il Calcolo delle spese aggiuntive viene eseguito inserendo i dati anagrafici<br>e selezionando le modalit&aacute; di trasporto e ritiro.</div></td>
</tr>
</table>
</form>
 
<%
end if
if selebasket=2 then

%>

<img src="images/tit-basket2.gif" alt="carrello" width="792" height="60" border="0" usemap="#carrello">
<br>
<%
mv_order_item=trim("" & request.querystring("mv_order_item"))
mv_delete_item=cint("0" & request.querystring("mv_delete_item"))




email_copy=trim("" & request.form("email_copy"))
if email_copy="" then
 email_copy="0"
end if
if login=0 then
%>


 

<!-- CONTENT BEGIN -->
<div id="mustlogin">
 
<h3>Registrazione richiesta</h3>
 
<p><b>E' necessario essere registrati</b> per poter effettuare un ordine.</p>
<p><a id="link_newaccount" href="newaccount.asp"><span class="button90" style="float:left">Registrazione</span>
    <b>Non sei ancora registrato? Clicca qui per creare un tuo account personale.</b></a></p>
<p><a id="link_loginaccount" href="login.asp"><span class="button90" style="float:left">Login</span>
    <b>Effettua il login per usare il tuo account esistente.</b></a></p>
 
</div>           
<!-- main column - end -->

<%
else
	if request.form("mv_userdb_save")="1" then
		sql = "UPDATE webutenti SET webutenti.fintesta= '" & replace(request.form("ForfIntesta"), "'", "''") & "', "
		sql=sql & "webutenti.fintesta1= '" & replace(request.form("ForfIntesta1"), "'", "''") & "', "
		sql=sql & "webutenti.fintesta2= '" & replace(request.form("ForfIntesta2"), "'", "''") & "', "
		sql=sql & "webutenti.findirizzo= '" & replace(request.form("Forfindirizzo"), "'", "''") & "', "
		sql=sql & "webutenti.fcap= '" & replace(request.form("Forfcap"), "'", "''") & "', "
		sql=sql & "webutenti.fcitta= '" & replace(request.form("Forfcitta"), "'", "''") & "', "
		sql=sql & "webutenti.fprovincia= '" & replace(request.form("Forfprovincia"), "'", "''") & "', "
		sql=sql & "webutenti.fiva= '" & replace(request.form("Forfiva"), "'", "''") & "', "
		sql=sql & "webutenti.fcf= '" & replace(request.form("Forfcf"), "'", "''") & "', "
		sql=sql & "webutenti.sintesta= '" & replace(request.form("ForsIntesta"), "'", "''") & "', "
		sql=sql & "webutenti.sintesta1= '" & replace(request.form("ForsIntesta1"), "'", "''") & "', "
		sql=sql & "webutenti.sintesta2= '" & replace(request.form("ForsIntesta2"), "'", "''") & "', "
		sql=sql & "webutenti.sindirizzo= '" & replace(request.form("Forsindirizzo"), "'", "''") & "', "
		sql=sql & "webutenti.scap= '" & replace(request.form("Forscap"), "'", "''") & "', "
		sql=sql & "webutenti.scitta= '" & replace(request.form("Forscitta"), "'", "''") & "', "
		sql=sql & "webutenti.sprovincia= '" & replace(request.form("Forsprovincia"), "'", "''") & "', "
		sql=sql & "webutenti.email2= '" & replace(request.form("Foremail2"), "'", "''") & "', "
		sql=sql & "webutenti.telefono= '" & replace(request.form("Fortelefono"), "'", "''") & "', "
		sql=sql & "webutenti.cellulare= '" & replace(request.form("Forcellulare"), "'", "''") & "', "
		sql=sql & "webutenti.fax= '" & replace(request.form("Forfax"), "'", "''") & "' "
	 	sql=sql &"WHERE (utente = '"& arlogin(0) &"')"
		rs.open sql,conn
		if request.form("mv_nextpage")="3" then
			%>	<script language=javascript>top.location='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=3';</script>	<%
		end if
	end if

	arbkcodice=split(request.cookies("www.workline.it")("bkcodice"),"(*/*)")
	arbkdesc=split(request.cookies("www.workline.it")("bkdesc"),"(*/*)")
	arbkprezzo=split(request.cookies("www.workline.it")("bkprezzo"),"(*/*)")
	arbkqta=split(request.cookies("www.workline.it")("bkqta"),"(*/*)")
	errorbsk=0
	sql="SELECT IDUtente, utente, ricarico, livello, email, confermato, fintesta, fintesta1, fintesta2, findirizzo, fcap, fcitta, fprovincia, fiva, fcf, sintesta, sintesta1, sintesta2, sindirizzo, scap, scitta,sprovincia,telefono,cellulare,fax,email2 FROM webutenti WHERE (utente = '"& arlogin(0) &"')"
	'response.write(sql)
	rs.open sql,conn
	if not rs.EOF then
		fintesta=trim("" & rs("fintesta"))
		fintesta1=trim("" & rs("fintesta1"))
		fintesta2=trim("" & rs("fintesta2"))
		findirizzo=trim("" & rs("findirizzo"))
		fcap=trim("" & rs("fcap"))
		fcitta=trim("" & rs("fcitta"))
		fprovincia=trim("" & rs("fprovincia"))
		fiva=trim("" & rs("fiva"))
		fcf=trim("" & rs("fcf"))
		sintesta=trim("" & rs("sintesta"))
		sintesta1=trim("" & rs("sintesta1"))
		sintesta2=trim("" & rs("sintesta2"))
		sindirizzo=trim("" & rs("sindirizzo"))
		scap=trim("" & rs("scap"))
		scitta=trim("" & rs("scitta"))
		sprovincia=trim("" & rs("sprovincia"))
		telefono=trim("" & rs("telefono"))
		cellulare=trim("" & rs("cellulare"))
		fax=trim("" & rs("fax"))
		email2=trim("" & rs("email2"))
	else 
		errorbsk=1
	end if
	if errorbsk=0 then
%>


<!-- CONTENT BEGIN -->
<form action="index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=2" method="post" name="checkout_form2" id="checkout_form" onsubmit="onSubmit(this)">
    <input type="hidden" name="mv_userdb_save" value="1">
    <input type="hidden" name="mv_nextpage" value="2">
    
    
    
    <input type="hidden" name="mv_successpage" value="2">
    <input type="hidden" name="mv_todo" value="submit">
    <input type="hidden" name="mv_failpage" value="checkout">
    <input type="hidden" name="mv_order_profile" value="checkout1_profile">
    
    
    
<div>
    <br><br>
	&nbsp;&nbsp; Per favore verifica le informazioni sottostanti e clicca il bottone <b>"Continua"</b> per processare il tuo ordine. I campi in <b class="checkout_req_label">grassetto</b> sono richiesti.
      <table border="0" id="table_fatturazione">
    <tbody>
      <tr>
        <th colspan="4">Fatturare a:</th>
      </tr>
      <tr>
        <td colspan="1"><input type="radio" name="azopriva" value="v1" checked onclick="$('#grupriva').css('display','none');$('#gruazienda').css('display','block');">Azienda</td>
        <td colspan="3"><input type="radio" name="azopriva" value="v2" onclick="$('#grupriva').css('display','block');$('#gruazienda').css('display','none');">Privato</td>
      </tr>
      <tr id="grupriva" style="display:none">
        <td class="checkout_req_label" id="label_b_fname">Nome / First</td>
        <td><input name="ForfIntesta1" value="<%response.write(fintesta1)%>" size="40" maxlength="50" type="text"></td>
        <td class="checkout_req_label" id="label_b_lname">Cognome / Last</td>
        <td><input name="ForfIntesta2" value="<%response.write(fintesta2)%>" size="40" maxlength="50" type="text"></td>
      </tr>
      <tr bgcolor="#EEEEEE" id="gruazienda">
        <td class="checkout_req_label" id="label_b_company">Società </td>
        <td><input name="ForfIntesta" value="<%response.write(fintesta)%>" size="40" maxlength="50" type="text"></td>
		<td class="checkout_req_label" id="label_b_lname">Partita Iva</td>
        <td><input name="Forfiva" value="<%response.write(fiva )%>" size="20" maxlength="13" type="text"></td>
      </tr>
      <tr>
	  	<td class="checkout_req_label" id="label_b_address1">Indirizzo </td>
        <td><input name="Forfindirizzo" value="<%response.write(findirizzo)%>" size="40" maxlength="50" type="text"></td>
  		<td class="checkout_req_label" id="label_b_lname">Cod.Fiscale<br><font color="#808080">non inserire se uguale a p.iva</font></td>
        <td><input name="Forfcf" value="<%response.write(fcf)%>" size="20" maxlength="13" type="text"></td>
      </tr>
      <tr bgcolor="#EEEEEE">
	  	<td class="checkout_req_label" id="label_b_city">Città </td>
        <td><input name="Forfcitta" value="<%response.write(fcitta)%>" size="30" maxlength="40" type="text"></td>
        <td class="checkout_req_label" nowrap id="label_b_zip">CAP </td>
        <td><input name="Forfcap" value="<%response.write(fcap)%>" size="6" maxlength="5" type="text"></td>        
      </tr>
      <tr>
        <td class="checkout_req_label" id="label_b_state">Provincia </td>
        <td><input name="Forfprovincia" value="<%response.write(fprovincia)%>" size="3" maxlength="2" type="text"></td>
        <td class="checkout_req_label" id="label_b_country">Nazione </td>
        <td><input name="b_country" value="IT" type="hidden"><span class="fieldlock">Italy</span></td>
      </tr>
    </tbody>
  </table>
    &nbsp;&nbsp; <input type="checkbox" id="mv_set_destinazionediversa" name="mv_set_destinazionediversa" onclick="onChangeSpedizione(this)" >&nbsp;L'indirizzo per la spedizione &egrave; diverso dall'indirizzo di fatturazione.
      <table id="table_indirizzo">
    <tbody>
      <tr>
        <th colspan="4">Spedire a:</th>
      </tr>
      <tr>
       <td width="160" class="checkout_req_label">Nome</td>
        <td><input name="Forsintesta1" value="<%response.write(sintesta1)%>" size="40" maxlength="50" type="text"></td>
      </tr>
 
      <tr>
        <td class="checkout_req_label"><%response.write(sintesta2)%></td>
 
        <td><input name="Forsintesta2" value="<%response.write(sintesta2)%>" size="40" maxlength="50" type="text"></td>
      </tr>
 
      <tr>
        <td class="checkout_req_label">Societ&agrave;</td>
 
        <td><input name="Forsintesta" value="<%response.write(sintesta)%>" size="40" maxlength="50" type="text"></td>
      </tr>
 
      <tr>
        <td class="checkout_req_label">Indirizzo</td>
 
        <td colspan="3"><input name="Forsindirizzo" value="<%response.write(sindirizzo)%>" size="50" maxlength="64" type="text"></td>
      </tr>
 
 
      <tr>
        <td class="checkout_req_label">Citt&agrave;</td>
 
        <td><input name="Forscitta" value="<%response.write(scitta)%>" size="30" maxlength="40" type="text"></td>
      </tr>
 
      <tr>
        <td class="checkout_req_label" nowrap>CAP</td>
 
        <td><input name="Forscap" value="<%response.write(scap)%>" size="6" maxlength="5" type="text"></td>
      </tr>
 
      <tr>
        <td class="checkout_req_label">Provincia</td>
 
        <td><input name="Forsprovincia" value="<%response.write(sprovincia)%>" size="3" maxlength="2" type="text"></td>
      </tr>
 
      <tr>
        <td class="checkout_req_label">Nazione</td>
 
        <td><input name="country" value="IT" size="15" maxlength="30" type="hidden"><span class="button">IT</span></td>
      </tr>
 
    </tbody>
  </table>
	<br><br>
      <table border="0" id="table_contatto" width="766">
    <tbody>
      <tr>
        <th colspan="6">Contatto:</th>
      </tr>
      <tr>
        <td nowrap class="checkout_req_label" width="135">Email Primaria</td>
        <td width="138">
                  <input type="hidden" name="email" value="worklinecomputer@email.it">
            <span class="fieldlock"><%response.write(arlogin(2))%></span></td>
            <td colspan="4"><b>IMPORTANTE</b> - Email non modificabile in fase di ordine.<br>
    		Per modificare l'indirizzo email premere
    		<a href="/v3/account.php">Informazioni &raquo; Modifica account.</a>
	          </td>
      </tr>
 
            <tr bgcolor="#EEEEEE">
        <td nowrap class="checkout_label" width="135">Email Secondaria</td>
        <td colspan="5"><input name="Foremail2" value="" size="40" type="text">
        </td>
      </tr>
      
      <tr>
        <td nowrap class="checkout_req_label" width="135">Telefono </td>
        <td width="138"><input name="Fortelefono" value="<%response.write(telefono)%>" size="12" maxlength="20" type="text"></td>
        <td nowrap class="checkout_req_label" width="65">Cellulare</td>
        <td width="156"><input name="Forcellulare" value="<%response.write(cellulare)%>" size="12" maxlength="20" type="text"></td>
        <td width="46">Fax</td>
        <td width="199"><input name="Forfax" value="<%response.write(fax)%>" size="12" maxlength="20" type="text"></td>
      </tr>
		
	  <tr>
        <td colspan="6">&nbsp;</th>
      </tr>
	  	
      <tr>
        <th colspan="6">Invio copie ordini:</th>
      </tr>
 
      <tr>
        <td colspan="2"><input name="email_copy" value="1"type="radio" <%if email_copy="1" then response.write("checked=""checked""") end if%>>Inviate via email una copia ricevuta ordine</td>
        <td colspan="4">&nbsp;&nbsp;&nbsp;<input name="email_copy" value="0" type="radio" <%if email_copy="0" then response.write("checked=""checked""") end if%>>Non inviate via email una copia ricevuta ordine</td>
      </tr>
 
    </tbody>
  </table>
    <br>
    	<br>
	    <div  align="center">
    <p><b>Pagina 1 di 3</b></p>
    <input type="submit" value="Aggiorna">
    <input type="submit" value="Continua &raquo;" onclick="this.form.mv_nextpage.value = '3'">
	    </div>
</form>
 
</div>
<script type="text/javascript" src="js/nexthsv3.js"></script>
<script type="text/javascript"> 
    var mostranascondi = 'table_indirizzo';
    function onSubmit (obj) {
        if (obj && obj.mv_set_destinazionediversa && !obj.mv_set_destinazionediversa.checked)
            copyFields(obj);
        return true;
    }
    function onChangeSpedizione (obj) {
        _showhide(mostranascondi, obj.checked);
    }
    function copyFields (obj) {
        var names = new Array('Forsintesta', 'Forsintesta1', 'Forsintesta2','Forsindirizzo','Forsindirizzo','Forscitta','Forscap','Forsprovincia','country');
        for (var n in names) {
            vs = eval('obj.'+names[n]);
            vb = eval('obj.b_'+names[n]);
            if (vb && vs) {
                // alert (vs.value + '=' +vb.value);
                vs.value = vb.value;
            }
        }
    }
    onChangeSpedizione(_getElementById('mv_set_destinazionediversa'));
</script>
 
<!-- CONTENT END -->
        

<%
	end if
end if
end if
if selebasket=3 then
%>
<img src="images/tit-basket3.gif" alt="carrello" width="792" height="60" border="0" usemap="#carrello">            
 
<!-- CONTENT BEGIN -->
<script type='text/javascript'> 
	var ii=0;
 
	function attiva_disattiva(){
	ii=ii+1;
	if(ii%2!=0){
	document.mv_shipmode.invia.disabled=false;
	document.mv_shipmode.invia.focus();
	}
	else{
	document.mv_shipmode.invia.disabled=true;
	}
	}
</script> 
<%
mv_set_destinazionediversa=request.form("mv_set_destinazionediversa")
email_copy=request.form("email_copy")
evasione=trim("" & request.form("evasione"))
if evasione="" then
	evasione="Evasione immediata"
end if
'response.write( "--" & evasione & "--")

'*********************** spese trasporto **************
mv_shipmode=trim("" & request.form("mv_shipmode"))
if mv_shipmode="" or mv_shipmode="CORRIERE" then
	mv_shipmode="CORRIERE"
	totship=15
end if
if mv_shipmode="NEGOZIO1" then
	totship=0
end if
'*********************** spese pagamento **************
fax_order=trim("" & request.form("fax_order"))
if fax_order="" or fax_order="BO" then
	fax_order="BO"
	totpaga=0
end if
if fax_order="CB" then
	totpaga=0
end if
if fax_order="CT" then
	totpaga=0
end if
if fax_order="AB" then
	totpaga=0
end if


'arbkqta=split(request.cookies("www.workline.it")("bkqta"),"(*/*)")
'arbkprezzo=split(request.cookies("www.workline.it")("bkprezzo"),"(*/*)")
'totele=0
'totprezzo=0
'for xxtt=0 to ubound(arbkqta)
'	totele=totele+cint("0" & arbkqta(xxtt))
'	totprezzo=totprezzo+csng("0" & arbkprezzo(xxtt))
'next


%> 
 

  <table id="table_checkoutfinale">
    <tbody>
      <tr>
        <th colspan="2">Situazione Carrello		
		 di <%response.write(arlogin(0) & " - " & date())%>		
		</th>
      </tr>
      <tr>
        <td>Costo Totale <font color="#888888"><b>(<%response.write(totele)%>)</b></font> Articoli:</td>
        <td class="checkout_price">&euro;<%response.write(formatnumber(totprezzo,2))%></td>
      </tr>
    </tbody>
  </table>
<br>
 
<style> 
	#messaggiospese {
		background-color: #9ACD32;
		color: White;
		font-weight: bold;
		padding: 3 3 3 3px;
		text-align: center;
		font-size: 14px;
	}
</style>
 
 
<script type="text/javascript" src="js/nexthsv3e.js"></script>
<script type="text/javascript"> 
//    function onSubmit (obj) {
//        if (obj && obj.mv_set_destinazionediversa && !obj.mv_set_destinazionediversa.checked)
//            copyFields(obj);
//        return true;
//    }
//    function onChangeSpedizione (obj) {
//        _showhide(mostranascondi, obj.checked);
//    }
</script>
 
 <script> 
function refreshcons()
{
document.getElementById('messaggiospese').innerHTML = 'Ricalcolo Spese in corso...'; 
document.mv_shipmode.mv_nextpage.value = '3';
//document.mv_shipmode.submit();
} 
</script> 

 <form name="mv_shipmode" method="post" action="index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=4">
 
  <table id="table_trasporto">
    <tbody>
      <tr>
        <th colspan="3">Mezzo di consegna</th> 
      </tr><td valign="top" nowrap>
    <div align="left">
	<input type="hidden" name="mv_todo" value="submit">
    <input type="hidden" name="mv_userdb_save" value="1">
    <input type="hidden" name="mv_nextpage" value="3">
    <input type="hidden" name="mv_successpage" value="3">
    <input type="hidden" name="mv_failpage" value="checkout3">
    <input type="hidden" name="mv_order_profile" value="checkout2_profile">
    <input type="hidden" name="mv_set_destinazionediversa" value="<%response.write(mv_set_destinazionediversa)%>">
    <input type="hidden" name="email_copy" value="<%response.write(email_copy)%>">
    <input type="hidden" name="tot_ship" value="<%response.write(totship)%>">
    <input type="hidden" name="tot_paga" value="<%response.write(totpaga)%>">
<input type="radio"  name="mv_shipmode" value="CORRIERE"  onClick="refreshcons();" <%if mv_shipmode="CORRIERE" then response.write("checked=checked") end if%>>Spedizione tramite CORRIERE<br>
<input type="radio"  name="mv_shipmode" value="NEGOZIO1"  onClick="refreshcons();" <%if mv_shipmode="NEGOZIO1" then response.write("checked=checked") end if%>>Ritiro presso negozio Airasca<br>

</div></td>
		<td>&nbsp;</td>
		<td width="300" valign="top"><div align="right">
		<table border="0" cellspacing="0" cellpadding="3">
		<tr style="background-color: #DDDDDD">
			<td><b>Costo del Trasporto</b></td>
			<td>&nbsp;</td>
		</tr>
		<tr style="background-color: #FFFFFF">
			<td><font color="#888888">Spedizione tramite CORRIERE<br>
			N. <b><%response.write(totele)%></b> Colli</font></td>
			<td class="checkout_price">&euro;<%response.write(formatnumber(totship+totpaga,2))%></td>
		</tr>
		<td colspan="2">
		<div id="messaggiospese"></div>
		Scegliendo la <b>spedizione tramite Corriere</b><br>il costo del trasporto verra' calcolato<br>in base al peso degli articoli ordinati.<br>
		<br><br>La soluzione <b>ritira presso il negozio </b> <br>
		è la soluzione più conveniente.<br>
		Ti permette di evitare i costi di trasporto e  pagare alla consegna.
		</td>
		</table>
		</div>
		</td>
      </tr>
    </tbody>
  </table>
 
 
  <table id="table_pagamento">
    <tbody>
      <tr>
        <th colspan="2">Tipo di pagamento</th>
      </tr>
      <tr>	   
        <td>
<script> 
function refreshcons2()
{
document.getElementById('messaggiospese').innerHTML = 'Ricalcolo Spese in corso...'; 
document.mv_shipmode.mv_nextpage.value = '3';
//document.mv_shipmode.submit();
} 
</script>
		
		
		<table>
		<tr>
			<td><input type="radio" name="fax_order" onClick="refreshcons2();" value="CD" <%if fax_order="CD" then response.write("checked") else response.write("curvalue=BO") end if%> ></td>
			<td><div align="left">Online con carta di credito (+2% fee)</div></td>
		</tr>
		</table>
		
		<table>
		<tr>
			<td><input type="radio" name="fax_order" onClick="refreshcons2();" value="CT" <%if fax_order="CT" then response.write("checked") else response.write("curvalue=BO") end if%> ></td>
			<td><div align="left">Contrassegno al corriere esclusivamente in contanti</div></td>
		</tr>
		</table>
		
		<table>
		<tr>
			<td><input type="radio" name="fax_order" onClick="refreshcons2();" value="BO" <%if fax_order="BO" then response.write("checked") else response.write("curvalue=BO") end if%> ></td>
			<td><div align="left">Bonifico bancario anticipato</div></td>
		</tr>
		</table>
		
		<table>
		<tr>
			<td><input type="radio" name="fax_order" onClick="refreshcons2();" value="AB" <%if fax_order="AB" then response.write("checked") else response.write("curvalue=BO") end if%> ></td>
			<td><div align="left">Pagamento concordato precedentemente</div></td>
		</tr>
		</table>

		</td>
		<td width="300">Scegliendo il <b>pagamento in contrassegno</b><br> 
		il costo verr&aacute; aggiunto al trasporto.
		</td>
      </tr>
    </tbody>
  </table>
 
  <table id="table_pagamento" style="display:none">
    <tbody>
	  <tr>
        <th colspan="2">Evasione Ordine</th>
      </tr>
	  <tr>
        <td><input type="radio" name="evasione" onClick="refreshcons2();" value="Evasione totale" <%if evasione="Evasione immediata" then response.write("checked=""checked""") end if%>></td>
        <td>Richiedo evasione immediata appena tutta la merce e' disponibile</td>
      </tr>
	  <tr>
        <td><input type="radio" name="evasione" onClick="refreshcons2();" value="Evasione parziale" <%if evasione="Richiede contatto" then response.write("checked=""checked""") end if%>></td>
        <td>Richiedo evasione parziale della merce</td>
      </tr>
    </tbody>
  </table>
		<br>
		              

<br>
  <table id="table_checkoutfinale">
    <tbody>
      <tr>
        <th colspan="2">Situazione Carrello	 di <%response.write(arlogin(0) & " - " & date())%> </th>
      </tr>
      	  
            <tr>
        <td><b>Totale ordine <font color="#888888">(IVA &euro;<%response.write(formatnumber(((totprezzo+totship+totpaga)-(totprezzo+totship+totpaga)/1.2),2))%>):</font></b></td>
        <td class="checkout_price">&euro;<%response.write(formatnumber(totprezzo+totship+totpaga,2))%></td>
      </tr>
    </tbody>
  </table>
<br>
 
 
<div align="center">
  <table id="table_pagamento">
    <tbody>
	  <tr>
        <th colspan="2">Condizioni Generali di Vendita</th>
      </tr>
	  <tr>
        <td><input type="checkbox" name="condvendita"  onclick="javascript:attiva_disattiva();"> Ho letto e accetto le <b><a href="condizioni-generali-di-vendita-Next-enduser.pdf" target="_blank">condizioni generali di vendita</b></a> Work line computer.
		</td>
      </tr>
    </tbody>
  </table>
<br><br>
 
Per continuare &eacute; necessario accettare le <b>condizioni di vendita </b>
.
<br><br>
<input type="button" name="mv_action" value="Indietro &laquo;" onclick="window.location = 'index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=2'">
<input type="submit" name="invia" value="Continua &raquo;" disabled="disabled" onclick="this.disabled=true; document.mv_shipmode.mv_nextpage.value = '4'; document.mv_shipmode.submit();">
 
</div>
</form>
<!-- CONTENT END -->
 
<%
end if
if selebasket=4 then
%>
<img src="images/tit-basket4.gif" alt="carrello" width="792" height="60" border="0" usemap="#carrello">            
<script> 
function mostraMessaggio(oform) {
    var o = document.getElementById ('messaggio');
    o.style.display = '';
    o.style.visible = 'visible';
}
</script>

<%
	mv_set_destinazionediversa=request.form("mv_set_destinazionediversa")
	email_copy=request.form("email_copy")
	mv_shipmode=trim("" & request.form("mv_shipmode"))
	fax_order=trim("" & request.form("fax_order"))
	evasione=request.form("evasione")
	tot_ship=csng("0" & request.form("tot_ship"))
	tot_paga=csng("0" & request.form("tot_paga"))	
	response.write("--" & mv_set_destinazionediversa & "--" )
	errorbsk=0
	sql="SELECT IDUtente, utente, ricarico, livello, email, confermato, fintesta, fintesta1, fintesta2, findirizzo, fcap, fcitta, fprovincia, fiva, fcf, sintesta, sintesta1, sintesta2, sindirizzo, scap, scitta,sprovincia,telefono,cellulare,fax,email2 FROM webutenti WHERE (utente = '"& arlogin(0) &"')"
	rs.open sql,conn
	if not rs.EOF then
		fintesta=trim("" & rs("fintesta"))
		fintesta1=trim("" & rs("fintesta1"))
		fintesta2=trim("" & rs("fintesta2"))
		findirizzo=trim("" & rs("findirizzo"))
		fcap=trim("" & rs("fcap"))
		fcitta=trim("" & rs("fcitta"))
		fprovincia=trim("" & rs("fprovincia"))
		fiva=trim("" & rs("fiva"))
		fcf=trim("" & rs("fcf"))
		sintesta=trim("" & rs("sintesta"))
		sintesta1=trim("" & rs("sintesta1"))
		sintesta2=trim("" & rs("sintesta2"))
		sindirizzo=trim("" & rs("sindirizzo"))
		scap=trim("" & rs("scap"))
		scitta=trim("" & rs("scitta"))
		sprovincia=trim("" & rs("sprovincia"))
		telefono=trim("" & rs("telefono"))
		cellulare=trim("" & rs("cellulare"))
		fax=trim("" & rs("fax"))
		email2=trim("" & rs("email2"))
	else 
		errorbsk=1
	end if
	rs.close
	if mv_set_destinazionediversa="" then
		sintesta=fintesta
		sintesta1=fintesta1
		sintesta2=fintesta2
		sindirizzo=findirizzo
		scap=fcap
		scitta=fcitta
		sprovincia=fprovincia	
	end if
	
	if errorbsk=0 then
	
%> 

<!-- CONTENT BEGIN -->

<form name="checkout4_form" method="post" action="index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=5">
	<input type="hidden" name="mv_todo" value="submit">
    <input type="hidden" name="mv_userdb_save" value="1">
    <input type="hidden" name="mv_nextpage" value="4">
    <input type="hidden" name="mv_set_destinazionediversa" value="<%response.write(mv_set_destinazionediversa)%>">
    <input type="hidden" name="email_copy" value="<%response.write(email_copy)%>">
    <input type="hidden" name="tot_ship" value="<%response.write(tot_ship)%>">
    <input type="hidden" name="tot_paga" value="<%response.write(tot__paga)%>">
    <input type="hidden" name="mv_shipmode" value="<%response.write(mv_shipmode)%>">
    <input type="hidden" name="fax_order" value="<%response.write(fax_order)%>">
    <input type="hidden" name="evasione" value="<%response.write(evasione)%>">

  <table border="0" width="100%" id="table1" cellspacing="0" cellpadding="0">
	<tr>
		<td colspan="2">
		<table border="0" id="basket_conffatturazione" style="border: 3px solid #CCCCCC" width="100%">
      <tr>
        <th colspan="4">Ordine :</th>
      </tr>
       <tr bgcolor="#ECEBE6">
        <td >Spedizione :</td>
        <td><%if mv_shipmode="CORRIERE" then response.write("Tramite Corriere") else response.write("Ritiro presso negozio") end if %></td>
        <td >Pagamento :</td>
        <td>
        <%
        Select Case fax_order
		case "CD" 
			response.write("Carta di Credito")
		case "CT" 
			response.write("Contanti")
		case "BO" 
			response.write("Bonifico Bancario")
		case "AB" 
			response.write("Pagamento concordato")
        end select
        %>
        </td>
      </tr>
  </table>
  </td>
	</tr>
	<tr>
		<td valign="top" width="50%">
  <table border="0" id="basket_conffatturazione" style="border: 3px solid #CCCCCC" width="100%">
      <tr>
        <th>Fatturare a:</th>
      </tr>
       <tr bgcolor="#ECEBE6">
        <td><%response.write(fintesta)%></td>

      </tr>       
      <tr bgcolor="#ECEBE6">
        <td><%response.write(fintesta1 & " " & fintest2 )%></td>
      </tr>      
      <tr bgcolor="#ECEBE6">
        <td><%response.write(findirizzo)%></td>
      </tr>
      <tr bgcolor="#ECEBE6">
        <td><%response.write(findirizzo2)%></td>
      </tr>      
      <tr bgcolor="#ECEBE6">
        <td ><%response.write(fcap & "-" & fcitta & " (" & fprovincia &")")%></td>
      </tr>
      <tr bgcolor="#ECEBE6">
        <td >C.Fis/PIVA : <%response.write(fcf & "/" & fiva )%></td>
      </tr>

  </table>
		</td>
		<td valign="top" width="50%">
  <table border="0" id="basket_conffatturazione" style="border: 3px solid #CCCCCC" width="100%">
      <tr>
        <th>Consegnare a:</th>
      </tr>
       <tr bgcolor="#ECEBE6">
        <td><%response.write(sintesta)%></td>

      </tr>       
      <tr bgcolor="#ECEBE6">
        <td><%response.write(sintesta1 & " " & fintest2 )%></td>
      </tr>      
      <tr bgcolor="#ECEBE6">
        <td><%response.write(sindirizzo)%></td>
      </tr>
      <tr bgcolor="#ECEBE6">
        <td><%response.write(sindirizzo2)%></td>
      </tr>
      <tr bgcolor="#ECEBE6">
        <td ><%response.write(scap & "-" & scitta & " (" & sprovincia &")")%></td>
      </tr>


  </table>		
  </td>
	</tr>
	<tr>
		<td colspan="2">
		<table border="0" id="basket_conffatturazione" style="border: 3px solid #CCCCCC" width="100%">
      <tr>
        <th colspan="5">Lista elementi</th>
      </tr>
       <tr bgcolor="#CCCCCC">
        <td><b>Codice</b></td>
        <td><b>Descrizione</b></td>
        <td ><b>Q.tà</b></td>
        <td><b>prezzo</b></td>
        <td><b>totale</b></td>
      </tr>    
<%
xtotmerce=0
for xxtt=0 to ubound(arbkcodice)
xtotmerce=xtotmerce + csng("0" & arbkprezzo(xxtt))*cint("0" & arbkqta(xxtt))
%>

       <tr bgcolor="#ECEBE6">
        <td ><%response.write(arbkcodice(xxtt))%></td>
        <td><%response.write(arbkdesc(xxtt))%></td>
        <td ><%response.write(cint("0" & arbkqta(xxtt)))%></td>
        <td align="right">&euro;<%response.write(formatnumber(csng("0" & arbkprezzo(xxtt)),2))%></td>
        <td align="right">&euro;<%response.write(formatnumber(xtotmerce))%></td>
      </tr>
<%next%> 
       <tr>
        <td ></td>
        <td colspan="3">Spese spedizione e pagamento</td>

        <td align="right">&euro;<%response.write(formatnumber(tot_ship+tot_paga))%></td>
      </tr>
       <tr>
        <td ></td>
        <td colspan="3"><b>Totale</b></td>

        <td align="right"><b>&euro;<%response.write(formatnumber(xtotmerce+tot_ship+tot_paga))%></b></td>
      </tr>      
  </table>
  </td>
	</tr>	
</table>
     	<p class="notes">Note particolari:<br>
        <textarea name="gift_note" rows="4" cols="60"></textarea></p>
        <p class="notes">
<b class="flashing">- Comunicazione importante ai DEALER -</b>
Si avvisa la Spett.le clientela che per eventuali Vostri errori in fase d'ordine 
la Work line computer si riserva, in caso di accettazione del reso, di addebitare all'azienda interessata un importo pari a 50&euro; iva inclusa per le spese di gestione.
<u>N.b. le spese di trasporto sono a carico del cliente.</u>
</p>
        <div id="messaggio" style="display:none">
            <h2 align="center">Attendere per pagamento con carta di credito...</h2>
        </div>
        <p class="notes"><b>NB:</b> Premendo "Invia ordine" si confermer&aacute; l'ordine in corso di definizione
        e nel caso di pagamento con carta di credito si verr&aacute; 
		reindirizzati sul sito Banca per perfezionare il pagamento.</p>
        <input type="button" name="mv_action" value="Indietro &laquo;" onclick="window.location = 'index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&selebasket=3'">
        <input type="submit" name="invia" value="Invia ordine &raquo;" onclick="this.disabled=true; document.checkout4_form.mv_nextpage.value = '5'; mostraMessaggio(this.form); this.form.submit();">
</form>
<%
end if

end if
if selebasket=5 then
%>
<img src="images/tit-basket4.gif" alt="carrello" width="792" height="60" border="0" usemap="#carrello">   
<%
idutente=arlogin(5)
email=arlogin(2)
ricarico=arlogin(3)

	mv_set_destinazionediversa=request.form("mv_set_destinazionediversa")
	email_copy=request.form("email_copy")
	mv_shipmode=trim("" & request.form("mv_shipmode"))
	fax_order=trim("" & request.form("fax_order"))
	evasione=request.form("evasione")
	tot_ship=csng("0" & request.form("tot_ship"))
	tot_paga=csng("0" & request.form("tot_paga"))
	gift_note=trim("" & request.form("gift_note"))
	errorbsk=0
	sql="SELECT IDUtente, utente, ricarico, livello, email, confermato, fintesta, fintesta1, fintesta2, findirizzo, fcap, fcitta, fprovincia, fiva, fcf, sintesta, sintesta1, sintesta2, sindirizzo, scap, scitta,sprovincia,telefono,cellulare,fax,email2 FROM webutenti WHERE (utente = '"& arlogin(0) &"')"
	rs.open sql,conn
	if not rs.EOF then
		fintesta=trim("" & rs("fintesta"))
		fintesta1=trim("" & rs("fintesta1"))
		fintesta2=trim("" & rs("fintesta2"))
		findirizzo=trim("" & rs("findirizzo"))
		fcap=trim("" & rs("fcap"))
		fcitta=trim("" & rs("fcitta"))
		fprovincia=trim("" & rs("fprovincia"))
		fiva=trim("" & rs("fiva"))
		fcf=trim("" & rs("fcf"))
		sintesta=trim("" & rs("sintesta"))
		sintesta1=trim("" & rs("sintesta1"))
		sintesta2=trim("" & rs("sintesta2"))
		sindirizzo=trim("" & rs("sindirizzo"))
		scap=trim("" & rs("scap"))
		scitta=trim("" & rs("scitta"))
		sprovincia=trim("" & rs("sprovincia"))
		telefono=trim("" & rs("telefono"))
		cellulare=trim("" & rs("cellulare"))
		fax=trim("" & rs("fax"))
		email2=trim("" & rs("email2"))
	else 
		errorbsk=1
	end if
	rs.close
	if mv_set_destinazionediversa="" then
		sintesta=fintesta
		sintesta1=fintesta1
		sintesta2=fintesta2
		sindirizzo=findirizzo
		scap=fcap
		scitta=fcitta
		sprovincia=fprovincia	
	end if
	if errorbsk=0 then
	
	
	sql="INSERT INTO webordini (Idutente, ordataordine, oremail, orricarico, orfintesta, orfintesta1, orfintesta2, orfindirizzo, orfcap, orfcitta, orfprovincia, orfiva, orfcf, orsintesta, orsintesta1, orsintesta2, orsindirizzo, orscap, orscitta, orsprovincia, ortelefono, orcellulare, orfax, oremail2, ornote, shipmode, tipopaga, evasione, IDAz ) "
	sql=sql & "VALUES (" & clng("0" & idutente) & ",'" & DateForSQL(date()) & "','" & replace(email , "'", "''") & "','" & replace(ricarico , "'", "''") & "','" & replace(fintesta, "'", "''") & "','" & replace(fintesta1, "'", "''") & "','" & replace(fintesta2, "'", "''") & "','" & replace(findirizzo, "'", "''")
	sql=sql & "','" & replace(fcap, "'", "''") & "','" & replace(fcitta, "'", "''") & "','" & replace(fprovincia, "'", "''") & "','" & replace(fiva, "'", "''") & "','" & replace(fcf, "'", "''")
	sql=sql & "','" & replace(sintesta, "'", "''") & "','" & replace(sintesta1, "'", "''") & "','" & replace(sintesta2, "'", "''") & "','" & replace(sindirizzo, "'", "''")
	sql=sql & "','" & replace(scap, "'", "''") & "','" & replace(scitta, "'", "''") & "','" & replace(sprovincia, "'", "''") & "','" & replace(telefono, "'", "''") & "','" & replace(cellulare, "'", "''") & "','" & replace(fax, "'", "''") & "','" & replace(email2, "'", "''") & "','" & replace(gift_note, "'", "''") & "','" & replace(mv_shipmode, "'", "''") & "','" & replace(fax_order, "'", "''") & "','" & replace(evasione, "'", "''") & "'," & IDAz & " );"
	rs.open sql,conn
	Mmax=0
	sql="SELECT MAX(IdOrdine) AS Mmax FROM webordini"
	rs.open sql,conn
	if not rs.EOF then
		Mmax=clng("0" & rs("Mmax"))
	end if
	rs.close
	for xxtt=0 to ubound(arbkcodice)
		sql="INSERT INTO webordinidet (IDordine, orcodice, ordesc, orbrand, orqta, orprezzo,IDAz ) "
		sql=sql & "VALUES (" & Mmax & ",'" & replace(arbkcodice(xxtt), "'", "''") & "','" & replace(arbkdesc(xxtt), "'", "''") & "','" & replace(arbkbrand(xxtt), "'", "''") & "'," & cint("0" & arbkqta(xxtt)) & "," & replace(csng("0" & replace(arbkprezzo(xxtt),"""","")),",",".") & "," & IDAz & " );"
		rs.open sql,conn
	next
	if tot_ship+tot_paga>0 then
		sql="INSERT INTO webordinidet (IDordine, orcodice, ordesc, orbrand, orqta, orprezzo,IDAz ) "
		sql=sql & "VALUES (" & Mmax & ",'','Spese spedizione e pagamento','',1," & replace(csng("0" & replace(tot_ship+tot_paga,"""","")),",",".") & "," & IDAz & " );"
		rs.open sql,conn
	end if
	response.cookies("www.workline.it")("bkcodice")=""
	response.cookies("www.workline.it")("bkqta")=""
	response.cookies("www.workline.it")("bkdesc")=""
	response.cookies("www.workline.it")("bkprezzo")=""
	response.cookies("www.workline.it")("bkbrand")=""
	arbkcodice=split("","(*/*)")
	arbkdesc=split("","(*/*)")
	arbkprezzo=split("","(*/*)")
	arbkqta=split("","(*/*)")
	arbkbrand=split("","(*/*)")

	end if
%>
<table border="0" id="basket_conffatturazione" style="border: 3px solid #CCCCCC" width="100%">
      <tr>
        <th colspan="3">Esito Ordine</th>
      </tr>
       <tr bgcolor="#ECEBE6">
        <td >Numero Ordine : <%response.write(Mmax)%></td>
        <td>Data Immissione : <%response.write(Date())%></td>
        <td ><b>Eseguito con successo</b></td>
      </tr>
      </tr>
       <tr bgcolor="#ECEBE6">
        <td colspan="3" align="center" ><b>Attendere comunicazioni</b></td>
      </tr>      
</table>


<%
end if
%>
</td>

