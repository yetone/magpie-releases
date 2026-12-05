class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5779/magpie-cli-darwin-arm64"
      sha256 "1e2a617458d6caa9e24eb9756dd34562b1b9d532321cba7449602f36942c4a49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5779/magpie-cli-darwin-amd64"
      sha256 "46265b6286264db9116b19416060c7bf8377bbf0f0eebebe9b54d87ab08f234d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5779/magpie-cli-linux-arm64"
      sha256 "2c55e1666af2f5942a3bf9d26875b95dcf9f53428b523d4daf76d79bcb88a8e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5779/magpie-cli-linux-amd64"
      sha256 "bc5fee887e82e9177a9ac6faf8d244e9999d786d8b659d08e8bde0e9cae687df"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
