class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7922/magpie-cli-darwin-arm64"
      sha256 "4ee17db7e9543df8e28f7c38e274e4cde23fe0869333d5394feec51c057e6cdd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7922/magpie-cli-darwin-amd64"
      sha256 "ae285b9cdd6b79d0c4c5f36660d4c3853a37db062b11d15919a729cb07616f97"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7922/magpie-cli-linux-arm64"
      sha256 "1122ba1f4ba6f15e10fca3ea275d8a94250318a16112372936ed6897ced2230a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7922/magpie-cli-linux-amd64"
      sha256 "b3e994eabb9de26c1561a1c94e03345a37f526b1e43983b920f1d9dab051203c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
