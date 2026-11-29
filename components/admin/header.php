<header class="top-header">
    <h4>
        <?= $page === 'dashboard' ? 'Admin Dashboard' : 'Kelola Tabel: ' . ucwords(str_replace('_', ' ', $page)) ?>
    </h4>
    <div class="header-actions">
        <a href="/index.php" class="btn-outline-header">Lihat Website</a>
        <a href="/actions/auth/logout.php" class="btn-logout">Logout</a>
    </div>
</header>