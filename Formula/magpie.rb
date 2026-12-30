class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8047/magpie-cli-darwin-arm64"
      sha256 "836153b00bdc9be63b56b3a81342547b756a86391b8e0e9b313f84d05e3ada48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8047/magpie-cli-darwin-amd64"
      sha256 "1d64b90567542e82716dcd868fe34906bf3cc38fcff87432137a13c096c662ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8047/magpie-cli-linux-arm64"
      sha256 "d0361a1624d65b24176394b355bc031305f51fcad8d07860e76024f024531229"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8047/magpie-cli-linux-amd64"
      sha256 "eaa2dc0ace260a6848c8e96f5526cc3d0e590841f18daa8d7ae409de51860f12"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
