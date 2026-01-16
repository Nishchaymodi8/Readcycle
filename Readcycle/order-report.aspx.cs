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
	public partial class order_report : System.Web.UI.Page
	{
       
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;


        protected void Page_Load(object sender, EventArgs e)
		{
            if (!IsPostBack)
            {
                LoadOrders();
                LoadOrderDetails();
            }
        }

       
        private void LoadOrders()
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = "SELECT order_id, customer_name, order_date FROM Orders";
                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    GridViewOrders.DataSource = dt;
                    GridViewOrders.DataBind();
                }
            }
        }

        private void LoadOrderDetails()
        {
            
            using (SqlConnection con = new SqlConnection(strcon))
            {
                string query = "SELECT  name, price, quantity FROM OrderDetails";
                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    GridViewOrderDetails.DataSource = dt;
                    GridViewOrderDetails.DataBind();
                }
            }
        }
    }
}
		