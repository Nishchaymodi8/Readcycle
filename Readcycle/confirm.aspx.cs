using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Readcycle
{
	public partial class confirm : System.Web.UI.Page
	{
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
		{
            if (!IsPostBack)
            {
                string orderId = Request.QueryString["orderId"];
               // Response.Write("Received Order ID: " + orderId + "<br/>");

                if (string.IsNullOrEmpty(orderId))
                {
                    Response.Write("<script>alert('Order ID is missing!');</script>");
                    return;
                }
                LoadOrderDetails(orderId);

            }
        }

        private void LoadOrderDetails(string orderId)
        {
            if (string.IsNullOrEmpty(orderId))
            {
                throw new ArgumentException("Order ID cannot be null or empty.");
            }

            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();
                using (SqlCommand cmd = new SqlCommand("SELECT name, price, quantity FROM [OrderDetails] WHERE order_id = @orderId", con))
                {
                    cmd.Parameters.Add(new SqlParameter("@orderId", SqlDbType.NVarChar)).Value = orderId;

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        orderRepeater.DataSource = dt;
                        orderRepeater.DataBind();
                    }
                }
            }
        }

       

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            string orderId = Request.QueryString["orderId"]; // Ensure Order ID is retrieved correctly
            if (!string.IsNullOrEmpty(orderId))
            {
                Response.Redirect("invoice.aspx?orderId=" + Server.UrlEncode(orderId));
            }
            else
            {
                Response.Write("<script>alert('Order ID is missing!');</script>");
            }
        }
    }
}
