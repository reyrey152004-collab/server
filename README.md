# EXE Data Server

A simple Node.js server that accepts JSON data from an executable client and saves it online in a local data file.

## Setup

1. Install Node.js if you do not already have it.
2. Open a terminal in this folder.
3. Run:

```bash
npm install
```

4. Start the server:

```bash
npm start
```

The server listens on port `3000` by default and accepts remote connections on all network interfaces.

If your machine's local IP is `192.168.1.100`, use `http://192.168.1.100:3000` from other devices on your network.

For worldwide access over the internet, use a free cloud host or a free tunnel service.

## Deploying to the cloud (free)

### Best free choice: Railway

Railway offers a free tier for small Node.js apps and gives you a public HTTPS URL.

This repo is ready:
- server listens on `0.0.0.0`
- uses `PORT` from the environment
- includes a `Procfile` with `web: npm start`

Steps:
1. Push this repository to GitHub.
2. Sign in to Railway at https://railway.app.
3. Create a new project and connect your GitHub repo.
4. Railway will detect the Node.js app and deploy it.
5. Use the public URL Railway gives you, e.g. `https://your-app.railway.app/api/save`.

### Quick free alternative: ngrok

If you want a free public URL immediately from your local machine, use ngrok.

Install ngrok and run:

```bash
ngrok http 3000
```

Then use the public URL shown by ngrok, e.g. `https://abcd1234.ngrok.io/api/save`.

> Note: To deploy to Railway, your machine must have Git installed so you can push this project to GitHub.
> Install Git from https://git-scm.com/downloads if needed.
>
> After installing Git, run these commands in the project folder:
>
> ```bash
git init
git add .
git commit -m "Initialize Railway-ready server"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo>.git
git push -u origin main
>```

## API

### POST /api/save

Send JSON data in the request body.

Example request body:

```json
{
  "username": "alice",
  "score": 2500
}
```

Response:

```json
{
  "success": true,
  "entry": {
    "id": "168",
    "receivedAt": "2026-05-17T...Z",
    "data": {
      "username": "alice",
      "score": 2500
    }
  }
}
```

### GET /api/data

Returns all saved entries.

## Sending data from an EXE

Your EXE should make an HTTP POST request to `http://<server-host>:3000/api/save` with a JSON body. If you are using Windows, you can use any HTTP client library or `WinHttp` / `WinInet`.

Example C# code using `HttpClient`:

```csharp
using System;
using System.Net.Http;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;

class Program
{
    static async Task Main()
    {
        var data = new
        {
            username = "alice",
            score = 2500
        };

        var json = JsonSerializer.Serialize(data);
        using var client = new HttpClient();
        client.BaseAddress = new Uri("http://<server-host>:3000");

        var content = new StringContent(json, Encoding.UTF8, "application/json");
        var response = await client.PostAsync("/api/save", content);
        var responseBody = await response.Content.ReadAsStringAsync();

        Console.WriteLine(response.StatusCode);
        Console.WriteLine(responseBody);
    }
}
```

Replace `<server-host>` with your server IP or hostname. For example `http://192.168.1.100:3000/api/save`.

## Note

Data is stored in `data/saved-data.json`. For production, replace this with a real database such as SQLite, PostgreSQL, or MongoDB.
