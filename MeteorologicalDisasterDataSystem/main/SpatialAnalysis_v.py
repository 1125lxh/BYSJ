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

def area_frequency(request):
    """
    2.1 各行政区预警频次分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `area`, `warning_count` FROM area_warning_frequency ORDER BY `warning_count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg)

def high_level_warning_by_area(request):
    """
    2.2 各行政区高等级预警分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `area`, `high_level_warning_count` FROM area_high_level_warning ORDER BY `high_level_warning_count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def level_composition_by_area(request):
    """
    2.3 各行政区预警等级构成分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `area`, `warning_level`, `count` FROM area_warning_level_composition ORDER BY `area`, `count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def average_duration_by_area(request):
    """
    2.4 各行政区平均预警时长分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `area`, `average_duration_hours` FROM area_average_warning_duration ORDER BY `average_duration_hours` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg) 