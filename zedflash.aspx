<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDSel As Long = CLng("0" & Request.QueryString("IDSel"))
        Dim act As String = Request.QueryString("act").ToString
        Dim queryString As String = ""
        If act = "markfat" Then
            'Dim fieldname As String = Request.QueryString("fieldname").ToString
            ' Dim fieldval As String = Request.QueryString("fieldval").ToString
            Dim mark As Integer = 0
            'If fieldval = "auto" Then
            queryString = "SELECT ISNULL(Trasferito, 0) AS Trasferito FROM FatClie1 WHERE (IDFat=" & IDSel & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        If CInt(reader("Trasferito")) = 0 Then
                            mark = 1
                        Else
                            mark = 0
                        End If
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
                
                
            ' End If
            
            queryString = "UPDATE FatClie1 SET FatClie1.Trasferito = @MyData1 WHERE (((FatClie1.IDFat)=" & IDSel & "));"
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = (queryString)
                sqlcomm.Parameters.AddWithValue("@MyData1", mark)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using

            
            
            
        End If
        
    end sub
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
</body>
</html>
