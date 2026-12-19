class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.4/jcode-macos-aarch64.tar.gz"
      sha256 "ed2627e927b6d62faacacdf1d86f3832b6b20c127c378f004e6512486c5989ef"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.4/jcode-macos-x86_64.tar.gz"
      sha256 "256ce9eb0ac12b8cdd16a692f287a62d3085016fd407ed36d65e58fa64aeca80"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.4/jcode-linux-x86_64.tar.gz"
      sha256 "d5c3fc48989f4537925c0d6446ce8cd483ecd63755391d3e739712eb7d89b3f6"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.4/jcode-linux-aarch64.tar.gz"
      sha256 "e70e2790e924d82b57ff6ccecaf31da8241aa4a6e1b08d9a1f8522cfad36a960"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
