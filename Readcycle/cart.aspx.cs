using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Readcycle
{
	public partial class cart : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
            if (!IsPostBack)
            {
                LoadCart();
            }
        }
        private void LoadCart()
        {
            if (Session["Cart"] != null)
            {
                GridViewCart.DataSource = Session["Cart"];
                GridViewCart.DataBind();
            }
        }

        protected void RemoveFromCart_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string bookId = btn.CommandArgument;

            DataTable cart = Session["Cart"] as DataTable;
            if (cart != null)
            {
                DataRow row = cart.Rows.Cast<DataRow>().FirstOrDefault(r => r["book_id"].ToString() == bookId);
                if (row != null)
                {
                    cart.Rows.Remove(row);
                    Session["Cart"] = cart;
                }
            }

            LoadCart();
        }

        protected void Checkout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Checkout.aspx");
        }

    }
}