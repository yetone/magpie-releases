class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5441/magpie-cli-darwin-arm64"
      sha256 "c3b8d2a616c4858b9f629f0613dab42330cbec8378befa2382806fc3feb37796"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5441/magpie-cli-darwin-amd64"
      sha256 "0dbd2bcaea272a91533013b77ad79b9187cee082bdfb8e327f65486f98a30051"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5441/magpie-cli-linux-arm64"
      sha256 "b1d6a66d4d671a1c4a811bf992602b4fefe5415ab58944ed8b8ed2ab7d4a2880"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5441/magpie-cli-linux-amd64"
      sha256 "eeb56cb0acc4a07c692b01fd2284a6da10253d49990d22f662f23b63b0f16fa1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
