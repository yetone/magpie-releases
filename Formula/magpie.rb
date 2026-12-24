class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7450/magpie-cli-darwin-arm64"
      sha256 "cc11575a3cb3ec4531bb5b3080452eba1ec4a57e945b09bc7da9e8fb6ec61981"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7450/magpie-cli-darwin-amd64"
      sha256 "83b9086dafb8f03396f2d9017a4fad44ce69a0300d77e509ebdb2b7ba9ee2e4a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7450/magpie-cli-linux-arm64"
      sha256 "21af50235a4f9d4990560c0aafee2b722b6bde0a60c28b52180c0880f21ffcd8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7450/magpie-cli-linux-amd64"
      sha256 "c5676e962660b0243065fbaa68997a421fd1fe036659b229a13b6737351e640b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
