
<%if cint("0" & sag)=0 then %>
<script language=javascript>top.location='index.asp';</script>
<%end if%>
<td>
<div style="position:relative;">
          
<!-- #INCLUDE FILE="INconsoleleft.asp" -->          
<%
consoleact=clng("0" & request.querystring("consoleact"))
if consoleact=1 then %>
<!-- #INCLUDE FILE="INconsoleUte.asp" -->
<% end if 
if consoleact=2 then %>
<!-- #INCLUDE FILE="INconsoleOrd.asp" -->
<% end if
if consoleact=21 then %>
<!-- #INCLUDE FILE="INconsoleOrdsag.asp" -->
<% end if
if consoleact=3 then %>
<!-- #INCLUDE FILE="INconsoleVendi.asp" -->
<% end if
if consoleact=4 then %>
<!-- #INCLUDE FILE="INconsoleForni.asp" -->
<% end if
if consoleact=5 then %>
<!-- #INCLUDE FILE="INconsolebanca.asp" -->
<% end if
if consoleact=7 then %>
<!-- #INCLUDE FILE="INconsolemaga.asp" -->
<% end if
if consoleact=6 then %>
<!-- #INCLUDE FILE="INconsoleWeb.asp" -->
<% end if 
if consoleact=9 then %>
<!-- #INCLUDE FILE="INconsolefina.asp" -->
<% end if 
if consoleact=10 then %>
<!-- #INCLUDE FILE="INconsolerepvendi.asp" -->
<% end if 
if consoleact=11 then %>
<!-- #INCLUDE FILE="INconsolerepdaav.asp" -->
<% end if 
if consoleact=12 then %>
<!-- #INCLUDE FILE="INconsolerepfateme.asp" -->
<% end if 
if consoleact=13 then %>
<!-- #INCLUDE FILE="INconsolerepmasfor.asp" -->
<% end if 
if consoleact=14 then %>
<!-- #INCLUDE FILE="INconsolerepprinot.asp" -->
<% end if 
if consoleact=15 then %>
<!-- #INCLUDE FILE="INconsolerepbilanci.asp" -->
<% end if 
if consoleact=20 then %>
<!-- #INCLUDE FILE="INconsoleoption.asp" -->
<% end if 
if consoleact=30 then %>
<!-- #INCLUDE FILE="INconsoleoptmaster.asp" -->
<% end if 
if consoleact=8 then %>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">MENU CONSOLE</div>
</div>
<div style="position:absolute; top:60px;left:160px; width:805px;">
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:20px; left:90px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Gestione finanziarie credito a clienti</div></div>
	<div class="tasto_base" style="top:20px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=9">Gest. Finanziarie</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:20px; left:510px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Riepilogo vendite esercizio</div></div>
	<div class="tasto_base" style="top:20px; left:420px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=10">Report Vendite</a></div>
	
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:65px; left:90px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Riepilogo situazione economica clienti</div></div>
	<div class="tasto_base" style="top:65px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=11">Rep.Dare/Avere</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:65px; left:510px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Riepilogo fatture emesse verso clienti</div></div>
	<div class="tasto_base" style="top:65px; left:420px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=12">Rep.Fatt.Emesse</a></div>
	
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:110px; left:90px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Riepilogo situazione economica fornitori</div></div>
	<div class="tasto_base" style="top:110px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=13">Mastro fornit.</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:110px; left:510px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Gestione prima nota</div></div>
	<div class="tasto_base" style="top:110px; left:420px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=14">Prima Nota</a></div>
	
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:155px; left:90px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Riepilogo globale entrate / uscite</div></div>
	<div class="tasto_base" style="top:155px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=15">Bilancio</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:155px; left:510px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Archiviazione fotostatica documenti</div></div>
	<div class="tasto_base" style="top:155px; left:420px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=16">Arch.Docum.</a></div>
	
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:235px; left:90px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Configurazione parametri di base</div></div>
	<div class="tasto_base" style="top:235px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=20">Opzioni</a></div>
	<%if cint("0" & livello)=10 then %>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:235px; left:510px; width: 275px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Gestione database (Master)</div></div>
	<div class="tasto_base" style="top:235px; left:420px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="index.asp?page=console&consoleact=30">Opz.Master</a></div>
	<% end if %>
</div>
<% end if %>

		 
</div>
</td>