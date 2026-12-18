class Jcode < Formula
  desc "AI coding agent powered by Claude and ChatGPT"
  homepage "https://github.com/1jehuang/jcode"
  version "1.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.1/jcode-macos-aarch64.tar.gz"
      sha256 "9019d8e40a7bcc60592bf56d7e1e644d9fedcb2a2b5024562fecac548b686544"

      def install
        bin.install "jcode-macos-aarch64" => "jcode"
      end
    end

    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.1/jcode-macos-x86_64.tar.gz"
      sha256 "629243fcfc960009810391b873244b63942cf155b03086c1f8b262cb3fdfdfe0"

      def install
        bin.install "jcode-macos-x86_64" => "jcode"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.1/jcode-linux-x86_64.tar.gz"
      sha256 "b6dc382e61ef32dfae87af59ee445f64bd168d4577714ea3927c758f35a3d0d5"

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
      url "https://github.com/1jehuang/jcode/releases/download/v1.10.1/jcode-linux-aarch64.tar.gz"
      sha256 "ac1a783d2ce4a15f5de93f798b98dec05c2aa90adf303d447da97c2f8523d6bb"

      def install
        bin.install "jcode-linux-aarch64" => "jcode"
      end
    end
  end

  test do
    assert_match "jcode", shell_output("#{bin}/jcode --version")
  end
end
