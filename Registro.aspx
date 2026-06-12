<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="legal.Registro" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="centered-page">
        <div class="section-heading">
            <p class="eyebrow">Alta de cliente</p>
            <h1>Registro de usuarios</h1>
            <p>Complete sus datos para acceder a la plataforma de gestion documental.</p>
        </div>

        <div class="split-layout">
            <aside class="visual-panel">
                <img src="Imagenes/logo%20Empresa.png" alt="Identidad de Asesoria Legal Global" />
                <h2>Acceso a servicios legales digitales</h2>
                <p>Un espacio ordenado para administrar informacion sensible con una experiencia clara y profesional.</p>
            </aside>

            <div class="form-card">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Usuario</label>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="*Usuario Requerido" ForeColor="#990000" CssClass="validation-message"></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-field">
                        <label>Nombre</label>
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*Nombre Requerido" ForeColor="Maroon" ControlToValidate="TextBox2" CssClass="validation-message"></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-field">
                        <label>Apellido</label>
                        <asp:TextBox ID="TextBox3" runat="server" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*Apellido Requirido" ForeColor="Maroon" ControlToValidate="TextBox3" CssClass="validation-message"></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-field">
                        <label>Correo electronico</label>
                        <asp:TextBox ID="TextBox4" runat="server" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*Correo Requirido" ForeColor="Maroon" ControlToValidate="TextBox4" CssClass="validation-message"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox4" ErrorMessage="No tiene el formato adecuado" ForeColor="Maroon" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="validation-message"></asp:RegularExpressionValidator>
                    </div>
                    <div class="form-field">
                        <label>Edad</label>
                        <asp:TextBox ID="TextBox5" runat="server" TextMode="Number" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="*Edad Requerida" ForeColor="Maroon" ControlToValidate="TextBox5" CssClass="validation-message"></asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ClientIDMode="Static" ControlToValidate="TextBox5" ErrorMessage="Solo se permite mayores de 15 y menores de 100" ForeColor="Maroon" MaximumValue="100" MinimumValue="15" Type="Integer" CssClass="validation-message"></asp:RangeValidator>
                    </div>
                    <div class="form-field">
                        <label>Contrasena</label>
                        <asp:TextBox ID="TextBox6" runat="server" TextMode="Password" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="*Contrasena Requierida" ForeColor="Maroon" ControlToValidate="TextBox6" CssClass="validation-message"></asp:RequiredFieldValidator>
                    </div>
                    <div class="form-field full-field">
                        <label>Repita la Contrasena</label>
                        <asp:TextBox ID="TextBox7" runat="server" style="margin-bottom: 0px" TextMode="Password" CssClass="text-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="*Repita Contrasena por favor" ForeColor="Maroon" ControlToValidate="TextBox7" CssClass="validation-message"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="TextBox6" ControlToValidate="TextBox7" ErrorMessage="Las Contrasenas no coinciden" ForeColor="Maroon" CssClass="validation-message"></asp:CompareValidator>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="Button1" runat="server" Text="Registrar" OnClick="Button1_Click" CssClass="button-control" />
                    <asp:Label ID="Label1" runat="server" CssClass="status-message"></asp:Label>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
