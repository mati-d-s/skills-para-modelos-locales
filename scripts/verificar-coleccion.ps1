param([string]$Repository = '.', [string]$Ref = 'HEAD')
$ErrorActionPreference = 'Stop'
function Read-Git([string[]]$GitArguments) {
    $result = @(git -C $Repository @GitArguments)
    if ($LASTEXITCODE -ne 0) { throw "Git fallo al leer $Ref (codigo $LASTEXITCODE)." }
    return $result
}
try {
    $commit = Read-Git @('rev-parse', '--verify', '--end-of-options', "${Ref}^{commit}")
    $Ref = [string](@($commit)[0])
    $files = @(Read-Git @('ls-tree', '-r', '--name-only', $Ref))
    $skills = @($files | Where-Object { $_ -match '^skills/[^/]+\.md$' })
    if ($skills.Count -eq 0) { throw 'No se encontraron skills.' }
    $indexes = @{}
    foreach ($doc in @('README.md', 'INDICE-PARA-PEGAR.md')) {
        $lines = @(Read-Git @('show', "${Ref}:$doc"))
        $text = $lines -join "`n"
        $links = @([regex]::Matches($text, '\]\((skills/[^)]+\.md)\)') | ForEach-Object { $_.Groups[1].Value })
        $duplicates = @($links | Group-Object | Where-Object { $_.Count -gt 1 })
        $broken = @($links | Where-Object { $skills -notcontains $_ })
        $unlisted = @($skills | Where-Object { $links -notcontains $_ })
        Write-Output "$doc : $($links.Count) enlaces; $($duplicates.Count) duplicados; $($broken.Count) rotos; $($unlisted.Count) sin listar."
        if ($links.Count -ne $skills.Count -or $duplicates.Count -or $broken.Count -or $unlisted.Count) { throw "Indice inconsistente: $doc" }
        $indexes[$doc] = @($lines | Where-Object { $_ -match '^- \[' }) -join "`n"
        if ($doc -eq 'README.md') {
            $declared = [regex]::Match($text, '\*\*(\d+) guías')
            if (-not $declared.Success -or [int]$declared.Groups[1].Value -ne $skills.Count) { throw 'Contador del README inconsistente.' }
        }
    }
    if ($indexes['README.md'] -ne $indexes['INDICE-PARA-PEGAR.md']) { throw 'Las entradas de los indices difieren.' }
    foreach ($skill in $skills) {
        $lines = @(Read-Git @('show', "${Ref}:$skill"))
        if ($lines.Count -gt 40) { throw "Skill de mas de 40 lineas: $skill" }
    }
    Write-Output "OK: $($skills.Count) skills verificadas en $commit."
    exit 0
} catch {
    Write-Error -Message $_.Exception.Message -ErrorAction Continue
    exit 1
}
