class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5290/magpie-cli-darwin-arm64"
      sha256 "85fee698960bafa3ce0a2b8c0ab6bee54824b3e51f431d53edc82038b5fcb684"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5290/magpie-cli-darwin-amd64"
      sha256 "d2a863ed1672cf58efbf27db42cb6c657a700e4573c028bac9414a657837350e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5290/magpie-cli-linux-arm64"
      sha256 "9e07bccc62807cd99ef6613ad0bee11e2bce3aacc2271b96dc103162fae54ae7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5290/magpie-cli-linux-amd64"
      sha256 "8714b84a8438c26345fe346b6358dde8373b8b45682e10c966099840f6c9add0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
