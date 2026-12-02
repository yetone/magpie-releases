class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5341/magpie-cli-darwin-arm64"
      sha256 "e2f53e05988b84597d96b0ab464f8a8a7d20231d0c64ca3277e4af08887a5ec5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5341/magpie-cli-darwin-amd64"
      sha256 "a42659318a6978ca2e119943c801f14d25ad446dc4b86061a06b6b96ff661c31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5341/magpie-cli-linux-arm64"
      sha256 "df942a24e4aefa8fc912ccec916a6091fba1413e401e26861f3b9f878400decd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5341/magpie-cli-linux-amd64"
      sha256 "a0f7bb5195a57200ecc96f7a171dd6df21d2b7037571c3e55c54d1f5496fa93e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
