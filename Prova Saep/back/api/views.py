from rest_framework import generics
from rest_framework.response import Response
from rest_framework.views import APIView
from django.db.models import Q

from .models import Product, Movement
from .serializers import ProductSerializer, MovementSerializer


# ===============================
# PRODUTOS (LISTAR / CRIAR / BUSCAR)
# ===============================
class ProductListCreate(generics.ListCreateAPIView):
    serializer_class = ProductSerializer

    def get_queryset(self):
        queryset = Product.objects.all().order_by("name")
        search = self.request.query_params.get("search")

        if search:
            queryset = queryset.filter(
                Q(name__icontains=search) |
                Q(description__icontains=search)
            ).order_by("name")

        return queryset


# ===============================
# PRODUTO (DETALHAR / EDITAR / EXCLUIR)
# ===============================
class ProductDetail(generics.RetrieveUpdateDestroyAPIView):
    queryset = Product.objects.all()
    serializer_class = ProductSerializer


# ===============================
# REGISTRAR ENTRADA DE ESTOQUE
# ===============================
class RegisterEntry(APIView):
    def post(self, request, pk):
        try:
            product = Product.objects.get(id=pk)
        except Product.DoesNotExist:
            return Response({"error": "Produto não encontrado"}, status=404)

        qty = request.data.get("quantity")
        responsible = request.data.get("responsible", "Sistema")

        if not qty:
            return Response({"error": "Quantidade é obrigatória"}, status=400)

        qty = int(qty)

        if qty <= 0:
            return Response({"error": "Quantidade inválida"}, status=400)

        product.quantity += qty
        product.save()

        Movement.objects.create(
            product=product,
            movement_type="IN",
            quantity=qty,
            responsible=responsible
        )

        return Response({
            "message": "Entrada registrada com sucesso",
            "new_quantity": product.quantity
        })


# ===============================
# REGISTRAR SAÍDA DE ESTOQUE
# ===============================
class RegisterExit(APIView):
    def post(self, request, pk):
        try:
            product = Product.objects.get(id=pk)
        except Product.DoesNotExist:
            return Response({"error": "Produto não encontrado"}, status=404)

        qty = request.data.get("quantity")
        responsible = request.data.get("responsible", "Sistema")

        if not qty:
            return Response({"error": "Quantidade é obrigatória"}, status=400)

        qty = int(qty)

        if qty <= 0:
            return Response({"error": "Quantidade inválida"}, status=400)

        if product.quantity < qty:
            return Response({"error": "Estoque insuficiente"}, status=400)

        product.quantity -= qty
        product.save()

        Movement.objects.create(
            product=product,
            movement_type="OUT",
            quantity=qty,
            responsible=responsible
        )

        alerta = ""
        if product.quantity < product.min_quantity:
            alerta = "⚠ ESTOQUE BAIXO!"

        return Response({
            "message": "Saída registrada com sucesso",
            "new_quantity": product.quantity,
            "alerta": alerta
        })


# ===============================
# LISTAR MOVIMENTAÇÕES
# ===============================
class MovementList(generics.ListAPIView):
    queryset = Movement.objects.all().order_by("-date")
    serializer_class = MovementSerializer
