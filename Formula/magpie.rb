class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7567/magpie-cli-darwin-arm64"
      sha256 "64ae162be7245cdb07a3d7708643207369e737dd3b1d0fb192c694cc9ed7e9ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7567/magpie-cli-darwin-amd64"
      sha256 "9853d88f66e09e7b6f4fb941d19fbbfd08438847d4971aca895b228beb8d90c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7567/magpie-cli-linux-arm64"
      sha256 "e1c534d1085b4bd038de9dceaeac425714968f5eec90540f979f25c2c8e9adb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7567/magpie-cli-linux-amd64"
      sha256 "2bacbd6a70889a7000f430c11caeeedb12d72873bf5bcec0b65c3451f8fd3595"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
