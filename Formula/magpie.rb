class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6143/magpie-cli-darwin-arm64"
      sha256 "39bb711b42ceda58b5b5bcc1e2c8b091db6692bcb08da4a1d7cb94d6c99a1703"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6143/magpie-cli-darwin-amd64"
      sha256 "a05e1401b7ee32ad5f1f681b8df5f6532e75a9800c9f75b1928f7b4af9a451d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6143/magpie-cli-linux-arm64"
      sha256 "b23badf052c9ad7e00f64076dd5c4ac15aeeaea638b6bab100d2c8a60d2f4ef7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6143/magpie-cli-linux-amd64"
      sha256 "239b79faec4cfdd17c1686ae6ab3191682cb3d90312fac33f20a4b2abd99544c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
