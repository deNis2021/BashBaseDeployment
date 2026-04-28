echo "=============================="
echo "Starting Database Deployment"
echo "=============================="

if ! docker info >/dev/null 2>&1; then
    echo "Docker is not running. Please start Docker."
    exit 1
fi

docker-compose up -d

echo "Waiting for MySQL to start..."
sleep 15

if [ $(docker ps -f name=mysql_container -q | wc -l) -eq 0 ]; then
    echo "MySQL container is not running!"
    exit 1
fi

echo "Deployment Complete!"
echo "phpMyAdmin: http://localhost:80"