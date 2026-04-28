import requests
import json
import sys

sys.stdout.reconfigure(encoding='utf-8')

base_url = 'http://127.0.0.1:8000'
login_data = {'username': 'admin@example.com', 'password': '123456'}
r_login = requests.post(f'{base_url}/auth/login', data=login_data)
print('Login HTTP status:', r_login.status_code)
print('Login text:', r_login.text)

token = r_login.json()['result']['token']
headers = {'Authorization': f'Bearer {token}', 'Content-Type': 'application/json'}
payload = {
    'current_message': {'role': 'user', 'content': 'Hi, are you connected? Please reply.'},
    'context_messages': [],
    'model': 'LongCat-Flash-Chat',
    'use_deep_thinking': False,
    'use_mcp': False
}

print('Sending request to AI...')
r_chat = requests.post(f'{base_url}/chat/stream', json=payload, headers=headers, stream=True)

if r_chat.status_code != 200:
    print('Failed:', r_chat.status_code, r_chat.text)
else:
    for line in r_chat.iter_lines():
        if line:
            print(line.decode('utf-8'))

