class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.0/jcode-macos-aarch64.tar.gz"
      sha256 "fda064b1bb6222e5bf073b025392caccae7775961831e779bdeeb0a2c99a7f4d"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.0/jcode-macos-x86_64.tar.gz"
      sha256 "eb094a88ce394f47fb1168c49628aa11af82c75b61486c158dfc7c6933317507"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.0/jcode-linux-x86_64.tar.gz"
      sha256 "9abd8f9fdbfe6c62cf38bbfb913f6505d486bbfd673889c568bf258fdf12f7fc"

      def install
        libexec.install "jcode-linux-x86_64", "jcode-linux-x86_64.bin"
        libexec.install Dir["libssl.so*"], Dir["libcrypto.so*"] unless Dir["libssl.so*", "libcrypto.so*"].empty?
        (bin/"jcode").write <<~SH
#!/bin/sh
exec "#{libexec}/jcode-linux-x86_64" "$@"
        SH
      end
    end

    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.0/jcode-linux-aarch64.tar.gz"
      sha256 "e6160ac8587bc6ac403eb5e1a07841a887c52131c6603b8096f94449a8c37162"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
