using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Readcycle
{
	public partial class invoice : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            if (!IsPostBack)
            {
                string orderId = Request.QueryString["orderId"];
                if (!string.IsNullOrEmpty(orderId))
                {
                    LoadInvoice(orderId);
                }
            }
        }
        private void LoadInvoice(string orderId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT name, quantity, price, (quantity * price) AS total FROM OrderDetails WHERE order_id = @OrderId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OrderId", orderId);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    invoiceRepeater.DataSource = reader;
                    invoiceRepeater.DataBind();
                }
            }
        }
    }
}