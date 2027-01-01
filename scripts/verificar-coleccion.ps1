#requires -Version 7.0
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
        $indexes[$doc] = @($lines | Where-Object { $_ -match '^- \[[^\]]+\]\(skills/' }) -join "`n"
        if ($doc -eq 'README.md') {
            $declared = [regex]::Match($text, '\*\*(\d+) guías')
            if (-not $declared.Success -or [int]$declared.Groups[1].Value -ne $skills.Count) { throw 'Contador del README inconsistente.' }
        }
    }
    if ($indexes['README.md'] -ne $indexes['INDICE-PARA-PEGAR.md']) { throw 'Las entradas de los indices difieren.' }
    foreach ($skill in $skills) {
        $lines = @(Read-Git @('show', "${Ref}:$skill"))
        if ($lines.Count -gt 40) { throw "Skill de mas de 40 lineas: $skill" }
        $slug = [IO.Path]::GetFileNameWithoutExtension($skill)
        if ($slug -cnotmatch '^[a-z0-9]+(?:-[a-z0-9]+)*$' -or $lines[0] -cnotmatch ('^# ' + [regex]::Escape($slug) + ' — \S.*$')) { throw "Titulo o slug invalido: $skill" }
        $body = @($lines | Where-Object { $_.Trim() -ne '' } | Select-Object -Skip 1)
        if ($body.Count -lt 5 -or $body[0] -cnotmatch '^- Usarla .+' -or $body[1] -cnotmatch '^- NO usarla .+') { throw "Falta alcance de uso: $skill" }
        $steps = @($body | Where-Object { $_ -cmatch '^- Paso [1-9][0-9]*: .+' })
        $edges = @($body | Where-Object { $_ -cmatch '^- Error común [1-3]: .+' })
        if ($steps.Count -eq 0 -or $edges.Count -lt 2 -or $edges.Count -gt 3 -or $body.Count -ne (2 + $steps.Count + $edges.Count)) { throw "Plantilla incompleta: $skill" }
        for ($i = 0; $i -lt $steps.Count; $i++) {
            if ($body[2 + $i] -cnotmatch ('^- Paso ' + ($i + 1) + ': .+')) { throw "Pasos fuera de orden: $skill" }
        }
        for ($i = 0; $i -lt $edges.Count; $i++) {
            if ($body[2 + $steps.Count + $i] -cnotmatch ('^- Error común ' + ($i + 1) + ': .+')) { throw "Errores comunes fuera de orden: $skill" }
        }
        $text = $lines -join "`n"
        if ($text -match '(?i)(?<![a-z0-9])[a-z]:[\\/]|\\\\[^\\\s]+\\|(?<![a-z0-9:])/(?:home|Users|root|tmp|etc|var|usr|opt|mnt|media)(?:/|\b)') { throw "Ruta absoluta en skill: $skill" }
    }
    Write-Output "OK: $($skills.Count) skills verificadas en $commit."
    exit 0
} catch {
    Write-Error -Message $_.Exception.Message -ErrorAction Continue
    exit 1
}
