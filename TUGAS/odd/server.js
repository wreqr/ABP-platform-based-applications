const express = require('express');
const app = express();
const port = 3000;

function jumlahGanjil(min, max) {
    let total = 0;

    for (let i = min; i <= max; i++) {
        if (i % 2 !== 0) {
            total += i;
        }
    }

    return total;
}

app.get('/', (req, res) => {

    const min = parseInt(req.query.min);
    const max = parseInt(req.query.max);

    if (!min || !max) {
        res.send(`
            <h2>Odd Number Calculator</h2>
            <form>
                Min: <input type="number" name="min"><br><br>
                Max: <input type="number" name="max"><br><br>
                <button type="submit">Calculate</button>
            </form>
        `);
    } else {

        const result = jumlahGanjil(min, max);

        res.send(`
            <h2>Result</h2>
            <p>Min: ${min}</p>
            <p>Max: ${max}</p>
            <p>Result: ${result}</p>
            <a href="/">Back</a>
        `);
    }
});

app.listen(port, () => {
    console.log(`Server running at http://localhost:${port}`);
});