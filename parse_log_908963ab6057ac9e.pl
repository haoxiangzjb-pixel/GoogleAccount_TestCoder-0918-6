#!/usr/bin/perl
use strict;
use warnings;

# 日志文件路径
my $log_file = shift || "/workspace/sample.log";

# 检查文件是否存在
unless (-e $log_file) {
    die "错误: 日志文件 '$log_file' 不存在\n";
}

# 统计错误次数
my $error_count = 0;
my %error_types;

open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";

while (my $line = <$fh>) {
    chomp $line;
    
    # 匹配 ERROR 关键字
    if ($line =~ /\bERROR\b/) {
        $error_count++;
        
        # 提取错误类型（ERROR 后面的第一个词）
        if ($line =~ /\bERROR\s+(\w+)/) {
            $error_types{$1}++;
        }
    }
}

close($fh);

# 输出结果
print "=" x 50 . "\n";
print "日志文件分析报告\n";
print "=" x 50 . "\n";
print "日志文件: $log_file\n";
print "总错误数: $error_count\n";
print "\n";

if (%error_types) {
    print "错误类型统计:\n";
    print "-" x 30 . "\n";
    foreach my $type (sort keys %error_types) {
        printf "  %-25s %d\n", "$type:", $error_types{$type};
    }
} else {
    print "未找到具体的错误类型分类\n";
}

print "=" x 50 . "\n";
