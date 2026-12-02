class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5326/magpie-cli-darwin-arm64"
      sha256 "a176cb74a8b8cf67821f8da68356c69db14321d8a6e80430a0515dd03b2427a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5326/magpie-cli-darwin-amd64"
      sha256 "5bba7d31ef21b903dec2b50f86114d274f59b236577c5f051227dc00169508bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5326/magpie-cli-linux-arm64"
      sha256 "794ec1a8e788f747854483d2ab280a14391e4f205452184b4cb76092b23d0ec6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5326/magpie-cli-linux-amd64"
      sha256 "47d623343d12ad5187833f9ef3b5f72e21479224c6b2b9db7476c1d9938258cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
