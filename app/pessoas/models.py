from django.db import models
from django.utils.functional import cached_property

from app.misc.models import BaseEndereco, TimeStampedModel
from app.users.models import User


class Pessoa(TimeStampedModel):
    nome = models.CharField(max_length=100)
    sobrenome = models.CharField(max_length=100)
    data_nascimento = models.DateField(verbose_name="Data de Nascimento")
    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name="pessoa")

    @cached_property
    def cpf(self):
        return self.user.cpf

    @property
    def nome_completo(self):
        return f"{self.nome} {self.sobrenome}"

    def __str__(self):
        return self.nome_completo


class EnderecoPessoa(BaseEndereco):
    pessoa = models.ForeignKey("pessoas.Pessoa", on_delete=models.CASCADE, related_name="endereco_pessoa")

    def __str__(self):
        return f"{self.logradouro}, {self.numero} - {self.cidade}/{self.estado}"
