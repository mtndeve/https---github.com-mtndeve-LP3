<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="Ingreso.aspx.cs" Inherits="legal.Ingreso" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="auth-layout">
        <div class="login-card">
            <div class="login-brand">
                <img src="Imagenes/logo%20Empresa.png" alt="Asesoria Legal Global" />
                <p class="eyebrow">Acceso seguro</p>
                <h1>Iniciar sesion</h1>
            </div>

            <div class="form-field">
                <label>Usuario</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="text-input"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Falta el nombre del usuario" ForeColor="Maroon" CssClass="validation-message"></asp:RequiredFieldValidator>
            </div>
            <div class="form-field">
                <label>Contrasena</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" CssClass="text-input"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Falta la contrasena" ForeColor="Maroon" CssClass="validation-message"></asp:RequiredFieldValidator>
            </div>
            <div class="form-actions vertical-actions">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Ingresar" CssClass="button-control" />
                <asp:Label ID="Label1" runat="server" CssClass="status-message"></asp:Label>
            </div>
        </div>
    </section>
</asp:Content>
