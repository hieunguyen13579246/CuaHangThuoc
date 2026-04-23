import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class FixEncoding {
    public static void main(String[] args) {
        String dbUrl = "jdbc:sqlserver://localhost:1433;databaseName=QuanLyCuaHangThuoc;encrypt=false;trustServerCertificate=true;";
        
        try (Connection conn = DriverManager.getConnection(dbUrl, "sa", "123456")) {
            System.out.println("Connected to DB");
            
            // Fetch all products
            String selectSql = "SELECT MaSP, TenSP FROM SanPham";
            PreparedStatement pstmt = conn.prepareStatement(selectSql);
            ResultSet rs = pstmt.executeQuery();
            
            String updateSql = "UPDATE SanPham SET TenSP = ? WHERE MaSP = ?";
            PreparedStatement updateStmt = conn.prepareStatement(updateSql);
            
            int fixCount = 0;
            while (rs.next()) {
                int maSP = rs.getInt("MaSP");
                String tenSP = rs.getString("TenSP");
                
                // Decode using Windows-1252 / ISO-8859-1 back to bytes, then re-decode as UTF-8
                // We just unconditionally check if it has mojibake characters
                if (tenSP.contains("áº£") || tenSP.contains("á»‘") || tenSP.contains("Ä‘") || tenSP.contains("Ăº") || tenSP.contains("áº·") || tenSP.contains("Ăª") || tenSP.contains("á°£")) {
                    byte[] bytes = tenSP.getBytes("ISO-8859-1");
                    String corrected = new String(bytes, "UTF-8");
                    
                    updateStmt.setString(1, corrected);
                    updateStmt.setInt(2, maSP);
                    updateStmt.executeUpdate();
                    System.out.println("Fixed " + maSP + ": " + tenSP + " -> " + corrected);
                    fixCount++;
                }
            }
            System.out.println("Total fixed: " + fixCount);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
