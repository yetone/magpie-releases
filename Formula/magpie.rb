class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7629/magpie-cli-darwin-arm64"
      sha256 "128db3906f016dfa697332d9983b1b8a5f8689567f1a14dc50ebed092756370d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7629/magpie-cli-darwin-amd64"
      sha256 "d695a226595955944b518b1db80c57857dcc26e91ba501948ae0894c6d008947"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7629/magpie-cli-linux-arm64"
      sha256 "4318c86a1dca9395847513d3fee329b8fa2c668e47643547ba288ce535093aec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7629/magpie-cli-linux-amd64"
      sha256 "1c0f1ec8ff22e40301459d7f1d9af6875038a80aa3eabd937ad36fd9c389b134"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
