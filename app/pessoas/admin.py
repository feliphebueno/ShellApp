from django.contrib import admin

from .models import Pessoa


@admin.register(Pessoa)
class PessoaAdmin(admin.ModelAdmin):
    list_display = ("nome", "sobrenome", "data_nascimento", "cpf")
    search_fields = ("nome", "sobrenome", "cpf")
    list_filter = ("data_nascimento",)
    ordering = ("nome", "sobrenome")
    list_per_page = 20

    def get_queryset(self, request):
        return super().get_queryset(request).select_related()
