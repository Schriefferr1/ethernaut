# PowerShell 循环，用于自动执行 10 次
foreach ($i in 1..10) {
    Write-Host "--- 正在尝试第 $i / 10 次攻击 ---"
    
    # 运行脚本，使用 --password-file 自动输入密码
     cast send  0x0A6A19e7965b5Ea91331d16752EeDC529db77B38  "attack()" --rpc-url https://eth-sepolia.g.alchemy.com/v2/ukIlrwMQTs0XYq3WUo5Ep --account a --password-file ./pass.txt
    
    # 检查是否是最后一次，如果不是，则等待
    if ($i -lt 8) {
        Write-Host "--- 尝试 $i 完成。等待 20 秒，等待下一个区块... ---"
        # 等待 20 秒 (Sepolia 区块时间约 12 秒)
       
    }
}

Write-Host "--- 自动攻击完成！---"