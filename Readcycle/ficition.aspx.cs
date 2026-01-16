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
    public partial class ficition : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBookList();
            }
        }

        void BindBookList()
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM book", con);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    Repeater1.DataSource = dt;
                    Repeater1.DataBind();
                }
                else
                {
                    // Show a message if no books are found
                    NoBooksLabel.Text = "No books available.";
                    NoBooksLabel.Visible = true;
                }
            }
        }

        protected void LinkButton1_Command(object sender, CommandEventArgs e)
        {

            string bookId = e.CommandArgument.ToString();

            // Retrieve book details from database
            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM book WHERE book_id = @bookId", con);
                cmd.Parameters.AddWithValue("@bookId", bookId);
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    DataTable cart = Session["Cart"] as DataTable;

                    if (cart == null)
                    {
                        cart = new DataTable();
                        cart.Columns.Add("book_id");
                        cart.Columns.Add("name");
                        cart.Columns.Add("price");
                        cart.Columns.Add("thumbnail");
                        cart.Columns.Add("quantity");
                    }

                    // Check if book is already in the cart
                    DataRow existingRow = cart.Rows.Cast<DataRow>().FirstOrDefault(row => row["book_id"].ToString() == bookId);
                    if (existingRow != null)
                    {
                        existingRow["quantity"] = Convert.ToInt32(existingRow["quantity"]) + 1;
                    }
                    else
                    {
                        DataRow row = cart.NewRow();
                        row["book_id"] = reader["book_id"].ToString();
                        row["name"] = reader["name"].ToString();
                        row["price"] = reader["price"].ToString();
                        row["thumbnail"] = reader["thumbnail"].ToString();
                        row["quantity"] = 1;
                        cart.Rows.Add(row);
                    }

                    Session["Cart"] = cart;
                }

                reader.Close();
            }

            Response.Redirect("Cart.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string keyword = TextBox1.Text.Trim();
            BindBooks(keyword);
        }

        private void BindBooks(string keyword = "")
        {
            string query = "SELECT * FROM book";
            if (!string.IsNullOrEmpty(keyword))
            {
                query += " WHERE name LIKE @keyword OR Author LIKE @keyword";
            }

            using (SqlConnection con = new SqlConnection(strcon))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(keyword))
                    {
                        cmd.Parameters.AddWithValue("@keyword", "%" + keyword + "%");
                    }

                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    Repeater2.DataSource = reader;
                    Repeater2.DataBind();
                }
            }
        }

        protected void LinkButton2_Command(object sender, CommandEventArgs e)
        {
            string bookId = e.CommandArgument.ToString();

            // Retrieve book details from database
            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM book WHERE book_id = @bookId", con);
                cmd.Parameters.AddWithValue("@bookId", bookId);
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    DataTable cart = Session["Cart"] as DataTable;

                    if (cart == null)
                    {
                        cart = new DataTable();
                        cart.Columns.Add("book_id");
                        cart.Columns.Add("name");
                        cart.Columns.Add("price");
                        cart.Columns.Add("thumbnail");
                        cart.Columns.Add("quantity");
                    }

                    // Check if book is already in the cart
                    DataRow existingRow = cart.Rows.Cast<DataRow>().FirstOrDefault(row => row["book_id"].ToString() == bookId);
                    if (existingRow != null)
                    {
                        existingRow["quantity"] = Convert.ToInt32(existingRow["quantity"]) + 1;
                    }
                    else
                    {
                        DataRow row = cart.NewRow();
                        row["book_id"] = reader["book_id"].ToString();
                        row["name"] = reader["name"].ToString();
                        row["price"] = reader["price"].ToString();
                        row["thumbnail"] = reader["thumbnail"].ToString();
                        row["quantity"] = 1;
                        cart.Rows.Add(row);
                    }

                    Session["Cart"] = cart;
                }

                reader.Close();
            }

            Response.Redirect("Cart.aspx");
        }
    }
}
