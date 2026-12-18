class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6665/magpie-cli-darwin-arm64"
      sha256 "046a4ce3f33045f41f23bfc57a55f30a583d31728357731442b1fe6a33d8a3b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6665/magpie-cli-darwin-amd64"
      sha256 "e6a389addcda85cff6b41ebf883826bfa6d7183738242aab28fd10819bd38bed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6665/magpie-cli-linux-arm64"
      sha256 "cefefca257760a5686164c4d290eb00d06059f35a9193f95c1a99a0294819b4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6665/magpie-cli-linux-amd64"
      sha256 "66ad83a341d69a94067b4b33a6b20a702650c36bc7db31a0c5cfcdcea48a522b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
