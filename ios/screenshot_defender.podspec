#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint screenshot_defender.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'screenshot_defender'
  s.version          = '1.0.0'
  s.summary          = 'Block screenshots and screen recordings on iOS and Android.'
  s.description      = <<-DESC
A Flutter plugin that prevents screenshots and screen recordings by securing
the app window.
                       DESC
  s.homepage         = 'https://github.com/JeffNaa'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'JeffNaa' => 'mamusu@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
