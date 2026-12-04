class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5616/magpie-cli-darwin-arm64"
      sha256 "5fd10b86a32c9d3bf2ef88f8a94c9dc38f45a61f5cf51761dd6c077f83f7f2f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5616/magpie-cli-darwin-amd64"
      sha256 "0092de04a67283238fd0e83937a5df183c9b9ff6ac7d0a7000b5a8a9eaa1fc49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5616/magpie-cli-linux-arm64"
      sha256 "0e51288901b7a5c0f0af05dd5b6ad10bdc41db4d32278ce3e548be6efed1aa60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5616/magpie-cli-linux-amd64"
      sha256 "d240ec9965c557392b703b1188e17662f56328bf8c3a0fa4ee08be9c41828581"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
