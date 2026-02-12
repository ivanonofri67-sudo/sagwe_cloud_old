<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDB As Integer = CLng("0" & Request.QueryString("IDB"))
        Dim IDBan As Integer = CLng("0" & Request.QueryString("IDBan"))
        Dim act As String = Request.QueryString("act")
        Dim opesel As Integer = CInt("0" & Request.QueryString("opesel"))

        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        
                
        Dim sesdataestra As Date = "01/01/1980"
        If opesel > 3 Then
            If act = "newver" Then
                divtiteditver.Attributes.Add("style", "background-color:#990000;color:#ffffff;top:0px; left:0px; width:290px; height:20px;")
            
                If IsPostBack Then
                    queryString = "SELECT Proggressivi.OrdBanc FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
                    Dim vOrdBan As Long
                    Dim vOperazione As Integer = CInt(Request.Form("vOperazione"))
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                vOrdBan = CLng("0" & reader("OrdBanc")) + 1
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("INSERT INTO Banca1 ( IDBanca, Data, Descrizione, Operazione, Dare, Avere, OrdBan, IDAz ) VALUES(@MyData1 ,@MyData2 ,@MyData3, @MyData4, @MyData5, @MyData6, @MyData7," & IDAz & ")")
                        sqlcomm.Parameters.AddWithValue("@MyData1", IDB)
                        sqlcomm.Parameters.AddWithValue("@MyData4", vOperazione)
                        sqlcomm.Parameters.AddWithValue("@MyData7", vOrdBan)
                        If opesel = 5 Or opesel = 11 Then
                            sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataope")))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXdescriope"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXdareope")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData6", Replace(Int(CSng(Request.Form("TXavereope")) * 100) / 100, ",", "."))
                        Else
                            sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataver")))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXdescriver"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXimportover")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData6", 0)
                        End If
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Dim Mmax As Long
                    queryString = "SELECT MAX(IDBanca1) AS Mmax FROM Banca1"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Mmax = CLng("0" & reader("Mmax"))
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Proggressivi SET Proggressivi.OrdBanc = @MyData1 WHERE (IDAz=" & IDAz & ")")
                        sqlcomm.Parameters.AddWithValue("@MyData1", vOrdBan)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Session("sesdataestra") = Request.Form("TXDataope")
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("banca.aspx?IDB=" & IDB & "&retIDBan=" & Mmax & "&retope=" & vOperazione & "&estra=1&scrtp=" & Request.QueryString("scrtp")), "&", "~"), "?", "|"))
                End If
                If opesel = 5 Or opesel = 11 Then
                    divtiteditver.InnerText = "Inserimento Nuova operazione "
                    TXDataope.Text = Session("sesdataestra")
                    TXdareope.Text = 0
                    TXavereope.Text = 0
                    TXdescriope.Text = ""
                Else
                    divtiteditver.InnerText = "Inserimento Nuovo Versamento "
                    TXDataver.Text = Session("sesdataestra")
                    TXimportover.Text = 0
                    TXdescriver.Text = ""
                End If

            End If
            If IDBan > 0 Then
                divtiteditver.Attributes.Add("style", "background-color:#008000;color:#ffffff;top:0px; left:0px; width:290px; height:20px;")
                If opesel = 5 Or opesel = 11 Then
                    divtiteditver.InnerText = "Modifica operazione ID:" & IDBan
                Else
                    divtiteditver.InnerText = "Modifica Versamento ID:" & IDBan
                End If
            
                If IsPostBack Then
                    queryString = "SELECT Proggressivi.OrdBanc FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
                    Dim vOrdBan As Long
                    Dim vOperazione As Integer = CInt(Request.Form("vOperazione"))
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                vOrdBan = CLng("0" & reader("OrdBanc")) + 1
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Banca1 SET Banca1.Data = @MyData2, Banca1.Dare = @MyData5, Banca1.Avere = @MyData6, Banca1.Descrizione = @MyData3, Banca1.Operazione = @MyData4, Banca1.OrdBan = @MyData7 WHERE (((Banca1.IDBanca1)=" & IDBan & ") and (IDAz=" & IDAz & "));")
                        sqlcomm.Parameters.AddWithValue("@MyData1", IDB)
                        sqlcomm.Parameters.AddWithValue("@MyData4", vOperazione)
                        sqlcomm.Parameters.AddWithValue("@MyData7", vOrdBan)
                        If opesel = 5 Or opesel = 11 Then
                            sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataope")))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXdescriope"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXdareope")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData6", Replace(Int(CSng(Request.Form("TXavereope")) * 100) / 100, ",", "."))
                        Else
                            sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataver")))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXdescriver"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXimportover")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData6", 0)
                        End If
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Proggressivi SET Proggressivi.OrdBanc = @MyData1 WHERE (IDAz=" & IDAz & ")")
                        sqlcomm.Parameters.AddWithValue("@MyData1", vOrdBan)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("banca.aspx?IDB=" & IDB & "&retIDBan=" & IDBan & "&retope=" & vOperazione & "&estra=1&scrtp=" & Request.QueryString("scrtp")), "&", "~"), "?", "|"))
                End If
                queryString = "SELECT Banca1.Data, Banca1.Descrizione, Banca1.Operazione, { fn IFNULL(Dare, 0) } AS Dare, { fn IFNULL(Avere, 0) } AS Avere FROM Banca1 WHERE (((Banca1.IDBanca1)=" & IDBan & "));"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            Dim vdataban As Date = reader("Data")
                            Dim vDare As Single = reader("Dare")
                            Dim vAvere As Single = reader("Avere")
                            Dim vdescriPag As String = reader("Descrizione")
                            sesdataestra = vdataban
                            If opesel = 5 Or opesel = 11 Then
                                TXDataope.Text = vdataban
                                TXdareope.Text = vDare
                                TXavereope.Text = vAvere
                                TXdescriope.Text = vdescriPag
                            Else
                                TXDataver.Text = vdataban
                                TXimportover.Text = vDare
                                TXdescriver.Text = vdescriPag
                            End If
                        
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
            End If
        Else
            queryString = "SELECT Data, Mark, { fn IFNULL(Estratto, 0) } AS Estratto FROM Banca2 WHERE (IDBanca2 = " & IDBan & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()

                        Himark.Value = reader("Estratto")
                        sesdataestra = reader("Data")
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
        End If
        If ("" & Session("sesdataestra")) = "" And sesdataestra <> "01/01/1980" Then
            Session("sesdataestra") = sesdataestra
        End If
        TXDataestratto.Text = Session("sesdataestra")
        
    End Sub
    
    Function DateForSQL(data As Date) As String
        DateForSQL = Year(data) & Right("00" & Month(data), 2) & Right("00" & Day(data), 2)
    End Function
</script>        

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>
<script type="text/javascript">
    IDmagaAdd = 0;

    $(function () {
        $("#<%= TXDataver.ClientID %>").datepicker();
        $("#<%= TXDataope.ClientID %>").datepicker();
        $("#<%= TXDataestratto.ClientID %>").datepicker();
        $("#<%= TXimportover.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');
        $("#<%= TXdareope.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');
        $("#<%= TXavereope.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');


        opesel = getUrlVar("opesel");
        if ((opesel > 3) || (opesel == "")) {
            $("#DVestra").css("display", "block")
            $("#DVmodestra").css("display", "block")
        } else {
            $("#DVestra").css("display", "block")
            //alert($("#Himark").val())
            if ($("#Himark").val()=="True") {
                
                $("#DVoutestra").css("display", "block")
            } else {
                $("#DVinestra").css("display", "block")
            };
        };

    });
    function onclickestra(io) {
        //alert(isDate($('#TXDataestratto').val()))
        if (isDate($('#TXDataestratto').val())) {
            parent.location.href = 'banca.aspx?IDB=' + getUrlVar("IDB") + '&retIDBan=' + getUrlVar("IDBan") + '&retope=' + getUrlVar("opesel") + '&estra=' + $('#Himark').val() + '&dateestra=' + $('#TXDataestratto').val() + '&scrtp=' + getUrlVar("scrtp")
        };
    };
    function TXimpconvalida(oj) {
        $(oj).val($(oj).val().replace('.', ','));
    };
    function isDate(txtDate)  
    {  
        var currVal = txtDate;  
        if(currVal == '')  
            return false;  
        //Declare Regex    
        var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/;   
        var dtArray = currVal.match(rxDatePattern); // is format OK?  
               
        if (dtArray == null)  
            return false;  
        //Checks for mm/dd/yyyy format.  
       
        dtDay = dtArray[1];  
        dtMonth= dtArray[3];  
        dtYear = dtArray[5]; 

        if (dtMonth < 1 || dtMonth > 12)  
            return false;  
        else if (dtDay < 1 || dtDay> 31)  
            return false;  
        else if ((dtMonth==4 || dtMonth==6 || dtMonth==9 || dtMonth==11) && dtDay ==31)  
            return false;  
        else if (dtMonth == 2)  
        {  
            var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));  
            if (dtDay> 29 || (dtDay ==29 && !isleap))  
                return false;  
        }  
        return true;  
    }; 

    function getUrlVar(param_name) {
        param_name = param_name.replace(/[\[]/, "\\\[").replace(/[\]]/, "\\\]");
        var regex = new RegExp("[\\?&]" + param_name + "=([^&#]*)");
        var rMatch = regex.exec(window.location.href);
        if (rMatch == null) {
            return "";
        } else {
            return rMatch[1];
        }
    }
</script> 
<body>
    <form id="form1" method="POST" runat="server">
    <div style="position:absolute; background-color: #FFFFFF; width: 295px; height: 175px;">
    <%If Request.QueryString("opesel") > 3 Then%>
    
        <div class="divgrigio" runat="server" id="divtiteditver" style="top:0px; left:0px; width:290px; height:20px;" ></div>
        <%If Request.QueryString("opesel") = 5 Or Request.QueryString("opesel") = 11 Then%>
        <div id="DivTXDataemope" class="DVTXimpu" style="top:22px; left:5px; width:180px;" >Data&nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDataope" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
        <div id="DivTXdareope" class="DVTXimpu" style="top:48px; left:5px; width:180px;" >Dare&nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXdareope" runat="server" Text="0"  MaxLength="12" Width="70" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXavereope" class="DVTXimpu" style="top:74px; left:5px; width:180px;" >Avere&nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXavereope" runat="server" Text="0"  MaxLength="12" Width="70" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXdescriope" class="DVTXimpu" style="top:100px; left:5px; width:285px;" >Descrizione &nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXdescriope" runat="server" Text=""  MaxLength="50" Width="210"></asp:TextBox></div></div>
        <div style="position:absolute;top:22px; left:190px;" ><asp:Button ID="Button2" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>
        <div id="div5" class="DVTXimpu" style="top:126px; left:5px; width: 285px; height: 45px;">
        	<div id="divvOperazione5" style="position:absolute; top:5px; left:0px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="5" <%= iif( Request.QueryString("opesel")="5","checked ","") %>name="vOperazione" id="vOperazione5" style="float: left; width:12px; height:12px;"/>Prelievi</div>
	        <div id="divvOperazione11" style="position:absolute; top:5px; left:95px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="11" <%= iif( request.querystring("opesel")="11","checked ","")  %>name="vOperazione" id="vOperazione11" style="float: left; width:12px; height:12px"/>Dare/Aver</div>
        </div>
        <div style="position: absolute; top:50px; left:190px;">
            <div class="tastocartella" id="TCdelope" style="width: 60px;" onclick="location.href='bancaFRedit.aspx?IDBan=0&IDB=<%= Request.QueryString("IDB") %>&act=delver&opesel=0';$(this).addClass('tastocartellasel');">cancella</div>
        </div>
        <%Else%>
        <div id="DivTXDataemPag" class="DVTXimpu" style="top:22px; left:5px; width:180px;" >Data&nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDataver" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
        <div id="DivTXimportoPag" class="DVTXimpu" style="top:48px; left:5px; width:180px;" >Importo&nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXimportover" runat="server" Text="0"  MaxLength="12" Width="70" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXdescriPag" class="DVTXimpu" style="top:74px; left:5px; width:285px;" >Descrizione &nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXdescriver" runat="server" Text=""  MaxLength="50" Width="210"></asp:TextBox></div></div>
        <div style="position:absolute;top:22px; left:190px;" ><asp:Button ID="Button1" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>
        <div id="divvOperazione" class="DVTXimpu" style="top:126px; left:5px; width: 285px; height: 45px;">
        	<div id="divvOperazione4" style="position:absolute; top:5px; left:0px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="4" <%= iif( Request.QueryString("opesel")="4","checked ","") %>name="vOperazione" id="vOperazione4" style="float: left; width:12px; height:12px;"/>Vers.Contanti</div>
	        <div id="divvOperazione9" style="position:absolute; top:5px; left:95px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="9" <%= iif( request.querystring("opesel")="9","checked ","")  %>name="vOperazione" id="vOperazione9" style="float: left; width:12px; height:12px"/>Vers.Cessioni<</div>
	        <div id="divvOperazione7" style="position:absolute; top:5px; left:190px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="7" <%= iif( request.querystring("opesel")="7","checked ","") %>name="vOperazione" id="vOperazione7" style="float: left; width:12px; height:12px"/>Incasso POS</div>
	        <div id="divvOperazione10" style="position:absolute; top:25px; left:0px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="10" <%= iif( request.querystring("opesel")="10","checked ","")  %>name="vOperazione" id="vOperazione10" style="float: left; width:12px; height:12px"/>Effetti scontati</div>
	        <div id="divvOperazione12" style="position:absolute; top:25px; left:95px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="12" <%= iif( request.querystring("opesel")="12","checked ","")  %>name="vOperazione" id="vOperazione12" style="float: left; width:12px; height:12px"/>Incass.scadenze</div>
	        <div id="divvOperazione18" style="position:absolute; top:25px; left:190px; width: 95px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="18" <%= iif( request.querystring("opesel")="18","checked ","")  %>name="vOperazione" id="vOperazione18" style="float: left; width:12px; height:12px"/>Incass.bonifici</div>
        </div>
        <div style="position: absolute; top:50px; left:190px;">
            <div class="tastocartella" id="TCdelver" style="width: 60px;" onclick="location.href='bancaFRedit.aspx?IDBan=0&IDB=<%= Request.QueryString("IDB") %>&act=delver&opesel=0';$(this).addClass('tastocartellasel');">cancella</div>
        </div>
        <% If Request.QueryString("act") <> "newver" Then%>
        <div id="divFRopera1" style="position:absolute; top:175px; left:5px; width: 285px; height: 150px;">
	        <iframe id="FRsub1" name="FRsub1" width="100%" height="100%" src="bancaFReditSub.aspx?IDBan=<%= Request.QueryString("IDBan") %>&IDB=<%= Request.QueryString("IDB") %>&frope=<%= Request.QueryString("opesel") %>&FRTipo=0" marginwidth="1" marginheight="1" align="top" frameborder="0" scrolling="si"></iframe>
        </div>
        <div id="divFRopera2" style="position:absolute; top:325px; left:5px; width: 285px; height: 150px;">
	        <iframe id="FRsub2" name="FRsub2" width="100%" height="100%" src="bancaFReditSub.aspx?IDBan=<%= Request.QueryString("IDBan") %>&IDB=<%= Request.QueryString("IDB") %>&frope=<%= Request.QueryString("opesel") %>&FRTipo=1" marginwidth="1" marginheight="1" align="top"  frameborder="0" scrolling="si"></iframe>
        </div>
        <% End If%>
        <%End If%>

    
    <%End If
        If Request.QueryString("IDB") > 0 Then
        %>
        <asp:HiddenField ID="Himark" runat="server" Value="True" />
        <div id="DVestra" style="display:none; border-style: solid; border-width: 1px; position:absolute; top:480px; left:5px; width: 285px; height: 25px; background-color: #FFCC66;">
	        Data estratto &nbsp;<asp:TextBox ID="TXDataestratto" runat="server" Text=""  MaxLength="8" Width="70"></asp:TextBox>
             <div style="position: absolute; top:0px; left:190px;">
                <div class="tastocartella" id="DVinestra" style="width: 80px; display:none;" onclick="onclickestra('in'); $(this).addClass('tastocartellasel');">IN Estratto</div>
                <div class="tastored" id="DVoutestra" style="width: 80px; display:none;" onclick="onclickestra('out'); $(this).addClass('tastocartellasel');">Out Estratto</div>
                <div class="tastocartella" id="DVmodestra" style="width: 80px; display:none;" onclick="onclickestra('in'); $(this).addClass('tastocartellasel');">Mod.data</div>
        </div>
        </div>
    <%End If%>
    </div>
    </form>

</body>
</html>
