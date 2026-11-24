
function showWelcome() {
    alert("Welcome to Hyderabad - The City of Pearls!");
}

async function loadItems() {
    try {
        const response = await fetch("/api/items");

        if (!response.ok) {
            throw new Error("Failed to fetch items");
        }

        const data = await response.json();

        const list = document.getElementById("database-items");
        list.innerHTML = "";

        data.items.forEach(item => {
            const li = document.createElement("li");
            li.textContent = item.name;
            list.appendChild(li);
        });

    } catch (error) {
        console.error("Error:", error);
    }
}

document.getElementById("place-form").addEventListener("submit", async function(event) {
    event.preventDefault();

    const input = document.getElementById("place-name");
    const placeName = input.value.trim();

    if (!placeName) {
        alert("Please enter a place name");
        return;
    }

    try {
        const response = await fetch("/api/items", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                name: placeName
            })
        });

        if (!response.ok) {
            throw new Error("Failed to add place");
        }

        alert("Place added successfully!");

        input.value = "";

        await loadItems();

    } catch (error) {
        console.error("Error:", error);
        alert("Unable to add place");
    }
});

