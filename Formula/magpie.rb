class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7701/magpie-cli-darwin-arm64"
      sha256 "03465bbf1b61c412a2cfd59329b306a20d4eceb7326ec3e456cba65e7913e1d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7701/magpie-cli-darwin-amd64"
      sha256 "b0ad5018e89b17f3138bf17c025d97c55ead9036d858b00ef19da31934fd6c29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7701/magpie-cli-linux-arm64"
      sha256 "ddff0f34c690c21e9899f015d983ff710eb8f699e01fd735872f0e56983a3f38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7701/magpie-cli-linux-amd64"
      sha256 "4425c630cb271e2aafd76ae64130012d2dcf16bde61454b91d4530bdf76e744d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
