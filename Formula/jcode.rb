class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.7.0/jcode-macos-aarch64.tar.gz"
      sha256 "86126a183a9aefb48790ac58fc77b6a6f870abcabd8b86c804e90fade74f50b6"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.7.0/jcode-macos-x86_64.tar.gz"
      sha256 "10e346db74f4497d9383139a4a95509b340a00eeefc3d524e93521419694c0f8"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.7.0/jcode-linux-x86_64.tar.gz"
      sha256 "505c9ce0ab90700b4d875efb1353cd144285e24bbb3b18c31c34ab3e128440f6"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.7.0/jcode-linux-aarch64.tar.gz"
      sha256 "9ce4c61c18e565fe7908e35f38fbb24fa6094c95ae9400f54d90cd57cac80ed5"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
