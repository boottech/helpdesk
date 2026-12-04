document.addEventListener('DOMContentLoaded', () => {
    const savedTheme = localStorage.getItem('itsm-theme') || 'light';
    document.documentElement.setAttribute('data-bs-theme', savedTheme);

    const toggleBtn = document.getElementById('btnToggleTheme');
    if (toggleBtn) {
        toggleBtn.addEventListener('click', () => {
            const current = document.documentElement.getAttribute('data-bs-theme');
            const next = current === 'dark' ? 'light' : 'dark';
            document.documentElement.setAttribute('data-bs-theme', next);
            localStorage.setItem('itsm-theme', next);
        });
    }
});

document.addEventListener('DOMContentLoaded',()=>{const b=document.getElementById('toggleNav');if(b)b.addEventListener('click',()=>{const hidden=document.body.classList.toggle('nav-hidden');b.setAttribute('aria-expanded',String(!hidden));});});
