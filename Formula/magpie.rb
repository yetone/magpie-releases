class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5117/magpie-cli-darwin-arm64"
      sha256 "23f86d35dcb4a62e571f44292f2093346bb7a24376b1ff5b1730bd5be30193fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5117/magpie-cli-darwin-amd64"
      sha256 "766d1348dae9f8ec656c65366131d2358f5cbd509ce9e208db96fcd4f21d5050"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5117/magpie-cli-linux-arm64"
      sha256 "e03365e3e95ef99fcc11dd516b8f94381c52ffc0a7a4acaa340a2062629ee563"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5117/magpie-cli-linux-amd64"
      sha256 "4e5edc5f72cf694da69043c6467302dfba01948365b8652d5dafdf9b36dd3008"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
