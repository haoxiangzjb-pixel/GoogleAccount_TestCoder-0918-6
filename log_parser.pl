#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 创建一个示例日志文件用于演示
sub create_sample_log {
    open(my $fh, '>', 'sample.log') or die "无法创建示例日志文件: $!";
    print $fh "2023-10-01 10:00:00 INFO Application started\n";
    print $fh "2023-10-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-10-01 10:02:00 WARNING Memory usage high\n";
    print $fh "2023-10-01 10:03:00 ERROR Failed to process request\n";
    print $fh "2023-10-01 10:04:00 INFO User login successful\n";
    print $fh "2023-10-01 10:05:00 ERROR Authentication failed\n";
    print $fh "2023-10-01 10:06:00 ERROR Database connection failed\n";
    print $fh "2023-10-01 10:07:00 INFO Application shutting down\n";
    close($fh);
    print "已创建示例日志文件 sample.log\n";
}

# 解析日志文件并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        print "日志文件 $log_file 不存在\n";
        create_sample_log();
        $log_file = 'sample.log';
    }
    
    my %error_count;
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # 查找包含ERROR的行
        if ($line =~ /ERROR/) {
            # 提取错误信息（假设ERROR后是错误类型）
            if ($line =~ /ERROR\s+(.+)/) {
                my $error_type = $1;
                # 提取更具体的错误类型（第一个单词或短语）
                if ($error_type =~ /^(\w+(?:\s+\w+)?)/) {
                    my $error_category = $1;
                    $error_count{$error_category}++;
                    $total_errors++;
                } else {
                    $error_count{"Unknown Error"}++;
                    $total_errors++;
                }
            } else {
                $error_count{"General ERROR"}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_errors);
}

# 生成随机文件名
sub generate_random_filename {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $filename = '';
    $filename .= $chars[rand @chars] for 1..12;
    return $filename . ".pl";
}

# 保存结果到随机命名的.pl文件
sub save_results {
    my ($error_count_ref, $total_errors) = @_;
    
    my $random_filename = generate_random_filename();
    
    open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 $random_filename: $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 错误统计结果\n";
    print $out_fh "# 生成时间: " . localtime() . "\n\n";
    print $out_fh "my \$total_errors = $total_errors;\n";
    print $out_fh "my \%error_stats = (\n";
    
    for my $error_type (sort keys %$error_count_ref) {
        print $out_fh "    '$error_type' => " . $error_count_ref->{$error_type} . ",\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"错误统计结果:\\n\";\n";
    print $out_fh "print \"总错误数: \$total_errors\\n\";\n";
    print $out_fh "for my \$type (sort keys \%error_stats) {\n";
    print $out_fh "    print \"\$type: \$error_stats{\$type}\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "统计结果已保存到: $random_filename\n";
    
    return $random_filename;
}

# 主程序
sub main {
    my $log_file = $ARGV[0] || 'sample.log';
    
    print "正在解析日志文件: $log_file\n";
    
    my ($error_count, $total_errors) = parse_log_file($log_file);
    
    print "解析完成!\n";
    print "总错误数: $total_errors\n";
    print "错误类型统计:\n";
    
    for my $error_type (sort keys %$error_count) {
        print "  $error_type: $error_count->{$error_type}\n";
    }
    
    my $output_file = save_results($error_count, $total_errors);
    
    print "\n要运行生成的统计脚本，请使用命令:\n";
    print "perl $output_file\n";
}

# 运行主程序
main();