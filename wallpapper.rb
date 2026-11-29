require 'formula'

class Wallpapper < Formula
  homepage 'https://github.com/mczachurski/wallpapper'
  url 'https://github.com/mczachurski/wallpapper/archive/refs/tags/1.9.0.tar.gz'
  sha256 'e3e60dff8b3c46cf4ef69297c4c7284d87c76da5fca229a2feb6fe012df65c58'

  head 'https://github.com/mczachurski/wallpapper.git'

  depends_on xcode: ['27.0', :build]

  def install
    build_args = ['build', '--disable-sandbox', '--configuration', 'release']
    system 'swift', *build_args
    build_dir = Pathname(Utils.safe_popen_read('swift', *build_args, '--show-bin-path').strip)
    bin.install build_dir/'wallpapper', build_dir/'wallpapper-exif'
  end
end
