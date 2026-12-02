class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.4.0/jcode-macos-aarch64.tar.gz"
      sha256 "72a78c88ec6607977ea5fd4dc51788374bcfb22e60c923d565168fa45dcd91ab"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.4.0/jcode-macos-x86_64.tar.gz"
      sha256 "5467d84e01a3d21c9fba735625d3af0e860ed3c9d034e272a0f3df97d3520a45"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.4.0/jcode-linux-x86_64.tar.gz"
      sha256 "59d8ab3ecdf70b8153f6fb6672fb0fcf1c5839d21fb0ff385a020e8d7f73a247"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.4.0/jcode-linux-aarch64.tar.gz"
      sha256 "6bbbca23f3dfcb9a114a1afd3ab44f70b47dfe69aa4445ae6569baaac303fd97"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
