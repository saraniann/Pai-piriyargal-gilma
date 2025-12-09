package com.icekacang.model;

import java.math.BigDecimal;
import java.util.List;

public class CartItem {
    private Product product;
    private List<Topping> toppings;
    private int quantity;
    private BigDecimal subtotal;

    public CartItem(Product product, List<Topping> toppings, int quantity) {
        this.product = product;
        this.toppings = toppings;
        this.quantity = quantity;
        calculateSubtotal();
    }

    private void calculateSubtotal() {
        BigDecimal price = product.getBasePrice();
        if (toppings != null) {
            for (Topping t : toppings) {
                price = price.add(t.getPrice());
            }
        }
        this.subtotal = price.multiply(new BigDecimal(quantity));
    }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; calculateSubtotal(); }

    public List<Topping> getToppings() { return toppings; }
    public void setToppings(List<Topping> toppings) { this.toppings = toppings; calculateSubtotal(); }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; calculateSubtotal(); }

    public BigDecimal getSubtotal() { return subtotal; }
}
