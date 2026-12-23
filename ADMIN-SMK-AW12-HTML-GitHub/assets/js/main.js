document.addEventListener('DOMContentLoaded',()=>{const toggle=document.querySelector('.menu-toggle');const nav=document.querySelector('.main-nav');if(toggle&&nav){toggle.addEventListener('click',()=>nav.classList.toggle('open'));}document.querySelectorAll('a[href^="#"]').forEach(a=>a.addEventListener('click',e=>{const el=document.querySelector(a.getAttribute('href'));if(el){e.preventDefault();el.scrollIntoView({behavior:'smooth'});}}));});
document.addEventListener('DOMContentLoaded',()=>{
 const ppdb=document.getElementById('ppdb-form');
 if(ppdb) ppdb.addEventListener('submit',e=>{e.preventDefault();document.getElementById('ppdb-status').textContent='Formulir sudah diperiksa, tetapi belum dikirim karena website statis tidak memiliki server/database.';});
 const contact=document.getElementById('contact-form');
 if(contact) contact.addEventListener('submit',e=>{e.preventDefault();document.getElementById('contact-status').textContent='Pesan belum dapat dikirim. Hubungi sekolah melalui kontak resmi.';});
});
