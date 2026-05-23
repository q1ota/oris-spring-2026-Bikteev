<footer>
    <div class="container">
        <div class="row gy-3">
            <div class="col-md-4">
                <div class="navbar-brand mb-2 d-inline-block">
                    <span class="highlight fw-bold fs-5">TECH</span><span class="text-white fw-bold fs-5">STORE</span>
                </div>
                <p class="small"><@spring.message "footer.tagline"/></p>
            </div>
            <div class="col-md-4">
                <h6 class="text-white fw-bold mb-2"><@spring.message "nav.catalog"/></h6>
                <ul class="list-unstyled small">
                    <#list categories as cat>
                        <li><a href="/catalog/${cat.slug}"><@spring.message "category." + cat.slug + ".name"/></a></li>
                    </#list>
                </ul>
            </div>
            <div class="col-md-4 text-md-end">
                <p class="small"><@spring.message "footer.copyright"/></p>
            </div>
        </div>
    </div>
</footer>
