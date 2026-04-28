import requests
import json

base_url = 'http://127.0.0.1:8000/api/v1'
login_data = {'username': 'admin@example.com', 'password': '123456'}
r_login = requests.post('http://127.0.0.1:8000/auth/login', data=login_data)
print('Login Response:', r_login.text)

