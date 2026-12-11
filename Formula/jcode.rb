class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.0/jcode-macos-aarch64.tar.gz"
      sha256 "073312349a65531bdcd4cab70a26173d8230270b670afffed90900f204462919"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.0/jcode-macos-x86_64.tar.gz"
      sha256 "0a6bdbe91503720dbf74b08633c9d71642c151a6acd5024c6cf1c5038e47286f"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.0/jcode-linux-x86_64.tar.gz"
      sha256 "88a47e6067ff0e6721d6e101720050eb9183b48da3475d832bbc811495e88ce4"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.0/jcode-linux-aarch64.tar.gz"
      sha256 "d46c0257cf7fcdc14e8ecfe5c7df22b7feddc1e04ceed4dfa8bc3820d5341ecd"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
