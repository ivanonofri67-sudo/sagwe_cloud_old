<%@ WebHandler Language="C#" Class="Ajaxemail" %>

using System;
using System.Web;
using System.Net.Mail;
using System.Data.Common;
using System.Data;
public class Ajaxemail : IHttpHandler {

    public void ProcessRequest (HttpContext context) {
        context.Response.ContentType = "text/plain";
        try
        {
            string TXsendcognome = context.Request.Form["TXsendcognome"];
            string TXsendnome = context.Request.Form["TXsendnome"];
            string TXsendemail = context.Request.Form["TXsendemail"];
            string TXsendtelefono = context.Request.Form["TXsendtelefono"];
            string TXsendnote = context.Request.Form["TXsendnote"];

            string strHTML = "";
            strHTML += " Richiesta inviata da : " + TXsendnome + " " + TXsendcognome + Environment.NewLine;
            strHTML += " email : " + TXsendemail + Environment.NewLine;
            strHTML += " telefono : " + TXsendtelefono + Environment.NewLine + Environment.NewLine;
            strHTML += "Note : " + TXsendnote + Environment.NewLine + Environment.NewLine;

            string IndirizzoIp= HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];
            SmtpClient Smtp_Server = new SmtpClient();
            MailMessage e_mail = new MailMessage();
            Smtp_Server.UseDefaultCredentials = false;
            Smtp_Server.Host = "smtp.edera.it";
            e_mail = new MailMessage();
            e_mail.From = new MailAddress(TXsendemail);
            e_mail.To.Add("info@edera.it");
            e_mail.Subject = "Riciesta Informazione";
            e_mail.IsBodyHtml = false;
            e_mail.Body = strHTML + Environment.NewLine + IndirizzoIp;
            Smtp_Server.Send(e_mail);

            //context.Response.Write(file);
        }
        catch (Exception ac)
        {

        }
    }

    public bool IsReusable {
        get {
            return false;
        }
    }

}