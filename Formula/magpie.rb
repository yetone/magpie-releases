class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7256/magpie-cli-darwin-arm64"
      sha256 "04b0aa058a2b74c1f00d1708d83852bca74bb6969a785072f37c0826ac0c8fb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7256/magpie-cli-darwin-amd64"
      sha256 "b4b2faf7e85b79d3bff6c25a4a4a76fe115934b533a84bb3ac3aeb66481b2b4e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7256/magpie-cli-linux-arm64"
      sha256 "835b718134685232f5eda5dbc0de4105799709a186a1ddd3567aecf30017ef1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7256/magpie-cli-linux-amd64"
      sha256 "d5946c775b85e07057769222290a15ccf19b8de53af7134bea68f839aacee5b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
