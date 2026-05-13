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

def word_frequency(request):
    """
    4.1 预警内容高频词汇分析 (词云)
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `word`, `count` FROM word_frequency_for_wordcloud ORDER BY `count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)
            
        return JsonResponse(msg)

def keywords_by_area(request):
    """
    4.2 不同区域预警关键词差异分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `area`, `word`, `count` FROM top5_keywords_per_area ORDER BY `area`, `count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg)

def protective_measures_keywords(request):
    """
    4.3 防御措施关键词分析
    """
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        sql = "SELECT `keyword`, `count` FROM protective_measures_keywords ORDER BY `count` DESC;"
        
        with connection.cursor() as cursor:
            cursor.execute(sql)
            msg['data'] = _format_query_result(cursor)

        return JsonResponse(msg) 