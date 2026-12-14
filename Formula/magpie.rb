class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6435/magpie-cli-darwin-arm64"
      sha256 "a69b495185448a406dc76a86f535f0984d2d933b362a93a0276c32a66235206d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6435/magpie-cli-darwin-amd64"
      sha256 "6d909ff98cbb03915ffa032a5d411cdd626e44539839778efeae871a6cfdb8b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6435/magpie-cli-linux-arm64"
      sha256 "34b031eca2888ec5a0b1aa671949aa17579c530c71e51a8b3d50b1e42b5392ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6435/magpie-cli-linux-amd64"
      sha256 "7bb2c1f84985715ab08c96327eabe001a2b2ce48758c2d6eb7ffaa3b527f861b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
