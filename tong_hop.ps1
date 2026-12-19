# Script: tong_hop.ps1
# Tac gia: Luong Thanh Thu
# Ngay tao: 19-12-2026
Write-Host "Dang tao bao cao..."
"=== BAO CO SU CAO WEBSITE ===" > logs/.tong_hop.txt
Get-content logs/visit.log |Select-String "status=404" >> logs/tong_hop.txt
Get-content logs/visit.log |Select-String "status=500" |Measure-Object >> logs/tong_hop.txt
Write-Host "Hoan thanh!"
