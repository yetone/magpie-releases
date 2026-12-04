class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5688/magpie-cli-darwin-arm64"
      sha256 "a6238c78e74527a5f60bca102f4109e00b71bca6a7aaae2e51d7d5afd743ab97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5688/magpie-cli-darwin-amd64"
      sha256 "ed4c766d2475fededb828383c4d2c9a3607d6cd75f59197d77c678fc0cf650a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5688/magpie-cli-linux-arm64"
      sha256 "364c14f542806eba1abf69e5aecda42ce077e1346b11ed87f4ac40504e9468d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5688/magpie-cli-linux-amd64"
      sha256 "e4e5cf57f48dc65292c354559ae760605cad8aa1473171a15756bd4efe059f1f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
