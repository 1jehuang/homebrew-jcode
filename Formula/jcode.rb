class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.5.0/jcode-macos-aarch64.tar.gz"
      sha256 "678d6e3a8de6c94cbf5cd455520918f6d176c45212ee540e52bb1d5cf1117d9c"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.5.0/jcode-macos-x86_64.tar.gz"
      sha256 "8c95d6610b92cce1c31dbfd0747ae0c4d1c7da8377f28e1cc1bcbacd4d7a1f81"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.5.0/jcode-linux-x86_64.tar.gz"
      sha256 "bc24783f9dcb7a49453ce8b975b97855bf3e3892a7c4a8c2013a1ff156cd0087"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.5.0/jcode-linux-aarch64.tar.gz"
      sha256 "1a67023f038bde3f537a39bb96bf150e4640487a9efc3d3b8d7f9b059df169a2"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
