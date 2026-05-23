<#import "/spring.ftl" as spring>
<!DOCTYPE html>
<html lang="${currentLang!'ru'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>TechStore — <@spring.message "home.hero.title"/></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<#include "_header.ftlh">

<!-- Hero -->
<section class="hero-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-7">
                <h1><@spring.message "home.hero.title"/></h1>
                <p class="lead mt-3 mb-4"><@spring.message "home.hero.subtitle"/></p>
                <a href="/catalog" class="btn btn-accent btn-lg">
                    <@spring.message "home.hero.btn"/>
                </a>
            </div>
            <div class="col-lg-5 d-none d-lg-block text-end">
                <img src="https://picsum.photos/seed/hero-tech/520/340"
                     class="img-fluid rounded-3 shadow" alt="TechStore">
            </div>
        </div>
    </div>
</section>

<!-- Categories -->
<section class="py-5">
    <div class="container">
        <h2 class="section-title text-center"><@spring.message "home.categories.title"/></h2>
        <p class="section-subtitle text-center"><@spring.message "home.categories.subtitle"/></p>

        <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 g-4">
            <#list categories as cat>
            <div class="col">
                <a href="/catalog/${cat.slug}" class="text-decoration-none">
                    <div class="card category-card shadow-sm h-100">
                        <img src="${cat.imageUrl!''}" class="card-img-top" alt="<@spring.message "category." + cat.slug + ".name"/>">
                        <div class="card-body">
                            <h5 class="card-title fw-bold"><@spring.message "category." + cat.slug + ".name"/></h5>
                            <p class="card-text text-muted small"><@spring.message "category." + cat.slug + ".desc"/></p>
                        </div>
                        <div class="card-footer bg-white border-0 pb-3">
                            <span class="btn btn-outline-primary btn-sm">
                                <@spring.message "home.hero.btn"/>
                            </span>
                        </div>
                    </div>
                </a>
            </div>
            </#list>
        </div>
    </div>
</section>

<!-- Why us -->
<section class="py-5 bg-light">
    <div class="container text-center">
        <div class="row g-4">
            <div class="col-md-4">
                <div class="fs-1 mb-2">🚚</div>
                <h5 class="fw-bold"><@spring.message "home.feature1.title"/></h5>
                <p class="text-muted small"><@spring.message "home.feature1.text"/></p>
            </div>
            <div class="col-md-4">
                <div class="fs-1 mb-2">✅</div>
                <h5 class="fw-bold"><@spring.message "home.feature2.title"/></h5>
                <p class="text-muted small"><@spring.message "home.feature2.text"/></p>
            </div>
            <div class="col-md-4">
                <div class="fs-1 mb-2">💳</div>
                <h5 class="fw-bold"><@spring.message "home.feature3.title"/></h5>
                <p class="text-muted small"><@spring.message "home.feature3.text"/></p>
            </div>
        </div>
    </div>
</section>

<#include "_footer.ftlh">

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
