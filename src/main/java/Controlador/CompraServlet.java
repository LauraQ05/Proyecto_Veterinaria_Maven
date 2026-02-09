package Controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet principal de Pet Stock.
 * Desarrollado por: Laura
 */
@WebServlet("/CompraServlet")
public class CompraServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // --- 1. CAPTURA DE PARÁMETROS ---
        String cedula = request.getParameter("txtCedula");
        String nombre = request.getParameter("txtNombre");
        String correo = request.getParameter("txtCorreo");
        String telefono = request.getParameter("txtTelefono");
        String listaPrecios = request.getParameter("txtPrecios");
        String requiereDom = request.getParameter("chkDomicilio");
        String direccion = request.getParameter("txtDireccion");
        String barrio = request.getParameter("txtBarrio");
        
        String mensaje;
        double totalFacturado = 0;

        // REGLAS DE VALIDACIÓN

        // Validación de contacto: Al menos Correo o Teléfono
        boolean contactoOk = (correo != null && !correo.isEmpty()) || (telefono != null && !telefono.isEmpty());
        
        // Validación de domicilio: Si el check está activo, dirección y barrio son obligatorios
        boolean domicilioIncompleto = (requiereDom != null) && (direccion == null || direccion.isEmpty() || barrio == null || barrio.isEmpty());

        if (!contactoOk) {
            mensaje = "Error: Por seguridad, debe ingresar Correo o Teléfono para contactarlo.";
        } 
        else if (domicilioIncompleto) {
            mensaje = "Error: Para el servicio de domicilio, la dirección y el barrio son campos obligatorios.";
        } 
        else {
            try {
                // LÓGICA DE CLIENTE FRECUENTE
                if (cedula != null && cedula.equals("123")) {
                    nombre = "Cliente VIP (Laura)";
                } else if (nombre == null || nombre.isEmpty()) {
                    nombre = "Cliente General";
                }

                // CÁLCULO DE SUMATORIA MULTI-PRODUCTO
                if (listaPrecios != null && !listaPrecios.isEmpty()) {
                    String[] preciosArr = listaPrecios.split(",");
                    for (String p : preciosArr) {
                        totalFacturado += Double.parseDouble(p.trim());
                    }
                }

                // RECARGO POR SERVICIO DE DOMICILIO
                if (requiereDom != null) {
                    totalFacturado += 10000;
                }

                mensaje = "¡Venta Exitosa! Cliente: " + nombre + " (CC: " + cedula + ")";
                mensaje += " | TOTAL A PAGAR: $" + totalFacturado;
                
                if (requiereDom != null) {
                    mensaje += " | Envío programado al barrio: " + barrio;
                }

            } catch (NumberFormatException e) {
                mensaje = "Error: Use solo números y comas en los precios (ej: 15000, 20000).";
            }
        }

        // ENVÍO RESULTADOS
        request.setAttribute("mensaje", mensaje);
        request.getRequestDispatcher("resultado.jsp").forward(request, response);
    }
}