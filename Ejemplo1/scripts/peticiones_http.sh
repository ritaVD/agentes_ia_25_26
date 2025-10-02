echo "GET"
curl -X GET http://localhost:3000/books/3 | jq .

echo "POST"
curl -X POST http://localhost:3000/books -H "Content-Type: application/json" -d '{"title": "New Book", "author": "Author Name"}' | jq .

echo "PUT"
curl -X PUT http://localhost:3000/books/2 -H "Content-Type: application/json" -d '{"title": "Updated book", "author": "Updated author"}' | jq .

echo "DELETE"
curl -X DELETE http://localhost:3000/books/7 | jq .