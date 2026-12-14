class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6449/magpie-cli-darwin-arm64"
      sha256 "36dd9606fa1d90914cf728ae5ede0d0d3327c25bb097bf5912d76f17c6da2bb3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6449/magpie-cli-darwin-amd64"
      sha256 "ded175be593493944275f9962914fcfc464b555c438caf343b5e4e9a30376afd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6449/magpie-cli-linux-arm64"
      sha256 "70c8be52c93b567f1d2774f5ae68c047902cd19727ac3daea268533a7a151735"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6449/magpie-cli-linux-amd64"
      sha256 "c1137850736dc2bec4e5f3aced5175a0a814e0d1d3b4ae7ea55aaaf45f5fe6a9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
