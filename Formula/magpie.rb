class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7035/magpie-cli-darwin-arm64"
      sha256 "d13670f8964b45016267dd4165836c2ccb65a5842820d57dda751e139c8d4d32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7035/magpie-cli-darwin-amd64"
      sha256 "5079e8df66bd26b4384cbc7932e75b8c58de1f5c200354b24b60aae3eec2bce0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7035/magpie-cli-linux-arm64"
      sha256 "3155348ff2b4cbd9262750ca31ef35aeed06a60a9717af34da550ae1ecf11d52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7035/magpie-cli-linux-amd64"
      sha256 "f3660f8d6a064fe8445a0411e0872546e07de96afe3cb520ae6c44e1674334a5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
