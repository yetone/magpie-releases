class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5922/magpie-cli-darwin-arm64"
      sha256 "6768f28d16a06f2b08288e4c6c96826cd2472155b60614231026f41be044a2c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5922/magpie-cli-darwin-amd64"
      sha256 "7a8a7e6e468f6c8dd65bf94c49c0b462022b9fbfffb55167dd3522b44d961185"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5922/magpie-cli-linux-arm64"
      sha256 "00f4f2986d4483fdfeeb419a2a19783e6519abd2079b511331256d9d837963b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5922/magpie-cli-linux-amd64"
      sha256 "864589eec82bb065578c3242de12a2113fbf73536e0a5c98d9fe644b28201566"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
