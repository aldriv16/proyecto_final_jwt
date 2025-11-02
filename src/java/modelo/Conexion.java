package modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    
    public final String puerto = "3306";
    public final String bd = "db_final";
    public final String urlConexion = String.format("jdbc:mysql://localhost:%s/%s?serverTimezone=UTC", puerto, bd);
    public final String usuario = "root";
    public final String contra = "Aa50168497";
    public final String jdbc = "com.mysql.cj.jdbc.Driver";
    public Connection conexionBD;
    
    // MÉTODO ESTÁTICO CORREGIDO
    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/db_final?serverTimezone=UTC";
            Connection connection = DriverManager.getConnection(url, "root", "Aa50168497");
            System.out.println("✅ Conexión a BD establecida exitosamente");
            return connection;
        } catch (ClassNotFoundException | SQLException ex) {
            System.out.println("❌ Error en conexión: " + ex.getMessage());
            ex.printStackTrace();
            return null;
        }
    }
    
    public void abrirConexion(){
        try {
            Class.forName(jdbc);
            conexionBD = DriverManager.getConnection(urlConexion, usuario, contra);
            System.out.println("Conexion Exitosa");
        }catch (ClassNotFoundException | SQLException ex) {
            System.out.println("Algo salio mal: " + ex.getMessage());
        }
    }
    
    public void cerrarConexion(){
        try {
            if (conexionBD != null && !conexionBD.isClosed()) {
                conexionBD.close();
            }
        } catch (SQLException ex) {
            System.out.println("Algo salio mal: " + ex.getMessage());
        }
    }
}