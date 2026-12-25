class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7581/magpie-cli-darwin-arm64"
      sha256 "3bf4908ba11572dd4a3a9a910da9e8df87dc318f810c1210422c777e4f9c9e4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7581/magpie-cli-darwin-amd64"
      sha256 "8bfaa6dcac329e804851e75380cbbc7988eba907f6d534880e9a2d620960c4b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7581/magpie-cli-linux-arm64"
      sha256 "ec4eb3378f5bcac9ce6d280a7ccbe6b8c1f7d1dab07ecf5a9e9547fda97c9661"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7581/magpie-cli-linux-amd64"
      sha256 "80bc1e1158ffba2880900742a576a276703e9d9b647ecbce966a9f7f7b879dc1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
