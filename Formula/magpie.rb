class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6027/magpie-cli-darwin-arm64"
      sha256 "f73ac6ece811aa36a4e7480254a675d7effcb5df5afc55ce543cde57fd14df5f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6027/magpie-cli-darwin-amd64"
      sha256 "7d97e568958fc59016835900e759432eab92951d58b4443aaf9dd571fd6ed18e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6027/magpie-cli-linux-arm64"
      sha256 "263df90a588bbd5b815401e11e3253094e8b276f4862eea046b5be85b3fcfd08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6027/magpie-cli-linux-amd64"
      sha256 "8ae8279cb18b38ddca2e109f57190b1897deea62b60acf13893e02228a6f4003"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
