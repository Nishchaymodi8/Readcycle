<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="viewbook.aspx.cs" Inherits="Readcycle.viewbook" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
  gap: 15px;
}

.book_section .grid .col-sm-6 {
  display: flex;
  justify-content: center;
}
.book_section .grid {
  display: flex;
  flex-wrap: wrap;
  justify-content: center; 
  gap: 15px;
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
  max-height: 185px;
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




.book_section .box:hover .img-box img {
  -webkit-transform: scale(1.1);
          transform: scale(1.1);
}
        
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <section class="book_section layout_padding">
    <div class="container">
      <div class="heading_container heading_center">
        <h2>
       <center>BOOKS</center>
        </h2>
      </div>

        <div class="filters-content">
  <div class="row ">



      <asp:Repeater ID="Repeater1" runat="server">
          <ItemTemplate>
              
      <div class="col-sm-6 col-md-4 col-lg-3">
  <div class="box">
    <div>
      <div class="img-box">
        
         

          <asp:Image ID="Image2" runat="server" ImageUrl='<%# Eval("thumbnail").ToString() %>' />


      </div>
      <div class="detail-box">
        <h5><%# Eval("name") %>
          
        </h5>
        
        <div class="options">
          <h6>₹<%# Eval("price") %>
            
          </h6>
              
            
             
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
