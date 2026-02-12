using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class AjaxPage1 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        string dirFullPath = HttpContext.Current.Server.MapPath("~/");
        string myfile = System.IO.Path.Combine(dirFullPath, "counter_mysite.txt");

        if (!System.IO.File.Exists(myfile))
        {
            System.IO.File.Create(myfile);
            string[] linesnew = { "0" };
            System.IO.File.WriteAllLines(myfile, linesnew);
        }


        string[] lines = System.IO.File.ReadAllLines(myfile);

        int visita = Convert.ToInt32(lines[0]);
        visita++;
        lines[0] = visita.ToString();
        System.IO.File.WriteAllLines(myfile, lines);
        LBvisite.Text = lines[0];
    }

}