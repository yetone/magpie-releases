class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7976/magpie-cli-darwin-arm64"
      sha256 "cfc86202755c578486e1bc1c3df438782ea907e026e13361c55a409443781a9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7976/magpie-cli-darwin-amd64"
      sha256 "86fead6cf41d546f04c34a373713087328a7fbe27bf3765ab1ed9b315d153879"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7976/magpie-cli-linux-arm64"
      sha256 "ded09299864ab70f5c40572cb97360fbbd83b452421876581a21e0179feff216"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7976/magpie-cli-linux-amd64"
      sha256 "f5e1e642a659128e05e8c2ab8d718b5c6378aadab338c79a287ebc468bfbc549"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
