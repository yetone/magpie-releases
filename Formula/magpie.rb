class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5964/magpie-cli-darwin-arm64"
      sha256 "184517c6299224d761557db95f9f8c8f37b371497d5707336e5c847ea7bf8678"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5964/magpie-cli-darwin-amd64"
      sha256 "0aab949624338eb440ce0ce6945d064fdfbf4ed234e9c72b99a3bf37494c380c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5964/magpie-cli-linux-arm64"
      sha256 "0c9db6900d9be70b5ffaab9ab887f6a5a2783ed6792bd27f145b333bdafe20c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5964/magpie-cli-linux-amd64"
      sha256 "5faa8682d14151616e0bace06ed3c364a14f40584d021d6f99af48384626c8a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
