class Ccam < Formula
  desc "Several Claude Code accounts on one computer"
  homepage "https://ccam.dev"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.29.0/ccam_darwin_arm64.tar.gz"
      sha256 "975b65355c7556717257aaf49f2202db56752b58ef6dcf124c9c714546418114"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.29.0/ccam_darwin_amd64.tar.gz"
      sha256 "fd67bbcb528f8815c57c504b0ec646dd120d283c1b2ad06cd8d53a1b3e8b1197"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.29.0/ccam_linux_arm64.tar.gz"
      sha256 "03eaf47c5fe1140087d479a9717118ac92da48f3ccceb358a2808a3d66ea2fec"
    end
    on_intel do
      url "https://github.com/jhyunwoo/ccam/releases/download/v0.29.0/ccam_linux_amd64.tar.gz"
      sha256 "4e2b4b099e74a28eeebdf545fc50474513116a04477c5f597b4b05e21b051d8a"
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
