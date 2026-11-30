$SecurePat = Read-Host "Azure DevOps PAT" -AsSecureString
$Ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecurePat)

try {
    $Pat = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($Ptr)
    $Encoded = [Convert]::ToBase64String(
        [Text.Encoding]::UTF8.GetBytes("user:$Pat")
    )
    [Environment]::SetEnvironmentVariable("PERSONAL_ACCESS_TOKEN", $Encoded, "User")
    $env:PERSONAL_ACCESS_TOKEN = $Encoded
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($Ptr)
    Remove-Variable Pat, Encoded -ErrorAction SilentlyContinue
}
