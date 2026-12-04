class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5564/magpie-cli-darwin-arm64"
      sha256 "1f8cda3bc236ad43e94617e4316e498f50f26570d70d57aae7afff02a04ccbcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5564/magpie-cli-darwin-amd64"
      sha256 "b6a2b8dbc6f39afd1279265dcf7d9301f52b8c504a1b96f044c94fc8a647aa0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5564/magpie-cli-linux-arm64"
      sha256 "fc287d1abb0f64a11680659d3ceaeef46c9d1963e08b47880297335c1e4a1094"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5564/magpie-cli-linux-amd64"
      sha256 "c3d13ebab38b91a656c7189dc78404662c83fab7a51fdaeec2ff9a7cec6cb9eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
