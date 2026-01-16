<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="user-profile.aspx.cs" Inherits="Readcycle.user_profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
 <div class="container-fluid">
     
<div class="row">
    <div class="col-md-3">

    </div>

    <div class="col-md-6     ">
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
                            <h4>YOUR PROFILE</h4>
                             <span>ACCOUNT STATUS -</span>
                             <asp:Label  class="badge badge-pill badge-success" ID="Label1" runat="server" Text="Active"></asp:Label> 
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
           
                    <div class="col-md-6">
                        <label>FULL NAME</label>
                        <div class="form-group">
                        <asp:TextBox ID="TextBox1" cssclass="form-group" runat="server" placeholder="FULL NAME"></asp:TextBox>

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
                 <div class="col-md-6">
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

                 <div class="col-md-2">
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
                        <asp:TextBox ID="TextBox9" cssclass="form-group" runat="server" placeholder="USER ID" ReadOnly="true"></asp:TextBox>

                    </div>
                    </div>
               
                    <div class="col-md-6">
                        <label>OLD PASSWORD</label>
                        <div class="form-group">
                            <asp:TextBox ID="TextBox10" cssclass="form-group" runat="server" placeholder=" OLD PASSWORD" ReadOnly="true" ></asp:TextBox>

                        </div>
                    </div>
                      <div class="col-md-6">
                        <label>NEW PASSWORD</label>
                        <div class="form-group">
                            <asp:TextBox ID="TextBox5" cssclass="form-group" runat="server" placeholder="NEW PASSWORD"></asp:TextBox>

                        </div>
                    </div>
                </div>

               
          
                        <div class="form-group">
                            <asp:Button ID="Button1" class="btn btn-info btn-block btn-lg" runat="server" Text="UPDATE" OnClick="Button1_Click" />
                        </div>

                        

                     </div>
                </div>
            </div>

   <div class="col-md-2">

</div>
         </div> 
    
        </div>   
       
</asp:Content>
