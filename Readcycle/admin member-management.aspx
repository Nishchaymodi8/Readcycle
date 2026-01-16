<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="admin member-management.aspx.cs" Inherits="Readcycle.admin_member_management" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    
        <div class="container-fluid">
         
<div class="row">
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
                            <h4>USER DETAILS</h4>
                             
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
           
                 <div class="col-md">
                     <label>USER ID</label>
                     <div class="form-group">
                         <div class="input-group">
                            <asp:TextBox ID="TextBox11" cssclass="form-group" runat="server" placeholder="USER ID"></asp:TextBox>
                             &nbsp &nbsp
                             <asp:LinkButton class="btn btn-primary" ID="LinkButton1" runat="server" OnClick="LinkButton1_Click">GO</asp:LinkButton>
                           
                              
                        </div>
                    </div>
                </div>
                </div>
                <div class="row">
                    <div class="col-md-7">
                        <label>FULL NAME</label>
                        <div class="form-group">
                        <asp:TextBox ID="TextBox1" cssclass="form-group" runat="server" placeholder="FULL NAME" ReadOnly="True"></asp:TextBox>

                    </div>
                    </div>
             
                    <div class="col-md-5">
                        <label>DATE OF BIRTH</label>
                        <div class="form-group">
                            <asp:TextBox ID="TextBox2" cssclass="form-group" runat="server" placeholder="DATE OF BIRTH" TextMode="Date" ReadOnly="True"></asp:TextBox>

                        </div>
                    </div>
                   
                </div>

                 <div class="row">
                 <div class="col-md-6">
                     <label>CONTACT NO</label>
                     <div class="form-group">
                     <asp:TextBox ID="TextBox3" cssclass="form-group" runat="server" placeholder="CONTACT NO" TextMode="Number" ReadOnly="True"></asp:TextBox>

                 </div>
                 </div>

                 <div class="col-md-6">
                     <label>EMAIL ID</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox4" cssclass="form-group" runat="server" placeholder="EMAIL ID" TextMode="Email" ReadOnly="True"></asp:TextBox>

                     </div>
                 </div>
                </div>
              <div class="row">
                 <div class="col-md-6">
                     <label>STATE</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox5" CssClass="form-group" runat="server" placeholder="STATE" ReadOnly="true"></asp:TextBox>

                 </div>
                 </div>

                 <div class="col-md-2">
                     <label>CITY</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox6" cssclass="form-group" runat="server" placeholder="CITY" ReadOnly="True"></asp:TextBox>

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
                            <asp:TextBox ID="TextBox8" CssClass="form-group" runat="server" placeholder="FULL ADDRESS" TextMode="MultiLine" Rows="2" Width="450PX" ReadOnly="True"></asp:TextBox>

                        </div>
                   </div>
            </div> 
           
            </div>
              <div class="form-group">
                  <asp:LinkButton ID="LinkButton2" class="btn btn-danger btn-block btn-lg" runat="server" OnClick="LinkButton2_Click">DELETE USER PERMANENTLY</asp:LinkButton>
                 
              </div>

            <a href="homepage.aspx"><< back to home</a><br /><br />                      

                     </div>
                </div>
           

    <div class="col-md-7">
          <div class="card">
      <div class="card-body">
         
          <div class="row">
              <div class="col">
                   <center>
                      <h4>MEMBER LIST</h4>
                     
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
              <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:readcycleConnectionString %>" ProviderName="<%$ ConnectionStrings:readcycleConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [user_table]"></asp:SqlDataSource>
              <div class="col">
                  <asp:GridView CssClass="table table-striped table-bordered" ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="user_id" DataSourceID="SqlDataSource1">
                      <Columns>
                          <asp:BoundField DataField="user_id" HeaderText="ID" ReadOnly="True" SortExpression="user_id"></asp:BoundField>
                          <asp:BoundField DataField="name" HeaderText="Name" SortExpression="name"></asp:BoundField>
                          <asp:BoundField DataField="dob" HeaderText="DOB" SortExpression="dob"></asp:BoundField>
                          <asp:BoundField DataField="contact" HeaderText="Contact" SortExpression="contact"></asp:BoundField>
                          <asp:BoundField DataField="state_id" HeaderText="State" SortExpression="state_id"></asp:BoundField>
                          <asp:BoundField DataField="city_id" HeaderText="City" SortExpression="city_id"></asp:BoundField>
                          </Columns>
                  </asp:GridView>
              </div>
          </div>





         </div> 
          </div>
    </div>
        </div>
        </div>   
</asp:Content>
