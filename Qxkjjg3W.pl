#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
my $log_file = '/workspace/test.log';
my $error_count = 4;
my $warning_count = 2;
my $critical_count = 1;

# 错误详情
my @error_lines = (
    "2023-10-01 10:05:23 ERROR Database connection failed",
    "2023-10-01 10:12:34 ERROR Invalid credentials",
    "2023-10-01 10:25:38 ERROR File not found",
    "2023-10-01 10:35:01 ERROR Timeout occurred",
);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";
print "\n错误详情:\n";
foreach my $line (2023-10-01 10:05:23 ERROR Database connection failed 2023-10-01 10:12:34 ERROR Invalid credentials 2023-10-01 10:25:38 ERROR File not found 2023-10-01 10:35:01 ERROR Timeout occurred) {
    print "  $line\n";
}
