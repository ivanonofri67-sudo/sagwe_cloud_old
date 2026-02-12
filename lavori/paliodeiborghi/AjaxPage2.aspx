<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AjaxPage2.aspx.cs" Inherits="AjaxPage2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<body>
    <form id="form1" runat="server">
        
        <div style="">
            <div style="float:none;" class="buttonclass" onclick="menuborghi('mappa')">Mappa Borghi</div>
            <div class="butborghiclass butborstazioneclass" onclick="menuborghi('stazione')" ></div>
            <div class="butborghiclass butborsanroccoclass" onclick="menuborghi('sanrocco')" ></div>
            <div class="butborghiclass butbordavalclass" onclick="menuborghi('daval')" ></div>
            <div class="butborghiclass butborauroraclass" onclick="menuborghi('aurora')" ></div>
            <div class="butborghiclass butborcastelloclass" onclick="menuborghi('castello')" ></div>
            <div class="butborghiclass butborrosellaclass" onclick="menuborghi('rosella')" ></div>
            
        </div>
    </form>
</body>
</html>
