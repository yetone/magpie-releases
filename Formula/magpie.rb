class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6453/magpie-cli-darwin-arm64"
      sha256 "4c1efcae5a5467d42312327f88ab15fd975d5edcc448ec6982a76e5f861b7e74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6453/magpie-cli-darwin-amd64"
      sha256 "fcbe7710bf6594fca619d77ef42f2d3a4b29f0d2db2d8c66192c05c4419127b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6453/magpie-cli-linux-arm64"
      sha256 "d7ce5d3678e5e3b5bb9bfa39f8fc6f390a575b14f56138585c421024bd884317"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6453/magpie-cli-linux-amd64"
      sha256 "b22fc345f0996e14e0f302e570a7ba54b1b4db065b6660723f0ea542b2cdfc63"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
