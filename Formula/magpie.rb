class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6762/magpie-cli-darwin-arm64"
      sha256 "1dae6ea9a8e66ff0046d73d2b39721499e45ec9f00878c1c50487cf7e7ef9c1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6762/magpie-cli-darwin-amd64"
      sha256 "a0fe0b207e94b033258c95e60a59afc71ea92a792b032401b91e4929dfbb0623"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6762/magpie-cli-linux-arm64"
      sha256 "a4a7e60e00ab2c09fe41d827400e6f7e488a63b5828fc2a1d5822d79076fe148"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6762/magpie-cli-linux-amd64"
      sha256 "398e6f58df861513b4fb7bd38893292430091c182d9e21d2fa38f6a5fdadaff0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
