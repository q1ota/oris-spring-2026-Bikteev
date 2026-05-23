<#import "/spring.ftl" as spring>
<!DOCTYPE html>
<html lang="${currentLang!'ru'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>TechStore — ${product.name}</title>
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
                <li class="breadcrumb-item"><a href="/catalog"><@spring.message "nav.catalog"/></a></li>
                <li class="breadcrumb-item">
                    <a href="/catalog/${product.category.slug}"><@spring.message "category." + product.category.slug + ".name"/></a>
                </li>
                <li class="breadcrumb-item active">${product.name}</li>
            </ol>
        </nav>
    </div>
</div>

<div class="container py-4">
    <div class="row g-4">

        <!-- Image -->
        <div class="col-md-5">
            <div class="bg-light rounded-3 p-3 text-center">
                <img src="${product.imageUrl!''}" class="img-fluid rounded" alt="${product.name}"
                     style="max-height: 380px; object-fit: contain;">
            </div>
        </div>

        <!-- Info -->
        <div class="col-md-7">
            <span class="badge bg-secondary mb-2">${product.brand!''}</span>
            <h2 class="fw-bold">${product.name}</h2>

            <div class="my-3">
                <#if product.available>
                    <span class="badge badge-available text-white px-3 py-2">
                        <@spring.message "product.available"/>
                    </span>
                <#else>
                    <span class="badge badge-unavailable text-white px-3 py-2">
                        <@spring.message "product.unavailable"/>
                    </span>
                </#if>
            </div>

            <div class="price-tag mb-4">${product.price?string["#,##0"]} ₽</div>

            <#if product.available>
                <a href="#" class="btn btn-accent btn-lg mb-3">
                    <@spring.message "product.btn.buy"/>
                </a>
            </#if>

            <a href="/catalog/${product.category.slug}" class="btn btn-outline-secondary btn-lg ms-2 mb-3">
                <@spring.message "product.btn.back"/>
            </a>

            <#if product.description?has_content>
            <hr>
            <h6 class="fw-bold text-muted text-uppercase small"><@spring.message "product.description"/></h6>
            <p class="text-secondary">${product.description}</p>
            </#if>
        </div>

    </div>

    <!-- Specs -->
    <#if product.specs?has_content>
    <div class="row mt-5">
        <div class="col-12">
            <h4 class="section-title mb-3"><@spring.message "product.specs"/></h4>
            <table class="table table-bordered specs-table">
                <tbody>
                    <#list product.specs as spec>
                    <tr>
                        <th scope="row">${spec.specKey}</th>
                        <td>${spec.specValue}</td>
                    </tr>
                    </#list>
                </tbody>
            </table>
        </div>
    </div>
    </#if>

</div>

<#include "_footer.ftlh">

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
