
import java.sql.*;

public class TestJDBC {
    public static void main(String[] args) throws Exception {
        String url = "jdbc:sqlserver://localhost:1433;databaseName=CuaHangThuoc;encrypt=true;trustServerCertificate=true";
        try (Connection conn = DriverManager.getConnection(url, "sa", "123456");
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT TOP 5 TenNCC FROM NhaCungCap ORDER BY TenNCC")) {
            while (rs.next()) {
                System.out.println(rs.getString(1));
            }
        }
    }
}
