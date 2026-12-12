class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6311/magpie-cli-darwin-arm64"
      sha256 "05efa0c6945b6fcf74d6617b489ed5716fbea8d67edd7c8f0c226a361f6eef4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6311/magpie-cli-darwin-amd64"
      sha256 "6e30931220024c3974c199c7c6e42168089e3cb3415489230b3df4928287c30c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6311/magpie-cli-linux-arm64"
      sha256 "5efeaa50b718873d813cab092d346d202434a3c0a81aadb02db08017d543b94c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6311/magpie-cli-linux-amd64"
      sha256 "e01d7174be985ce64438d8c92a2651dc36f3e76ac4f24974129037c327ac40ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
