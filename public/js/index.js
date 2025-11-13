
document.getElementById('getAllBtn').addEventListener('click', async function () {
    try {
        const response = await fetch('/nosql/all');
        const data = await response.json();

        const list = document.getElementById('getAllResult');
        list.innerHTML = '';

        if (data.length === 0) {
            list.innerHTML = '<li>There is no registers</li>';
            return;
        }

        data.forEach(entry => {
            const li = document.createElement('li');
            li.textContent = JSON.stringify(entry); 
            list.appendChild(li);
        });

    } catch (error) {
        console.error('Error getting data:', error);
        document.getElementById('getAllResult').innerHTML = '<li>Error obtaining info.</li>';
    }
});

document.getElementById('getOneNoSqlForm').addEventListener('submit', async function (event) {
    event.preventDefault();

    const formData = new FormData(event.target);
    const id = formData.get('id');

    try {
        const response = await fetch(`/nosql/one/${id}`);
        const data = await response.json();

        const resultContainer = document.getElementById('getOneResult');
        resultContainer.innerHTML = '';

        if (!data || Object.keys(data).length === 0) {
            resultContainer.innerHTML = '<li>No se encontró ningún registro.</li>';
            return;
        }

        // Mostrar el objeto como lista
        const ul = document.createElement('ul');
        for (const key in data) {
            const li = document.createElement('li');
            li.textContent = `${key}: ${data[key]}`;
            ul.appendChild(li);
        }

        resultContainer.appendChild(ul);
    } catch (error) {
        console.error('Error getting data:', error);
        document.getElementById('getOneResult').innerHTML = '<li>Error al obtener información.</li>';
    }
});