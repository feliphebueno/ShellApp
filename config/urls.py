from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import include, path

from .views import django_status

urlpatterns = [
    path("admin/", admin.site.urls),
    path("status/", django_status, name="django_status"),
    path("", include("app.demo.urls")),
]

# Django toolbar settings
if settings.DEBUG:
    from django.conf.urls.static import static

    urlpatterns += static("/files/", document_root=settings.MEDIA_ROOT)

    if "debug_toolbar" in settings.INSTALLED_APPS:
        import debug_toolbar  # noqa

        urlpatterns += [
            path("__debug__/", include(debug_toolbar.urls)),
        ]
