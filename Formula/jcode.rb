class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.9.0/jcode-macos-aarch64.tar.gz"
      sha256 "888934cc15b9f35ee67ad4b9da615b6f06c0e69a57a4dbf6bfbe68fa920a021e"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.9.0/jcode-macos-x86_64.tar.gz"
      sha256 "f8bf44f2dc68cd97c7a21d53d31d436e4ea37100141ccc1f6423b69e72f76884"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.9.0/jcode-linux-x86_64.tar.gz"
      sha256 "28c8effcd3fc2847e2ccfdd7276b70bede686d1ad3767fb3934c34b728d00f9b"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.9.0/jcode-linux-aarch64.tar.gz"
      sha256 "bbc424fb50c8075070a2842dd165120324ca9c2de4123fa718caebeb0615343c"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
