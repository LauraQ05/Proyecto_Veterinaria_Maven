<%-- 
    Document   : resultadojsp
    Created on : 30/01/2026, 12:56:38 a. m.
    Author     : Laura y Sergio
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado - Pet Stock</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="app-container">
        <nav class="sidebar">
            <div class="sidebar-header"><i class="fas fa-paw"></i> Pet Stock</div>
            <ul class="nav-links">
                <li><i class="fas fa-th-large"></i> Home</li>
                <li class="active"><i class="fas fa-file-invoice-dollar"></i> Compra</li>
                <li><i class="fas fa-boxes"></i> Inventario</li>
            </ul>
        </nav>

        <main class="main-content">
            <div class="welcome-card" style="flex-direction: column; text-align: center; padding: 50px;">
                <i class="fas fa-check-circle" style="font-size: 80px; color: #28a745; margin-bottom: 20px;"></i>
                <h1>¡Procesado con éxito!</h1>
                
                <p style="font-size: 1.2rem; margin: 20px 0;">
                    ${mensaje}
                </p>

                <div class="form-actions" style="justify-content: center;">
                    <a href="registroCompra.jsp" class="btn-submit" style="text-decoration: none;">
                        Registrar otra compra
                    </a>
                </div>
            </div>
        </main>
    </div>
</body>
</html>