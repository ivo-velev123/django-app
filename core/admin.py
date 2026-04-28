from django.contrib import admin
from .models import Contestant


@admin.register(Contestant)
class ContestantAdmin(admin.ModelAdmin):
    list_display = ('name', 'team', 'character_name', 'created_at')
    list_filter = ('team', 'created_at')
    search_fields = ('name', 'character_name')
    readonly_fields = ('created_at',)

