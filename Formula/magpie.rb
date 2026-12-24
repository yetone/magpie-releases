class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7384/magpie-cli-darwin-arm64"
      sha256 "f1e33c30fb2dc95abc1815ef96ff2067861e26e8aaed22d4592c864e5dd84ac2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7384/magpie-cli-darwin-amd64"
      sha256 "4e5ca84e959cd9e193cf0f701e35f73f8d9912ba6baea23ab844f6a5692a1d72"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7384/magpie-cli-linux-arm64"
      sha256 "0791ea7add55bc368cf437fdb4d3df79e306593d6793920ed1625d1cc6d6e98f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7384/magpie-cli-linux-amd64"
      sha256 "b85403d4205010ce690482484d550349a583094ada52dc4cbf103315d8411f47"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
