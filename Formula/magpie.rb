class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7555/magpie-cli-darwin-arm64"
      sha256 "e580c75034a58ff6109ac35a38b4e22f930d73551edec3016c3c912317f14a7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7555/magpie-cli-darwin-amd64"
      sha256 "c5f6380fde1a1845871a8e3628521f1ad696c344701ae5dc161ffb9be171bee0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7555/magpie-cli-linux-arm64"
      sha256 "168ce8423c2d291c125e1e402252572671a0822d009666894020534eaf886732"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7555/magpie-cli-linux-amd64"
      sha256 "9231da4c2be614dda58dd8d920fdec78418dd5aa1419caa440047246775f2738"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
