document.addEventListener("DOMContentLoaded", function() {
    const sections = document.querySelectorAll(".main .section");
    const menuItems = document.querySelectorAll(".menu-item");

    // Function to show a specific section and hide others
    function showSection(sectionId) {
        sections.forEach(section => {
            if (section.id === sectionId) {
                section.style.display = "block";
            } else {
                section.style.display = "none";
            }
        });
    }

    // Attach click event listeners to menu items
    menuItems.forEach((menuItem, index) => {
        if (menuItem.onclick || menuItem.tagName === 'A') return; // skip if has onclick or is <a>
        menuItem.addEventListener("click", () => {
            const sectionId = menuItem.textContent.toLowerCase(); // Matches section ID with menu text
            showSection(sectionId);
        });
    });

    // Show the default section on page load
    showSection("dashboard");

    

});
