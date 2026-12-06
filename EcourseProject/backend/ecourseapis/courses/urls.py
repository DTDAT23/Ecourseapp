from django.contrib import admin
from django.urls import path, include
from courses import views
from rest_framework.routers import DefaultRouter

r = DefaultRouter()
r.register('categories', views.CategoryViewSet)
r.register('course', views.CourseViewSet)
r.register('lessons', views.LessonViewSet)
r.register('users', views.UserViewSet)

urlpatterns = [
    path('', include(r.urls)),
]