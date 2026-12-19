class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6745/magpie-cli-darwin-arm64"
      sha256 "69f93550ff82fb304dd7c3d19555215e544a5f3c10e42b84060f887a0a4ee91a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6745/magpie-cli-darwin-amd64"
      sha256 "53bb46648eb169e0a9a7bc770fd748cd787fab4bd2927486ae61776830fd64a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6745/magpie-cli-linux-arm64"
      sha256 "23d58876001e32c0e031ddd1282dfe37db029d0575f094942622af0b096f3c68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6745/magpie-cli-linux-amd64"
      sha256 "9e8abd67ae6194607dd72c3df76ebbf29de43e326e2dd0fa846bbc230ead0a57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
