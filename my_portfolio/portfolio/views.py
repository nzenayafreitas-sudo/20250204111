
from django.shortcuts import render, redirect
from django.contrib import messages
from .models import Profile, Education, Skill, Project, ContactMessage


def home(request):

    if request.method == 'POST':
        ContactMessage.objects.create(
            name=request.POST.get('name'),
            email=request.POST.get('email'),
            subject=request.POST.get('subject'),
            message=request.POST.get('message')
        )

        messages.success(request, 'Your message has been sent successfully!')
        return redirect('home')

    context = {
        'profile': Profile.objects.first(),
        'educations': Education.objects.all(),
        'skills': Skill.objects.all(),
        'projects': Project.objects.all(),
    }

    return render(request, 'portfolio/index.html', context)
