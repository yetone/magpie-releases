class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6454/magpie-cli-darwin-arm64"
      sha256 "1a6bfb8c1874a3d8770a5bd1f136235aa3eacc4a2fe5e30ad349119199bb30b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6454/magpie-cli-darwin-amd64"
      sha256 "043e900b705e25ecce7becd757759bfe5121dfe88ead581da7f235a22a6507f7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6454/magpie-cli-linux-arm64"
      sha256 "b65cef99ee1067577b6ea9cdf242fa4aa285ff1009b60fa92d237268dd101634"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6454/magpie-cli-linux-amd64"
      sha256 "7f9ee58f72210b1d992121a3996d3b6bb53169398511a80275fedb4b1727be7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
