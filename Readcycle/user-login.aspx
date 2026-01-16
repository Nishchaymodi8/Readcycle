<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="user-login.aspx.cs" Inherits="Readcycle.user_login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .f1 {
        border-radius:35px;
        
        }


    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="f1"> <formview >
 <div class="container">
        <div class="row">
            <div class="col-md-6 mx-auto">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <center>
                                    <img src="imgs/user.png" width="100px" />
                                </center>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                 <center>
                                    <h3>USER LOGIN</h3>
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
                                <label>USER ID</label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox1" cssclass="form-group" runat="server" placeholder=" user id" style="border-radius:35px" Width="480px"></asp:TextBox>

                                </div>
                                
                                <label>PASSWORD</label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox2" cssclass="form-group" runat="server" placeholder=" password" style="border-radius:35px" Width="480px" TextMode="Password"></asp:TextBox>

                                </div>

                                <div class="form-group">
                                    <asp:Button ID="Button1" class="btn btn-success btn-block btn-lg" runat="server" Text="LOGIN" style="border-radius:35px" OnClick="Button1_Click" />
                                </div>

                               <div class="form-group"> <a href="user-signup.aspx"> 
                                   <asp:Button ID="Button2" class="btn btn-info btn-block btn-lg" runat="server" Text="SIGN UP" style="border-radius:35px" PostBackUrl="~/user-signup.aspx" />
                                </a></div>

                             </div>
                        </div>
                    </div>
                </div>

                <a href="homepage.aspx"><< back to home</a><br /><br />
            </div>
        </div>
    </div>
        </formview>
</div>
</asp:Content>
