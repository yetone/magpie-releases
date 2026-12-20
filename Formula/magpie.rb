class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6977/magpie-cli-darwin-arm64"
      sha256 "b5e7c6081cac63ed7398511b9ccc609b5272252650434015bac854d4d26fea2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6977/magpie-cli-darwin-amd64"
      sha256 "9422f257d4869a9586b1466f5be9be352ffb7ef4004ab12c913195f3d26c9d06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6977/magpie-cli-linux-arm64"
      sha256 "9fdd076c24de2ee76e16cf3b50b6e867bdce99e0dfb80705b8db04938065c4f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6977/magpie-cli-linux-amd64"
      sha256 "b12f257b712d67d4cf1c816e455edfdee709666343d6ef002d1972d62de46c43"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
