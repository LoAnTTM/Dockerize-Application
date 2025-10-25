# UniFAQ App

This project contains a Node.js application (`unifaq`) and a PostgreSQL database, orchestrated with Docker Compose.

## Requirements

- Docker
- Docker Compose

## How to Run

1.  **Build and run the containers:**

    ```bash
    docker-compose up --build -d
    ```

2.  **Check the health endpoint:**

    Open your browser or use curl to check the health of the application:

    ```bash
    curl http://localhost:3000/health
    ```

    You should see a response like this, indicating that the app is running and connected to the database:

    ```json
    {
      "status": "ok",
      "db": "connected"
    }
    ```

## Services

-   **app**: The Node.js application, available on `http://localhost:3000`.
-   **db**: The PostgreSQL database, available on port `5432`.
