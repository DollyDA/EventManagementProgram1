<!-- night-mode.jsp -->
<style>
    body.night-mode {
        background: #121212 !important;
        color: #e0e0e0 !important;
    }

    body.night-mode input,
    body.night-mode textarea {
        background-color: #2c2c2c !important;
        color: #e0e0e0 !important;
        border-color: #555 !important;
    }

    body.night-mode input:focus {
        box-shadow: 0 0 6px rgba(255, 255, 255, 0.4) !important;
    }

    body.night-mode .dashboard-container,
    body.night-mode .form-container {
        background-color: #1e1e1e !important;
        color: #e0e0e0 !important;
        box-shadow: 0 6px 20px rgba(255, 255, 255, 0.1) !important;
    }

    body.night-mode h2 {
        color: #f48fb1 !important;
    }

    body.night-mode p,
    body.night-mode label,
    body.night-mode span {
        color: #cfcfcf !important;
    }

    body.night-mode a {
        background-color: #f06292 !important;
    }

    body.night-mode a:hover {
        background-color: #ad1457 !important;
    }

    body.night-mode .logout-link {
        background-color: #f48fb1 !important;
    }

    body.night-mode .logout-link:hover {
        background-color: #ad1457 !important;
    }
</style>

<script>
    const body = document.body;
    if (localStorage.getItem('nightMode') === 'enabled') {
        body.classList.add('night-mode');
    }
</script>
