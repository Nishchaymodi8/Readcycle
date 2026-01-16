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
    public partial class user_profile : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["username"].ToString()=="" || Session["username"]==null)
                {
                    Response.Write("<script>alert('session expired login again');</script>");
                    Response.Redirect("user-login.aspx");
                }
                else
                {
                    if (!Page.IsPostBack) {
                        getuserdata();
                    }
                    
                }

            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('session expired login again');</script>");
                Response.Redirect("user-login.aspx");

            }

        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["username"].ToString() == "" || Session["username"] == null)
            {
                Response.Write("<script>alert('session expired login again');</script>");
                Response.Redirect("user-login.aspx");
            }
            else
            {
                updateuser();

            }
        }


        void updateuser()
        {
            string password = "";
            if (TextBox5.Text.Trim() == "")
            {
                password = TextBox10.Text.Trim();
            }
            else {
                password = TextBox5.Text.Trim();
            }
                try
                {

                    SqlConnection con = new SqlConnection(strcon);
                    if (con.State == ConnectionState.Closed)
                    {
                        con.Open();
                    }

                    SqlCommand cmd = new SqlCommand("UPDATE user_table SET name=@name,contact=@contact, email_id=@email_id,state_id=@state_id,city_id=@city_id,pincode=@pincode, address=@address, password=@password WHERE user_id='" + Session["username"].ToString().Trim() + "'", con);


                cmd.Parameters.AddWithValue("@name", TextBox1.Text.Trim());
               
                cmd.Parameters.AddWithValue("@contact", TextBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@email_id", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@state_id", DropDownList1.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@city_id", TextBox6.Text.Trim());
                cmd.Parameters.AddWithValue("@pincode", TextBox7.Text.Trim());
                cmd.Parameters.AddWithValue("@address", TextBox8.Text.Trim());
                cmd.Parameters.AddWithValue("@user_id", TextBox9.Text.Trim());
                cmd.Parameters.AddWithValue("@password", TextBox5.Text.Trim());

                int result=cmd.ExecuteNonQuery();
                    con.Close();
                if (result > 0)
                {
                    Response.Write("<script>alert('your details updated successfully');</script>");
                    getuserdata();

                }
                else {
                    Response.Write("<script>alert('user id does not exist');</script>");
                }

                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('" + ex.Message + "');</script>");
                    
                }

            }
            







            void getuserdata()
        {
           
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("select * from user_table where user_id='" + Session["username"].ToString() + "'; ", con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count >= 1)
                {
                    TextBox1.Text = dt.Rows[0]["name"].ToString();
                    
                    TextBox3.Text = dt.Rows[0]["contact"].ToString();
                    TextBox4.Text = dt.Rows[0]["email_id"].ToString();
                    DropDownList1.SelectedValue = dt.Rows[0]["state_id"].ToString();
                    TextBox6.Text = dt.Rows[0]["city_id"].ToString();
                    TextBox7.Text = dt.Rows[0]["pincode"].ToString();
                    TextBox8.Text = dt.Rows[0]["address"].ToString();
                    TextBox9.Text = dt.Rows[0]["user_id"].ToString();
                    TextBox10.Text = dt.Rows[0]["password"].ToString();

                }



            }
            catch (Exception ex)
            {
                Response.Write("<script> alert('" + ex.Message + "');</script>");

            }

        }
    }


}  
