<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="order-report.aspx.cs" Inherits="Readcycle.order_report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <center> 
   <h2>Orders</h2>
    <asp:GridView ID="GridViewOrders" runat="server" AutoGenerateColumns="False" >
        <Columns>
            <asp:BoundField DataField="order_id" HeaderText="Order ID" />
            <asp:BoundField DataField="customer_name" HeaderText="Customer Name" />
            <asp:BoundField DataField="order_date" HeaderText="Order Date" DataFormatString="{0:yyyy-MM-dd}" />
            
        </Columns>
    </asp:GridView>
       <br /><br /><br /><br /><br /><br />
    <h2>Order Details</h2>
    <asp:GridView ID="GridViewOrderDetails" runat="server" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="name" HeaderText="Product Name" />
            <asp:BoundField DataField="price" HeaderText="Price" DataFormatString="{0:C}" />
            <asp:BoundField DataField="quantity" HeaderText="Quantity" />
        </Columns>
    </asp:GridView>

</center>
</asp:Content>
