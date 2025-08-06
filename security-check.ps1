# Script de verification de securite avant push (PowerShell)
# Executer avec : .\security-check.ps1

Write-Host "VERIFICATION DE SECURITE EN COURS..." -ForegroundColor Blue

$errors = 0

Write-Host "Verification des fichiers sensibles..." -ForegroundColor Yellow

# Verifier que les fichiers .env sensibles ne sont pas trackes
$sensitiveDotEnvFiles = git ls-files | Where-Object { $_ -match "\.(env\.dev|env\.test|env\.prod|env\.local)$" }

if ($sensitiveDotEnvFiles) {
    Write-Host "ERREUR: Fichiers .env sensibles trackes par Git!" -ForegroundColor Red
    $sensitiveDotEnvFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    $errors++
} else {
    Write-Host "OK: Aucun fichier .env sensible tracke" -ForegroundColor Green
}

# Verifier la presence de mots-cles sensibles dans les fichiers trackes
Write-Host "Recherche de secrets dans le code..." -ForegroundColor Yellow

$sensitivePatterns = @("password", "secret", "key", "token", "api_key", "private_key")
$trackedFiles = git ls-files | Where-Object { $_ -notmatch "\.(md|txt|example)$" }

$suspiciousFiles = @()
foreach ($file in $trackedFiles) {
    if (Test-Path $file) {
        $content = Get-Content $file -Raw -ErrorAction SilentlyContinue
        if ($content) {
            foreach ($pattern in $sensitivePatterns) {
                if ($content -match $pattern) {
                    $suspiciousFiles += $file
                    break
                }
            }
        }
    }
}

if ($suspiciousFiles) {
    Write-Host "ERREUR: Mots-cles sensibles detectes dans:" -ForegroundColor Red
    $suspiciousFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    $errors++
} else {
    Write-Host "OK: Aucun mot-cle sensible detecte" -ForegroundColor Green
}

# Verifier que .gitignore contient les patterns de securite
Write-Host "Verification du .gitignore..." -ForegroundColor Yellow

$requiredPatterns = @("/.env.dev", "/.env.test", "/.env.prod", "/.env.local")
$gitignoreContent = Get-Content .gitignore -Raw

foreach ($pattern in $requiredPatterns) {
    if ($gitignoreContent -notmatch [regex]::Escape($pattern)) {
        Write-Host "ERREUR: Pattern manquant dans .gitignore: $pattern" -ForegroundColor Red
        $errors++
    }
}

if ($errors -eq 0) {
    Write-Host "TOUTES LES VERIFICATIONS SONT OK!" -ForegroundColor Green
    Write-Host "Votre code est pret pour etre pushe en toute securite" -ForegroundColor Green
} else {
    Write-Host "$errors erreur(s) de securite detectee(s)" -ForegroundColor Red
    Write-Host "Corrigez les erreurs avant de pusher!" -ForegroundColor Yellow
    exit 1
}

# Afficher les fichiers qui vont etre commites
Write-Host ""
Write-Host "Fichiers prets pour le commit:" -ForegroundColor Blue
git diff --cached --name-only
git ls-files --others --exclude-standard
