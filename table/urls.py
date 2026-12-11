from django.urls import path

from . import views

urlpatterns = [
    path('', views.chita, name='chita'),   # the seating page is the whole site
]
