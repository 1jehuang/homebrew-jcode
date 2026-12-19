class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.0/jcode-macos-aarch64.tar.gz"
      sha256 "da974695bbfdae8d680bba02bac329c811f3e5727cdf3a007c15b6cb1a2f2b58"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.0/jcode-macos-x86_64.tar.gz"
      sha256 "2df38da5263f74072f72e80f5936749dd58c0e2fd97fcbe70c48447ef245f614"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.0/jcode-linux-x86_64.tar.gz"
      sha256 "8a8e20e49fa2e49438d4d106dd943f3f791064ad1ad34435513e4adb977fe460"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.11.0/jcode-linux-aarch64.tar.gz"
      sha256 "e153b79822d5783592875ff95aaaf43a19909d3264d3f0047831c18cca0ca78d"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
