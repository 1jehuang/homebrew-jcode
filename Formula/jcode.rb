class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.1/jcode-macos-aarch64.tar.gz"
      sha256 "61db7eda4166081fc9c27d9999aeb504d0f53b74bc1374cfaa5b744b90893909"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.1/jcode-macos-x86_64.tar.gz"
      sha256 "38758215c74fd5d6cc157a484ccc6cc984246a2c2317d18e3860daa0e29a8bef"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.1/jcode-linux-x86_64.tar.gz"
      sha256 "e4a0c9e576d3b6add19147396a0d39c4f6657fa0e2929a45ec0c6643ed41c5f8"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.6.1/jcode-linux-aarch64.tar.gz"
      sha256 "f27eddfb9a97cdb38319a750fc5dd640b67017841fa4c552b229f1b5ba406ead"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
