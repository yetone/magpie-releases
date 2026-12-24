class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7440/magpie-cli-darwin-arm64"
      sha256 "dae1efbc05e79b4108e9c73358ef5894715b0aea6c971833ec8719541aefa5d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7440/magpie-cli-darwin-amd64"
      sha256 "0eb93857efdaa44b745dcc5a07ce569f08745d8e8201dd0841d4aa6180dc8660"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7440/magpie-cli-linux-arm64"
      sha256 "f8fe2fd913ab025826e630a2e02de190a56f87ff9e1efd2263f2300ccb5e3346"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7440/magpie-cli-linux-amd64"
      sha256 "e65fa13fe77d231fccb46c4918d4bee178c4173c7376b91a8da74f0c6a41cc31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
