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
	public partial class checkout : System.Web.UI.Page
	{
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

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
                DataTable cart = (DataTable)Session["Cart"];
                GridViewCheckout.DataSource = cart;
                GridViewCheckout.DataBind();

                // Calculate total price
                decimal totalPrice = 0;
                foreach (DataRow row in cart.Rows)
                {
                    totalPrice += Convert.ToDecimal(row["price"]) * Convert.ToInt32(row["quantity"]);
                }
                lblTotalPrice.Text = totalPrice.ToString("F2");
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (Session["Cart"] == null)
            {
                ErrorLabel.Text = "Your cart is empty!";
                ErrorLabel.Visible = true;
                return;
            }

            DataTable cart = (DataTable)Session["Cart"];
            string customerName = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string address = txtAddress.Text.Trim();
            decimal totalPrice = Convert.ToDecimal(lblTotalPrice.Text);

            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();
                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    // Insert into Orders table
                    string orderId = Guid.NewGuid().ToString(); // Unique Order ID
                    SqlCommand cmd = new SqlCommand("INSERT INTO Orders (order_id, customer_name, email, address, total_price, order_date) VALUES (@order_id, @name, @email, @address, @total_price, GETDATE())", con, transaction);
                    cmd.Parameters.AddWithValue("@order_id", orderId);
                    cmd.Parameters.AddWithValue("@name", customerName);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@address", address);
                    cmd.Parameters.AddWithValue("@total_price", totalPrice);
                    cmd.ExecuteNonQuery();

                    // Insert into OrderDetails table for each book
                    foreach (DataRow row in cart.Rows)
                    {
                        SqlCommand cmd2 = new SqlCommand("INSERT INTO OrderDetails (order_id, book_id, name, price, quantity) VALUES (@order_id, @book_id, @name, @price, @quantity)", con, transaction);
                        cmd2.Parameters.AddWithValue("@order_id", orderId);
                        cmd2.Parameters.AddWithValue("@book_id", row["book_id"]);
                        cmd2.Parameters.AddWithValue("@name", row["name"]);
                        cmd2.Parameters.AddWithValue("@price", row["price"]);
                        cmd2.Parameters.AddWithValue("@quantity", row["quantity"]);
                        cmd2.ExecuteNonQuery();
                    }

                    transaction.Commit();
                    Session["Cart"] = null; // Clear cart after successful order

                    // Debug: Print Order ID to check if it's valid before redirecting
                   // Response.Write("Order ID: " + orderId);
                    //Response.End(); // Stop execution to check the output


                    Response.Redirect("confirm.aspx?orderId=" + Server.UrlEncode(orderId));
                }
                catch (Exception ex)
                {
                    if (transaction.Connection != null)
                    {
                        transaction.Rollback();
                    }


                    ErrorLabel.Text = "Error: " + ex.Message;
                    ErrorLabel.Visible = true;
                }
            }
        }
    }
}