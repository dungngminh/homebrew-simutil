# typed: false
# frozen_string_literal: true

class Simutil < Formula
  desc "TUI application for launching Android Simulators / iOS Simulators"
  homepage "https://github.com/dungngminh/simutil"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dungngminh/simutil/releases/download/cli-v1.3.1/simutil-macos-arm64.tar.gz"
      sha256 "1a219ff6fba662708d5d155ed0c659ac23d41fd4a25019e61a3ca2fe5f46f2fc"

      def install
        bin.install "simutil-macos-arm64" => "simutil"
      end
    end

    on_intel do
      url "https://github.com/dungngminh/simutil/releases/download/cli-v1.3.1/simutil-macos-x64.tar.gz"
      sha256 "f997a65094d065db1a8ea68338db464a700db397dd28b3a777c566b78d3766f1"

      def install
        bin.install "simutil-macos-x64" => "simutil"
      end
    end
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/dungngminh/simutil/releases/download/cli-v1.3.1/simutil-linux-x64.tar.gz"
    sha256 "48ed5c067cce3bc8f336d1e2580b8f20c1883563641dcb6c2e1cd983e219b675"

    def install
      bin.install "simutil-linux-x64" => "simutil"
    end
  end

  test do
    assert_match "Simutil v#{version}", shell_output("#{bin}/simutil version")
  end
end
