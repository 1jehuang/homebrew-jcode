class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.3/jcode-macos-aarch64.tar.gz"
      sha256 "2a2ca944ee15803b3607c5797e01da088a0896c03b97ce459b5678aed75119a3"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.3/jcode-macos-x86_64.tar.gz"
      sha256 "b9301b351f9d189c5e65a459e8a09486427b510bdcc087314e13bf61cd3bac32"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.3/jcode-linux-x86_64.tar.gz"
      sha256 "09b17da4ddc97e6c61be6eb3e6fe2fd245679d5a834d429c2adbd166e91105a8"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.3/jcode-linux-aarch64.tar.gz"
      sha256 "c1a07204ab43f5650b634574e7c31b42d5db14f1ce37fd6901aa1290e9b9bff0"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
