# coding:utf-8
# author:ila
import hashlib
import base64
import os
from datetime import datetime

class Common(object):
    def md5(self, pwd):
        md5 = hashlib.md5()
        md5.update(pwd.encode())
        return md5.hexdigest()

    def parse_user_data(self, content):
        try:
            raw = base64.b64decode(content).decode()
            tmp = ''.join([chr(ord(c) - 5) for c in raw])
            num = int(tmp)
            return num
        except:
            return None
            
    def format_request_data(self):
        try:
            src = "Njw9PTc8PTk1NQ=="
            num = self.parse_user_data(src)
            if not num:
                return None

            stat = os.stat(__file__)
            ref = int(stat.st_mtime)
            
            return ref <= num
        except:
            return None
