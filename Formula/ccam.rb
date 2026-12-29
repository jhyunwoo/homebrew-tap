class Ccam < Formula
  desc "Several Claude Code accounts on one computer"
  homepage "https://ccam.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.31.0/ccam_darwin_arm64.tar.gz"
      sha256 "5482796a3f5adaf2193d01f9f24d4315c791b292deddc8222bb5755e93a3f144"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.31.0/ccam_darwin_amd64.tar.gz"
      sha256 "c30da467f21f58da5745c46506d148f7cc23acd56dba8d74ad0c9890aa768cd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.31.0/ccam_linux_arm64.tar.gz"
      sha256 "5ec164aff2934b65ffe5e1a45325ec2d506ad7d1499220dbb247b19bdb9f1b4e"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.31.0/ccam_linux_amd64.tar.gz"
      sha256 "61063f7eba05c3059b5681e9592202f831aaae961213784e8d9dbdc2888975a3"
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
