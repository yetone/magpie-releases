class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7377/magpie-cli-darwin-arm64"
      sha256 "16567c2ad035c7edfc844afe6cbef9878b603272b9c64b0357e9f4de484d7b5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7377/magpie-cli-darwin-amd64"
      sha256 "672be93bcfd9acd4c5a00c52180e265c1c2c87ba28392b722cfa88d9f5a64603"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7377/magpie-cli-linux-arm64"
      sha256 "483ddb192b59b57d70719dac8dbe9f88f656daf49977a17945779e376cf6afde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7377/magpie-cli-linux-amd64"
      sha256 "6c40501aefff56d3fdc3a9d4265e2afad3de3a24abbbd6a9740b4f9295671441"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
