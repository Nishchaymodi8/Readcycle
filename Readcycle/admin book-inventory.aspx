<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="admin book-inventory.aspx.cs" Inherits="Readcycle.admin_book_inventory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
        function readURL(input) {

            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $('#imgview').attr('src', e.target.result);

                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>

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
                            <img id="imgview" src="book_inventory/book.png" height="150px" width="100px" />
                        </center>
                    </div>
                </div>
                <div class="row">
                    <div class="col">
                         <center>
                            <h4>BOOK DETAILS</h4>
                             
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
                 <div class="col">
                         
                             <asp:FileUpload ID="FileUpload1" onchange="readURL(this);" CssClass="form-control" runat="server" />  
                         
                     </div>
                 </div>
                 <div class="row">
           
                 <div class="col-md">
                     <label>BOOOK ID</label>
                     <div class="form-group">
                         <div class="input-group">
                            <asp:TextBox ID="TextBox11" cssclass="form-group" runat="server" placeholder="BOOK ID"></asp:TextBox>
                             &nbsp &nbsp
                             
                            <asp:Button CssClass="btn btn-primary" ID="Button2" runat="server" Text="GO" Width="80px" Height="30px" OnClick="Button2_Click"></asp:Button>
                              
                        </div>
                    </div>
                </div>
                </div>
                <div class="row">
                    <div class="col-md-8">
                        <label>BOOK NAME</label>
                        <div class="form-group">
                        <asp:TextBox ID="TextBox1" cssclass="form-group" runat="server" placeholder="BOOOK NAME"></asp:TextBox>

                    </div>
                    </div>
             
                    
                   
                </div>

                 <div class="row">
                 <div class="col-md-6">
                     <label>AUTHOR NAME</label>
                     <div class="form-group">
                     <asp:TextBox ID="TextBox3" cssclass="form-group" runat="server" placeholder="AUTHOR NAME"></asp:TextBox>

                 </div>
                 </div>

                 <div class="col-md-6">
                     <label>CATEGORY</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox4" cssclass="form-group" runat="server" placeholder="GENRE"></asp:TextBox>

                     </div>
                 </div>
                </div>
              <div class="row">
                 <div class="col-md-6">
                     <label>PUBLISH YEAR</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox6" CssClass="form-group" runat="server" placeholder="PUBLISHER YEAR" TextMode="Number"></asp:TextBox>

                     </div>
                 </div>
                                    <div class="col-md-6">
                      <label>PAGES</label>
                     <div class="form-group">
                         <asp:TextBox ID="TextBox8" cssclass="form-group" runat="server" placeholder="PAGES"></asp:TextBox>

                      </div>
                 </div>

                </div>
                <div class="row">
                <div class="col-md-6">
                    <label>BOOK COST(PER UNIT)</label>
                    <div class="form-group">
                        <asp:TextBox ID="TextBox7" cssclass="form-group" runat="server" placeholder="COST" TextMode="Number"></asp:TextBox>

                    </div>
                </div>
                
             
              </div>
                  <div class="row">
  <div class="col-md-6">
      <label>ISBN</label>
      <div class="form-group">
          <asp:TextBox ID="TextBox2" cssclass="form-group" runat="server"  placeholder="ISBN" TextMode="Number"></asp:TextBox>
      </div>
  </div>
  
             
</div>
               


              
    <div class="row">
     <div class="col-md-4">
            <div class="form-group">
                <asp:Button ID="Button1" class="btn btn-success btn-block btn-lg" runat="server" Text="ADD" OnClick="Button1_Click" />
          </div>
     </div> 
        <div class="col-md-4">
            <div class="form-group">
                <asp:Button ID="Button3"  class="btn btn-secondary btn-block btn-lg" runat="server" Text="UPDATE" OnClick="Button3_Click" />
            </div>
        </div>
      
             <div class="col-md-4">
            <div class="form-group">
                <asp:Button ID="Button4" class="btn btn-danger btn-block btn-lg" runat="server" Text="DELETE" OnClick="Button4_Click" />
          </div>
     </div> 
    
    </div>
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
                      <h4>BOOK INVENTORY LIST</h4>
                     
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
              <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:readcycleConnectionString3 %>" ProviderName="<%$ ConnectionStrings:readcycleConnectionString3.ProviderName %>"  SelectCommand="SELECT * FROM [book]"></asp:SqlDataSource>
              <div class="col">
                  <asp:GridView CssClass="table table-striped table-bordered" ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="book_id" DataSourceID="SqlDataSource1">
                       <Columns>
        <asp:BoundField DataField="book_id" HeaderText="Book ID" />
        <asp:BoundField DataField="name" HeaderText="Book Name" />
        <asp:BoundField DataField="author" HeaderText="Author Name" />
        <asp:BoundField DataField="categories" HeaderText="Category" />
        <asp:BoundField DataField="year" HeaderText="Publish Year" />
        <asp:BoundField DataField="page" HeaderText="Pages" />
        <asp:BoundField DataField="price" HeaderText="Cost (per unit)" />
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
