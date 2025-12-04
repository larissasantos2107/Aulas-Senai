# back/api/models.py
from django.db import models

class Product(models.Model):
    name = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    quantity = models.IntegerField(default=0)
    min_quantity = models.IntegerField(default=1)
    weight = models.FloatField(default=0)
    size = models.CharField(max_length=50, blank=True)

    def is_low_stock(self):
        return self.quantity < self.min_quantity

    def __str__(self):
        return self.name


class Movement(models.Model):
    MOVEMENT_TYPE = (
        ('IN', 'Entrada'),
        ('OUT', 'Saída'),
    )

    product = models.ForeignKey(Product, on_delete=models.CASCADE)
    movement_type = models.CharField(max_length=3, choices=MOVEMENT_TYPE)
    quantity = models.IntegerField()
    date = models.DateTimeField(auto_now_add=True)
    responsible = models.CharField(max_length=100)

    def __str__(self):
        return f"{self.movement_type} - {self.product.name}"