class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8153/magpie-cli-darwin-arm64"
      sha256 "091eb6b33da09b249fcf17dae9067129f270c5a777cd9a30e6af59291a9718a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8153/magpie-cli-darwin-amd64"
      sha256 "740cb8c345b308570fb2011e673a8ba1601ed55943b4863ca7b11c0a603c467a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8153/magpie-cli-linux-arm64"
      sha256 "3bc2d11f9df108d15425473d4410b1f7ce4b6847c24e33cda67c23c4b5421ac7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8153/magpie-cli-linux-amd64"
      sha256 "e647958594dec2c431d9f0bde633e9fcced9aedff01aace9adea3d9b073c06aa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
