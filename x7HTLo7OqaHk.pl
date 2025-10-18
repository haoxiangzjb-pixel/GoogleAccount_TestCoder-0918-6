#!/usr/bin/perl
# 错误统计结果
# 生成时间: Sat Oct 18 13:57:25 2025

my $total_errors = 4;
my %error_stats = (
    'Authentication failed' => 1,
    'Database connection' => 2,
    'Failed to' => 1,
);

# 打印统计结果
print "错误统计结果:\n";
print "总错误数: $total_errors\n";
for my $type (sort keys %error_stats) {
    print "$type: $error_stats{$type}\n";
}
