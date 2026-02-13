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
            
            <div class="sistema-alerta"><p>${mensaje}</p></div>

            <form action="CompraServlet" method="POST" id="formCompra">
                
                <div class="form-grid">
                    <div class="input-group">
                        <label>Cédula cliente *</label>
                        <input type="text" name="txtCedula" id="cedula" required maxlength="10" minlength="6" placeholder="Ej: 1234567890">
                    </div>
                    <div class="input-group">
                        <label>Nombre cliente * </label>
                        <input type="text" name="txtNombre" id="nombre" required maxlength="50" placeholder="Nombre y Apellido">
                    </div>
                    <div class="input-group">
                        <label>Correo * </label>
                        <input type="email" name="txtCorreo" id="correo" required placeholder="ejemplo@correo.com">
                    </div>
                    <div class="input-group">
                        <label>Teléfono * </label>
                        <input type="text" name="txtTelefono" id="telefono" required maxlength="10" minlength="10" pattern="[0-9]+">
                    </div>
                </div>

                <h3 style="margin-top:25px; color:var(--primary-color);">Artículos y Servicios 
                    <button type="button" id="btnAddArt" class="icon-add" style="border:none; background:none; cursor:pointer;">
                        <i class="fas fa-plus-circle"></i>
                    </button>
                </h3>
                
                <div id="contenedor-articulos">
                    <div class="form-grid articulo-fila" style="margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 15px;">
                        <div class="input-group">
                            <label>Nombre Artículo/Servicio * </label>
                            <input type="text" name="txtCodigos" required maxlength="60" list="listaArticulos" placeholder="Escriba para buscar...">
                        </div>
                        <div class="input-group">
                            <label>Precio Unitario *</label>
                            <input type="number" name="txtPrecios" required class="precio-input" placeholder="Ej: 15000">
                        </div>
                    </div>
                </div>

                <datalist id="listaArticulos">
                    <option value="Consulta Veterinaria">
                    <option value="Vacunación Triple">
                    <option value="Comida Húmeda Adulto">
                    <option value="Baño y Peluquería">
                    <option value="Desparasitante">
                </datalist>

                <div class="domicilio-box">
                    <label class="checkbox-container">
                        <input type="checkbox" name="chkDomicilio" id="chkDomicilio"> 
                        <strong>¿Incluir servicio de domicilio? (Recargo $10.000)</strong>
                    </label>
                </div>

                <fieldset id="campos-domicilio" class="domicilio-fields" style="display: none;">
                    <legend><i class="fas fa-map-marked-alt"></i> Datos de Envío</legend>
                    <div class="form-grid">
                        <div class="input-group">
                            <label>Dirección de entrega * </label>
                            <input type="text" name="txtDireccion" maxlength="30" class="dom-req">
                        </div>
                        <div class="input-group">
                            <label>Barrio * </label>
                            <input type="text" name="txtBarrio" maxlength="20" class="dom-req">
                        </div>
                        <div class="input-group">
                            <label>Fecha Requerida *</label>
                            <input type="date" name="txtFecha" class="dom-req">
                        </div>
                        <div class="input-group">
                            <label>Horario *</label>
                            <select name="selHorario">
                                <option value="Mañana">Mañana (8:00 AM - 12:00 PM)</option>
                                <option value="Tarde">Tarde (2:00 PM - 6:00 PM)</option>
                            </select>
                        </div>
                        <div class="input-group" style="grid-column: span 2;">
                            <label>Detalles de entrega </label>
                            <input type="text" name="txtDetalles" maxlength="20" placeholder="Ej: Apto 402">
                        </div>
                    </div>
                </fieldset>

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

    <script>
        // 1. Mostrar/Ocultar campos de domicilio
        const chkDomicilio = document.getElementById('chkDomicilio');
        const seccionDom = document.getElementById('campos-domicilio');
        const inputsDom = document.querySelectorAll('.dom-req');

        chkDomicilio.addEventListener('change', function() {
            if(this.checked) {
                seccionDom.style.display = 'block';
                inputsDom.forEach(i => i.required = true);
            } else {
                seccionDom.style.display = 'none';
                inputsDom.forEach(i => i.required = false);
            }
        });

        // 2. Agregar nuevos campos de artículos con el botón (+)
        const btnAdd = document.getElementById('btnAddArt');
        const contenedor = document.getElementById('contenedor-articulos');

        btnAdd.addEventListener('click', function() {
            const nuevaFila = document.createElement('div');
            nuevaFila.className = 'form-grid articulo-fila';
            nuevaFila.style = "margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 15px;";
            nuevaFila.innerHTML = `
                <div class="input-group">
                    <label>Nombre Artículo/Servicio *</label>
                    <input type="text" name="txtCodigos" required maxlength="60" list="listaArticulos">
                </div>
                <div class="input-group">
                    <label>Precio Unitario (Entero) *</label>
                    <input type="number" name="txtPrecios" required class="precio-input">
                </div>
            `;
            contenedor.appendChild(nuevaFila);
        });

        // 3. Autocompletar simulado con la cédula 12345678901
        document.getElementById('cedula').addEventListener('blur', function() {
            if(this.value === '12345678901') {
                document.getElementById('nombre').value = "Cliente VIP Laura";
                document.getElementById('correo').value = "vip@laura.com";
                document.getElementById('telefono').value = "3105554433";
            }
        });
    </script>
</body>
</html>