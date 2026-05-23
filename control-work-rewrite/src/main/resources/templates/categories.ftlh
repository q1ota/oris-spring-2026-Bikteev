<#import "/spring.ftl" as spring>
<!DOCTYPE html>
<html lang="${currentLang!'ru'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>TechStore — <@spring.message "catalog.page.title"/></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<#include "_header.ftlh">

<div class="breadcrumb-area">
    <div class="container">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a href="/"><@spring.message "nav.home"/></a></li>
                <li class="breadcrumb-item active"><@spring.message "nav.catalog"/></li>
            </ol>
        </nav>
    </div>
</div>

<div class="container py-4">
    <h2 class="section-title mb-4"><@spring.message "catalog.page.title"/></h2>

    <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 g-4">
        <#list categories as cat>
        <div class="col">
            <a href="/catalog/${cat.slug}" class="text-decoration-none">
                <div class="card category-card shadow-sm h-100">
                    <img src="${cat.imageUrl!''}" class="card-img-top" alt="<@spring.message "category." + cat.slug + ".name"/>">
                    <div class="card-body">
                        <h5 class="card-title fw-bold text-dark"><@spring.message "category." + cat.slug + ".name"/></h5>
                        <p class="card-text text-muted small"><@spring.message "category." + cat.slug + ".desc"/></p>
                    </div>
                </div>
            </a>
        </div>
        </#list>
    </div>
</div>

<#include "_footer.ftlh">

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
