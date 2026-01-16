<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="user-signup.aspx.cs" Inherits="Readcycle.user_signup" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="row">
    <div class="col-md-4"></div>
    <div class="col-md-5 ">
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
                            <h4>USER REGISTRATION</h4>

                        </center>
                     </div>
                </div>
                 <div class="row">
                     <div class="col">
                         <center>
                             <hr />
                         </center>
                     </div>
                 </div>
                <div class="row">
           
                    <div class="col-md-6">
                        <label>FULL NAME</label>
                        <div class="form-group">
                        <asp:TextBox ID="TextBox1" cssclass="form-group" runat="server" placeholder="FULL NAME"></asp:TextBox>

                    </div>
                    </div>
              
                    <div class="col-md-6">
                        <label>DATE OF BIRTH</label>
                        <div class="form-group">
                            <asp:TextBox ID="TextBox2" cssclass="form-group" runat="server" placeholder="DATE OF BIRTH" TextMode="Date"></asp:TextBox>

                        </div>
                    </div>
                   
                </div>

                 <div class="row">
                 <div class="col-md-6">
                     <label>CONTACT NO</label>
                     <div class="form-group">
                     <asp:TextBox ID="TextBox3" cssclass="form-group" runat="server" placeholder="CONTACT NO" TextMode="Number"></asp:TextBox>

                 </div>
                 </div>

                 <div class="col-md-6">
                     <label>EMAIL ID</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox4" cssclass="form-group" runat="server" placeholder="EMAIL ID" TextMode="Email"></asp:TextBox>

                     </div>
                 </div>
                </div>
              <div class="row">
                 <div class="col-md-4">
                     <label>STATE</label>
                     <div class="form-group">
                     <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control">
                            <asp:ListItem>Andaman and Nicobar Islands</asp:ListItem>
                            <asp:ListItem>Andhra Pradesh</asp:ListItem>
                            <asp:ListItem>Arunachal Pradesh</asp:ListItem>
                            <asp:ListItem>Assam</asp:ListItem>
                            <asp:ListItem>Bihar</asp:ListItem>
                            <asp:ListItem>Chandigarh</asp:ListItem>
                            <asp:ListItem>Chattisgarh</asp:ListItem>
                            <asp:ListItem>Dadra and Nagar Haveli</asp:ListItem>
                            <asp:ListItem>Daman and Diu</asp:ListItem>
                            <asp:ListItem>Delhi</asp:ListItem>
                            <asp:ListItem>Goa</asp:ListItem>
                            <asp:ListItem>Gujarat</asp:ListItem>
                            <asp:ListItem>Haryana</asp:ListItem>
                            <asp:ListItem>Himachal Pradesh</asp:ListItem>
                            <asp:ListItem>Jammu and Kashmir</asp:ListItem>
                            <asp:ListItem>Jharkhand</asp:ListItem>
                            <asp:ListItem>Karnataka</asp:ListItem>
                            <asp:ListItem>Kerala</asp:ListItem>
                            <asp:ListItem>Lakshadweep</asp:ListItem>
                            <asp:ListItem>Madhya Pradesh</asp:ListItem>
                            <asp:ListItem>Maharashtra</asp:ListItem>
                            <asp:ListItem>Manipur</asp:ListItem>
                            <asp:ListItem>Meghalaya</asp:ListItem>
                            <asp:ListItem>Mizoram</asp:ListItem>
                            <asp:ListItem>Nagaland</asp:ListItem>
                            <asp:ListItem>Orissa</asp:ListItem>
                            <asp:ListItem>Pondicherry</asp:ListItem>
                            <asp:ListItem>Punjab</asp:ListItem>
                            <asp:ListItem>Rajasthan</asp:ListItem>
                            <asp:ListItem>Sikkim</asp:ListItem>
                            <asp:ListItem>Tamil Nadu</asp:ListItem>
                            <asp:ListItem>Tripura</asp:ListItem>
                            <asp:ListItem>Uttarakhand</asp:ListItem>
                            <asp:ListItem>Uttaranchal</asp:ListItem>
                            <asp:ListItem>Uttar Pradesh</asp:ListItem>
                            <asp:ListItem>West Bengal</asp:ListItem>
                 </asp:DropDownList> 

                 </div>
                 </div>

                 <div class="col-md-4">
                     <label>CITY</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox6" cssclass="form-group" runat="server" placeholder="CITY"></asp:TextBox>

                     </div>
                 </div>
                  &nbsp
                <div class="col-md-4">
                    <label>PIN CODE</label>
                    <div class="form-group">
                        <asp:TextBox ID="TextBox7" cssclass="form-group" runat="server" placeholder="PIN CODE" TextMode="Number"></asp:TextBox>

                    </div>
                </div>
             </div>
            <div class="row">
                     <div class="col-md">
                        <label>FULL ADDRESS</label>
                        <div class="form-group">
                            <asp:TextBox ID="TextBox8" CssClass="form-group" runat="server" placeholder="FULL ADDRESS" TextMode="MultiLine" Rows="2" Width="450PX"></asp:TextBox>

                        </div>
                   </div>
            </div> 
            <div class="row">
                      <div class="col">
                      <center>
                   <span class="badge badge-pill badge-info"> LOGIN CREDENTIALS</span>
                      </center>
                   </div> 
            </div> 
                <div class="row">
                        <div class="col">
                            <center>
                                <hr />
                            </center>
                        </div>
                    </div>

            <div class="row">
                    <div class="col-md-6">
                        <label>USER ID</label>
                        <div class="form-group">
                        <asp:TextBox ID="TextBox9" cssclass="form-group" runat="server" placeholder="USER ID"></asp:TextBox>

                    </div>
                    </div>
               
                    <div class="col-md-6">
                        <label>PASSWORD</label>
                        <div class="form-group">
                            <asp:TextBox ID="TextBox10" cssclass="form-group" runat="server" placeholder="PASSWORD" ></asp:TextBox>

                        </div>
                    </div>
                     
                </div>

               
          
                        <div class="form-group">
                            <asp:Button ID="Button1" class="btn btn-success btn-block btn-lg" runat="server" Text="SIGNUP" OnClick="Button1_Click1"/>
                        </div>

                        

                     </div>
                </div>
            </div>

    <div class="col-md-3">
     
        </div>   
        
</asp:Content>

