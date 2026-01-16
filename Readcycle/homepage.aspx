<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="Readcycle.homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .strip {
        background-color:aquamarine;
        height:200px;
        width:1200px;
        margin:5px;
        padding:55px;
        border-radius:35px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<br /><br /><br />
    <link href="ourcss.css" rel="stylesheet" />

   
    <div class="container">
        
         <div class="row">
     <div class="col-md-7">
         <h1>READ-CYCLE</h1>
        READ-CYCLE is website for online buying book.An online book-buying website is a convenient platform that allows users to browse,
                purchase, and  order books from a vast collection of titles.
                These websites offer a diverse range of books, including fiction, non-fiction, academic, self-help, and children's literature,
                catering to readers of all interests and age groups. With user-friendly search filters and customer reviews, online book stores make it easy for buyers to find the perfect book.
                this platforms also provide books along with doorstep delivery options for physical copies. Secure payment methods services further enhance the shopping experience, making online book-buying a preferred choice for book lovers.</h6>
        
            </div>

             <div class="col-md-1">


             </div>
              <div class="col-md-1">
     
     <img src="imgs/41289.jpg" width="300px" height="300px"  style="border-radius:35px" />
     
             </div>
     </div>
     
 </div>


    <br /><br /><br />
    <br /><br /><br />
    <br /><br /><br />
    


    <div class="container">

         <div class="row">
                                   <div class="col-md-3">

<img src="imgs/powned 1.jpg" width="300px" height="300px" class="im1" style="border-radius:35px" />

        </div>
             <div class="col-md-2">


</div>
             
     <div class="col-md-5">
        <div class="p2">
        Ever wanted to buy a book but could not because it was too expensive? worry not! because Readcycle is here! Readcycle, these days in news,is being called as the Robinhood of the world of books.</h6>
        </div>
            </div>

             
              
     </div>
     
 </div>

    <br /><br /><br />
    <center>
    <div class="po" >
    
    <h2>PRE-OWNED BOOKS</h2>
        <hr />
        <h5>Preowned books, also known as second-hand or used books, have long been a favorite among avid readers, students, and collectors. They offer a cost-effective way to build a personal library while also promoting sustainability by extending the life cycle of printed materials.</h5>

        <h5>Preowned books are a fantastic way to enjoy literature affordably while supporting sustainable reading habits. Whether you're a student looking for budget-friendly textbooks, a collector seeking rare editions, or a book lover wanting to expand your library, second-hand books offer an enriching and eco-friendly solution.</h5>

    
    </div>
        <br /><br />
        <div>
            <h3>TO VIEW OUR BOOKS</h3>
            <asp:LinkButton ID="LinkButton1" CssClass="btn btn-success" OnClick="LinkButton1_Click" runat="server">click here</asp:LinkButton>
        </div>
        <br /><br /><br />

        <div class="strip">
        <div class="row">
           
            <div class="col-md-2">

            </div>
             <div class="col-md-2">
                <image src="imgs/delivery-truck.png" width="50px" height="50px"> <h6>Free Delivery</h6></image>
 </div>
                        <div class="col-md-1">
              
</div>
             <div class="col-md-2">
        <image  src="imgs/cash-on-delivery.png" width="50px" height="50px">  <h6>Cash on Delivery</h6></image>
 </div>
                                    <div class="col-md-1">
              
</div>
             <div class="col-md-2">
              <image  src="imgs/verified.png" width="50px" height="50px"> <h6>Original Products</h6></image>  
 </div>
            <div class="col-md-2">

</div>
             <div class="col-md-2">

 </div>
        </div>
   </div>
    </center>
</asp:Content>
