class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5656/magpie-cli-darwin-arm64"
      sha256 "3f5e3b9f32465ab25d25cf658987448bbbf3ec1d510fde62155a4ba97599a2a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5656/magpie-cli-darwin-amd64"
      sha256 "fff40e35f2ad213162ec6a535e48c44a8e4b976624560106a12be61eb1554274"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5656/magpie-cli-linux-arm64"
      sha256 "a52a346dbbf49a445d1f24202c6dc26863400f023e7447d28084b6452b9a194c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5656/magpie-cli-linux-amd64"
      sha256 "4c50a67da74596da53d12d75804edf1f65f8d298343c9bed959b33f1d72f8e2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
