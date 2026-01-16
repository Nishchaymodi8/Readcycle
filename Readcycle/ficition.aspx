<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ficition.aspx.cs" Inherits="Readcycle.ficition" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
.book_section .filters_menu {
  padding: 0;
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -ms-flex-wrap: wrap;
      flex-wrap: wrap;
  -webkit-box-pack: center;
      -ms-flex-pack: center;
          justify-content: center;
  list-style-type: none;
  margin: 45px 0 20px 0;
  
}
.book_section .grid {
  display: flex;
  flex-wrap: wrap;
   justify-content: center;
  gap: 15px;
}

.book_section .grid .col-sm-6 {
  display: flex;
  justify-content: center;
}


.book_section .filters_menu li {
  padding: 7px 25px;
  cursor: pointer;
  border-radius: 25px;
}

.book_section .filters_menu li.active {
  background-color: #222831;
  color: white;
}

.book_section .box {
  position: relative;
  margin-top: 25px;
  background-color: #ffffff;
  border-radius: 10px;
  color: white;
  border-radius: 15px;
  overflow: hidden;
  background: linear-gradient(to bottom, #f1f2f3 25px, #222831 25px);
}

.book_section .box .img-box {
  background: #f1f2f3;
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-pack: center;
      -ms-flex-pack: center;
          justify-content: center;
  -webkit-box-align: center;
      -ms-flex-align: center;
          align-items: center;
  height: 215px;
  border-radius: 0 0 0 45px;
  margin: -1px;
  padding: 25px;
}

.book_section .box .img-box img {
  max-width: 100%;
  max-height: 145px;
  -webkit-transition: all .2s;
  transition: all .2s;
}

.book_section .box .detail-box {
  padding: 25px;
}

.book_section .box .detail-box h5 {
  font-weight: 600;
}

.book_section .box .detail-box p {
  font-size: 15px;
}

.book_section .box .detail-box h6 {
  margin-top: 10px;
}

.book_section .box .options {
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-pack: justify;
      -ms-flex-pack: justify;
          justify-content: space-between;
}

.book_section .box .options a {
  width: 40px;
  height: 40px;
  border-radius: 100%;
  background: #ffbe33;
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-pack: center;
      -ms-flex-pack: center;
          justify-content: center;
  -webkit-box-align: center;
      -ms-flex-align: center;
          align-items: center;
}

.book_section .box .options a svg {
  width: 18px;
  height: auto;
  fill: #ffffff;
}

.book_section .box:hover .img-box img {
  -webkit-transform: scale(1.1);
          transform: scale(1.1);
}

        .l1 {
            height:40x;
            width:40px;
             fill: gold;
             

        }
        .sb {
        background-color:whitesmoke;
        border-radius:35px;
        margin:10px;
        padding:15px;
        
        }
        .sb2 {
       background-color:black;
        color: #ffbe33;
        
        }


        
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <asp:Label ID="NoBooksLabel" runat="server" ForeColor="Red" Visible="false"></asp:Label>


    <section class="book_section layout_padding">
    <div class="container">
      <div class="heading_container heading_center">
        <h2>
       <center>BOOKS</center>
        </h2>
      </div>

        <div class="filters-content">
  <div class="row">


      <asp:TextBox ID="TextBox1" runat="server" Placeholder="Search books..." ></asp:TextBox>
      <asp:Button ID="Button1" runat="server" Text="search" OnClick="Button1_Click" CssClass="sb2" style="border-radius:35px" />
      <div class="sb">
      <asp:Repeater ID="Repeater2" runat="server">
          <ItemTemplate>
              <center>
            <p> <asp:Image ID="Image2" runat="server"   ImageUrl='<%# Eval("thumbnail").ToString() %>'/> </p>
           
            <h3><%# Eval("name") %></h3>
            <p>Author: <%# Eval("Author") %></p>
            <p>Price: ₹<%# Eval("Price") %></p>
             <p>isbn: <%# Eval("isbn") %></p>

              <div class="l1">
             <asp:LinkButton ID="LinkButton2" runat="server" CommandArgument='<%# Eval("book_id") %>' OnCommand="LinkButton2_Command" > 
                  <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 456.029 456.029" style="enable-background:new 0 0 456.029 456.029;" xml:space="preserve">
     <g>
       <g>
         <path d="M345.6,338.862c-29.184,0-53.248,23.552-53.248,53.248c0,29.184,23.552,53.248,53.248,53.248
      c29.184,0,53.248-23.552,53.248-53.248C398.336,362.926,374.784,338.862,345.6,338.862z" />
       </g>
     </g>
     <g>
       <g>
         <path d="M439.296,84.91c-1.024,0-2.56-0.512-4.096-0.512H112.64l-5.12-34.304C104.448,27.566,84.992,10.67,61.952,10.67H20.48
      C9.216,10.67,0,19.886,0,31.15c0,11.264,9.216,20.48,20.48,20.48h41.472c2.56,0,4.608,2.048,5.12,4.608l31.744,216.064
      c4.096,27.136,27.648,47.616,55.296,47.616h212.992c26.624,0,49.664-18.944,55.296-45.056l33.28-166.4
      C457.728,97.71,450.56,86.958,439.296,84.91z" />
       </g>
     </g>
     <g>
       <g>
         <path d="M215.04,389.55c-1.024-28.16-24.576-50.688-52.736-50.688c-29.696,1.536-52.224,26.112-51.2,55.296
      c1.024,28.16,24.064,50.688,52.224,50.688h1.024C193.536,443.31,216.576,418.734,215.04,389.55z" />
       </g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
     <g>
     </g>
   </svg></asp:LinkButton>
                  <br /><br /><br />
               </div>
                  </center>
          </ItemTemplate>
      </asp:Repeater>
        </div>



      <asp:Repeater ID="Repeater1" runat="server">
          <ItemTemplate>
              
      <div class="col-sm-6 col-md-4 col-lg-3">
  <div class="box">
    <div>
      <div class="img-box">
          <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("thumbnail").ToString() %>'  />
       
      </div>
      <div class="detail-box">
        <h5><%# Eval("name") %>
          
        </h5>
        
        <div class="options">
          <h6>₹<%# Eval("price") %>
            
          </h6>
               <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("book_id") %>' OnCommand="LinkButton1_Command">   
            <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" viewBox="0 0 456.029 456.029" style="enable-background:new 0 0 456.029 456.029;" xml:space="preserve">
              <g>
                <g>
                  <path d="M345.6,338.862c-29.184,0-53.248,23.552-53.248,53.248c0,29.184,23.552,53.248,53.248,53.248
               c29.184,0,53.248-23.552,53.248-53.248C398.336,362.926,374.784,338.862,345.6,338.862z" />
                </g>
              </g>
              <g>
                <g>
                  <path d="M439.296,84.91c-1.024,0-2.56-0.512-4.096-0.512H112.64l-5.12-34.304C104.448,27.566,84.992,10.67,61.952,10.67H20.48
               C9.216,10.67,0,19.886,0,31.15c0,11.264,9.216,20.48,20.48,20.48h41.472c2.56,0,4.608,2.048,5.12,4.608l31.744,216.064
               c4.096,27.136,27.648,47.616,55.296,47.616h212.992c26.624,0,49.664-18.944,55.296-45.056l33.28-166.4
               C457.728,97.71,450.56,86.958,439.296,84.91z" />
                </g>
              </g>
              <g>
                <g>
                  <path d="M215.04,389.55c-1.024-28.16-24.576-50.688-52.736-50.688c-29.696,1.536-52.224,26.112-51.2,55.296
               c1.024,28.16,24.064,50.688,52.224,50.688h1.024C193.536,443.31,216.576,418.734,215.04,389.55z" />
                </g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
              <g>
              </g>
            </svg>
          </asp:LinkButton>
            
             
        </div>
      </div>
    </div>
  </div>
</div>
          </ItemTemplate>
      </asp:Repeater>

          
             
          
   </div>
          </div>
         
    </div>
  </section>



</asp:Content>
