using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Readcycle
{
	public partial class logout : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            Session.Clear();
            Session.Abandon();
            Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddDays(-1);

           
            if (Request.Cookies["UserLogin"] != null)
            {
                HttpCookie userCookie = new HttpCookie("UserLogin");
                userCookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(userCookie);
            }

            Response.Write("<script> alert('logout successfully');</script>");
            Response.Redirect("user-Login.aspx");
        }
	}
}