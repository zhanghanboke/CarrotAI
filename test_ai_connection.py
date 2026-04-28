import requests
import json

base_url = 'http://127.0.0.1:8000'
login_data = {'username': 'admin@example.com', 'password': '123456'}
r_login = requests.post(f'{base_url}/auth/login', data=login_data)
token = r_login.json()['access_token']

headers = {'Authorization': f'Bearer {token}', 'Content-Type': 'application/json'}
payload = {
    'current_message': {'role': 'user', 'content': 'Hello, are you connected?'},
    'context_messages': [],
    'model': 'LongCat-Flash-Chat',
    'use_deep_thinking': False,
    'use_mcp': False
}

print('Sending request to AI...')
r_chat = requests.post(f'{base_url}/chat/stream', json=payload, headers=headers, stream=True)
for line in r_chat.iter_lines():
    if line:
        print(line.decode('utf-8'))

