class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5733/magpie-cli-darwin-arm64"
      sha256 "085068f76cda6c7dbf4aa83901eba50cb3c348431d8f0663a24e1f861b35a440"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5733/magpie-cli-darwin-amd64"
      sha256 "43c8b648d977314aa24cb1ca8c4a5298bd13938cd452f964b832d81968f2d76c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5733/magpie-cli-linux-arm64"
      sha256 "1dda1fb47d7f06d46e7c7ac6f27e5539587eaf81dbf58fed3f911360b871789e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5733/magpie-cli-linux-amd64"
      sha256 "7d48b73e5182a3e6b4d31999266d28d5fc877aaebf78a8defafb1625eed33a32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
