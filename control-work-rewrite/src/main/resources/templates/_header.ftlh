<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="/">
            <span class="highlight">TECH</span>STORE
        </a>
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navMenu"
                aria-controls="navMenu" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="/"><@spring.message "nav.home"/></a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/catalog"><@spring.message "nav.catalog"/></a>
                </li>
            </ul>
            <div class="d-flex gap-2">
                <a href="?lang=ru" class="btn btn-sm btn-outline-light">RU</a>
                <a href="?lang=en" class="btn btn-sm btn-outline-light">EN</a>
            </div>
        </div>
    </div>
</nav>
