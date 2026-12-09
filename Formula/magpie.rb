class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6029/magpie-cli-darwin-arm64"
      sha256 "3c42c026c11269c6c58f2d3c3a59ea99e524033effde0bd7caaa66c92e3a4916"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6029/magpie-cli-darwin-amd64"
      sha256 "4b5126abce9f80719dcd80afb9b116b29485f49c24d2944346ed63b763a9af59"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6029/magpie-cli-linux-arm64"
      sha256 "e81d2de97dc24d0f91a7f649caf31ce32cd3992feb174c3ba57a3d258bce1cbf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6029/magpie-cli-linux-amd64"
      sha256 "5007fce171cf52c035c6e9eae64e093af9b998ddb53b4e0b6fabf9f421ba07cc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
