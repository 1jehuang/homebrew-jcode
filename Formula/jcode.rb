class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.6/jcode-macos-aarch64.tar.gz"
      sha256 "2944ce82ca0b825939d379d0c8c97bc1fa7686f165a5b4c8dbd751662a245cfe"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.6/jcode-macos-x86_64.tar.gz"
      sha256 "99220fedd008cdd55ce3b557e025b99b79266c64e73a9475c517104ef9efc715"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.6/jcode-linux-x86_64.tar.gz"
      sha256 "0ea61d6f6fbbf8bae893b0a4bbba723f1d40873ac95a8a8752492ffb3d1af150"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.6/jcode-linux-aarch64.tar.gz"
      sha256 "a926af052eca4c43a92466271a4475b3adfef5e90aae2ef50ee751b237707404"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
