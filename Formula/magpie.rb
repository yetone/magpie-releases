class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6103/magpie-cli-darwin-arm64"
      sha256 "b60a0bedd4ed2000c2984f6fe02268e795bb53084b4f26932a88ef0a841263aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6103/magpie-cli-darwin-amd64"
      sha256 "300f4d8fd128bd14b427937951dcce305265930205ee22dac9c3ec6838d5d3eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6103/magpie-cli-linux-arm64"
      sha256 "95434fb87f071b63b1367ddc528cf29723645c3c36bbdc66b9c501ebfc0d825e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6103/magpie-cli-linux-amd64"
      sha256 "304dcfa4980e7023984a160aebb1648e5f8d7b5faff87723e311a619014b4e7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
