class Ccam < Formula
  desc "Several Claude Code accounts on one computer"
  homepage "https://ccam.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.32.0/ccam_darwin_arm64.tar.gz"
      sha256 "ff2e5a5a52a52e86322c12bea0599785f6ebb092fc48ad1d58775af70d718734"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.32.0/ccam_darwin_amd64.tar.gz"
      sha256 "e067503c3a4302a84336abb3e5f9e1e95168aef5a29cfa37094513f65bf19f0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.32.0/ccam_linux_arm64.tar.gz"
      sha256 "52e6303d0775b7b889cf6735232c716486a830a5122d0d1c5de26ebbc0e46051"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.32.0/ccam_linux_amd64.tar.gz"
      sha256 "b7db599e3c0a6f122f83f203867162c6e63584f2347d58347e0a10ac2aa37b05"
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
