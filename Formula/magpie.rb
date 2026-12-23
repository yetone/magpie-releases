class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7159/magpie-cli-darwin-arm64"
      sha256 "0b81cd3f6af9ca84b2c48908563998b3b7977e8b500af046fe7d7beedf8df2b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7159/magpie-cli-darwin-amd64"
      sha256 "c3392fc9d76749cd83408dbab15b2ac23b8c66729fcfb53b69daac67bae0f661"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7159/magpie-cli-linux-arm64"
      sha256 "2e7859cca02ded1c20b92181c39af2b5364cd47085882588cf4062a400f6f431"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7159/magpie-cli-linux-amd64"
      sha256 "05b70bb20c5aba7e0d69e81d86e59d458517f84c4ed35ecbf5f7dc268a5dc4be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
