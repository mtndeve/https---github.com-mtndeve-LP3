<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="Gestion.aspx.cs" Inherits="legal.Gestion" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="centered-page">
        <div class="management-header">
            <div>
                <p class="eyebrow">Gestion documental</p>
                <h1>Pagina de guardado de archivos</h1>
                <asp:Label ID="Label1" runat="server" CssClass="status-message"></asp:Label>
            </div>
            <img src="Imagenes/logo%202.png" alt="Gestion documental legal" />
        </div>

        <section class="form-card wide-card">
            <div class="upload-panel">
                <label>Seleccione el archivo a subir</label>
                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="file-input" />
                <div class="form-actions">
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Guardar" CssClass="button-control" />
                    <asp:Label ID="Label2" runat="server" CssClass="status-message"></asp:Label>
                </div>
            </div>
        </section>

        <section class="table-card">
            <h2>Documentos cargados</h2>
            <div class="table-scroll">
                <asp:GridView ID="GridView1" runat="server" BackColor="#DEBA84" BorderColor="#DEBA84" BorderStyle="None" BorderWidth="1px" CellPadding="3" CellSpacing="2" CssClass="legal-grid">
                    <FooterStyle BackColor="#F7DFB5" ForeColor="#8C4510" />
                    <HeaderStyle BackColor="#A55129" Font-Bold="True" ForeColor="White" />
                    <PagerStyle ForeColor="#8C4510" HorizontalAlign="Center" />
                    <RowStyle BackColor="#FFF7E7" ForeColor="#8C4510" />
                    <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#FFF1D4" />
                    <SortedAscendingHeaderStyle BackColor="#B95C30" />
                    <SortedDescendingCellStyle BackColor="#F1E5CE" />
                    <SortedDescendingHeaderStyle BackColor="#93451F" />
                </asp:GridView>
            </div>
        </section>

        <div class="logout-row">
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Cerrar sesion" CssClass="button-control secondary-button" />
        </div>
    </section>
</asp:Content>
