<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="categories.aspx.cs" Inherits="Readcycle.categories" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
    .food_section .filters_menu {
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
.food_section .filters_menu li {
  padding: 7px 25px;
  cursor: pointer;
  border-radius: 25px;
}

.food_section .filters_menu li.active {
  background-color: #222831;
  color: maroon;
}

.food_section .box {
  position: relative;
  margin-top: 25px;
  background-color: #ffffff;
  border-radius: 10px;
  color: maroon;
  border-radius: 15px;
  overflow: hidden;
  background: linear-gradient(to bottom, #f1f2f3 25px, #222831 25px);
}

.food_section .box .img-box {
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

.food_section .box .img-box img {
  max-width: 100%;
  max-height: 145px;
  -webkit-transition: all .2s;
  transition: all .2s;
}

.food_section .box .detail-box {
  padding: 25px;
}

.food_section .box .detail-box h5 {
  font-weight: 600;
}

.food_section .box .detail-box p {
  font-size: 15px;
}

.food_section .box .detail-box h6 {
  margin-top: 10px;
}

.food_section .box .options {
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-pack: justify;
      -ms-flex-pack: justify;
          justify-content: space-between;
}

.food_section .box .options a {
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

.food_section .box .options a svg {
  width: 18px;
  height: auto;
  fill: #ffffff;
}

.food_section .box:hover .img-box img {
  -webkit-transform: scale(1.1);
          transform: scale(1.1);
}
        
       

</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="food_section layout_padding" >
    <div class="container">
      <div class="heading_container heading_center">
        <h2>
          <center> BOOK CATEGORIES </center>
        </h2>
      </div>

      <div class="filters-content">
        <div class="row ">
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
                
                 <a href="ficition.aspx">  <h1>FICTION</h1> </a>
                </div>
                
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">

<a href="user-profile.aspx"> <h1>
    NOVEL
 </h1></a>
                </div>
              
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
<a href="user-profile.aspx"><h1>
  MYSTRY & THRILLER
</h1></a>

                </div>
               
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
                    <a href="user-profile.aspx"><h1>
   ROMANCE
 </h1></a>

                </div>
               
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">

                   <a href="user-profile.aspx">  <h1>
   CHILDREN BOOKS
 </h1></a>
                </div>
               
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
<a href="user-profile.aspx">  <h1>
    HISTORICAL
  </h1></a>
                </div>
                
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
      <a href="user-profile.aspx">           <h1>
  EDUCATIONAL
</h1> </a>
                </div>
              
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
       <a href="user-profile.aspx">            <h1>
   COMIC
 </h1></a>
                </div>
                
              </div>
            </div>
          </div>
          <div class="col-sm-6 col-md-4 col-lg-3">
            <div class="box">
              <div>
                <div class="img-box">
         <a href="user-profile.aspx">         <h1>
    RELIGIOUS
  </h1>  </a>
                </div>
               
              </div>
            </div>
          </div>
        </div>
      </div>
      
    </div>
  </section>


</asp:Content>
