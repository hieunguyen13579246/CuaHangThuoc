import javax.swing.*;
import javax.swing.event.*;
import java.awt.*;
public class TestTextField {
    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> {
            JFrame f = new JFrame();
            JTextField field = new JTextField();
            addMoneyField(field);
            f.add(field);
            f.setSize(200, 100);
            f.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
            f.setVisible(true);
        });
    }
    private static void addMoneyField(JTextField field) {
        field.getDocument().addDocumentListener(new DocumentListener() {
            private boolean updating = false;
            public void insertUpdate(DocumentEvent e) { formatMoney(); }
            public void removeUpdate(DocumentEvent e) { formatMoney(); }
            public void changedUpdate(DocumentEvent e) {}
            private void formatMoney() {
                if (updating) return;
                updating = true;
                SwingUtilities.invokeLater(() -> {
                    try {
                        String raw = field.getText().replace(\",\", \"\").replace(\".\", \"\").trim();
                        if (raw.isEmpty()) { updating = false; return; }
                        long val = Long.parseLong(raw);
                        int pos = field.getCaretPosition();
                        int oldLen = field.getText().length();
                        field.setText(String.format(\"%,d\", val));
                        int newLen = field.getText().length();
                        int newPos = Math.max(0, Math.min(pos + (newLen - oldLen), newLen));
                        field.setCaretPosition(newPos);
                    } catch (Exception ignored) {
                    } finally {
                        updating = false;
                    }
                });
            }
        });
    }
}
