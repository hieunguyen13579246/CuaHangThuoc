
import infrastructure.repository.NhapKhoDAO;
import domain.entity.Batch;
import java.util.List;

public class TestDAO {
    public static void main(String[] args) {
        NhapKhoDAO dao = new NhapKhoDAO();
        List<Batch> batches = dao.getBatchesByMaSP(1);
        for (Batch b : batches) {
            System.out.println("Lô: " + b.getSoLo() + ", NCC: " + b.getTenNCC());
        }
    }
}
