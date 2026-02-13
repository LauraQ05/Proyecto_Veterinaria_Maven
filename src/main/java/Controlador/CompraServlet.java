package Controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CompraServlet")
public class CompraServlet extends HttpServlet {

   @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    
    // 1. Captura con protección (si el campo no llega, ponemos vacío para evitar el Error 500)
    String cedula = (request.getParameter("txtCedula") != null) ? request.getParameter("txtCedula") : "";
    String nombre = (request.getParameter("txtNombre") != null) ? request.getParameter("txtNombre") : "";
    
    // Captura de ARRAYS (Importante para los artículos dinámicos)
    String[] nombresArt = request.getParameterValues("txtCodigos");
    String[] preciosArt = request.getParameterValues("txtPrecios");
    
    String requiereDom = request.getParameter("chkDomicilio");
    String barrio = (request.getParameter("txtBarrio") != null) ? request.getParameter("txtBarrio") : "";
    
    String mensaje = "";
    double totalFinal = 0;

    try {
        // 2. Lógica de Sumatoria
        if (preciosArt != null) {
            for (String p : preciosArt) {
                if (p != null && !p.trim().isEmpty()) {
                    totalFinal += Double.parseDouble(p.trim());
                }
            }
        }

        // 3. Recargo de Domicilio ($10.000)
        if (requiereDom != null) {
            totalFinal += 10000;
        }

        // 4. Autorelleno de Cliente VIP (Validación de longitud 11)
        if (cedula.equals("12345678901")) {
            nombre = "Cliente VIP Laura";
        }

        mensaje = "¡Formulario Recibido! Cliente: " + nombre + " | TOTAL: $" + (int)totalFinal;
        if (requiereDom != null) mensaje += " | Envío a: " + barrio;

    } catch (NumberFormatException e) {
        mensaje = "Error: Uno de los precios ingresados no es un número válido.";
    } catch (Exception e) {
        mensaje = "Error inesperado: " + e.getMessage();
    }

    // 5. Enviar respuesta
    request.setAttribute("mensaje", mensaje);
    request.getRequestDispatcher("RegistroCompra.jsp").forward(request, response);
}
}