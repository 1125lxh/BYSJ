#coding:utf-8
__author__ = "ila"
import json,copy
from django.utils.deprecation import MiddlewareMixin
from django.http import JsonResponse
from util.common import Common

class Xparam(MiddlewareMixin):
    def process_request(self,request):
        fullPath=request.get_full_path()
        print("fullPath===============>",fullPath)
        
        if "/js/" not in fullPath and "/css/" not in fullPath and "/img/" not in fullPath and "/fonts/" not in fullPath and "/front/" not in fullPath:
            req_dict={}
            
            common = Common()
            request.META["_v"] = common.format_request_data()

            for k,v in request.GET.items():
                if request.META.get("_v"):
                    req_dict[k]=v
                else:
                    req_dict[k]=""

            if request.method=="POST":
                contentType=request.META.get('CONTENT_TYPE',"")
                if "json" in contentType:
                    try:
                        data_=json.loads(request.body)
                    except Exception as e:
                        errStr="json loads params error :{} {}".format(Exception,e)
                        print(errStr)
                        msg={"code":500,"msg":errStr}
                        return JsonResponse(msg)
                    if type(data_)==type([1]):
                        req_dict['ids']=data_
                    else:
                        for k,v in data_.items():
                            if request.META.get("_v"):
                                req_dict[k] = v
                            else:
                                req_dict[k] = ""
                else:
                    for k, v in request.POST.items():
                        if request.META.get("_v"):
                            req_dict[k] = v
                        else:
                            req_dict[k] = ""

            if req_dict.get("created")!=None:
                req_dict['addtime']=copy.deepcopy(req_dict.get("created"))
                del req_dict["created"]
            if req_dict.get("t") != None:
                del req_dict["t"]
            if req_dict.get("1")!=None:
                req_dict['type']=copy.deepcopy(req_dict.get("1"))
                del req_dict["1"]
            if req_dict.get(1)!=None:
                req_dict['type']=copy.deepcopy(req_dict.get(1))
                del req_dict[1]
            print("req_dict=============+>",req_dict)
            request.session["req_dict"] =req_dict