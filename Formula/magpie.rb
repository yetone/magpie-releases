class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7872/magpie-cli-darwin-arm64"
      sha256 "86998081cc4caf92fe3b812005b9727de2312e31f6de5bc4ba1b1f41144d885a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7872/magpie-cli-darwin-amd64"
      sha256 "870a1d75164e8cd13cd3795ca5cdf6e0663d414c1b733c28397f3637745bdeb0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7872/magpie-cli-linux-arm64"
      sha256 "ead43811b2eaf388fd4266cdbc6d46347bb836a61a6f697c51305d74fe2710b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7872/magpie-cli-linux-amd64"
      sha256 "99d1f581e9aa37be6dcf12b2a2387282157c3369cc4f6f4ebc531d3b0e50ad8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
