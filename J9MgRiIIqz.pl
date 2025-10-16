#!/usr/bin/perl
# 错误统计结果
# 从日志文件: /workspace/sample.log

# 总错误数: 8
my %error_statistics = (
    'error' => 5,
    'exception' => 2,
    'fail' => 1,
);

# 打印统计结果
print "错误统计结果:\n";
for my $type (sort keys %error_statistics) {
    print "$type: $error_statistics{$type} 次\n";
}
