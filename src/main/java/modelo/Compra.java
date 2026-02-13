package modelo;

public class Compra {
    private String cedula;
    private double subtotal;
    private boolean domicilio;

    public Compra(String cedula, double subtotal, boolean domicilio) {
        this.cedula = cedula;
        this.subtotal = subtotal;
        this.domicilio = domicilio;
    }

    public double calcularTotalFinal() {
        return domicilio ? subtotal + 10000 : subtotal;
    }

    public String getCedula() { return cedula; }
}