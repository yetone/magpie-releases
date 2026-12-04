class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5663/magpie-cli-darwin-arm64"
      sha256 "1c736fc9c7919f7c6d8e5042748b4f6ae24025548985d40e5e4adfc3ace4235e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5663/magpie-cli-darwin-amd64"
      sha256 "623b355b1352287e0bdd02ac25e0f552b877ca8d478fc9e46d82946c3e7d2288"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5663/magpie-cli-linux-arm64"
      sha256 "05f45481352f97ed61fc90f836c27d22a21baacf2e783e0053154c6483dbc3e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5663/magpie-cli-linux-amd64"
      sha256 "6d41ae7ad912ae2326eafaea69fdedd420b8a334894157c2f5cfeb5abf87e948"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
