class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6016/magpie-cli-darwin-arm64"
      sha256 "232610d81557459a045a38aa3ed97e5775e457864d8a44b388744c6219b1df88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6016/magpie-cli-darwin-amd64"
      sha256 "1f3659943e2598ceeeeba02780ef0ad5c23a92d4cdee4f83c076832ae3ee404e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6016/magpie-cli-linux-arm64"
      sha256 "296901b42f57fa16f98030e046c1f45e2c5078e237f1cd3ff1cfd335ab13243d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6016/magpie-cli-linux-amd64"
      sha256 "cc22e918821b93899a6eb87add3c9ab25c0ae6f9dc8a720739922c57a3faf969"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
