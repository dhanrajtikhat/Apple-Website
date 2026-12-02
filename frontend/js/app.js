const API_URL = "http://localhost:8080/api/products";

async function loadProducts() {
  const grid = document.getElementById("products-grid");
  const errorBox = document.getElementById("products-error");
  if (!grid) return;

  grid.innerHTML = "<p>Loading products...</p>";
  errorBox.style.display = "none";
  errorBox.textContent = "";

  try {
    const res = await fetch(API_URL);
    if (!res.ok) {
      throw new Error("Server error: " + res.status);
    }
    const products = await res.json();

    if (!Array.isArray(products) || products.length === 0) {
      grid.innerHTML = "<p>No products found.</p>";
      return;
    }

    grid.innerHTML = "";

    products.forEach((p) => {
      const card = document.createElement("div");
      card.className = "product-card";
      card.innerHTML = `
        <div class="product-name">${p.name}</div>
        <div class="product-category">${p.category}</div>
        <div class="product-price">₹${Number(p.price).toLocaleString("en-IN")}</div>
      `;
      grid.appendChild(card);
    });
  } catch (err) {
    console.error(err);
    grid.innerHTML = "";
    errorBox.style.display = "block";
    errorBox.textContent =
      "Could not load products from backend. Make sure the Java server is running on http://localhost:8080.";
  }
}

document.addEventListener("DOMContentLoaded", loadProducts);

