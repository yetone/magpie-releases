class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6578/magpie-cli-darwin-arm64"
      sha256 "e0c306eff6693e5c0a23df5f0b9e7abecdf6370613008f42b6b61abbe0068016"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6578/magpie-cli-darwin-amd64"
      sha256 "1181543fec00a4b61cced7c3fca595d82cdcc7feb536f1c3f5bed104f31b76d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6578/magpie-cli-linux-arm64"
      sha256 "7b7f23ac7de4ce9e2acdfd21709619bce83ae6e8de1aaf1e46e449de9ad7c4a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6578/magpie-cli-linux-amd64"
      sha256 "a9ebaace63ca3e19acb6b8685a23e626f3008a806a089892884f980a618f4366"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
