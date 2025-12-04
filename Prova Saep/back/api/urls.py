from django.urls import path
from .views import *

urlpatterns = [
    path("produtos/", ProductListCreate.as_view()),
    path("produtos/<int:pk>/", ProductDetail.as_view()),
    path("produtos/<int:pk>/entrada/", RegisterEntry.as_view()),
    path("produtos/<int:pk>/saida/", RegisterExit.as_view()),
    path("movimentacoes/", MovementList.as_view()),
]
