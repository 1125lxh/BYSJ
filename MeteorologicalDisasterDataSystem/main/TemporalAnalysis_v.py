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

def yearly_trend(request):
    """
    1.1 年度预警趋势分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `year`, `warning_count` FROM yearly_warning_trend ORDER BY `year` ASC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg)

def monthly_distribution(request):
    """
    1.2 月度预警分布分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `month`, `warning_count` FROM monthly_warning_distribution ORDER BY `month` ASC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def hourly_distribution(request):
    """
    1.3 小时预警时段分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `hour`, `warning_count` FROM hourly_warning_distribution ORDER BY `hour` ASC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def duration_distribution(request):
    """
    1.4 平均预警持续时长分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `average_duration_hours`, `max_duration_hours`, `min_duration_hours` FROM warning_duration_distribution;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg) 