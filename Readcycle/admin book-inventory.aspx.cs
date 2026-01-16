using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Readcycle
{
	public partial class admin_book_inventory : System.Web.UI.Page
	{
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
		{
            GridView1.DataBind();
        }
        //add
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (checkifbookexists())
            {
                Response.Write("<script>alert('book already exists, try some other book id');</script>");
            }
            else
            {
                addnewbook();
            }
        }
       
        //delete
        protected void Button4_Click(object sender, EventArgs e)
        {
            deletebookbyid();
        }
        //go
        protected void Button2_Click(object sender, EventArgs e)
        {
            getbookbyid();
        }

        bool checkifbookexists()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }

                SqlCommand cmd = new SqlCommand("select * from book where book_id='" + TextBox11.Text.Trim() + " ' OR name='" + TextBox1.Text.Trim() + "';", con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count >= 1)
                {
                    return true;
                }
                else
                {
                    return false;
                }


            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
                return false;
            }

        }
        void addnewbook()
        {
            try
            {
                string filepath = "~/book_inventory/book.png";
                string filename = Path.GetFileName(FileUpload1.PostedFile.FileName);
                FileUpload1.SaveAs(Server.MapPath("book_inventory" + filename));
                filepath = "~/book_inventory/" + filename;


                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("INSERT INTO book(book_id,name,author,categories,year,page,price,thumbnail,isbn) values(@book_id,@name,@author,@categories,@year,@page,@price,@thumbnail,@isbn" +
                    ")", con);

                cmd.Parameters.AddWithValue("@book_id", TextBox11.Text.Trim());
                cmd.Parameters.AddWithValue("@name", TextBox1.Text.Trim());
                cmd.Parameters.AddWithValue("@author", TextBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@categories", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@year", TextBox6.Text.Trim());
                cmd.Parameters.AddWithValue("@page", TextBox8.Text.Trim());
                cmd.Parameters.AddWithValue("@price", TextBox7.Text.Trim());
                cmd.Parameters.AddWithValue("@thumbnail", filepath);
                cmd.Parameters.AddWithValue("@isbn", TextBox2.Text.Trim());

                cmd.ExecuteNonQuery();
                con.Close();
                Response.Write("<script> alert('book added succuessfully');</script>");
                GridView1.DataBind();



            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "');</script>");

            }

        }
        void deletebookbyid()
        {
            if (checkifbookexists())
            {

                try
                {
                    SqlConnection con = new SqlConnection(strcon);
                    if (con.State == ConnectionState.Closed)
                    {
                        con.Open();
                    }

                    SqlCommand cmd = new SqlCommand("delete from book where book_id='" + TextBox11.Text.Trim() + " ' ", con);

                    cmd.ExecuteNonQuery();
                    con.Close();
                    Response.Write("<script>alert('book deleted successfully');</script>");
                    
                    GridView1.DataBind();


                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('" + ex.Message + "');</script>");

                }

            }
            else
            {
                Response.Write("<script>alert('use id cannot be blank');</script>");


            }

        }

        void getbookbyid()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("select * from book where book_id='" + TextBox11.Text.Trim() + "'; ", con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable()
;               da.Fill(dt);

                if (dt.Rows.Count >= 1)
                {
                    TextBox1.Text = dt.Rows[0]["name"].ToString();
                    TextBox3.Text = dt.Rows[0]["author"].ToString();
                    TextBox4.Text = dt.Rows[0]["categories"].ToString();
                    TextBox6.Text = dt.Rows[0]["year"].ToString();
                    TextBox8.Text = dt.Rows[0]["page"].ToString();
                    TextBox7.Text = dt.Rows[0]["price"].ToString();
                    TextBox2.Text = dt.Rows[0]["isbn"].ToString();

                }



            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "');</script>");

            }


        }
        //update
        protected void Button3_Click(object sender, EventArgs e)
        {
            updatebookbyid();        }
        void updatebookbyid()
        {
            if (checkifbookexists())
            {
                try {

                    


                    SqlConnection con = new SqlConnection(strcon);
                    if (con.State == ConnectionState.Closed)
                    {
                        con.Open();
                    }

                    SqlCommand cmd = new SqlCommand("UPDATE book set name=@name,author=@author,categories=@categories,year=@year,page=@page,price=@price,isbn=@isbn  where book_id='" + TextBox11.Text.Trim() + " ' ", con);


                    cmd.Parameters.AddWithValue("@name",TextBox1.Text.Trim());
                    cmd.Parameters.AddWithValue("@author",TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@categories",TextBox4.Text.Trim());
                    cmd.Parameters.AddWithValue("@year",TextBox6.Text.Trim());
                    cmd.Parameters.AddWithValue("@page",TextBox8.Text.Trim());
                    cmd.Parameters.AddWithValue("@price",TextBox7.Text.Trim());
                    cmd.Parameters.AddWithValue("@isbn",TextBox2.Text.Trim());

                    cmd.ExecuteNonQuery();
                    con.Close();
                    Response.Write("<script>alert('book updated successfully');</script>");

                    GridView1.DataBind();


                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('" + ex.Message + "');</script>");

                }

            }
            else
            {
                Response.Write("<script>alert('book id cannot be blank');</script>");


            }








        }
            }
        }
    

