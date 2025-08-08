from django.contrib.auth import get_user_model, hashers

User = get_user_model()

User.objects.get_or_create(
    username="root",
    defaults={
        "first_name": "Root",
        "last_name": "User",
        "email": "admin@gmail.com",
        "is_staff": True,
        "is_superuser": True,
        "password": hashers.make_password("admin"),
    },
)
# 31784297860;1;85073;05/08/2025;1;146;05/08/2025;;;;2155;06/06/2025;;;;;;;;;;;;;;;;;
