class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.2/jcode-macos-aarch64.tar.gz"
      sha256 "ccd1989411952423f0e69190c02caa2456d5ce24c56cf5fa650b773834e43387"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.2/jcode-macos-x86_64.tar.gz"
      sha256 "0bddc3b4771ba9924f13e0696ac6fd2644afa2264ee143477ce884bfc66a4310"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.2/jcode-linux-x86_64.tar.gz"
      sha256 "f0bc5309c43a7c62f8c238de6f7ca1ebfe786062ee76c04a7f1b52fdabdd7b00"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.2/jcode-linux-aarch64.tar.gz"
      sha256 "e2a90ddfa1136bcaf4d81c05dea31907e50c457f29f9a4b2dbde45e4ecb452d2"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
