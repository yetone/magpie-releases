class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6433/magpie-cli-darwin-arm64"
      sha256 "b98d68bf7eaaedc22796a26ebf73228271cf17924aeab546fb84527716ff63cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6433/magpie-cli-darwin-amd64"
      sha256 "52999f355787b1781d947da80abed343b1e7a5e438042e9c8a33ddc9ab08a756"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6433/magpie-cli-linux-arm64"
      sha256 "14cfcb922c64366160f5eca00662f85060d5a0bf5ece1f21b1e1f00859e9e254"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6433/magpie-cli-linux-amd64"
      sha256 "18914df32ed345361d367f60816daf71b2513c5cc841c8fd7a74616c63455f22"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
