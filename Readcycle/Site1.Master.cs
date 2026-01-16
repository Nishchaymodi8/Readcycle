using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Readcycle
{
	public partial class Site1 : System.Web.UI.MasterPage
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                
                linkbutton1.Visible = true; //user login
                LinkButton2.Visible = true; //sign up

                LinkButton3.Visible = false; //logout
                LinkButton7.Visible = false; //hello user
                LinkButton4.Visible = false;
                linkButton6.Visible = true; //admin login

                linkButton8.Visible = false; //book inventory

                linkButton10.Visible = false; //member management
                LinkButton9.Visible = true;
                LinkButton11.Visible = false;
                LinkButton12.Visible = true;


                if (Convert.ToString(Session["role"]) == "user")
                {
                    linkbutton1.Visible = false; //user login
                    LinkButton2.Visible = false; //sign up
                    LinkButton4.Visible = true;
                    LinkButton3.Visible = true; //logout
                    LinkButton7.Visible = true; //hello user
                    LinkButton7.Text = "hello  " + Session["username"].ToString();
                    linkButton6.Visible = true; //admin login

                    linkButton8.Visible = false; //book inventory
                    LinkButton9.Visible =false;
                    linkButton10.Visible = false; //member management
                    LinkButton11.Visible = false;
                    LinkButton12.Visible = true;

                }
                else if (Convert.ToString(Session["role"]) == "admin")
                {
                    linkbutton1.Visible = false; //user login
                    LinkButton2.Visible = false; //sign up

                    LinkButton3.Visible = true; //logout
                    LinkButton7.Visible = false; //hello user
                   // LinkButton7.Text = "hello admin";
                    linkButton6.Visible = false; //admin login

                    linkButton8.Visible = true; //book inventory
                    LinkButton9.Visible =true;
                    linkButton10.Visible = true; //member management
                    LinkButton11.Visible = true;
                    LinkButton12.Visible = true;

                }
           
            }
            catch (Exception ex)
            {

                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }
        protected void linkButton6_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminlogin.aspx");
        }

        protected void linkButton8_Click(object sender, EventArgs e)
        {
            Response.Redirect("admin book-inventory.aspx");
        }

        protected void linkButton10_Click(object sender, EventArgs e)
        {
            Response.Redirect("admin member-management.aspx");
        }

        protected void LinkButton5_Click(object sender, EventArgs e)
        {
            Response.Redirect("homepage.aspx");
        }

        protected void LinkButton4_Click(object sender, EventArgs e)
        {
            Response.Redirect("ficition.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("user-login.aspx");
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            Response.Redirect("user-signup.aspx");
        }



        protected void LinkButton7_Click(object sender, EventArgs e)
        {
            Response.Redirect("user-profile.aspx");
        }

        protected void LinkButton3_Click(object sender, EventArgs e)
        {
            Response.Redirect("logout.aspx");
        }

        protected void LinkButton9_Click(object sender, EventArgs e)
        {
            Response.Redirect("viewbook.aspx");
        }

        protected void LinkButton11_Click(object sender, EventArgs e)
        {
            Response.Redirect("order-report.aspx");
        }

        protected void LinkButton12_Click(object sender, EventArgs e)
        {
            Response.Redirect("pp.aspx");
        }

      
    }
    }