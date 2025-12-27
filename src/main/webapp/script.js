const items = document.querySelectorAll('.navigation ul li');
  
    items.forEach(item => {
      item.addEventListener('click', () => {
        items.forEach(i => i.classList.remove('active')); // Remove from all
        item.classList.add('active');                     // Add to clicked one
      });
    });
	
document.addEventListener("DOMContentLoaded", function () {
          const icons = document.querySelectorAll(".nav-icon-container .nav-icon");
      
          // Check current page path
          const currentPath = window.location.pathname.split("/").pop();
      
          icons.forEach((icon) => {
            const iconHref = icon.getAttribute("href");
      
            if (iconHref === currentPath || iconHref === "") {
              icon.classList.add("active");
            }
      
            // Optional: allow click to update 'active' instantly for SPAs
            icon.addEventListener("click", () => {
              icons.forEach(i => i.classList.remove("active"));
              icon.classList.add("active");
            });
          });
        });
	