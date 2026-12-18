class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6708/magpie-cli-darwin-arm64"
      sha256 "c90495a959edce977d84084a1dca45a2be02d42d4cb00d2204a6964f34a65819"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6708/magpie-cli-darwin-amd64"
      sha256 "4c18dcd24164e07caf001e0a18bd5c107f982c67dd0b8119b252a8e680f469b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6708/magpie-cli-linux-arm64"
      sha256 "68423f26c6c301df0eb8fc9f685df1210b2e9a67f3c63c5556421fb6e1f9d8b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6708/magpie-cli-linux-amd64"
      sha256 "17691efe4541b06d36e1d38d93c3a9ab7002ae88d758f07ec276529ec7402e7e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
