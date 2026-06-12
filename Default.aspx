<%@ Page Title="" Language="C#" MasterPageFile="~/Home.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="legal.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="hero-section">
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <asp:Label ID="Label1" runat="server" CssClass="status-message"></asp:Label>
            <p class="eyebrow">Asesoramiento legal corporativo</p>
            <h1>Bienvenido a Asesoria Legal Global</h1>
            <h2>Soluciones legales seguras y eficientes</h2>
            <p>
                Brindamos asesoramiento juridico para particulares, profesionales y empresas que buscan respaldo confiable para la gestion de sus asuntos y documentacion.
            </p>
            <div class="action-row">
                <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/Registro.aspx" CssClass="button-link primary">Registrarse</asp:HyperLink>
                <asp:HyperLink ID="HyperLink5" runat="server" NavigateUrl="~/Ingreso.aspx" CssClass="button-link secondary">Ingresar</asp:HyperLink>
                <asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/Gestion.aspx" CssClass="button-link ghost">Ir a gestion documental</asp:HyperLink>
            </div>
        </div>
        <aside class="hero-card">
            <img src="Imagenes/logo%203.png" alt="Imagen institucional de Asesoria Legal Global" />
            <h3>No tome decisiones sin evaluar su caso</h3>
            <p>Gestion segura de documentos, acceso ordenado y acompanamiento profesional.</p>
        </aside>
    </section>

    <section class="content-grid">
        <article class="info-card">
            <div class="card-icon">01</div>
            <h3>Nuestros servicios</h3>
            <ul class="check-list">
                <li>Asesoramiento en temas legales generales.</li>
                <li>Gestion y almacenamiento seguro de documentacion.</li>
                <li>Seguimiento y organizacion de expedientes digitales.</li>
                <li>Atencion personalizada para cada cliente.</li>
            </ul>
        </article>

        <article class="info-card accent-card">
            <div class="card-icon">02</div>
            <h3>Plataforma de Gestion Documental</h3>
            <p>A traves de nuestro sistema podra registrarse, iniciar sesion, cargar documentos legales y mantener su informacion protegida.</p>
        </article>
    </section>

    <section class="statement-panel">
        <div>
            <p class="eyebrow">Confidencialidad y respaldo</p>
            <h3>Compromiso con nuestros clientes</h3>
        </div>
        <p>
            Trabajamos con profesionalismo, confidencialidad y responsabilidad, garantizando la proteccion de la informacion y la calidad del servicio brindado.
        </p>
    </section>
</asp:Content>
