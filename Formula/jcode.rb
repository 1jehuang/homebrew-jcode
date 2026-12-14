class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.8.0/jcode-macos-aarch64.tar.gz"
      sha256 "d68b6567605e5cd00991ba5368185fccabcf9b1674ccaac0d51f7753b843f6a8"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.8.0/jcode-macos-x86_64.tar.gz"
      sha256 "4a505a0eea5810cd27558b24df078df7078ffbed8885d3cd0e99ab4262a09a6b"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.8.0/jcode-linux-x86_64.tar.gz"
      sha256 "ae331d2f071e08ec1fc00423756c6523cf7c85a9c57f022025e7a813e2954042"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.8.0/jcode-linux-aarch64.tar.gz"
      sha256 "e5ba173da29a2c0994d6a785363b84810975ac65480962e173ad9d983bc39332"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
