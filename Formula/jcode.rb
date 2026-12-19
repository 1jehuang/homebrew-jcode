class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.5/jcode-macos-aarch64.tar.gz"
      sha256 "aaf608d0fd499b29c758767b5efefe089d77c4dad617b243aaef9f5ee4457e2f"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.5/jcode-macos-x86_64.tar.gz"
      sha256 "85edc98eebd7b2d0f41135454a20c935c8baa107c2e3ac49bc6417991e8ceb0c"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.5/jcode-linux-x86_64.tar.gz"
      sha256 "35e736a902832d13fcf52f07365ac9ecb55724d76cef51cb8076f727bf076506"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.5/jcode-linux-aarch64.tar.gz"
      sha256 "2c807ee10a053dec858177b52372d0eea7a8e0c3eae0dfbe6d44d946ecc61a0c"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
