from django.db import models

TEAM_CHOICES = [
    ('team_vitality', 'Team Vitality'),
    ('navi', 'Natus Vincere (NAVI)'),
    ('furia', 'FURIA'),
    ('parivision', 'PARIVISION'),
    ('team_falcons', 'Team Falcons'),
]

class Contestant(models.Model):
    name = models.CharField(max_length=255)
    team = models.CharField(max_length=50, choices=TEAM_CHOICES)
    character_name = models.CharField(max_length=255)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return self.name

