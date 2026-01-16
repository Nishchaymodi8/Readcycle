<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="invoice.aspx.cs" Inherits="Readcycle.invoice" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .invoice-container {
            max-width: 800px;
            margin: auto;
            padding: 20px;
            border: 1px solid #ddd;
            background: #fff;
        }
        .invoice-header {
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="invoice-container">
        <div class="invoice-header">
            <h2>Invoice</h2>
            <p>Order ID: <%= Request.QueryString["orderId"] %></p>
        </div>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Item</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>
               
                <asp:Repeater ID="invoiceRepeater" runat="server">
        <ItemTemplate>
            <tr>
                <td><%# Eval("name") %></td>
                <td><%# Eval("quantity") %></td>
                <td>₹<%# Eval("price") %></td>
                <td><%# Eval("total") %></td>
            </tr>
        </ItemTemplate>
    </asp:Repeater>
            </tbody>
        </table>
        <button class="btn btn-primary" onclick="window.print();">Print Invoice</button>
    </div>
</asp:Content>
