class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7439/magpie-cli-darwin-arm64"
      sha256 "0a446e74ce75d7307c45aacfc37d8a7d346556646f8115cb6416d3cff33f2d83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7439/magpie-cli-darwin-amd64"
      sha256 "05cd0c443def4666aea915e02153b4d829593328bbfe330047de727cd7cebd92"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7439/magpie-cli-linux-arm64"
      sha256 "91de2e79ee48d2abb4c290d18cdabda82c42e0cb1fb1b4c85bb6219395b31448"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7439/magpie-cli-linux-amd64"
      sha256 "edf97ba6696db67ca8f58c2077fcdd3047ce3093e47ce5d1fd77193040755130"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
