class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7298/magpie-cli-darwin-arm64"
      sha256 "d974a2085aa5f03a2c6d902f03c88aabd17f0953233f51172e22c08eac637149"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7298/magpie-cli-darwin-amd64"
      sha256 "0ed7414973d2b455357004ef3bd29ddea5bd3b814ac6606de58e307e60ed62c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7298/magpie-cli-linux-arm64"
      sha256 "d6ff426de2ad9b7b3debf497e12a11bb269dee2c895a9359f35ebdce296b93af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7298/magpie-cli-linux-amd64"
      sha256 "47b3ee58b2f83999bc1d97e1f2a236ee493866ad0f5909f609952a25303f15fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
