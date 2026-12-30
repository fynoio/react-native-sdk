require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "react-native-sdk"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  # Opt in to getting the Fyno iOS SDK through Swift Package Manager (needs React Native >= 0.75
  # and ios-sdk >= 4.1.0 on GitHub): set FYNO_IOS_SDK_SPM=1 in the environment of `pod install`,
  # or `ENV['FYNO_IOS_SDK_SPM'] = '1'` at the top of the Podfile. Then link the `fyno` package
  # product to your app target (and Notification Service Extension) as well. See README.
  use_spm = ENV["FYNO_IOS_SDK_SPM"] == "1"

  s.platforms    = { :ios => use_spm ? "15.0" : "13.0" }
  s.source       = { :git => "https://github.com/fynoio/react-native-sdk.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,m,mm,swift}"
  s.dependency "React-Core"

  if use_spm
    unless defined?(spm_dependency)
      raise "FYNO_IOS_SDK_SPM=1 needs React Native >= 0.75 (spm_dependency is not available)"
    end
    # The package's `fyno` product also provides the `fyno_push_ios` module this pod imports.
    spm_dependency(s,
      url: "https://github.com/fynoio/ios-sdk.git",
      requirement: { kind: "upToNextMajorVersion", minimumVersion: "4.1.0" },
      products: ["fyno"]
    )
  else
    # Range (not ~> 4.0.x) so apps can pick up 4.1+ from CocoaPods trunk, or from git after trunk goes read-only (see README).
    s.dependency "fyno-push-ios", '>= 4.1.0', '< 5.0'
    s.subspec 'fyno-push-ios' do |spec|
      spec.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
    end
  end
end
