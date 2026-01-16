<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="Readcycle.cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<center>
    <h2>Shopping Cart</h2>
   <div class="sc">
       
    <asp:GridView ID="GridViewCart" runat="server" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="name" HeaderText="Book Name" />
            <asp:BoundField DataField="price" HeaderText="Price" />
            <asp:BoundField DataField="quantity" HeaderText="Quantity" />
           
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Button ID="RemoveButton" runat="server" Text="Remove" CommandArgument='<%# Eval("book_id") %>' OnClick="RemoveFromCart_Click" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <br />
         
      
    
    <asp:Button ID="CheckoutButton"  runat="server" Text="Checkout" OnClick="Checkout_Click" />
        </div>
</center>
</asp:Content>
