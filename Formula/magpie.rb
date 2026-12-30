class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8080/magpie-cli-darwin-arm64"
      sha256 "7f5341043f295f9dcc1666a220b13ad0c23e8fc0827240351e532ee018405907"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8080/magpie-cli-darwin-amd64"
      sha256 "758fbe613467d8fb38169f7975d4add695284f5c50d770ab1c5d5b1dd22586e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8080/magpie-cli-linux-arm64"
      sha256 "9c11f3ec12e93f3e46f4c9af38fd67a7e66b425cd38b38840e5366682e2fb888"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8080/magpie-cli-linux-amd64"
      sha256 "f925d538f055ed6da9842faf538d74e68938646432abe997d87215762e083342"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
