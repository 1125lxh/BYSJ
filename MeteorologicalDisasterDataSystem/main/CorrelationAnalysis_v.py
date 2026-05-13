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

def level_month_correlation(request):
    """
    5.1 预警等级与月份的关联热力图
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `month`, `yellow_warning_count`, `orange_warning_count`, `red_warning_count` FROM level_month_correlation_heatmap ORDER BY `month` ASC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg)

def hotspot_area_evolution(request):
    """
    5.2 历年高发灾害区域演变分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `year`, `area`, `count`, `rank` FROM hotspot_area_evolution_yearly ORDER BY `year` ASC, `rank` ASC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def time_level_correlation(request):
    """
    5.3 预警发布时段与等级的关联分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `hour`, `yellow_warning_count`, `orange_warning_count`, `red_warning_count` FROM time_level_correlation_hourly ORDER BY `hour` ASC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg) 