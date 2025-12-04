from rest_framework import serializers
from .models import Product, Movement

class ProductSerializer(serializers.ModelSerializer):
    low_stock = serializers.SerializerMethodField()

    class Meta:
        model = Product
        fields = "__all__"

    def get_low_stock(self, obj):
        return obj.is_low_stock()


class MovementSerializer(serializers.ModelSerializer):
    product_name = serializers.SerializerMethodField()

    class Meta:
        model = Movement
        fields = [
            "id",
            "product",
            "product_name",
            "movement_type",
            "quantity",
            "responsible",
            "created_at",
        ]

    def get_product_name(self, obj):
        return obj.product.name if obj.product else None
