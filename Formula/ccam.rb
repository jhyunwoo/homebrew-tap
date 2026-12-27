class Ccam < Formula
  desc "Several Claude Code accounts on one computer"
  homepage "https://ccam.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.30.0/ccam_darwin_arm64.tar.gz"
      sha256 "fd4bcbded41d743b4e3e00d572cf87fb5cbcbe71f715fc379c8bcf63ac5ac214"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.30.0/ccam_darwin_amd64.tar.gz"
      sha256 "ec3d01e86629d2641653bfb93a7c8a429a8f57baf7f57afd75d7aac92349d523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.30.0/ccam_linux_arm64.tar.gz"
      sha256 "295f0734a94b2cc7c9b193e721aa309efcd876e9b93b726d13ab77f38b774418"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.30.0/ccam_linux_amd64.tar.gz"
      sha256 "3a7501924a1edf9672ce191c6778c598124645786f81f4e650ea721ae04d6690"
    end
  end

  def install
    bin.install "ccam"
    generate_completions_from_executable(bin/"ccam", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccam version")
  end
end
