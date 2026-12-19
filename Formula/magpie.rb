class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6739/magpie-cli-darwin-arm64"
      sha256 "e8892f0c96fc6e8415d45beb32474dfbd484231ffe86e713c7f302cd2dbaa339"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6739/magpie-cli-darwin-amd64"
      sha256 "663dba7e14899943aeb871ef42956520c0dcd45ebded673271d1989d7b3f21c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6739/magpie-cli-linux-arm64"
      sha256 "48fb6b5db8354753d2f9a70a92593911d444509d7d4c1a4d8261674f15cdbe9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6739/magpie-cli-linux-amd64"
      sha256 "801bb32290364cc390d7a1867097e5b5c6d8dc836f3a2709f78af8373bdea4b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
