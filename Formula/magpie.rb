class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5805/magpie-cli-darwin-arm64"
      sha256 "4f76454f63dc6b842a03aaf622a6e6ec16c0526a948e6f82ea3510707ee83028"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5805/magpie-cli-darwin-amd64"
      sha256 "a3c355c06850da7d6776dce741470032bb8ad87789c0539f7b907bfc7fd1d695"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5805/magpie-cli-linux-arm64"
      sha256 "7cd997c50b4d17796a818dbdedf5bd7f8cf97b0c21293a0fcc0550c7d2744bf5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5805/magpie-cli-linux-amd64"
      sha256 "fe6569bdb477fb0b2633bfb70491aeaa369411db3f7e53e54da95bdb583982c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
