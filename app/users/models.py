from django.contrib.auth.models import AbstractUser
from django.db import models
from django.utils.functional import cached_property

from app.users.validators import validate_cpf


class User(AbstractUser):
    username = models.CharField(
        "username",
        max_length=11,
        unique=True,
        blank=False,
        db_index=True,
        validators=[validate_cpf],
        help_text="Deve ser um CPF válido",
        error_messages={
            "unique": "Um usuário com este CPF já existe",
        },
    )
    email = models.EmailField(
        "email address",
        blank=True,
        unique=True,
        db_index=True,
        error_messages={
            "unique": "Um usuário com este email já existe",
        },
    )

    @cached_property
    def cpf(self):
        return self.username

    class Meta:
        verbose_name = "Usuário"
        verbose_name_plural = "Usuários"
        ordering = ["-id"]
