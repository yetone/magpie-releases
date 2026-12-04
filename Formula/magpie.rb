class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5565/magpie-cli-darwin-arm64"
      sha256 "9d4be042f95622a7e1f0393ec582d9044cb8b1bed0d055f8d359005da489e62c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5565/magpie-cli-darwin-amd64"
      sha256 "81248ad921e2e3433c54ac0cfd8535ef25364ee6d3d555763fb42bba17bbbc98"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5565/magpie-cli-linux-arm64"
      sha256 "bfbec22315d054cbf2cb0a60dc65490dd0654907287c8be1e45a2b665f115b14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5565/magpie-cli-linux-amd64"
      sha256 "a934c87fe4b876a6736f68bf1ef047a81391693b81e6965f1c9fae09c4bf504c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
