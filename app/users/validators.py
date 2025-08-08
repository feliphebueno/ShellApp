from django.core.exceptions import ValidationError
from django.utils.translation import gettext_lazy as _


def validate_cpf(value):
    """
    Validate CPF and returns it as a numeric string
    """
    invalid_sequences = [11 * str(i) for i in range(10)]
    cpf = value
    if cpf in invalid_sequences:
        raise ValidationError(
            _("%(value)s não é um CPF válido!"),
            params={"value": value},
        )

    if not cpf.isdigit():
        cpf = cpf.replace(".", "")
        cpf = cpf.replace("-", "")

    if len(cpf) != 11:
        """Checks if CPF has less than 11 digits"""
        raise ValidationError(
            _("%(value)s não é um CPF válido!"),
            params={"value": value},
        )

    self_cpf = [int(x) for x in cpf]

    cpf = self_cpf[:9]

    while len(cpf) < 11:
        r = sum([(len(cpf) + 1 - i) * v for i, v in [(x, cpf[x]) for x in range(len(cpf))]]) % 11
        f = 11 - r if r > 1 else 0

        cpf.append(f)

    if not bool(cpf == self_cpf):
        raise ValidationError(
            _("%(value)s não é um CPF válido!"),
            params={"value": value},
        )
