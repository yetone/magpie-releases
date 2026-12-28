class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7909/magpie-cli-darwin-arm64"
      sha256 "3e16ef26b1812106e99a6f988fe4ed54988921f8a842669d9efa15a4e10ffb46"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7909/magpie-cli-darwin-amd64"
      sha256 "3fea3ace77cfc1812a36e5241cf8866a3fffe65d1cf32ba7e58e213146468498"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7909/magpie-cli-linux-arm64"
      sha256 "d0118881d515869e026224007bb25009220303e663b61e5750fca7a7206cf132"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7909/magpie-cli-linux-amd64"
      sha256 "de97334ad3651796469a1f141bb759b4c4e48312b90b5dd5b8f7259c49b13ca9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
