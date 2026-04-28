from django.shortcuts import render, redirect
from django.contrib.auth.models import User
from .models import Contestant
from .forms import ContestantRegistrationForm


def index(request):
    user = User.objects.first()
    contestants = Contestant.objects.all()
    return render(request, 'index.html', {'user': user, 'contestants': contestants})


def register(request):
    if request.method == 'POST':
        form = ContestantRegistrationForm(request.POST)
        if form.is_valid():
            contestant = form.save()
            return redirect('confirmation', contestant_id=contestant.id)
    else:
        form = ContestantRegistrationForm()
    
    return render(request, 'register.html', {'form': form})


def confirmation(request, contestant_id):
    contestant = Contestant.objects.get(id=contestant_id)
    return render(request, 'confirmation.html', {'contestant': contestant})
