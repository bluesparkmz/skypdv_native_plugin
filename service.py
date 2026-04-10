from __future__ import annotations

import threading
import time

import win32event
import win32service
import win32serviceutil

import uvicorn

from main import app, _setup_logging


SERVICE_NAME = "SkyPDVNativePlugin"
SERVICE_DISPLAY_NAME = "SkyPDV Native Plugin"
SERVICE_DESCRIPTION = "SkyPDV local hardware plugin (impressao/gaveta) rodando em background."


class SkyPDVNativePluginService(win32serviceutil.ServiceFramework):
    _svc_name_ = SERVICE_NAME
    _svc_display_name_ = SERVICE_DISPLAY_NAME
    _svc_description_ = SERVICE_DESCRIPTION
    _svc_start_type_ = win32service.SERVICE_AUTO_START

    def __init__(self, args):
        super().__init__(args)
        self.stop_event = win32event.CreateEvent(None, 0, 0, None)
        self.server = None
        self.server_thread = None

    def SvcStop(self):
        self.ReportServiceStatus(win32service.SERVICE_STOP_PENDING)
        win32event.SetEvent(self.stop_event)
        if self.server:
            self.server.should_exit = True

    def SvcDoRun(self):
        _setup_logging()
        config = uvicorn.Config(app, host="127.0.0.1", port=8000, log_level="info")
        self.server = uvicorn.Server(config)
        self.server_thread = threading.Thread(target=self.server.run, daemon=True)
        self.server_thread.start()

        win32event.WaitForSingleObject(self.stop_event, win32event.INFINITE)
        if self.server:
            self.server.should_exit = True
        if self.server_thread:
            self.server_thread.join(timeout=10)


def run_console():
    _setup_logging()
    uvicorn.run(app, host="127.0.0.1", port=8000, reload=False, log_level="info")


if __name__ == "__main__":
    win32serviceutil.HandleCommandLine(SkyPDVNativePluginService)
