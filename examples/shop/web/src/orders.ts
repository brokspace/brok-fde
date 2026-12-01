const API = process.env.API_URL ?? 'http://localhost:8080';

export async function listProducts() {
    const response = await fetch(`${API}/products`);
    const products: { id: string; name: string }[] = await response.json();
    return products;
}

export async function createOrder(items: { productId: string; quantity: number }[]) {
    const response = await fetch(`${API}/orders`, {
        method: 'POST',
        headers: { 'content-type': 'application/json' },
        body: JSON.stringify({ items }),
    });
    return response.json();
}

export async function orderTotal(id: string): Promise<string> {
    const response = await fetch(`${API}/orders/${id}`);
    const order = await response.json();
    return `${(order.total_cents / 100).toFixed(2)}`;
}

export async function cancelOrder(id: string) {
    await fetch(`${API}/orders/${id}/cancel`, { method: 'POST' });
}
