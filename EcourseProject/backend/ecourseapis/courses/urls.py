from django.contrib import admin
from django.urls import path, include
from courses import views
from rest_framework.routers import DefaultRouter

r = DefaultRouter()
r.register('categorites', views.CategoryViewSet)
r.register('course', views.CourseViewSet)

urlpatterns = [
    path('', include(r.urls)),
]