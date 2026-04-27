$rootDir = "C:\Users\andrew.zubov\Documents\ANTI\EdenPrototype"
$indexHtml = Get-Content -Raw "$rootDir\index.html"
$idx1 = $indexHtml.IndexOf('<section class="hero">')
$idx2 = $indexHtml.IndexOf('<footer class="footer">')

if ($idx1 -lt 0 -or $idx2 -lt 0) {
    Write-Error "Could not find split points in index.html"
    exit
}

$headerTemplate = $indexHtml.Substring(0, $idx1)
$footerTemplate = $indexHtml.Substring($idx2)

$cardTemplate = @"
        <div class="product-card-premium">
            <div class="img-container">
                <div class="heart-icon">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20.8 4.6a5.5 5.5 0 00-7.7 0l-1.1 1-1.1-1a5.5 5.5 0 00-7.8 7.8l1 1 7.9 7.9 7.9-7.9 1-1a5.5 5.5 0 000-7.8z"/></svg>
                </div>
                <span style="color: var(--text-muted); font-size: 0.8rem; font-family: var(--font-mono);">PREMIUM IMAGE</span>
            </div>
            <div class="details">
                <div class="rating" style="color: #ffaa00; font-size: 0.8rem;">★★★★★</div>
                <h3 class="name">{{TITLE}} {{NUM}}</h3>
                <div class="price-row">
                    <span class="price">`$79.00</span>
                    <button class="add-btn">+</button>
                </div>
            </div>
        </div>
"@

$files = Get-ChildItem -Path $rootDir -Filter *.html -Recurse | Where-Object { $_.FullName -ne "$rootDir\index.html" -and $_.FullName -notmatch "generator.ps1" }

foreach ($file in $files) {
    $relPath = $file.FullName.Substring($rootDir.Length + 1)
    $parts = $relPath.Split('\')
    
    $parent = "Shop"
    if ($parts.Count -ge 2) {
        $parent = $parts[0] -replace '-', ' '
        $parent = (Get-Culture).TextInfo.ToTitleCase($parent.ToLower())
    }
    
    $title = $parts[$parts.Count - 2] -replace '-', ' '
    $title = (Get-Culture).TextInfo.ToTitleCase($title.ToLower())

    $cards = ""
    for ($i=1; $i -le 4; $i++) {
        $cards += ($cardTemplate -replace '\{\{TITLE\}\}', $title -replace '\{\{NUM\}\}', "#$i") + "`n"
    }

    $body = @"
    <main class="category-page-main">
        <section class="category-hero">
            <div class="breadcrumb">
                <a href="{{PREFIX}}index.html">Home</a>
                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"/></svg>
                <a href="#">$parent</a>
                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"/></svg>
                <span>$title</span>
            </div>
            <h1 class="category-title">$title</h1>
            <p class="category-description">Our exclusive selection of $title. Engineered for peak performance and sensory excellence.</p>
        </section>

        <div class="filter-bar">
            <div class="filter-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 3H2l8 9.46V19l4 2v-8.54L22 3z"/></svg>
                Filter
            </div>
            <div class="filter-item">
                Sort: Popular
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
            </div>
        </div>

        <div class="product-grid-refined">
$cards
        </div>

        <div class="pagination" style="text-align: center; padding: 3rem 0; color: var(--text-muted); font-size: 0.9rem;">
            Showing 1-4 of 12 Products
        </div>
    </main>
"@

    $depth = $parts.Count - 1
    $prefix = ""
    for ($i = 0; $i -lt $depth; $i++) {
        $prefix += "../"
    }
    
    $content = $body -replace '\{\{PREFIX\}\}', $prefix
    $fullHtml = $headerTemplate + "`n" + $content + "`n" + $footerTemplate
    
    $fullHtml = $fullHtml -replace 'href="(?!http:|https:|#|mailto:|/)([^"]+)"', "href=`"$prefix`$1`""
    $fullHtml = $fullHtml -replace 'src="(?!http:|https:|#|/)([^"]+)"', "src=`"$prefix`$1`""
    
    Set-Content -Path $file.FullName -Value $fullHtml -Force
}
Write-Output "Successfully stylized $(@($files).Count) premium category pages."
