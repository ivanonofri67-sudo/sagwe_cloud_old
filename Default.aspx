<%@ Page Title="Home Page" Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>



<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <link href="Scripts/UI/jquery-ui.css" rel="stylesheet" />
    <link href="Scripts/UI/jquery-ui.theme.css" rel="stylesheet" />
    <script src="Scripts/jquery-1.10.2.js"></script>
    <script src="Scripts/UI/jquery-ui.js"></script>
    <script src="Scripts/UI/jquery.ui.datepicker-it.js"></script>
<script type="text/javascript" >
    var tabsel = "";
    var tabselM = "";
    var tabsel2 = "";
    var tabselM2 = "";
    var tabsel3 = "";
    var tabselM3 = "";
    var tabsel4 = "";
    var tabselM4 = "";
    var tabselBIG = "";
    var tabselMBIG = "";
    var dialogoggetto = null;
    var dialogmouse_x = 0;
    var dialogmouse_y = 0;
    var dialogele_x = 0;
    var dialogele_y = 0;
    var DGcondostrutturaSel = 0;
    var DGcondocatastaliSel = 0;
    var DGrisorseSel = 0;
    var DGfondiSel = 0;
    var DGassicuraSel = 0;
    var DGincarichiSel = 0;
    var DGunitaSel = 0;
    var DGsaldounitaSel = 0;
    var DGmovimentigestioneSel = 0;
    var DGmovimentipersonaleSel = 0;
    var DGmovimentiversaSel = 0;
    var DGmovimentigiroSel = 0;
    var DGsoggettiSel = 0;
    var DGfornitoriSel = 0;

    $(document).ready(function () {
        TBMcondostruttura_refresh();
        TBMDGcondocatastali_refresh();
        TBMDGrisorse_refresh();
        TBMDGfondi_refresh();
        TBMDGassicura_refresh();
        TBMDGincarichi_refresh();
        TBMDGunita_refresh();
        TPMmovimentigestione_refresh();
        TPMmovimentipersonali_refresh();
        TPMversamentirate_refresh();
        TPMgiroconti_refresh();
        TPMriepiconsuntivo_refresh();
        TPMriepirendiconto_refresh();
        $("#<%= DPcondoeserciini.ClientID %>").datepicker();
        $("#<%= DPcondoesercifin.ClientID %>").datepicker();
        $("#<%= DPcondodatacosti.ClientID %>").datepicker();

        $("#dialog").hide();
        
        inizializzaMov();
        $('#or' + DGcondostrutturaSel).addClass('gridaavsel');
        $('#2or' + DGcondocatastaliSel).addClass('gridaavsel');
        $('#3or' + DGrisorseSel).addClass('gridaavsel');
        $('#4or' + DGfondiSel).addClass('gridaavsel');
        $('#5or' + DGassicuraSel).addClass('gridaavsel');
        $('#6or' + DGincarichiSel).addClass('gridaavsel');
        $('#7or' + DGunitaSel).addClass('gridaavsel');
        $('#8or' + DGsaldounitaSel).addClass('gridaavsel');

        $('#10or' + DGmovimentigestioneSel).addClass('gridaavsel');
        $('#11or' + DGmovimentipersonaleSel).addClass('gridaavsel');
        $('#12or' + DGmovimentiversaSel).addClass('gridaavsel');
        $('#13or' + DGmovimentigiroSel).addClass('gridaavsel');
        $('#15or' + DGsoggettiSel).addClass('gridaavsel');
        $('#16or' + DGfornitoriSel).addClass('gridaavsel');
        

    });
    function TBMdatigenerali_get(idunita)
    {

        $("#<%= HIidunita.ClientID %>").val(idunita);
        //alert($('#test').val());
        $('#TBMdatigenerali').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMdatigenerali.aspx', 'IDunita=' + idunita, function (data) { $('#TBMdatigenerali').html(data); });
        $('#TBMsaldiunita').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMsaldiunita.aspx', 'IDunita=' + idunita + '&vDPcondoeserciiniBK=' + $("#<%= HIvDPcondoeserciiniBK.ClientID %>").val() + '&vDPcondoesercifinBK=' + $("#<%= HIvDPcondoesercifinBK.ClientID %>").val() + '&idcondominio=' + $("#<%= HIidcondominio.ClientID %>").val(), function (data) { $('#TBMsaldiunita').html(data); });


        
        
    }
    function TABdiv_change(obj, objM)
    {
        $(tabsel).removeClass('TABdivsel');
        $(tabselM).css('display', 'none');
        tabsel = $(obj);
        tabselM = $(objM);
        $(tabsel).addClass('TABdivsel');
        $(tabselM).css('display', 'block');
    }
    function TABdiv2_change(obj, objM) {
        $(tabsel2).removeClass('TABdivsel');
        $(tabselM2).css('display', 'none');
        tabsel2 = $(obj);
        tabselM2 = $(objM);
        $(tabsel2).addClass('TABdivsel');
        $(tabselM2).css('display', 'block');
    }
    function TABdiv3_change(obj, objM) {
        $(tabsel3).removeClass('TABdivsel');
        $(tabselM3).css('display', 'none');
        tabsel3 = $(obj);
        tabselM3 = $(objM);
        $(tabsel3).addClass('TABdivsel');
        $(tabselM3).css('display', 'block');
    }
    function TABdiv4_change(obj, objM) {
        $(tabsel4).removeClass('TABdivsel');
        $(tabselM4).css('display', 'none');
        tabsel4 = $(obj);
        tabselM4 = $(objM);
        $(tabsel4).addClass('TABdivsel');
        $(tabselM4).css('display', 'block');
    }
    function TABdivBIG_change(obj, objM) {
        $(tabselBIG).removeClass('TABdivselBIG');
        $(tabselMBIG).css('display', 'none');
        tabselBIG = $(obj);
        tabselMBIG = $(objM);
        $(tabselBIG).addClass('TABdivselBIG');
        $(tabselMBIG).css('display', 'block');
    }
    function Divoscure(bol) 
    {
        if (bol)
        {
            $("#DivOscure").css("display", "block");
        } else {
            $("#DivOscure").css("display", "none");
        }

    }

    function dialogbox_open(titolo, locat, win, hei, funesc1) {
        Divoscure(true);
        
        //alert(locat);
        
        $('#dialog').dialog({
            width: win,
            height: hei,
            title: titolo,
            close: function (event, ui)
            {
                //alert("HIreturnClient :" + $("#HIreturnClient").val());
                //DGunitaSel = parseInt("0" + $("#HIreturnClient").val());
                if (parseInt("0" + $("#HIreturnClient").val()) != 0) { DGunitaSel = parseInt("0" + $("#HIreturnClient").val()); }
                
                $("#<%= HIreturnCB.ClientID %>").val($("#Ifbasedialog").contents().find("#HIreturnCB").val());


                if (funesc1 == "TBMcondostruttura_refresh()") { TBMcondostruttura_refresh(); };
                if (funesc1 == "TBMDGcondocatastali_refresh()") { TBMDGcondocatastali_refresh(); };
                if (funesc1 == "TBMDGrisorse_refresh()") { TBMDGrisorse_refresh(); };
                if (funesc1 == "TBMDGfondi_refresh()") { TBMDGfondi_refresh(); };
                if (funesc1 == "TBMDGassicura_refresh()") { TBMDGassicura_refresh(); };
                if (funesc1 == "TBMDGincarichi_refresh()") { TBMDGincarichi_refresh(); };
                if (funesc1 == "TBMDGunita_refresh()") { TBMDGunita_refresh(); };
                if (funesc1 == "TBMdatigenerali_get()") { TBMdatigenerali_get(DGunitaSel); };
                if (funesc1 == "TPMmovimentigestione_refresh()") { TPMmovimentigestione_refresh(); TPMriepiconsuntivo_refresh(); TPMriepirendiconto_refresh();};
                if (funesc1 == "TPMmovimentipersonali_refresh()") { TPMmovimentipersonali_refresh(); TPMriepiconsuntivo_refresh(); TPMriepirendiconto_refresh(); };
                if (funesc1 == "TPMversamentirate_refresh()") { TPMversamentirate_refresh(); TPMriepiconsuntivo_refresh(); TPMriepirendiconto_refresh(); };
                if (funesc1 == "TPMgiroconti_refresh()") { TPMgiroconti_refresh(); TPMriepiconsuntivo_refresh(); TPMriepirendiconto_refresh(); };
                
                
                
                Ifbasedialog.location.href = "IFnull.html";
                Divoscure(false);
                },
            open: function (event, ui) { Ifbasedialog.location.href = locat }
        });
        //window.open("opzioni.aspx", "componi", "width=400,height=400,resizable=1");
        //modelesswin("opzioni.aspx", 400, 400)

        //$.get('opzioni.aspx', 'IDc=1', function (data) { $('#divbasedialog').html(data); });
        //Ifbasedialog.location.href = 'opzioni.aspx'

    }
    function dialog_confirm(btnID)
    {
        if (btnID == 'BTesechiudi_ok') { titolo = "Chiudi Esercizio"; $("#dialog-confirm").html("Confermi chiusura esercizio attuale ?"); };
        if (btnID == 'BTeseapri_ok') { titolo = "Riapri Esercizio"; $("#dialog-confirm").html("Confermi riapertura esercizio attuale ?"); };
        if (btnID == 'BTcondoesercinew_ok') { titolo = "Genera esercizio successivo"; $("#dialog-confirm").html("Confermi generazione esercizio successivo ?"); };
        $("#dialog-confirm").dialog({
            resizable: false,
            height: 140,
            modal: true,
            title: titolo,
            buttons: {
                Ok: function () {
                    $(this).dialog("close");
                    if (btnID == 'BTesechiudi_ok') { <%= ClientScript.GetPostBackEventReference(BTesechiudi_ok, string.Empty) %>}
                    if (btnID == 'BTeseapri_ok') { <%= ClientScript.GetPostBackEventReference(BTeseapri_ok, string.Empty) %> }
                    if (btnID == 'BTcondoesercinew_ok') { <%= ClientScript.GetPostBackEventReference(BTcondoesercinew_ok, string.Empty) %> }
                    
                },
                Cancel: function () {
                    $(this).dialog("close");
                    
                }
            }
        });
    }
    function IFcondoedi_DB()
    {
        var onblurtxt = "IFcondoedit.aspx?idcondominio=<%= idcondominio %>";
        onblurtxt += "&condonome=" + $("#<%= TXcondonome.ClientID %>").val();
        onblurtxt += "&condoindi=" + $("#<%= TXcondoindi.ClientID %>").val();
        onblurtxt += "&condocap=" + $("#<%= TXcondocap.ClientID %>").val();
        onblurtxt += "&condocitta=" + $("#<%= TXcondocitta.ClientID %>").val();
        onblurtxt += "&condoprov=" + $("#<%= TXcondoprov.ClientID %>").val();
        onblurtxt += "&condocf=" + $("#<%= TXcondocf.ClientID %>").val();
        onblurtxt += "&IDtipocondo=" + $("#<%= CBcondotipo.ClientID %>").val();
        onblurtxt += "&condoposiINPS=" + $("#<%= TXcondoposiINPS.ClientID %>").val();
        onblurtxt += "&condoposiINAIL=" + $("#<%= TXcondoposiINAIL.ClientID %>").val();
        onblurtxt += "&condodatacostitu=" + $("#<%= DPcondodatacosti.ClientID %>").val();
        onblurtxt += "&condoluogoass1=" + $("#<%= TXcondoluogoass1.ClientID %>").val();
        onblurtxt += "&condoluogoass2=" + $("#<%= TXcondoluogoass2.ClientID %>").val();
        onblurtxt += "&condoemail=" + $("#<%= TXcondoemail.ClientID %>").val();
        onblurtxt += "&condomappa=" + $("#<%= TXcondomappa.ClientID %>").val();
        onblurtxt += "&condostusetescl=" + $("#<%= CHcondostusetescl.ClientID %>").prop('checked');
        onblurtxt += "&condostusetspcon=" + $("#<%= CHcondostusetspcon.ClientID %>").prop('checked');
        onblurtxt += "&condonote=" + $("#<%= TXcondonote.ClientID %>").val();
        $("#test").val(onblurtxt);
        $("#DivOscure").css("display", "block");
        IFcontrol.location.href = onblurtxt
    }
    function IFcondoesedesc_DB()
    {
        var onblurtxt = "IFcondoesedesc.aspx?idcondominio=<%= idesercizio %>";
        onblurtxt += "&esedescri=" + $("#<%= TXcondonome.ClientID %>").val();
        onblurtxt += "&esedataape=" + $("#<%= DPcondoeserciini.ClientID %>").val();
        onblurtxt += "&esedatachiu=" + $("#<%= DPcondoesercifin.ClientID %>").val();
        onblurtxt += "&esechiu=<%= esechiu %>";
        onblurtxt += "&idcondominio=<%= idcondominio %>";

        $("#test").val(onblurtxt);
        //$("#DivOscure").css("display", "block");
        IFcontrol.location.href = onblurtxt
    }
    function BTcondostru_click(ope)
    {
        if (ope == "BTcondostruaddpala")
        {
            dialogbox_open('Gestione Struttura Condominio', 'IFcondostrutturaedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idcondominiosub=0&idcondostruttura=0&condostrucodpala=&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 300, 'TBMcondostruttura_refresh()');
        }
        if (ope == "BTcondostruaddsub")
        {
            var vidcondominiosub = $('#<%= HIIDcondostrutturasub.ClientID %>').val();
            if (vidcondominiosub == 0) { vidcondominiosub = DGcondostrutturaSel; }
            dialogbox_open('Gestione Struttura Condominio', 'IFcondostrutturaedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idcondominiosub=' + vidcondominiosub + '&idcondostruttura=0&condostrucodpala=' + $('#<%= HIcondostrucodpala.ClientID %>').val() + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 300, 'TBMcondostruttura_refresh()');
        }
        if (ope == "BTcondostruedit")
        {
            dialogbox_open('Gestione Struttura Condominio', 'IFcondostrutturaedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idcondominiosub=' + $('#<%= HIIDcondostrutturasub.ClientID %>').val() + '&idcondostruttura=' + DGcondostrutturaSel + '&condostrucodpala=' + $('#<%= HIcondostrucodpala.ClientID %>').val() + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 300, 'TBMcondostruttura_refresh()');
        }
    }
    function DGcondostruttura_click(IDcondostrutturasub, condostrucodpala)
    {
        $('#<%= HIIDcondostrutturasub.ClientID %>').val(IDcondostrutturasub);
        $('#<%= HIcondostrucodpala.ClientID %>').val(condostrucodpala);

        
    }
    function TBMcondostruttura_refresh()
    {
        $('#TBMcondostrutturasub1').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMcondostruttura.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val(), function (data) { $('#TBMcondostrutturasub1').html(data); });
        
    }
    function BTcondocata_click(ope)
    {
        if (ope == "BTcondocatastiadd")
        {
            dialogbox_open('Gestione dati catastali Condominio', 'IFcondocatastoedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&iddaticatasto=0&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 500, 'TBMDGcondocatastali_refresh()');
        }

        if (ope == "BTcondocatastiedit")
        {
            dialogbox_open('Gestione dati catastali Condominio', 'IFcondocatastoedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&iddaticatasto=' + DGcondocatastaliSel + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 500, 'TBMDGcondocatastali_refresh()');
        }
    }

    function TBMDGcondocatastali_refresh()
    {
        $('#TBMDGcondocatastali').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMDGcondocatastali.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val(), function (data) { $('#TBMDGcondocatastali').html(data); });
        
    }
    function BTrisorse_click(ope)
    {
        if (ope == "BTrisorseadd")
        {
            dialogbox_open('Gestione risorse condominio', 'IFcodorisorsa.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idrisorsa=0&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 500, 'TBMDGrisorse_refresh()');
        }

        if (ope == "BTrisorseedit")
        {
            dialogbox_open('Gestione risorse condominio', 'IFcodorisorsa.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idrisorsa=' + DGrisorseSel + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 500, 'TBMDGrisorse_refresh()');
        }
    }
    function TBMDGrisorse_refresh()
    {
        $('#TBMDGrisorse').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMDGrisorse.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val(), function (data) { $('#TBMDGrisorse').html(data); });
        
    }
    function BTfondi_click(ope)
    {
        if (ope == "BTfondiadd")
        {
            dialogbox_open('Gestione fondi condominio', 'IFcondofondi.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idfondi=0&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 300, 'TBMDGfondi_refresh()');
        }

        if (ope == "BTfondiedit")
        {
            dialogbox_open('Gestione fondi condominio', 'IFcondofondi.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idfondi=' + DGfondiSel + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 500, 300, 'TBMDGfondi_refresh()');
        }
    }
    function TBMDGfondi_refresh()
    {
        $('#TBMDGfondi').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMDGfondi.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val(), function (data) { $('#TBMDGfondi').html(data); });
        
    }
    function BTassicura_click(ope)
    {
        if (ope == "BTassicuraadd")
        {
            dialogbox_open('Gestione Polizze Assicurative', 'IFcondopolizza.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idpolizzaass=0&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 700, 650, 'TBMDGassicura_refresh()');
        }

        if (ope == "BTassicuraedit")
        {
            dialogbox_open('Gestione Polizze Assicurative', 'IFcondopolizza.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idpolizzaass=' + DGassicuraSel + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 700, 650, 'TBMDGassicura_refresh()');
        }
    }
    function TBMDGassicura_refresh()
    {
        $('#TBMDGassicura').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMDGassicura.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val(), function (data) { $('#TBMDGassicura').html(data); });
        
    }
    function BTincarichi_click(ope)
    {
        if (ope == "BTincarichiadd")
        {
            dialogbox_open('Gestione incarichi condominio', 'IFcondoincarichi.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idincarichi=0&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 700, 650, 'TBMDGincarichi_refresh()');
        }

        if (ope == "BTincarichiedit")
        {
            dialogbox_open('Gestione incarichi condominio', 'IFcondoincarichi.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idincarichi=' + DGincarichiSel + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 700, 650, 'TBMDGincarichi_refresh()');
        }
    }
    function TBMDGincarichi_refresh()
    {
        $('#TBMDGincarichi').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMDGincarichia.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val(), function (data) { $('#TBMDGincarichi').html(data); });
        
    }    
    function BTunita_click(ope)
    {
        if (ope == "BTunitaadd")
        {
            dialogbox_open('Gestione Unità Immobiliare', 'IFcondounitaedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idunita=0&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 550, 550, 'TBMDGunita_refresh()');
        }

        if (ope == "BTunitaedit")
        {
            dialogbox_open('Gestione Unità Immobiliare', 'IFcondounitaedit.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idunita=' + DGunitaSel + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 550, 550, 'TBMDGunita_refresh()');
        }
        if (ope == "BTunitaaddsoggetto")
        {
            dialogbox_open('Subentro soggetto in unità immobiliare', 'IFcondounitaaddsoggetto.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idunita=' + DGunitaSel + '&unita=' + $('#HILBdescriunita').val() + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 700, 650, 'TBMdatigenerali_get()');
        }
        
    }
    function TBMDGunita_refresh()
    {
        $('#TBMDGunita').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTBMDGunita.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDGunitaSel=' + DGunitaSel, function (data) { $('#TBMDGunita').html(data); });
    }    
    function BTmovimentigestione_click(ope)
    {
        if (ope == "BTmovimentigestioneADD")
        {
            dialogbox_open('Gestione movimenti gestione', 'IFcondomovimentigestione.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=0&movigruppo=G&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMmovimentigestione_refresh()');
        }

        if (ope == "BTmovimentigestioneEdit")
        {
            dialogbox_open('Gestione movimenti gestione', 'IFcondomovimentigestione.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=' + DGmovimentigestioneSel + '&movigruppo=G&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMmovimentigestione_refresh()');
        }

        
    }       
    function TPMmovimentigestione_refresh()
    {
        $('#TPMmovimentigestione').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTPMmovimentigestione.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDGmovimentigestioneSel=' + DGmovimentigestioneSel, function (data) { $('#TPMmovimentigestione').html(data); });
    }        
    function BTmovimentipersonale_click(ope)
    {
        if (ope == "BTmovimentipersonaleADD")
        {
            dialogbox_open('Gestione movimenti personali', 'IFcondomovimentigestione.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=0&movigruppo=P&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMmovimentipersonali_refresh()');
        }

        if (ope == "BTmovimentipersonaleEdit")
        {
            dialogbox_open('Gestione movimenti personali', 'IFcondomovimentigestione.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=' + DGmovimentipersonaleSel + '&movigruppo=P&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMmovimentipersonali_refresh()');
        }

        
    }       
    function TPMmovimentipersonali_refresh()
    {
        $('#TPMmovimentipersonali').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTPMmovimentipersonali.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDGmovimentipersonaleSel=' + DGmovimentipersonaleSel, function (data) { $('#TPMmovimentipersonali').html(data); });
    }   
    function BTmovimentiversa_click(ope)
    {
        if (ope == "BTmovimentiversaAdd")
        {
            dialogbox_open('Gestione versamenti', 'IFcondomovimentigestione2.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=0&movigruppo=V&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMversamentirate_refresh()');
        }

        if (ope == "BTmovimentiversaEdit")
        {
            dialogbox_open('Gestione versamenti', 'IFcondomovimentigestione2.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=' + DGmovimentiversaSel + '&movigruppo=V&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMversamentirate_refresh()');
        }

        
    }       
    function TPMversamentirate_refresh()
    {
        $('#TPMversamentirate').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTPMversamentirate.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDGmovimentiversaSel=' + DGmovimentiversaSel, function (data) { $('#TPMversamentirate').html(data); });
    }   
    function BTmovimentigiro_click(ope)
    {
        if (ope == "BTmovimentigiroAdd")
        {
            dialogbox_open('Gestione giroconti', 'IFcondomovimentigestione3.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=0&movigruppo=I&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMgiroconti_refresh()');
        }

        if (ope == "BTmovimentigiroEdit")
        {
            dialogbox_open('Gestione giroconti', 'IFcondomovimentigestione3.aspx?idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&idmovimenti=' + DGmovimentigiroSel + '&movigruppo=I&condominio=' + $('#<%= HIcondominio.ClientID %>').val(), 600, 600, 'TPMgiroconti_refresh()');
        }

        
    }       
    function TPMgiroconti_refresh()
    {
        $('#TPMgiroconti').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTPMgiroconti.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDGmovimentigiroSel=' + DGmovimentigiroSel, function (data) { $('#TPMgiroconti').html(data); });
    }    


    function TPMriepiconsuntivo_refresh()
    {
        $('#TPMriepiconsuntivo').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTPMriepiconsuntivo.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDPcondoeserciiniBK=' + $('#<%= HIvDPcondoeserciiniBK.ClientID %>').val() + '&vDPcondoesercifinBK=' + $('#<%= HIvDPcondoesercifinBK.ClientID %>').val() , function (data) { $('#TPMriepiconsuntivo').html(data); });
    }   
    function TPMriepirendiconto_refresh()
    {
        $('#TPMriepirendiconto').html("<div align='center' style='vertical-align: middle; width: 100%; height: 100%; position: absolute'><img src='image/loading-x.gif' alt='Attendi'/></div>")
        $.get('AjaxTPMriepirendiconto.aspx', 'idcondominio=' + $('#<%= HIidcondominio.ClientID %>').val() + '&vDPcondoeserciiniBK=' + $('#<%= HIvDPcondoeserciiniBK.ClientID %>').val() + '&vDPcondoesercifinBK=' + $('#<%= HIvDPcondoesercifinBK.ClientID %>').val() + '&condominio=' + $('#<%= HIcondominio.ClientID %>').val() + '&TXcondocf=' + $('#<%= TXcondocf.ClientID %>').val() + '&TXcondoindi=' + $('#<%= TXcondoindi.ClientID %>').val() + '&TXcondocap=' + $('#<%= TXcondocap.ClientID %>').val() + '&TXcondocitta=' + $('#<%= TXcondocitta.ClientID %>').val() + '&TXcondoprov=' + $('#<%= TXcondoprov.ClientID %>').val(), function (data) { $('#TPMriepirendiconto').html(data); });
    }   
    


    
    function condo_nosel()
    {
        $("#TBcondomaster1").css("display", "none");
        $("#TBMDGunita").css("display", "none");
        $("#TBMDGunita2").css("display", "none");
        $("#TBMmovimentimaster").css("display", "none");
        $("#TBMriepiloghimaster").css("display", "none");

    };


    function TBMcondominio_click(txtlink) {
        idcondominio = parseInt(txtlink.substring(0, 5));
        idesercizio = parseInt(txtlink.substring(5, 10));
        condominio = txtlink.substring(10);
        
        //$('#HFidcondominio').val(idcondominio);
        //$('#HFidesercizio').val(idesercizio);
        //$('#HFcondominio').val(condominio);
        //document.forms[0].submit();
        //var l = location.href;
        IFcontrol.location.href = 'control.aspx?idcondominio=' + idcondominio + '&idesercizio=' + idesercizio + '&condominio=' + condominio + '&pagereload=' + location.href.substr(location.href.lastIndexOf("/") + 1).split(/[?#]/)[0];
        
        //location.href = location.href.substr(location.href.lastIndexOf("/") + 1).split(/[?#]/)[0] 
    };
</script>


    <div class="jumbotron">

        <div style="position:relative; width: 100%; height:100%;">
            <div id="TBMcondominio" class="TABdivbaseBIG">
                <div style="position:absolute; width: 50%; height:100%; border-width: 1px; border-color: #FFFFFF; border-style: solid">
                    <div style="border: 1px solid #808080; position:absolute; top:1px; width: 100%; height:490px; padding-left: 10px; padding-top: 5px;">
                    <asp:Repeater ID="TVcondominio" runat="server" > 
                        <ItemTemplate>
                            <div class="<%# DataBinder.Eval(Container.DataItem, "Classe")%>" onclick="TBMcondominio_click('<%# DataBinder.Eval(Container.DataItem, "Ticker")%>');"><%# DataBinder.Eval(Container.DataItem, "Name")%></div>
                        </ItemTemplate>
                    </asp:Repeater>
                    </div>
                    <div id="BTnewcondo" OnClick="Divoscure(true); dialogbox_open('Crea nuovo Condominio','IFcondonewcondo.aspx',500,150, '');" runat="server" style="left: 5px; top: 495px; width: 300px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Crea nuovo condominio con annesso nuovo esercizio</div>

                </div>


                <div id="TBcondomaster1" style="position:absolute; right:0px; width: 50%; height:100%; border-width: 1px; border-color: #FFFFFF; border-style: solid; text-align: left;">
                  <div id="TBMcondogenerale" class="TABdivbase">
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 5px">Tipo</div>
                    <div style="position:absolute;left: 80px; top: 5px"><asp:DropDownList ID="CBcondotipo" runat="server" DataTextField="VALresti" DataValueField="IDresti" BackColor="#CCCCCC" Width="140px" CssClass="CBbase"></asp:DropDownList></div>
                    <div OnClick="Divoscure(true); dialogbox_open('Crea nuo','IFcondonewcondo.aspx',500,200, '');" style="position:absolute; left: 225px; top: 5px; background-color: #C0C0C0;cursor: pointer; background-image: url('image/add.gif'); background-repeat: no-repeat; border-radius: 2px; border: 1px solid #808080; width: 20px; height: 20px"></div>
                    <div style="position:absolute; left: 260px; top: 5px">Cod.Fisc.</div>
                    <div style="position:absolute;left: 320px; top: 5px"><asp:TextBox ID="TXcondocf" runat="server" Text=""  MaxLength="16" Width="120px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 25px">Intestazione</div>
                    <div style="position:absolute;left: 80px; top: 25px"><asp:TextBox ID="TXcondonome" runat="server" Text=""  MaxLength="100" Width="360px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 45px">Indirizzo</div>
                    <div style="position:absolute;left: 80px; top: 45px"><asp:TextBox ID="TXcondoindi" runat="server" Text=""  MaxLength="100" Width="360px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 65px">C.A.P.</div>
                    <div style="position:absolute;left: 80px; top: 65px"><asp:TextBox ID="TXcondocap" runat="server" Text=""  MaxLength="5" Width="40px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 130px; top: 65px">Città</div>
                    <div style="position:absolute;left: 170px; top: 65px"><asp:TextBox ID="TXcondocitta" runat="server" Text=""  MaxLength="100" Width="220px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 390px; top: 65px">Pr.</div>
                    <div style="position:absolute;left: 420px; top: 65px"><asp:TextBox ID="TXcondoprov" runat="server" Text=""  MaxLength="2" Width="20px" CssClass="textbox"></asp:TextBox></div>
                    <div style="border-style: solid; border-width: 1px; position:absolute; left: 10px; top: 100px; width: 430px; height: 120px;">
                        <div style="position:absolute; padding-left: 10px; left: 0px; top: 10px">Descrizione</div>
                        <div style="position:absolute;left: 85px; top: 10px"><asp:TextBox ID="TXcondoesedesc" runat="server" Text=""  MaxLength="100" Width="200px" CssClass="textbox"></asp:TextBox></div>
                        <div id="LBDPcondoeserciini2" style="position:absolute; padding-left: 10px; left: 0px; top: 40px; color: #FF0000; font-weight: bold; display: none;" runat="server">Data Apertura</div>
                        <div id="LBDPcondoeserciini" style="position:absolute; padding-left: 10px; left: 0px; top: 40px" runat="server">Data Apertura</div>
                        <div style="position:absolute;left: 85px; top: 40px">
                            <asp:HiddenField ID="HiDPcondoeserciini" runat="server" />
                            <asp:TextBox id="DPcondoeserciini" runat="server" Text="" MaxLength="10" Width="70px" CssClass="textbox" AutoPostBack="True"></asp:TextBox></div>
                        <div id="LBDPcondoesercifin2" style="position:absolute; padding-left: 10px; left: 0px; top: 60px; color: #FF0000; font-weight: bold; display: none;" runat="server">Data Chiusura</div>
                        <div id="LBDPcondoesercifin" style="position:absolute; padding-left: 10px; left: 0px; top: 60px" runat="server">Data Chiusura</div>
                        <div style="position:absolute;left: 85px; top: 60px"><asp:TextBox id="DPcondoesercifin" runat="server" Text="" MaxLength="10" Width="70px" CssClass="textbox"></asp:TextBox></div>
                        <div style="position:absolute; left: 180px; top: 40px">
                            <input id="BTesechiudi" type="button" runat="server" value="Chiudi Esercizio attuale" class="BTbase" onclick="dialog_confirm('BTesechiudi_ok');" /><asp:Button ID="BTesechiudi_ok" runat="server" Text="OK" style="display:none" onclick="BTesechiudi_Click" />
                            <input id="BTeseapri" type="button" runat="server" value="Riapri esercizio" class="BTbase" onclick="dialog_confirm('BTeseapri_ok');" /><asp:Button ID="BTeseapri_ok" runat="server" Text="OK" style="display:none" onclick="BTeseapri_Click" />

                        </div>
                        
                        <div style="position:absolute; left: 320px; top: 10px"><img src="image/lucc.gif" /></div>
                        <div id="LBesechiuno" style="border: 1px solid #808080; position: absolute; left: 370px; top:20px; font-size: 12px; font-weight: bold; height: 15px; line-height: 15px; background-color: #00FF00;" runat="server">Aperto</div>           
                        <div id="LBesechiusi" style="border: 1px solid #808080; position: absolute; left: 370px; top:20px; font-size: 12px; font-weight: bold; height: 15px; line-height: 15px; background-color: #FF0000; color: #FFFFFF;" runat="server">Chiuso</div>                                  
                        <div style="position:absolute; left: 260px; top: 75px">
                            <input id="BTcondoesercinew" type="button" runat="server" value="Genera esercizio successivo" class="BTbase" onclick="dialog_confirm('BTcondoesercinew_ok');" /><asp:Button ID="BTcondoesercinew_ok" runat="server" Text="OK" style="display:none" onclick="BTcondoesercinew_Click" />
                        </div>

                    </div>
                    
                    <div style="position:absolute; padding-left: 10px; left: 20px; top: 90px; background-color: #FFFFFF; padding-right: 10px;">Esercizio</div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 225px">Note :</div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 245px;">
                        <asp:TextBox ID="TXcondonote" runat="server" Width="430px" TextMode="MultiLine" Height="200px" Wrap="False"></asp:TextBox></div>
                  
                  </div>

                     
                  <div id="TBMcondostruttura" class="TABdivbase" >
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 5px; font-weight: bold;">Palazzine/Gruppi</div>
                    <div id="TBMcondostrutturasub1">
                        <div id="BTcondostruaddpala" OnClick="Divoscure(true); BTcondostru_click('BTcondostruaddpala');" runat="server" style="left: 5px; top: 230px; width: 130px; " class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi palazzina</div>
                        <div id="BTcondostruaddsub" OnClick="Divoscure(true); BTcondostru_click('BTcondostruaddsub');" runat="server" style="left: 145px; top: 230px; width: 130px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi subalterno</div>
                        <div id="BTcondostruedit" OnClick="Divoscure(true); BTcondostru_click('BTcondostruedit');" runat="server" style="left: 285px; top: 230px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                        <div id="BTcondostrudel" runat="server" style="left: 365px; top: 230px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 255px; font-weight: bold;">Dati Catastali</div>
                    <div id="TBMDGcondocatastali">
                        <div id="BTcondocatastiadd" OnClick="Divoscure(true); BTcondocata_click('BTcondocatastiadd');" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                        <div id="BTcondocatastiedit" OnClick="Divoscure(true); BTcondocata_click('BTcondocatastiedit');" runat="server" style="left: 85px; top: 465px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                        <div id="BTcondocatastidel" runat="server" style="left: 165px; top: 465px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Elimina</div>
                  </div>
                  </div>
                  <div id="TBMcondorisorse" class="TABdivbase" >
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 5px; font-weight: bold;">Risorse</div>
                    <div id="TBMDGrisorse">

                        <div id="BTrisorseadd" OnClick="Divoscure(true); BTrisorse_click('BTrisorseadd');" runat="server" style="left: 5px; top: 230px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                        <div id="BTrisorseedit" OnClick="Divoscure(true); BTrisorse_click('BTrisorseedit');" runat="server" style="left: 80px; top: 230px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                        <div id="BTrisorsedel" runat="server" style="left: 155px; top: 230px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                        <div id="BTrisorseestra" runat="server" style="left: 230px; top: 230px; width: 100px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/estratto.gif" /></div>Estratto conto</div>
                    </div>

                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 255px; font-weight: bold;">Fondi</div>
                    <div id="TBMDGfondi">

                        <div id="BTfondiadd" OnClick="Divoscure(true); BTfondi_click('BTfondiadd');" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                        <div id="BTfondiedit" OnClick="Divoscure(true); BTfondi_click('BTfondiedit');" runat="server" style="left: 80px; top: 465px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                        <div id="BTfondidel" runat="server" style="left: 155px; top: 465px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                        <div id="BTfondiestra" runat="server" style="left: 230px; top: 465px; width: 100px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/estratto.gif" /></div>Estratto conto</div>
                    </div>
                  </div>
                  <div id="TBMcondoaltro" class="TABdivbase" >
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 5px">Posizione INPS</div>
                    <div style="position:absolute;left: 100px; top: 5px"><asp:TextBox ID="TXcondoposiINPS" runat="server" Text=""  MaxLength="50" Width="340px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 25px">Posizione INAIL</div>
                    <div style="position:absolute;left: 100px; top: 25px"><asp:TextBox ID="TXcondoposiINAIL" runat="server" Text=""  MaxLength="50" Width="340px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 45px">Data Costituzione</div>
                    <div style="position:absolute;left: 100px; top: 45px"><asp:TextBox id="DPcondodatacosti" runat="server" Text="" MaxLength="10" Width="70px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 65px">Luogo assemblee 1°conv.</div>
                    <div style="position:absolute;left: 140px; top: 65px"><asp:TextBox ID="TXcondoluogoass1" runat="server" Text=""  MaxLength="50" Width="300px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 85px">Luogo assemblee 2°conv.</div>
                    <div style="position:absolute;left: 140px; top: 85px"><asp:TextBox ID="TXcondoluogoass2" runat="server" Text=""  MaxLength="50" Width="300px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 105px">Email</div>
                    <div style="position:absolute;left: 80px; top: 105px"><asp:TextBox ID="TXcondoemail" runat="server" Text=""  MaxLength="50" Width="360px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 125px">Mappa</div>
                    <div style="position:absolute;left: 80px; top: 125px"><asp:TextBox ID="TXcondomappa" runat="server" Text=""  MaxLength="50" Width="360px" CssClass="textbox"></asp:TextBox></div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 145px">Studi di settore</div>
                    <div style="position:absolute;left: 100px; top: 145px"><asp:CheckBox ID="CHcondostusetescl" runat="server" /></div>
                    <div style="position:absolute;left: 115px; top: 145px">Escludere condominio</div>
                    <div style="position:absolute;left: 230px; top: 145px"><asp:CheckBox ID="CHcondostusetspcon" runat="server" /></div>
                    <div style="position:absolute;left: 245px; top: 145px">Amm.Spazi comuni</div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 175px; font-weight: bold;">Assicurazioni</div>
                    <div id="TBMDGassicura">

                        <div id="BTassicuraadd" onclick="Divoscure(true); BTassicura_click('BTassicuraadd');" runat="server" style="left: 5px; top: 300px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                        <div id="BTassicuraedit" onclick="Divoscure(true); BTassicura_click('BTassicuraedit');" runat="server" style="left: 80px; top: 300px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                        <div id="BTassicuradel" runat="server" style="left: 155px; top: 300px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>
                    <div style="position:absolute; padding-left: 10px; left: 0px; top: 335px; font-weight: bold;">Incarichi</div>
                    <div id="TBMDGincarichi">

                    <div id="BTincarichiadd" onclick="Divoscure(true); BTincarichi_click('BTincarichiadd');" runat="server" style="left: 5px; top: 460px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                    <div id="BTincarichiedit" onclick="Divoscure(true); BTincarichi_click('BTincarichiedit');" runat="server" style="left: 80px; top: 460px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                    <div id="BTincarichidel" runat="server" style="left: 155px; top: 460px; width: 70px; display: none;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>
                  </div>

                  <div id="TBcondogenerale" class="TABdiv TABdivsel" onclick="TABdiv_change($(this), $('#TBMcondogenerale'));">Generali</div>
                  <div id="TBcondostruttura" class="TABdiv" onclick="TABdiv_change($(this), $('#TBMcondostruttura'));">Struttura</div>
                  <div id="TBcondorisorse" class="TABdiv" onclick="TABdiv_change($(this), $('#TBMcondorisorse'));" style="width: 100px">Risorse e fondi</div>
                  <div id="TBcondoaltro" class="TABdiv" onclick="TABdiv_change($(this), $('#TBMcondoaltro'));">Varie</div>
                  <div style="clear:both;"></div>
                </div>
                <div style="clear:both;"></div>
            </div> 
            
            
              




            <div id="TBMunita" class="TABdivbaseBIG">
                <div id="TBMDGunita">

                <div id="BTunitaadd" onclick="Divoscure(true); BTunita_click('BTunitaadd');" runat="server" style="left: 5px; top: 495px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                <div id="BTunitadel" runat="server" style="left: 85px; top: 495px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                </div>
                <div id="TBMDGunita2" style="position:absolute; right:0px; width: 49%; height:100%; border-width: 1px; border-color: #FFFFFF; border-style: solid; text-align: left; ">
                    <div id="TBMdatigenerali" class="TABdivbase">
                        
                    </div>
                    <div id="TBMsaldiunita" class="TABdivbase">

                    </div>
                
                    <div id="TBdatigenerali" class="TABdiv TABdivsel" onclick="TABdiv2_change($(this), $('#TBMdatigenerali'));" >Dati Generali</div>
                    <div id="TBsaldiunita" class="TABdiv" onclick="TABdiv2_change($(this), $('#TBMsaldiunita'));">Saldi</div>

                </div>
            </div>



            <div id="TBMmovimenti" class="TABdivbaseBIG">
                <div id="TBMmovimentimaster" style="position:absolute; right:0px; width: 100%; height:100%; border-width: 1px; border-color: #FFFFFF; border-style: solid; text-align: left;">
                    <div id="TPMmovimentigestione" class="TABdivbase" style="width: 100%">

                    <div id="BTmovimentigestioneADD" onclick="Divoscure(true); BTmovimentigestione_click('BTmovimentigestioneADD');"  runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                    <div id="BTmovimentigestioneEdit" onclick="Divoscure(true); BTmovimentigestione_click('BTmovimentigestioneEdit');"  runat="server" style="left: 80px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                    <div id="BTmovimentigestioneDel" runat="server" style="left: 155px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>
                    
                    

                    <div id="TPMmovimentipersonali" class="TABdivbase" style="width: 100%">

                    <div id="BTmovimentipersonaleADD" onclick="Divoscure(true); BTmovimentipersonale_click('BTmovimentipersonaleADD');" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                    <div id="BTmovimentipersonaleEdit" onclick="Divoscure(true); BTmovimentipersonale_click('BTmovimentipersonaleEdit');" runat="server" style="left: 80px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                    <div id="BTmovimentipersonaleDel" runat="server" style="left: 155px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>



                    <div id="TPMversamentirate" class="TABdivbase" style="width: 100%">

                    <div id="BTmovimentiversaAdd" onclick="Divoscure(true); BTmovimentiversa_click('BTmovimentiversaAdd');" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                    <div id="BTmovimentiversaEdit" onclick="Divoscure(true); BTmovimentiversa_click('BTmovimentiversaEdit');" runat="server" style="left: 80px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                    <div id="BTmovimentiversaDel" runat="server" style="left: 155px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>



                    <div id="TPMgiroconti" class="TABdivbase" style="width: 100%">

                    <div id="BTmovimentigiroAdd" onclick="Divoscure(true); BTmovimentigiro_click('BTmovimentigiroAdd');" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                    <div id="BTmovimentigiroEdit" onclick="Divoscure(true); BTmovimentigiro_click('BTmovimentigiroEdit');" runat="server" style="left: 80px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                    <div id="BTmovimentigiroDel" runat="server" style="left: 155px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>
                    </div>
                
                    <div id="TPmovimentigestione" class="TABdiv TABdivsel" onclick="TABdiv3_change($(this), $('#TPMmovimentigestione'));" style="width: 150px">Movimenti di gestione</div>
                    <div id="TPmovimentipersonali" class="TABdiv" onclick="TABdiv3_change($(this), $('#TPMmovimentipersonali'));" style="width: 150px">Movimenti personali</div>
                    <div id="TPversamentirate" class="TABdiv" onclick="TABdiv3_change($(this), $('#TPMversamentirate'));" style="width: 150px">Versamenti rate</div>
                    <div id="TPgiroconti" class="TABdiv" onclick="TABdiv3_change($(this), $('#TPMgiroconti'));" style="width: 150px">Giroconti</div>

                </div>
            </div>

            <div id="TBMriepiloghi" class="TABdivbaseBIG">
                <div id="TBMriepiloghimaster" style="position:absolute; right:0px; width: 100%; height:100%; border-width: 1px; border-color: #FFFFFF; border-style: solid; text-align: left;">
                   <div id="TPMriepiconsuntivo" class="TABdivbase" style="width: 100%">

                        <div id="BTPDFconsuntivo" runat="server" style="left: 5px; top: 465px; width: 170px;" class="BTimage"><div style="position: absolute;"><img src="image/pdficona.gif" /></div>Crea PDF consuntivo</div>

                    </div>

                    <div id="TPMriepirendiconto" class="TABdivbase" style="width: 100%">

                        <div id="BTPDFrendi" runat="server" style="left: 5px; top: 465px; width: 170px;" class="BTimage"><div style="position: absolute;"><img src="image/pdficona.gif" /></div>Crea PDF consuntivo</div>

                    </div>
                    
                    <div id="TPriepiconsuntivo" class="TABdiv TABdivsel" onclick="TABdiv4_change($(this), $('#TPMriepiconsuntivo'));" >Consuntivo</div>
                    <div id="TPriepirendiconto" class="TABdiv" onclick="TABdiv4_change($(this), $('#TPMriepirendiconto'));" >Rendiconto</div>
                </div>
            </div>

            <div id="TBMsoggetti" class="TABdivbaseBIG">
                <div style="position:absolute; width: 700px; height:460px; top:2px; border-width: 1px; border-color: #808080; border-style: solid; overflow: auto;">
                <div style="position:absolute; left: 0px; top: 0px; width:695px;">
                    <asp:Repeater runat="server" ID="DGsoggetti" OnItemDataBound="DGsoggetti_Bound">
                    <HeaderTemplate>
                        <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-color: #999999">
                        <tr style="line-height: 11px; background-image: url('image/sfotastih20.gif'); background-repeat: repeat-x">
                            <td style="text-align: center; ">Soggetto</td>
                            <td style="text-align: center; width: 100px">Telefono</td>
                            <td style="text-align: center; width: 250px">Relazione Unità</td>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr id="15or<%# DataBinder.Eval(Container.DataItem, "idsoggetti")%>" class="gridaav" style="cursor: pointer; " onclick="$('#15or' + DGsoggettiSel).removeClass('gridaavsel'); DGsoggettiSel=<%# DataBinder.Eval(Container.DataItem, "idsoggetti")%>; $('#15or' + DGsoggettiSel).addClass('gridaavsel');">
                            <td ><asp:Label id="LbDGsoggetti1" Text='' Runat="server"/></td>
                            <td ><asp:Label id="LbDGsoggetti2" Text='' Runat="server"/></td>
                            <td ><asp:Label id="LbDGsoggetti3" Text='' Runat="server"/></td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </table>
                    </FooterTemplate>
                    </asp:Repeater>
                </div>
                </div>
                <div id="BTsoggettiAdd" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                <div id="BTsoggettiEdit" runat="server" style="left: 80px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                <div id="BTsoggettiDel" runat="server" style="left: 155px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>

            </div>

            <div id="TBMfornitori" class="TABdivbaseBIG">
                <div style="position:absolute; width: 700px; height:460px; top:2px; border-width: 1px; border-color: #808080; border-style: solid; overflow: auto;">
                <div style="position:absolute; left: 0px; top: 0px; width:695px;">
                    <asp:Repeater runat="server" ID="DGfornitori" OnItemDataBound="DGfornitori_Bound">
                    <HeaderTemplate>
                        <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-color: #999999">
                        <tr style="line-height: 11px; background-image: url('image/sfotastih20.gif'); background-repeat: repeat-x">
                            <td style="text-align: center; ">Ragione sociale</td>
                            <td style="text-align: center; width: 100px">Telefono</td>
                            <td style="text-align: center; width: 250px">Tipo attività base</td>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr id="16or<%# DataBinder.Eval(Container.DataItem, "idforni")%>" class="gridaav" style="cursor: pointer; " onclick="$('#16or' + DGfornitoriSel).removeClass('gridaavsel'); DGfornitoriSel=<%# DataBinder.Eval(Container.DataItem, "idforni")%>; $('#16or' + DGfornitoriSel).addClass('gridaavsel');">
                            <td ><asp:Label id="LbDGfornitori1" Text='' Runat="server"/></td>
                            <td ><asp:Label id="LbDGfornitori2" Text='' Runat="server"/></td>
                            <td ><asp:Label id="LbDGfornitori3" Text='' Runat="server"/></td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </table>
                    </FooterTemplate>
                    </asp:Repeater>
                </div>
                </div>
                <div id="BTfornitoriAdd" runat="server" style="left: 5px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/add.gif" /></div>Aggiungi</div>
                <div id="BTfornitoriEdit" runat="server" style="left: 80px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/edit.gif" /></div>Modifica</div>
                <div id="BTfornitoriDel" runat="server" style="left: 155px; top: 465px; width: 70px;" class="BTimage"><div style="position: absolute;"><img src="image/del.gif" /></div>Elimina</div>

            </div>

            <div id="TBcondominio" class="TABdivBIG TABdivselBIG" onclick="TABdivBIG_change($(this), $('#TBMcondominio'));"><img src="image/condominio.gif" />Condominio</div>
            <div id="TBunita" class="TABdivBIG" onclick="TABdivBIG_change($(this), $('#TBMunita'));"><img src="image/unita.gif" />Unità</div>
            <div id="TBmovimenti" class="TABdivBIG" onclick="TABdivBIG_change($(this), $('#TBMmovimenti'));"><img src="image/movimenti.gif" />Movimenti</div>
            <div id="TBriepiloghi" class="TABdivBIG" onclick="TABdivBIG_change($(this), $('#TBMriepiloghi'));"><img src="image/riepiloghi.gif" />Riepiloghi</div>
            <div id="TBsoggetti" class="TABdivBIG" onclick="TABdivBIG_change($(this), $('#TBMsoggetti'));"><img src="image/soggetti.gif" />Soggetti</div>
            <div id="TBfornitori" class="TABdivBIG" onclick="TABdivBIG_change($(this), $('#TBMfornitori'));"><img src="image/forni.gif" />Fornitori</div>
            <div id="divsetup" class="icosetup" onclick="dialogbox_open('Configurazione','opzioni.aspx',850,500);" runat="server"></div>
            <div id="divsetupute" class="icosetup" onclick="dialogbox_open('Configurazione','opzioniute.aspx',500,400);" runat="server"></div>
            
            <div id="LBcondominio" style="position: absolute; left: 750px;  font-size: 16px; color: #0000FF; font-weight: bold; height:20px; line-height: 20px;" runat="server">condominio</div>                

            <div id="LBesechiunotitolo" style="border: 1px solid #808080; position: absolute; left: 750px; top:30px; font-size:12px; font-weight: bold; height: 15px; line-height: 15px; background-color: #00FF00;" runat="server">Aperto</div>           
            <div id="LBesechiusititolo" style="border: 1px solid #808080; position: absolute; left: 750px; top:30px; font-size:12px; font-weight: bold; height: 15px; line-height: 15px; background-color: #FF0000; color: #FFFFFF;" runat="server">Chiuso</div>           
            <div id="LBesercititolo" style="position: absolute; left:795px; top:30px; font-size: 12px; color: #0000FF; font-weight: bold; height: 15px; line-height: 15px;" runat="server">esercizio</div>                
            
         
            
            
            
            
            
            
        </div>
    </div>

    <div id="DivOscure" style="background-color: #C0C0C0;-ms-filter:'progid:DXImageTransform.Microsoft.Alpha(Opacity=50)';filter: alpha(opacity=50); opacity: 0.5; position:absolute; top:0px; left:0px; width: 100%; height:100%; display:none;"></div>

    <div id="dialog" title="Basic dialog" >
          <div id="divbasedialog" style="width: 100%; height: 100%;">
            <iframe id="Ifbasedialog" name="Ifbasedialog" runat="server" width="100%" height="100%" src="IFnull.html" marginwidth="1" marginheight="1" align="top" border="1" frameborder="0" scrolling="no"></iframe>
        </div>
    </div>
    <div style="width: 400px; height: 380px; display: block;">
            <iframe id="IFcontrol" name="IFcontrol" runat="server" src="" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" ></iframe>
        </div>
    <div id="dialog-confirm" title="Empty the recycle bin?" style="display:none;">
    <p><span class="ui-icon ui-icon-alert" style="float:left; margin:0 7px 20px 0;"></span>These items will be permanently deleted and cannot be recovered. Are you sure?</p>
    </div>
    
    <input id="HIidcondominio" runat="server" type="text" />
    <input id="HIvDPcondoeserciiniBK" runat="server" type="text" />
    <input id="HIvDPcondoesercifinBK" runat="server" type="text" />
    <input id="HIcondominio" runat="server" type="text" />
    <input id="HIidunita" runat="server" type="text" />
    <input id="HIIDcondostrutturasub" runat="server" type="text" />
    <input id="HIcondostrucodpala" runat="server" type="text" />
    <input id="HIreturnCB" runat="server" type="text" style="display: none" />
    <input id="HIreturnClient" type="text" style="display: none" />
    <input id="HILBdescriunita" type="text" style="display: none" />
    



    <input id="test" type="text" value="ff"/>

    <script type="text/javascript" >
        tabsel = $('#TBcondogenerale');
        tabselM = $('#TBMcondogenerale');
        $('#TBMcondogenerale').css('display', 'block');
        tabsel2 = $('#TBdatigenerali');
        tabselM2 = $('#TBMdatigenerali');
        $('#TBMdatigenerali').css('display', 'block');
        tabsel3 = $('#TPmovimentigestione');
        tabselM3 = $('#TPMmovimentigestione');
        $('#TPMmovimentigestione').css('display', 'block');
        tabsel4 = $('#TPriepiconsuntivo');
        tabselM4 = $('#TPMriepiconsuntivo');
        $('#TPMriepiconsuntivo').css('display', 'block');
        tabselBIG = $('#TBcondominio');
        tabselMBIG = $('#TBMcondominio');
        $('#TBMcondominio').css('display', 'block');

    </script>
    </asp:Content>
