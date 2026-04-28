from django import forms
from .models import Contestant, TEAM_CHOICES


class ContestantRegistrationForm(forms.ModelForm):
    team = forms.ChoiceField(
        choices=TEAM_CHOICES,
        widget=forms.RadioSelect,
        label='Team'
    )

    class Meta:
        model = Contestant
        fields = ['name', 'team', 'character_name']
        widgets = {
            'name': forms.TextInput(attrs={
                'class': 'govuk-input',
                'placeholder': 'Enter your full name'
            }),
            'team': forms.RadioSelect(),
            'character_name': forms.TextInput(attrs={
                'class': 'govuk-input',
                'placeholder': 'Enter your character name'
            }),
        }
        labels = {
            'name': 'Full Name',
            'team': 'Team',
            'character_name': 'Character Name',
        }
