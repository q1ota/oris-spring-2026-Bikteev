<#import "/spring.ftl" as spring>
<!DOCTYPE html>
<html lang="${currentLang!'ru'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>TechStore — ${category.name}</title>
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
                <li class="breadcrumb-item active"><@spring.message "category." + category.slug + ".name"/></li>
            </ol>
        </nav>
    </div>
</div>

<div class="container py-4">
    <div class="row g-4">

        <!-- Filter sidebar -->
        <div class="col-lg-3">
            <div class="filter-sidebar">
                <h5><@spring.message "category.filter.title"/></h5>

                <form method="get" action="/catalog/${category.slug}">

                    <!-- Brand filter -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">
                            <@spring.message "category.filter.brand"/>
                        </label>
                        <select name="brand" class="form-select form-select-sm">
                            <option value=""><@spring.message "category.all.brands"/></option>
                            <#list brands as b>
                                <option value="${b}" <#if selectedBrand?? && selectedBrand == b>selected</#if>>${b}</option>
                            </#list>
                        </select>
                    </div>

                    <!-- Price range -->
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-uppercase text-muted">
                            <@spring.message "category.filter.price"/>
                        </label>
                        <div class="row g-2">
                            <div class="col-6">
                                <input type="number" name="minPrice" class="form-control form-control-sm"
                                       placeholder="<@spring.message "category.filter.min"/>"
                                       value="${minPrice!''}" min="0">
                            </div>
                            <div class="col-6">
                                <input type="number" name="maxPrice" class="form-control form-control-sm"
                                       placeholder="<@spring.message "category.filter.max"/>"
                                       value="${maxPrice!''}" min="0">
                            </div>
                        </div>
                    </div>

                    <input type="hidden" name="sort" value="${sort!''}">

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-accent btn-sm">
                            <@spring.message "category.filter.apply"/>
                        </button>
                        <a href="/catalog/${category.slug}" class="btn btn-outline-secondary btn-sm">
                            <@spring.message "category.filter.reset"/>
                        </a>
                    </div>

                </form>
            </div>
        </div>

        <!-- Product list -->
        <div class="col-lg-9">
            <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                <h4 class="section-title mb-0"><@spring.message "category." + category.slug + ".name"/></h4>
                <div class="d-flex align-items-center gap-2">
                    <span class="small text-muted"><@spring.message "category.sort.label"/>:</span>
                    <div class="btn-group btn-group-sm">
                        <a href="?brand=${selectedBrand!''}&minPrice=${minPrice!''}&maxPrice=${maxPrice!''}&sort="
                           class="btn <#if !sort?? || sort == ''>btn-primary<#else>btn-outline-secondary</#if>">
                            <@spring.message "category.sort.default"/>
                        </a>
                        <a href="?brand=${selectedBrand!''}&minPrice=${minPrice!''}&maxPrice=${maxPrice!''}&sort=price_asc"
                           class="btn <#if sort?? && sort == 'price_asc'>btn-primary<#else>btn-outline-secondary</#if>">
                            <@spring.message "category.sort.price_asc"/>
                        </a>
                        <a href="?brand=${selectedBrand!''}&minPrice=${minPrice!''}&maxPrice=${maxPrice!''}&sort=price_desc"
                           class="btn <#if sort?? && sort == 'price_desc'>btn-primary<#else>btn-outline-secondary</#if>">
                            <@spring.message "category.sort.price_desc"/>
                        </a>
                        <a href="?brand=${selectedBrand!''}&minPrice=${minPrice!''}&maxPrice=${maxPrice!''}&sort=name"
                           class="btn <#if sort?? && sort == 'name'>btn-primary<#else>btn-outline-secondary</#if>">
                            <@spring.message "category.sort.name"/>
                        </a>
                    </div>
                </div>
            </div>

            <#if products?has_content>
            <div class="row row-cols-1 row-cols-sm-2 row-cols-xl-3 g-3">
                <#list products as p>
                <div class="col">
                    <div class="card product-card h-100">
                        <a href="/product/${p.id}">
                            <img src="${p.imageUrl!''}" class="card-img-top" alt="${p.name}">
                        </a>
                        <div class="card-body d-flex flex-column">
                            <span class="badge bg-secondary mb-1 align-self-start small">${p.brand!''}</span>
                            <h6 class="card-title fw-bold">
                                <a href="/product/${p.id}" class="text-dark text-decoration-none">${p.name}</a>
                            </h6>
                            <div class="mt-auto pt-2">
                                <div class="price-tag-sm">${p.price?string["#,##0"]} ₽</div>
                                <a href="/product/${p.id}" class="btn btn-accent btn-sm mt-2 w-100">
                                    <@spring.message "product.btn.details"/>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                </#list>
            </div>
            <#else>
            <div class="alert alert-light text-center py-5">
                <p class="mb-0 text-muted"><@spring.message "category.products.empty"/></p>
            </div>
            </#if>
        </div>

    </div>
</div>

<#include "_footer.ftlh">

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
