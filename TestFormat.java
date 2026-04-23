
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;
public class TestFormat {
    public static void main(String[] args) {
        DecimalFormatSymbols symbols = new DecimalFormatSymbols();
        symbols.setGroupingSeparator('.');
        DecimalFormat fmt = new DecimalFormat("#,##0'.000'", symbols);
        System.out.println(fmt.format(101));
        System.out.println(fmt.format(25));
        
        DecimalFormat fmt2 = new DecimalFormat("#,##0", symbols);
        fmt2.setMultiplier(1000);
        System.out.println("Multiplier:");
        System.out.println(fmt2.format(101));
        System.out.println(fmt2.format(25));
    }
}

