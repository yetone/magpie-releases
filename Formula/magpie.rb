class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7076/magpie-cli-darwin-arm64"
      sha256 "c98b1a7415d8df374ef7282ae9872bb2c4a3e31c4759eb329701e9331971bee6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7076/magpie-cli-darwin-amd64"
      sha256 "14b62d8d487dba1663052545de370f529b6a155cad042a397e8de45be8313695"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7076/magpie-cli-linux-arm64"
      sha256 "b214b08edc1ce318dda3f4f2a9f3624e7b829ade80a6185ad827a01354ae6154"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7076/magpie-cli-linux-amd64"
      sha256 "81e61809562525091821e8bf9f1e1bcbe90c34d6183c2af1bbec12eabc67dca2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
