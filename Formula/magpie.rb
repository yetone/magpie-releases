class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6617/magpie-cli-darwin-arm64"
      sha256 "4fd3f7195cba8c3e8cbeaec5773ce9b96a2c448bb4bc1ad799a4b31dc98cc4bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6617/magpie-cli-darwin-amd64"
      sha256 "76fc4e571198fe98511e55c61182966f8b317fc3685e4513e205724d4d9f91a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6617/magpie-cli-linux-arm64"
      sha256 "afbaa397ea4b761f084899b8ea5767e4811ea20990a987fd1d8a38881b9a107b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6617/magpie-cli-linux-amd64"
      sha256 "230bc458b2e7167bf40d33151ddf3b98185a8ef85af72689753bdd59cb343316"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
