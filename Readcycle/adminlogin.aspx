<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminlogin.aspx.cs" Inherits="Readcycle.adminlogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container">
     <div class="row">
         <div class="col-md-6 mx-auto">
             <div class="card">
                 <div class="card-body">
                     <div class="row">
                         <div class="col">
                             <center>
                                 <img src="imgs/user.png" width="150px" />
                             </center>
                         </div>
                     </div>
                     <div class="row">
                         <div class="col">
                              <center>
                                 <h3>admin login</h3>
                             </center>
                          </div>
                     </div>
                     <div class="row">
                         <div class="col">
                             <center>
                                 <hr style="height:2px;border-width:0;color:gray;background-color:gray"/>
                             </center>
                         </div>
                     </div>
                     <div class="row">
                         <div class="col">
                             <label>admin id</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox1" CssClass="form-group" runat="server" placeholder=" admin id" style="border-radius:35px" Width="480px" ></asp:TextBox>

                             </div>
                             
                             <label>password</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox2" cssclass="form-group" runat="server" placeholder="password" TextMode=" Password" style="border-radius:35px" Width="480px"></asp:TextBox>

                             </div>

                             <div class="form-group">
                                 <asp:Button ID="Button1" class="btn btn-success btn-block btn-lg" runat="server" Text="LOGIN" />
                             </div>

                             

                          </div>
                     </div>
                 </div>
             </div>

             <a href="homepage.aspx"><< back to home</a><br /><br />
         </div>
     </div>
 </div>


</asp:Content>
