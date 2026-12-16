class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6606/magpie-cli-darwin-arm64"
      sha256 "371121d4a6b075dc55aa81f92552e82e3b37b07b383af169ef2a8e8570a49efe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6606/magpie-cli-darwin-amd64"
      sha256 "574949d1bebcc127b3c2cb19d98423d190922907ea847e94e9d7f58af500e0c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6606/magpie-cli-linux-arm64"
      sha256 "2e4d29f70b4e3219cb2383713382b2b5c0f79c967e9612abd179aebcca9761fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6606/magpie-cli-linux-amd64"
      sha256 "0c7b83fa618f2f1dd2e58775e519dadbb96d6cea3a0f75b7bff5bc55b253de8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
