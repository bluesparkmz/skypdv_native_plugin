# SkyPDV Native Plugin

Plugin local em FastAPI/WebSocket para o frontend web do SkyPDV comunicar com hardware do PC:

- impressora
- gaveta de dinheiro
- portas seriais

## Desenvolvimento

```bash
pip install -r requirements.txt
python run_local_hardware_plugin.py
```

Servidor local:

- `ws://127.0.0.1:8000/ws`
- `http://127.0.0.1:8000/health`

## Build para EXE

```bash
build_exe.bat
```

Saída esperada:

- `dist\\SkyPDVNativePlugin.exe`

## Protocolo WebSocket

Mensagens suportadas:

- `ping`
- `list_printers`
- `set_printer`
- `print`
- `list_ports`
- `open_drawer`
