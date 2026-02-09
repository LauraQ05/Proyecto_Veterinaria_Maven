/**
 * Contenido HTML de la pagina
 * @autor Laura Quintana
*/
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pet Stock - Registro de Compra</title>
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
                <li><i class="fas fa-users"></i> Cliente</li>
            </ul>
        </nav>

        <main class="main-content">
            <h1>Formulario de Compra</h1>
            
            //Mensajes de éxito o error
            <div class="sistema-alerta">
                <p>${mensaje}</p>
            </div>

            <form action="CompraServlet" method="POST">
                <div class="form-grid">
                    <div class="input-group">
                        <label>Cédula cliente *</label>
                        <input type="text" name="txtCedula" required placeholder="Ej: 123456789">
                    </div>
                    <div class="input-group">
                        <label>Nombre cliente</label>
                        <input type="text" name="txtNombre" placeholder="Ingresa nombre y apellido">
                    </div>
                    
                    <div class="input-group">
                        <label>Correo</label>
                        <input type="email" name="txtCorreo" placeholder="vetpet@gmail.com">
                    </div>
                    <div class="input-group">
                        <label>Teléfono</label>
                        <input type="text" name="txtTelefono" placeholder="Ingresa 10 digitos">
                    </div>
                    
                    <div class="input-group">
                        <label>Nombre Articulo/Servicio <i class="fas fa-plus-circle icon-add" title="Separe por comas"></i></label>
                        <input type="text" name="txtCodigos" required placeholder="Comida humeda ">
                    </div>
                    <div class="input-group">
                        <label>Precios Unitarios *</label>
                        <input type="text" name="txtPrecios" required placeholder="Ej: 15000, 20000">
                    </div>
                </div>

                <div class="domicilio-box">
                    <label class="checkbox-container">
                        <input type="checkbox" name="chkDomicilio"> 
                        <strong>¿Incluir servicio de domicilio? (Recargo $10.000)</strong>
                    </label>
                </div>

                <fieldset class="domicilio-fields">
                    <legend><i class="fas fa-map-marked-alt"></i> Datos de Envío</legend>
                    <div class="form-grid">
                        <div class="input-group">
                            <label>Dirección de entrega</label>
                            <input type="text" name="txtDireccion">
                        </div>
                        <div class="input-group">
                            <label>Barrio</label>
                            <input type="text" name="txtBarrio">
                        </div>
                        <div class="input-group">
                            <label>Horario preferido</label>
                            <select name="selHorario">
                                <option value="Mañana">Mañana (8:00 AM - 12:00 PM)</option>
                                <option value="Tarde">Tarde (2:00 PM - 6:00 PM)</option>
                            </select>
                        </div>
                    </div>
                </fieldset>

                // SECCIÓN DE BOTONES
                <div class="form-actions">
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-check-circle"></i> Procesar Venta y Calcular
                    </button>
    
                    <button type="button" class="btn-print" onclick="window.print()">
                        <i class="fas fa-print"></i> Imprimir Recibo
                    </button>

                    <button type="reset" class="btn-reset">
                        <i class="fas fa-eraser"></i> Limpiar formulario
                    </button>
                </div>
            </form>
        </main>
    </div>
</body>
</html>