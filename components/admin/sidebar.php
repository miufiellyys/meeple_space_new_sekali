<aside class="sidebar">
    <div>
        <a href="/index.php" class="brand-logo">
            <i class="fas fa-dice-d20"></i>
            <span>Meeple Space</span>
        </a>

        <ul class="nav-menu">
            <li>
                <a href="?page=dashboard" class="<?= $page === 'dashboard' ? 'active' : '' ?>">
                    <i class="fas fa-th-large"></i> Dashboard Overview
                </a>
            </li>
        </ul>

        <div class="nav-section-title">Manajemen Database</div>
        <ul class="nav-menu">
            <?php foreach ($existingTables as $tbl): ?>
                <li>
                    <a href="?page=<?= htmlspecialchars($tbl) ?>" class="<?= $page === $tbl ? 'active' : '' ?>">
                        <i class="fas fa-table fa-fw"></i> <?= ucwords(str_replace('_', ' ', $tbl)) ?>
                    </a>
                </li>
            <?php endforeach; ?>
        </ul>
    </div>

    <div class="sidebar-profile">
        <img src="https://ui-avatars.com/api/?name=<?= urlencode($adminName) ?>&background=1E325C&color=fff"
            alt="Admin">
        <div>
            <h6><?= htmlspecialchars($adminName) ?></h6>
            <span>ADMIN</span>
        </div>
    </div>
</aside>