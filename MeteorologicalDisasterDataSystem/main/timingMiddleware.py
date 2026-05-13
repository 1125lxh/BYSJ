import base64
import time
from django.urls import resolve
from main.models import syslog


class TimingMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    request_list = ['add', 'save', 'update', 'shBatch', 'delete', 'alipay', 'importExcel', 'compose']

    def __call__(self, request):
        # Get the current URL path
        request_url = request.get_raw_uri()

        # Set funname based on the resolved URL
        resolved = resolve(request.path)
        request.funname = f"{resolved.func.__module__}.{resolved.func.__name__}"

        # Set operation based on the URL pattern
        operation = None
        for item in self.request_list:
            if item in request_url:
                if 'add' in request_url:
                    operation = "新增"
                elif 'save' in request_url:
                    operation = "保存"
                elif 'update' in request_url:
                    operation = "更新"
                elif 'delete' in request_url:
                    operation = "删除"
                elif 'importExcel' in request_url:
                    operation = "导入"
                else:
                    operation = item
                break

        request.operation = operation or "访问"

        # Normal timing middleware logic
        new_log = False
        for item in self.request_list:
            if item in request_url:
                new_log = True
                break

        if not new_log:
            return self.get_response(request)

        start_time = int(time.time() * 1000)
        response = self.get_response(request)
        end_time = int(time.time() * 1000)

        try:
            duration = end_time - start_time
            request_params = request.body.decode('utf-8')
            remote_ip = request.META.get('REMOTE_ADDR')
            token = request.META.get('HTTP_TOKEN')

            if token:
                decode_str = eval(base64.b64decode(token).decode("utf8"))
                username = ""
                if decode_str['tablename'] == 'yonghu':
                    username = decode_str['params']['zhanghao']
                elif decode_str['tablename'] == 'users':
                    username = decode_str['params']['username']

                dict = {
                    'method': request.funname,
                    'params': request_params,
                    'username': username,
                    'time': duration,
                    'ip': remote_ip,
                    'operation': request.operation,
                }
                syslog.createbyreq(syslog, syslog, dict)
        except:
            pass

        return response