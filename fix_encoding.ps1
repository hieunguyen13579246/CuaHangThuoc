
$connString = "Server=localhost;Database=QuanLyCuaHangThuoc;User Id=sa;Password=123456;"
$conn = New-Object System.Data.SqlClient.SqlConnection($connString)
$conn.Open()

$selectCmd = $conn.CreateCommand()
$selectCmd.CommandText = "SELECT MaSP, TenSP FROM SanPham"
$reader = $selectCmd.ExecuteReader()

$updates = @()

while ($reader.Read()) {
    $maSP = $reader.GetInt32(0)
    $tenSP = $reader.GetString(1)
    
    if ($tenSP -like "**") {
        # Fix the corrupted output we just wrote!
        # ... Wait, actually I can just run the SQL update to replace the string manually now that I know exactly what it says!
    }
}
$reader.Close()
$conn.Close()

