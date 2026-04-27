document.addEventListener('DOMContentLoaded', () => {
    // 1. Mobile Menu Logic (Hamburger Toggle)
    const mobileToggle = document.getElementById('mobile-toggle');
    const mobileMenu = document.getElementById('mobile-menu');

    if (mobileToggle && mobileMenu) {
        mobileToggle.addEventListener('click', () => {
            const isOpen = mobileToggle.classList.toggle('active');
            mobileMenu.classList.toggle('active');
            document.body.style.overflow = isOpen ? 'hidden' : '';
        });
    }

    const mobileClose = document.getElementById('mobile-close');
    if (mobileClose && mobileMenu && mobileToggle) {
        mobileClose.addEventListener('click', () => {
            mobileToggle.classList.remove('active');
            mobileMenu.classList.remove('active');
            document.body.style.overflow = '';
        });
    }

    // 2. Subtle Parallax on Hero Image (Desktop only)
    window.addEventListener('scroll', () => {
        if (document.body.classList.contains('forced-mobile')) return;
        const heroBg = document.querySelector('.hero-bg');
        if (heroBg) {
            const scrolled = window.scrollY;
            heroBg.style.transform = `translateY(${scrolled * 0.4}px)`;
        }
    });

    // 3. Accordion Logic for Mobile Menu
    const accordions = document.querySelectorAll('.accordion');
    accordions.forEach(acc => {
        acc.addEventListener('click', function() {
            this.classList.toggle('active');
            const panel = this.nextElementSibling;
            if (panel && panel.classList.contains('panel')) {
                if (panel.style.maxHeight) {
                    panel.style.maxHeight = null;
                } else {
                    panel.style.maxHeight = panel.scrollHeight + "px";
                }
            }
        });
    });

    // 4. Progress Panel Toggle
    const progressPanel = document.getElementById('progress-panel');
    const panelToggle = document.getElementById('panel-toggle');
    if (progressPanel && panelToggle) {
        panelToggle.addEventListener('click', (e) => {
            e.stopPropagation();
            progressPanel.classList.toggle('active');
        });

        // Task 3: Close when clicking anywhere outside
        document.addEventListener('click', (e) => {
            if (progressPanel.classList.contains('active')) {
                if (!progressPanel.contains(e.target) && !panelToggle.contains(e.target)) {
                    progressPanel.classList.remove('active');
                }
            }
        });
    }

    // 5. Dynamic Scroll Header Logic
    window.addEventListener('scroll', () => {
        const navbar = document.querySelector('.navbar');
        if (navbar) {
            if (window.scrollY > 30) {
                navbar.classList.add('header-scrolled');
            } else {
                navbar.classList.remove('header-scrolled');
            }
        }
    });

    // 6. View Switcher & ?view=mobile Logic
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('view') === 'mobile') {
        document.body.classList.add('forced-mobile');
    }

    const viewSwitcher = document.getElementById('view-switcher');
    if (viewSwitcher) {
        const isMobile = document.body.classList.contains('forced-mobile');
        viewSwitcher.textContent = isMobile ? 'Switch to Desktop View' : 'Switch to Mobile View';
        
        viewSwitcher.addEventListener('click', () => {
            const currentlyMobile = document.body.classList.contains('forced-mobile');
            if (currentlyMobile) {
                const url = new URL(window.location.href);
                url.searchParams.delete('view');
                window.location.href = url.pathname;
            } else {
                const url = new URL(window.location.href);
                url.searchParams.set('view', 'mobile');
                window.location.href = url.search;
            }
        });
    }
});

// 7. Footer Multi-level Navigation Logic
window.toggleFooterMenu = function(menuId) {
    const menu = document.getElementById(menuId);
    const overlay = document.getElementById('footer-overlay');
    
    if (menu && menu.classList.contains('active')) {
        window.closeFooterMenu();
        return;
    }

    window.closeFooterMenu();
    if (menu && overlay) {
        menu.classList.add('active');
        overlay.classList.add('active');
        document.body.style.overflow = 'hidden';
    }
};

window.closeFooterMenu = function() {
    const activeMenus = document.querySelectorAll('.footer-popup-menu.active');
    activeMenus.forEach(menu => menu.classList.remove('active'));
    
    const overlay = document.getElementById('footer-overlay');
    if (overlay) {
        overlay.classList.remove('active');
    }
    
    const mobileMenu = document.getElementById('mobile-menu');
    if (!mobileMenu || !mobileMenu.classList.contains('active')) {
        document.body.style.overflow = '';
    }
};

window.drillDown = function(childId) {
    const childMenu = document.getElementById(childId);
    if (childMenu) {
        childMenu.classList.add('active');
    }
};

window.drillBack = function() {
    const activeSubmenus = document.querySelectorAll('.footer-popup-menu.submenu.active');
    if (activeSubmenus.length > 0) {
        activeSubmenus[activeSubmenus.length - 1].classList.remove('active');
    }
};
