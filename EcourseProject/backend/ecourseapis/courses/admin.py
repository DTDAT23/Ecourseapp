from django.contrib import admin
from django.db.models import Count
from django.template.response import TemplateResponse
from django.urls import path
from django.utils.safestring import mark_safe
from django import forms
from courses.models import Course, Category, Lesson, Tag
from ckeditor_uploader.widgets import CKEditorUploadingWidget

class CourseAdmin(admin.ModelAdmin):
    list_display = ['id', 'subject', 'description']
    readonly_fields = ['avatar']
    def avatar(self, obj):
        if obj:
            return mark_safe('<img src="/static/{url}" width="120" />'\
            .format(url=obj.image.name)
            )

class CourseAppAdminSite(admin.AdminSite):
    site_header = "Hệ thống khóa học trực tuyến"

class LessonForm(forms.ModelForm):
    content = forms.CharField(widget=CKEditorUploadingWidget)

    class Meta:
        model = Lesson
        fields = '__all__'


class LessonTagInlineAdmin(admin.TabularInline):
    model = Lesson.tags.through
    extra = 3


class LessonAdmin(admin.ModelAdmin):
    form = LessonForm
    list_display = ['id', 'subject', 'created_date', 'course']
    list_filter = ['subject', 'created_date']
    search_fields = ['subject', 'course__subject']
    readonly_fields = ['image_view']
    def image_view(self, lesson):
        return mark_safe(f'<img src="/static/{lesson.image.name}" width="150" />')

    class Media:
        css = {
            'all': ('/static/css/styles.css', )
        }

    inlines = [LessonTagInlineAdmin]

class TagAdmin(admin.ModelAdmin):
    inlines = [LessonTagInlineAdmin]

class MyAdminSite(admin.AdminSite):
    site_header = "eCourseApp"

    def get_urls(self):
        return [
            path('stats/', self.stats_view)
        ] + super().get_urls()

    def stats_view(self, request):
        stats = Category.objects.annotate(count=Count('course__id')).values('id', 'name', 'count')

        return TemplateResponse(request, 'admin/stats.html', {
            'stats': stats
        })

admin_site = MyAdminSite()

admin_site.register(Course, CourseAdmin)
admin_site.register(Lesson, LessonAdmin)
admin_site.register(Category)
admin_site.register(Tag, TagAdmin)
