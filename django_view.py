import os
import random
import string
from django.shortcuts import render
from django.http import HttpResponse


def render_template_to_random_file(request):
    """
    A Django view that renders a template and saves the rendered content
    to a randomly named .py file.
    """
    # Render the template with context
    context = {
        'message': 'Hello from Django!',
        'title': 'Random File Generator'
    }
    rendered_content = render(request, 'my_template.html', context).content.decode('utf-8')
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"{random_name}.py"
    
    # Define the directory to save the file (you can change this path)
    save_directory = '/workspace'
    filepath = os.path.join(save_directory, filename)
    
    # Write the rendered content to the file
    # Note: We're saving HTML content to a .py file as per the request
    # In practice, you might want to wrap it as a string variable
    file_content = f'''# Auto-generated file from Django template
template_content = """
{rendered_content}
"""
'''
    
    with open(filepath, 'w') as f:
        f.write(file_content)
    
    return HttpResponse(f"Template rendered and saved to {filename}")
