Pod::Spec.new do |s|
  s.name             = 'FFmpegKitBinary'
  s.version          = '6.0.0'
  s.summary          = 'Vendored ffmpeg-kit iOS binaries'
  s.description      = 'Private binary distribution of ffmpeg-kit-ios-full 6.0'
  s.homepage         = 'https://github.com/YanjieZhao/ffmpeg-kit-ios-binary'
  s.license          = { :type => 'GPL-3.0-or-later', :file => 'LICENSES/LICENSE' }
  s.author           = { 'your-org' => 'zhaoyanj@gmail.com' }
  s.platform         = :ios, '16.0'
  s.source           = { :git => 'https://github.com/YanjieZhao/ffmpeg-kit-ios-binary.git', :tag => s.version.to_s }

  s.vendored_frameworks = [
    'Frameworks/ffmpegkit.xcframework',
    'Frameworks/libavcodec.xcframework',
    'Frameworks/libavdevice.xcframework',
    'Frameworks/libavfilter.xcframework',
    'Frameworks/libavformat.xcframework',
    'Frameworks/libavutil.xcframework',
    'Frameworks/libswresample.xcframework',
    'Frameworks/libswscale.xcframework'
  ]

  s.frameworks = [
    'AudioToolbox',
    'AVFoundation',
    'CoreMedia',
    'VideoToolbox'
  ]

  s.libraries = ['bz2', 'c++', 'iconv', 'z']
  s.requires_arc = true
end
