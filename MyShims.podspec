# frozen_string_literal: true

Pod::Spec.new do |s|
  s.name = 'MyShims'
  s.version = '1.0.0'
  s.summary = 'Standalone utility shims for iOS development'

  s.description = <<-DESC
    MyShims provides low-level utility functions and shims for iOS development,
    including CoreGraphics path operations, threading utilities, and UIKit extensions.
  DESC

  s.homepage = 'https://github.com/example/MyShims'
  s.license = { type: 'MIT', file: 'LICENSE' }
  s.author = { 'MyShims' => 'myshims@example.com' }
  s.source = { git: 'https://github.com/example/MyShims.git', tag: s.version.to_s }

  s.ios.deployment_target = '13.0'

  s.source_files = [
    'Sources/Public/*.{h}',
    'Sources/Private/*.{h}',
    'Sources/Overlays/**/*.{h,c,m,mm,hpp,cpp}',
    'Sources/Shims/**/*.{h,c,m,mm}',
  ]

  s.private_header_files = [
    'Sources/Private/*.{h}',
    'Sources/Overlays/**/*.{h,hpp}',
    'Sources/Shims/**/*.{h,hpp}'
  ]

  s.public_header_files = 'Sources/Public/*.{h}'
  s.module_map = 'Sources/MyShims.modulemap'

  s.requires_arc = true
  s.library = 'c++'
  s.static_framework = true

  s.pod_target_xcconfig = {
    'CLANG_CXX_LANGUAGE_STANDARD' => 'c++17',
    'OTHER_CPLUSPLUSFLAGS' => '$(OTHER_CFLAGS) -fno-aligned-allocation',
    'HEADER_SEARCH_PATHS' => '$(inherited) "${PODS_TARGET_SRCROOT}/Sources/Shims/Common"',
  }
end
