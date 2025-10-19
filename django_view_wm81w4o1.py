from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view with HttpResponse
def simple_view(request):
    """
    A simple Django view that returns an HttpResponse
    """
    html = """
    <html>
        <head><title>Simple View</title></head>
        <body>
            <h1>Hello from Django!</h1>
            <p>This is a simple Django view.</p>
        </body>
    </html>
    """
    return HttpResponse(html)