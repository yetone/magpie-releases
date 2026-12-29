class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7969/magpie-cli-darwin-arm64"
      sha256 "733aad3ccfc5b7f062daa7dcc9df74034a2bc5cdf0c7d717014b2be2bfaa81ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7969/magpie-cli-darwin-amd64"
      sha256 "e42a97d741795bbda96e8356b37417abf62b7d332324f95303bb0ec183e01137"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7969/magpie-cli-linux-arm64"
      sha256 "39e4eb0e3e415d35a751e47fdb6580198148509745a030f2d928ce9711cf236e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7969/magpie-cli-linux-amd64"
      sha256 "c0c334e9ba9d5dc2b50935840f3bde4417a123a69bfe27665880848c741b7057"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
