<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Your Cart | TVS Battala Shop</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
:root{--bg:#f3f1ec;--card:#fff;--ink:#202a32;--muted:#65717a;--accent:#ad8752;--line:#e5e1d9;--soft:#e8e6e0}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font-family:Inter,system-ui,sans-serif;line-height:1.5}
header{background:#fff;border-bottom:1px solid var(--line)}.top{max-width:1120px;margin:auto;padding:18px 24px;display:flex;align-items:center;justify-content:space-between;gap:16px}
.brand{font-size:21px;font-weight:800;text-decoration:none;color:var(--ink)}.brand span{color:var(--accent)}
.back{color:var(--ink);text-decoration:none;font-weight:600}.back:hover{color:var(--accent)}
main{max-width:1120px;margin:42px auto;padding:0 24px}.heading{display:flex;align-items:end;justify-content:space-between;gap:12px;margin-bottom:24px}.heading h1{margin:0;font-size:clamp(28px,4vw,38px)}.heading p{margin:6px 0 0;color:var(--muted)}
.layout{display:grid;grid-template-columns:minmax(0,1fr) 320px;gap:22px;align-items:start}
.panel{background:var(--card);border:1px solid var(--line);border-radius:16px;box-shadow:0 5px 22px #202a320c}
.items{padding:8px 22px}.item{display:grid;grid-template-columns:92px minmax(0,1fr) auto;gap:18px;align-items:center;padding:18px 0;border-bottom:1px solid var(--line)}.item:last-child{border-bottom:0}
.item img{width:92px;height:92px;object-fit:cover;border-radius:12px;background:var(--soft)}.item h3{font-size:15px;margin:0 0 5px}.category{font-size:12px;color:var(--muted);text-transform:uppercase;letter-spacing:.05em}.price{font-weight:700;margin-top:7px}
.controls{display:flex;align-items:center;gap:9px;margin-top:10px}.qty{min-width:28px;text-align:center;font-weight:600}.small{border:1px solid var(--line);border-radius:8px;width:30px;height:30px;background:#fff;cursor:pointer}.remove{border:0;background:none;color:#9a5b4d;cursor:pointer;font-weight:600;margin-left:8px}.line-total{font-weight:700;white-space:nowrap}
.summary{padding:22px;position:sticky;top:20px}.summary h2{font-size:19px;margin:0 0 18px}.sumrow{display:flex;justify-content:space-between;gap:12px;margin:12px 0;color:var(--muted)}.sumrow.total{border-top:1px solid var(--line);padding-top:16px;margin-top:18px;color:var(--ink);font-size:18px;font-weight:800}
.checkout{display:block;width:100%;padding:13px 16px;border:0;border-radius:10px;background:var(--ink);color:white;font:600 14px Inter;cursor:pointer;margin-top:18px}.checkout:hover{background:var(--accent)}
.note{font-size:12px;color:var(--muted);margin:12px 0 0}.empty{text-align:center;padding:55px 22px}.empty i{font-size:42px;color:var(--accent)}.empty h2{margin:16px 0 6px}.empty p{color:var(--muted)}.shop{display:inline-block;margin-top:14px;padding:11px 20px;border-radius:999px;background:var(--ink);color:white;text-decoration:none;font-weight:600}
@media(max-width:760px){main{margin:26px auto}.layout{grid-template-columns:1fr}.summary{position:static}.item{grid-template-columns:72px minmax(0,1fr);gap:12px}.item img{width:72px;height:72px}.line-total{grid-column:2}.heading{align-items:start;flex-direction:column}}
</style>
</head>
<body>
<header><div class="top"><a class="brand" href="index.jsp">TVS <span>Battala Shop</span></a><a class="back" href="index.jsp"><i class="fa-solid fa-arrow-left"></i> Continue shopping</a></div></header>
<main>
<div class="heading"><div><h1>Shopping cart</h1><p>Review the items you have added.</p></div></div>
<div id="cartContent"></div>
</main>
<script>
const CART_KEY='tvsBattalaCart';
const money=value=>new Intl.NumberFormat('en-IN',{style:'currency',currency:'INR',maximumFractionDigits:2}).format(value);
function readCart(){try{const value=JSON.parse(localStorage.getItem(CART_KEY)||'[]');return Array.isArray(value)?value:[]}catch(e){return[]}}
let cart=readCart();
function persist(){localStorage.setItem(CART_KEY,JSON.stringify(cart));render()}
function render(){
 const root=document.getElementById('cartContent');
 const count=cart.reduce((n,item)=>n+Math.max(0,Number(item.quantity)||0),0);
 if(!count){root.innerHTML='<section class="panel empty"><i class="fa-solid fa-basket-shopping"></i><h2>Your cart is empty</h2><p>Looks like you have not added anything yet.</p><a class="shop" href="index.jsp">Explore products</a></section>';return}
 const subtotal=cart.reduce((sum,item)=>sum+(Number(item.price)||0)*(Number(item.quantity)||0),0);
 root.innerHTML='<div class="layout"><section class="panel items" aria-label="Cart items">'+cart.map((item,index)=>'<article class="item"><img src="'+escapeAttr(item.image||'')+'" alt="'+escapeAttr(item.title||'Product')+'"><div><div class="category">'+escapeHtml(item.category||'Product')+'</div><h3>'+escapeHtml(item.title||'Product')+'</h3><div class="price">'+money(Number(item.price)||0)+'</div><div class="controls"><button class="small" data-action="decrease" data-index="'+index+'" aria-label="Decrease quantity">−</button><span class="qty">'+Number(item.quantity||0)+'</span><button class="small" data-action="increase" data-index="'+index+'" aria-label="Increase quantity">+</button><button class="remove" data-action="remove" data-index="'+index+'">Remove</button></div></div><div class="line-total">'+money((Number(item.price)||0)*(Number(item.quantity)||0))+'</div></article>').join('')+'</section><aside class="panel summary"><h2>Order summary</h2><div class="sumrow"><span>Items ('+count+')</span><strong>'+money(subtotal)+'</strong></div><div class="sumrow"><span>Shipping</span><strong>Free</strong></div><div class="sumrow total"><span>Total</span><span>'+money(subtotal)+'</span></div><button class="checkout" id="checkoutBtn">Proceed to checkout</button><p class="note">Demo cart: checkout is not connected to a payment service.</p></aside></div>';
 root.querySelectorAll('[data-action]').forEach(button=>button.addEventListener('click',()=>{const index=Number(button.dataset.index),action=button.dataset.action;if(!cart[index])return;if(action==='increase')cart[index].quantity=Number(cart[index].quantity||0)+1;if(action==='decrease')cart[index].quantity=Number(cart[index].quantity||0)-1;if(action==='remove'||cart[index].quantity<=0)cart.splice(index,1);persist()}));
 document.getElementById('checkoutBtn').addEventListener('click',()=>alert('Checkout is a demo feature and is not connected yet.'));
}
function escapeHtml(value){return String(value).replace(/[&<>"']/g,char=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[char]))}
function escapeAttr(value){return escapeHtml(value)}
render();
</script>
</body>
</html>