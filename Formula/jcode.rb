class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.1/jcode-macos-aarch64.tar.gz"
      sha256 "f02efc5b3d60dc84475a27a54b4b0943e11d19ceaff16777cbfbc172de560468"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.1/jcode-macos-x86_64.tar.gz"
      sha256 "31a7ef590beebb08d6a2f33857748294b5f048662ffe20ffdc5f36ec68ba3013"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.1/jcode-linux-x86_64.tar.gz"
      sha256 "3e325e7c5404bb4a3e697f2db55fc0675792dfe733f8eddc824614b78c9564f4"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.1/jcode-linux-aarch64.tar.gz"
      sha256 "bdce59409483fd11c55174e389b97e9217ca434592244cb6040e8349b1f15b8f"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
