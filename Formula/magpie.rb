class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5778/magpie-cli-darwin-arm64"
      sha256 "6006333ed2ef7dbd911852b39d6ff59f56b33dc8b6fd7f6a10228b0b96c03017"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5778/magpie-cli-darwin-amd64"
      sha256 "e0a6fd838b02fbd4f05372ce4af6ec63d65934988f79216cdf99349dbf8981a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5778/magpie-cli-linux-arm64"
      sha256 "e90c2d6cabbc7d643f3a5b10f88566c00709e8641546a209ec20b016fc6d612b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5778/magpie-cli-linux-amd64"
      sha256 "7ce6cfa2dfbc3d1c341c7f25252f9741ef01df1ec14f1a2c451c3c69f6c0f194"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
