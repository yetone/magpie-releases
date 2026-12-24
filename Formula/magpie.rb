class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7454/magpie-cli-darwin-arm64"
      sha256 "d3232ce247877ff772c153d1bfb9fa0a9775d1d25f18468138a6ddbbdd30447d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7454/magpie-cli-darwin-amd64"
      sha256 "17cf0809522b659a21e4dca6ac3e9298ae765f730d05710d7932e247028487e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7454/magpie-cli-linux-arm64"
      sha256 "ec1c3cb425b2c2f1bb3c2d08d378cee6eb9cadc890db7b4fbb2dba5e24a23911"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7454/magpie-cli-linux-amd64"
      sha256 "392efd58197fa9de99e0015daa492ae67293b435e834e9fea9c6efb3b9d3c6eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
