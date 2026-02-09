package modelo;

/**
 * Entidad que representa una transacción de Compra en Pet Stock.
 * Cumple con los estándares de encapsulamiento para el patrón MVC.
 */
public class Compra {
    private String cedula;
    private double total;

    // Constructor para inicializar la compra con los datos procesados
    public Compra(String cedula, double total) {
        this.cedula = cedula;
        this.total = total;
    }

    // Métodos Getter para acceder a la información desde otros componentes
    public String getCedula() { return cedula; }
    public double getTotal() { return total; }
}