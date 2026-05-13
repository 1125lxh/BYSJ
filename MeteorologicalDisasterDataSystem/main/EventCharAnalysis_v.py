# coding:utf-8
__author__ = "ila"

from django.http import JsonResponse
from django.db import connection
from util.codes import *
import datetime

def _format_query_result(cursor):
    """
    格式化SQL查询结果，将列名和值对应成字典，并处理时间类型。
    """
    desc = cursor.description
    data_dict = [dict(zip([col[0] for col in desc], row)) for row in cursor.fetchall()]
    for item in data_dict:
        for key, value in item.items():
            if isinstance(value, datetime.datetime):
                item[key] = value.strftime("%Y-%m-%d %H:%M:%S")
            elif isinstance(value, datetime.date):
                item[key] = value.strftime("%Y-%m-%d")
    return data_dict

def level_distribution(request):
    """
    3.1 不同预警等级分布统计
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `warning_level`, `count`, `percentage` FROM warning_level_distribution ORDER BY `count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg)

def duration_by_level(request):
    """
    3.2 不同等级预警的平均持续时长
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `warning_level`, `average_duration_hours` FROM average_duration_by_level ORDER BY `average_duration_hours` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def event_type_distribution(request):
    """
    3.3 预警发布与取消状态分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `event_type`, `count` FROM event_type_distribution ORDER BY `count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg) 