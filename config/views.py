from django.http import HttpResponse

from django.contrib.auth import get_user_model

User = get_user_model()


def django_status(request):
    """
    Ensure the Django resources are available, if something is wrong, the container will be marked as unhealthy.
    """
    User.objects.first()

    return HttpResponse()
