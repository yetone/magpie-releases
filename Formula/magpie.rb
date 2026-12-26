class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7777/magpie-cli-darwin-arm64"
      sha256 "e14b4089a1d515ae1d12df4ae06169ec0b4996597cd46a672ae582ba79db9eb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7777/magpie-cli-darwin-amd64"
      sha256 "26f51c72a4c8cb73903ed8fd97a32c8db9df819193c8500f97a4435458be91b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7777/magpie-cli-linux-arm64"
      sha256 "4e66c07573192169d1895690f745c5962bd06ff23542a8b74b3ce46f916258e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7777/magpie-cli-linux-amd64"
      sha256 "ccee58fe396a556fae32398a983ee3528c83e3db57adb1ba3a29d719c6735fe7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
