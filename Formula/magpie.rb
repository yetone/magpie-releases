class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7559/magpie-cli-darwin-arm64"
      sha256 "45aa57ffd6d13151791687871248cccedf6cc4b0a5e17a4db6364ca75f891ce8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7559/magpie-cli-darwin-amd64"
      sha256 "3e4d917385a67d8c45228ad0c0ce151185994f8092346e84c46958eb2150defc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7559/magpie-cli-linux-arm64"
      sha256 "e2ef19dd5c129eef04c3d46825e7044606cc94019308d0fcf22218fbd71c6bbb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7559/magpie-cli-linux-amd64"
      sha256 "cc431986db3d806a7886fc4147ba25d5eda0b23302517b913e9794b7e954076d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
