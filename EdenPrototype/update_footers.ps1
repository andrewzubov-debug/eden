$root = Get-Location
$headerTemplate = @"
    <!-- Navigation -->
    <header class="navbar">
        <div class="nav-container">
            <div class="nav-content-wrapper">
                <div class="nav-top-row">
                <a href="{BASE}index.html" class="logo">EDEN<span>FANTASYS</span></a>
                    <div class="search-bar">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35"/></svg>
                        <input type="text" class="search-input" placeholder="e.g. vibrator, masturbator">
                    </div>
                    <div class="nav-actions">
                        <button class="icon-btn" title="Account">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                        </button>
                        <button class="icon-btn" title="Cart">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 20a1 1 0 100-2 1 1 0 000 2zm10 0a1 1 0 100-2 1 1 0 000 2zm-9.8-15H20l-1.6 8H9.4L6.1 2H2"/></svg>
                        </button>
                        <button class="mobile-toggle" id="mobile-toggle" aria-label="Toggle Navigation">
                            <span></span><span></span><span></span>
                        </button>
                    </div>
                </div>
                <div class="progress-panel" id="progress-panel">
                    <div class="panel-label">Progress bar</div>
                    <button class="panel-toggle" id="panel-toggle" aria-label="Toggle Progress Bar">
                        <svg width="20" height="10" viewBox="0 0 24 12" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><path d="M4 2l8 8 8-8"/></svg>
                    </button>
                </div>
            </div>
            
            <div class="nav-bottom-row">
                <nav class="desktop-nav">
                    <!-- Pillar I: Sex Toys -->
                    <div class="dropdown">
                        <a href="{BASE}sex-toys/index.html" class="dropbtn">
                            <span class="nav-text">Sex Toys</span>
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
                        </a>
                        <div class="dropdown-content mega-menu" style="min-width: 950px;">
                            <div class="mega-column">
                                <h3><a href="{BASE}vibrators/index.html">Vibrators</a></h3>
                                <a href="{BASE}vibrators/clit/">Clitoral</a>
                                <a href="{BASE}vibrators/rabbits/">Rabbits</a>
                                <a href="{BASE}vibrators/thrusting/">Thrusting</a>
                                <a href="{BASE}vibrators/discreet/">Pocket & Discreet</a>
                                <a href="{BASE}vibrators/wands/">Wands</a>
                                <a href="{BASE}vibrators/panty/">Panty</a>
                                <a href="{BASE}vibrators/multiple-stimulation/">Multiple stimulation</a>
                                <a href="{BASE}vibrators/bullets/">Bullets</a>
                            </div>
                            <div class="mega-column">
                                <h3><a href="{BASE}dildos/">Dildos</a></h3>
                                <a href="{BASE}dildos/realistic/">Realistic</a>
                                <a href="{BASE}dildos/non-realistic/">Non-Realistic</a>
                                <a href="{BASE}dildos/glass-metal/">Glass & Steel</a>
                                <a href="{BASE}dildos/multiple-stimulation/">Multiple stimulation</a>
                                <a href="{BASE}dildos/suction-cup/">Suction Cup</a>
                                <a href="{BASE}dildos/g-spot/">G-Spot</a>
                                <a href="{BASE}dildos/fantasy/">Fantasy</a>
                            </div>
                            <div class="mega-column">
                                <h3><a href="{BASE}anal-toys/">Anal Play</a></h3>
                                <a href="{BASE}anal-toys/butt-plugs/">Butt Plugs</a>
                                <a href="{BASE}anal-toys/anal-beads/">Beads</a>
                                <a href="{BASE}anal-toys/prostate/">Prostate stimulation</a>
                                <a href="{BASE}anal-toys/douches/">Douches</a>
                                <a href="{BASE}anal-toys/training-kits/">Training Kits</a>
                            </div>
                            <div class="mega-column">
                                <a href="{BASE}sex-toys/index.html" style="font-weight: 700; color: var(--primary); margin-top: 1rem; display: block;">All Toys</a>
                            </div>
                        </div>
                    </div>

                    <!-- Pillar II: Collections -->
                    <div class="dropdown">
                        <a href="{BASE}collections/index.html" class="dropbtn">
                            <span class="nav-text">Collections</span>
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
                        </a>
                        <div class="dropdown-content mega-menu" style="min-width: 450px;">
                            <div class="mega-column">
                                <a href="{BASE}for-men/index.html">Men</a>
                                <a href="{BASE}for-women/index.html">Women</a>
                                <a href="{BASE}for-couples/index.html">Couples</a>
                            </div>
                            <div class="mega-column">
                                <a href="{BASE}collections/bestsellers/">Bestsellers</a>
                                <a href="{BASE}collections/under-50/">Under $50</a>
                                <a href="{BASE}collections/bundles/">Bundles</a>
                            </div>
                        </div>
                    </div>

                    <!-- Pillar III: Essentials -->
                    <div class="dropdown">
                        <a href="{BASE}essentials/index.html" class="dropbtn">
                            <span class="nav-text">Essentials</span>
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
                        </a>
                        <div class="dropdown-content mega-menu">
                            <div class="mega-column">
                                <a href="{BASE}lube-accessories/">Lube & Enhancers</a>
                                <a href="{BASE}essentials/cleaners/">Cleaners & Storage</a>
                                <a href="{BASE}her-toys/ben-wa/">Ben-Wa</a>
                                <a href="{BASE}essentials/chargers/">Chargers</a>
                                <a href="{BASE}lingerie/index.html">Lingerie</a>
                            </div>
                        </div>
                    </div>

                    <!-- Pillar IV: Library & Support -->
                    <div class="dropdown">
                        <a href="{BASE}help/index.html" class="dropbtn">
                            <span class="nav-text">Library & Support</span>
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
                        </a>
                        <div class="dropdown-content mega-menu">
                            <div class="mega-column">
                                <h3><a href="{BASE}sex-education/index.html">Learn</a></h3>
                                <a href="{BASE}sex-education/index.html">Sex Education</a>
                                <a href="{BASE}sexis/">Magazine</a>
                                <a href="{BASE}forum/">Forum</a>
                            </div>
                            <div class="mega-column">
                                <h3><a href="{BASE}help/">Support</a></h3>
                                <a href="{BASE}help/">Help</a>
                                <a href="{BASE}edenpoints/">EdenPoints</a>
                                <a href="{BASE}recycling/">Recycling</a>
                                <a href="{BASE}about/">About Us</a>
                            </div>
                        </div>
                    </div>
                </nav>
            </div>
            </div>
        </div>
    </header>
"@

$footerTemplate = @"
    <!-- Mobile Menu Overlay -->
    <div class="mobile-menu" id="mobile-menu">
        <button id="mobile-close" style="align-self: flex-end; background: none; border: none; color: var(--text-muted); font-size: 1.5rem; cursor: pointer; margin-bottom: 1rem;">✕</button>
        <button class="accordion">Sex Toys</button>
        <div class="panel">
            <a href="{BASE}sex-toys/">All Toys</a>
            <a href="{BASE}vibrators/index.html">Vibrators</a>
            <a href="{BASE}dildos/index.html">Dildos</a>
            <a href="{BASE}anal-toys/index.html">Anal Play</a>
            <a href="{BASE}bdsm-bondage/index.html">Bondage</a>
        </div>
        
        <button class="accordion">Collections</button>
        <div class="panel">
            <a href="{BASE}for-men/index.html">Men</a>
            <a href="{BASE}for-women/index.html">Women</a>
            <a href="{BASE}for-couples/index.html">Couples</a>
            <a href="{BASE}collections/bestsellers/">Bestsellers</a>
            <a href="{BASE}collections/under-50/">Under $50</a>
            <a href="{BASE}collections/bundles/">Bundles</a>
        </div>

        <button class="accordion">Essentials</button>
        <div class="panel">
            <a href="{BASE}lube-accessories/index.html">Lubes</a>
            <a href="{BASE}essentials/cleaners/">Cleaners</a>
            <a href="{BASE}essentials/chargers/">Chargers</a>
            <a href="{BASE}lingerie/index.html">Lingerie</a>
        </div>

        <a href="{BASE}help/index.html" class="mobile-link">Library & Support</a>
        <a href="{BASE}sex-education/index.html" class="mobile-link" style="margin-top: auto; color: var(--primary);">Learn Porn Science</a>
    </div>

    <!-- Mobile Fixed Footer -->
    <nav class="mobile-footer" id="mobile-footer">
        <div class="footer-pills" style="overflow-x: auto; scrollbar-width: none;">
            <button class="footer-pill" onclick="toggleFooterMenu('toys-menu')">SEX TOYS</button>
            <button class="footer-pill" onclick="toggleFooterMenu('collections-menu')">COLLECTIONS</button>
            <button class="footer-pill" onclick="toggleFooterMenu('essentials-menu')">ESSENTIALS</button>
        </div>
        <div class="footer-icons">
            <button class="icon-btn">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20.8 4.6a5.5 5.5 0 00-7.7 0l-1.1 1-1.1-1a5.5 5.5 0 00-7.8 7.8l1 1 7.9 7.9 7.9-7.9 1-1a5.5 5.5 0 000-7.8z"/></svg>
            </button>
            <button class="icon-btn">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 20a1 1 0 100-2 1 1 0 000 2zm10 0a1 1 0 100-2 1 1 0 000 2zm-9.8-15H20l-1.6 8H9.4L6.1 2H2"/></svg>
            </button>
        </div>
    </nav>

    <!-- Footer Popup Menus -->
    <!-- Level 1: Sex Toys -->
    <div class="footer-popup-menu" id="toys-menu">
        <div class="menu-header">
            <button onclick="closeFooterMenu()">✕</button>
            <a href="{BASE}sex-toys/index.html">SEX TOYS</a>
        </div>
        <div class="menu-list">
            <a href="{BASE}sex-toys/index.html" class="menu-item">All Toys</a>
            <button class="menu-item drill-down" onclick="drillDown('vibrators-submenu')">Vibrators <span class="arrow">‹</span></button>
            <button class="menu-item drill-down" onclick="drillDown('dildos-submenu')">Dildos <span class="arrow">‹</span></button>
            <button class="menu-item drill-down" onclick="drillDown('anal-submenu')">Anal Play <span class="arrow">‹</span></button>
            <button class="menu-item drill-down" onclick="drillDown('bondage-submenu')">Bondage <span class="arrow">‹</span></button>
        </div>
    </div>

    <!-- Level 1: Collections -->
    <div class="footer-popup-menu" id="collections-menu">
        <div class="menu-header">
            <button onclick="closeFooterMenu()">✕</button>
            <a href="{BASE}collections/index.html">COLLECTIONS</a>
        </div>
        <div class="menu-list">
            <a href="{BASE}for-men/index.html" class="menu-item">Men</a>
            <a href="{BASE}for-women/index.html" class="menu-item">Women</a>
            <a href="{BASE}for-couples/index.html" class="menu-item">Couples</a>
            <a href="{BASE}collections/bestsellers/" class="menu-item">Bestsellers</a>
            <a href="{BASE}collections/under-50/" class="menu-item">Under $50</a>
            <a href="{BASE}collections/bundles/" class="menu-item">Bundles</a>
        </div>
    </div>

    <!-- Level 1: Essentials -->
    <div class="footer-popup-menu" id="essentials-menu">
        <div class="menu-header">
            <button onclick="closeFooterMenu()">✕</button>
            <a href="{BASE}essentials/index.html">ESSENTIALS</a>
        </div>
        <div class="menu-list">
            <button class="menu-item drill-down" onclick="drillDown('lubes-submenu')">Lubes & Enhancers <span class="arrow">‹</span></button>
            <button class="menu-item drill-down" onclick="drillDown('cleaners-submenu')">Cleaners & Storage <span class="arrow">‹</span></button>
            <a href="{BASE}essentials/chargers/" class="menu-item">Chargers</a>
            <a href="{BASE}her-toys/ben-wa/" class="menu-item">Ben-Wa</a>
            <a href="{BASE}lingerie/index.html" class="menu-item">Lingerie</a>
        </div>
    </div>

    <!-- Level 2: Sub-menus -->
    <div class="footer-popup-menu submenu" id="vibrators-submenu">
        <div class="menu-header">
            <span>VIBRATORS</span>
            <button class="back-btn" onclick="drillBack()">‹</button>
        </div>
        <div class="menu-list">
            <a href="{BASE}vibrators/index.html" class="menu-item">All Vibrators</a>
            <a href="{BASE}vibrators/clit/" class="menu-item">Clitoral</a>
            <a href="{BASE}vibrators/rabbits/" class="menu-item">Rabbits</a>
            <a href="{BASE}vibrators/air-suction/" class="menu-item">Air Suction</a>
            <a href="{BASE}vibrators/discreet/" class="menu-item">Pocket & Discreet</a>
            <a href="{BASE}vibrators/panty/" class="menu-item">Panty</a>
            <a href="{BASE}vibrators/wands/" class="menu-item">Wands</a>
            <a href="{BASE}vibrators/multiple-stimulation/" class="menu-item">Multiple Stimulation</a>
        </div>
    </div>

    <div class="footer-popup-menu submenu" id="dildos-submenu">
        <div class="menu-header">
            <span>DILDOS</span>
            <button class="back-btn" onclick="drillBack()">‹</button>
        </div>
        <div class="menu-list">
            <a href="{BASE}dildos/realistic/" class="menu-item">Realistic</a>
            <a href="{BASE}dildos/non-realistic/" class="menu-item">Non-Realistic</a>
            <a href="{BASE}dildos/glass-steel/" class="menu-item">Glass & Steel</a>
            <a href="{BASE}dildos/suction-cup/" class="menu-item">Suction Cup</a>
            <a href="{BASE}vibrators/g-spot/" class="menu-item">G-Spot</a>
            <a href="{BASE}dildos/fantasy/" class="menu-item">Fantasy</a>
        </div>
    </div>

    <div class="footer-popup-menu submenu" id="anal-submenu">
        <div class="menu-header">
            <span>ANAL PLAY</span>
            <button class="back-btn" onclick="drillBack()">‹</button>
        </div>
        <div class="menu-list">
            <a href="{BASE}anal-toys/butt-plugs/" class="menu-item">Butt plugs</a>
            <a href="{BASE}anal-toys/anal-beads/" class="menu-item">Anal beads</a>
            <a href="{BASE}anal-toys/prostate/" class="menu-item">Prostate stimulation</a>
            <a href="{BASE}anal-toys/douches/" class="menu-item">Douches</a>
            <a href="{BASE}anal-toys/training-kits/" class="menu-item">Training Kits</a>
        </div>
    </div>

    <div class="footer-popup-menu submenu" id="bondage-submenu">
        <div class="menu-header">
            <span>BONDAGE</span>
            <button class="back-btn" onclick="drillBack()">‹</button>
        </div>
        <div class="menu-list">
            <a href="{BASE}bdsm-bondage/a/" class="menu-item">A</a>
            <a href="{BASE}bdsm-bondage/b/" class="menu-item">B</a>
            <a href="{BASE}bdsm-bondage/c/" class="menu-item">C</a>
            <a href="{BASE}bdsm-bondage/d/" class="menu-item">D</a>
        </div>
    </div>

    <!-- Level 2 Sub-menus for Essentials -->
    <div class="footer-popup-menu submenu" id="lubes-submenu">
        <div class="menu-header">
            <span>LUBES & ENHANCERS</span>
            <button class="back-btn" onclick="drillBack()">‹</button>
        </div>
        <div class="menu-list">
            <a href="{BASE}lube-accessories/lubes/" class="menu-item">Lubes</a>
            <a href="{BASE}lube-accessories/enhancers/" class="menu-item">Enhancers</a>
            <a href="{BASE}lube-accessories/massage-oils/" class="menu-item">Massage Oils</a>
        </div>
    </div>

    <div class="footer-popup-menu submenu" id="cleaners-submenu">
        <div class="menu-header">
            <span>CLEANERS & STORAGE</span>
            <button class="back-btn" onclick="drillBack()">‹</button>
        </div>
        <div class="menu-list">
            <a href="{BASE}essentials/cleaners/" class="menu-item">Cleaners</a>
            <a href="{BASE}essentials/storage/" class="menu-item">Storage</a>
        </div>
    </div>
    <div class="footer-menu-overlay" id="footer-overlay" onclick="closeFooterMenu()"></div>

    <script src="{BASE}script.js"></script>
</body>
"@

$files = Get-ChildItem -Recurse -Filter index.html | Where-Object { $_.FullName -notmatch "index-pearl.html" -and $_.FullName -ne (Join-Path $root "index.html") }

foreach ($file in $files) {
    Write-Host "Updating $($file.FullName)..."
    $content = Get-Content $file.FullName -Raw
    
    # Calculate depth
    $relPath = Resolve-Path $file.FullName -Relative
    $depth = ($relPath -split "[\\/]").Count - 2
    $base = "../" * $depth
    
    $finalHeader = $headerTemplate.Replace("{BASE}", $base)
    $finalFooter = $footerTemplate.Replace("{BASE}", $base)
    
    # Replace Header
    $content = $content -replace '(?s)<header class="navbar">.*?</header>', $finalHeader
    
    # Replace Mobile section
    $content = $content -replace '(?s)<!-- Mobile Menu Overlay -->.*?</body>', $finalFooter
    
    Set-Content $file.FullName $content
}

Write-Host "All footers synchronized."
