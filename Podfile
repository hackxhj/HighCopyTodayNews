platform :ios, '15.0'

target 'HighCopyTodayNews' do
pod 'Masonry', '~> 1.0.2'
pod 'SDWebImage', '~>3.8'
pod 'MBProgressHUD', '~> 1.0.0'
pod 'AFNetworking','~> 4.0'
pod 'IQKeyboardManager','~> 4.0.9'
pod 'YZDisplayViewController','~>1.0.6'
pod 'YYModel'
pod 'MJRefresh'
pod 'UITableView+FDTemplateLayoutCell'
pod 'YYText'
end

# Current Xcode only supports deployment targets of iOS 15 and later; raise the old pods accordingly.
post_install do |installer|
  # AFNetworking 4.0.1 imports <netinet6/in6.h>, a private header that current SDKs reject.
  # <netinet/in.h>, which it also imports, already provides everything it needs.
  %w[AFHTTPSessionManager.m AFNetworkReachabilityManager.m].each do |file|
    path = File.join(installer.sandbox.root.to_s, 'AFNetworking', 'AFNetworking', file)
    next unless File.exist?(path)
    text = File.read(path)
    patched = text.gsub('#import <netinet6/in6.h>', '// #import <netinet6/in6.h> (private header, not needed)')
    if patched != text
      File.chmod(0644, path)
      File.write(path, patched)
    end
  end

  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      # Third-party pods are not ours to fix: silence their warnings and keep clang's newer
      # chained-comparison diagnostic (YYText) from failing the build.
      config.build_settings['GCC_WARN_INHIBIT_ALL_WARNINGS'] = 'YES'
      config.build_settings['OTHER_CFLAGS'] = '$(inherited) -Wno-parentheses'
    end
  end
end
