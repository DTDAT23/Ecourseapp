from courses.models import Category, Course
from courses import serializers, paginators
from rest_framework import viewsets, generics

class CategoryViewSet(viewsets.ViewSet, generics.ListAPIView):
    queryset = Category.objects.filter(active=True)
    serializer_class = serializers.CategorySerializer

class CourseViewSet(viewsets.ViewSet, generics.ListAPIView):
    queryset = Course.objects.filter(active=True)
    serializer_class = serializers.CourseSerializer
    paginator_class = paginators.CoursePaginator
    search_fields = ['subject', 'category_id']

    def get_queryset(self):
        query = self.queryset

        q = self.request.query_params.get('q')
        if q:
            query = query.filter(subject__icontains('q'))

        category_id = self.request.query_params.get('category_id')
        if category_id:
            query = query.filter(category_id==category_id)

        return query
