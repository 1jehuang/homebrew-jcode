class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.7/jcode-macos-aarch64.tar.gz"
      sha256 "1e22ff92826da8984265ff16d21d7a068be12f999f6e30d1ff968f2c2ec5d6b8"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.7/jcode-macos-x86_64.tar.gz"
      sha256 "8de9809338f791dedfc73f5ee86f9a558bba59bfe8dc2f722917e63cc190a790"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.7/jcode-linux-x86_64.tar.gz"
      sha256 "b8188deb7f65b1297570bfff213e8e891538895ecf7719018e89810132c7372f"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.7/jcode-linux-aarch64.tar.gz"
      sha256 "9345b28ede59b6154555aef2675e0eeb6ec3a06499d490b71db3fe79c5c7b03e"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
