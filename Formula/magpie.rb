class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6152/magpie-cli-darwin-arm64"
      sha256 "b2d06ca3ccf70714e6e8f9d1a63a0e358045028523462b094434e1e5fffa200e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6152/magpie-cli-darwin-amd64"
      sha256 "a8afc7f74e76c75fb418bd750a012a2639b47a4370102d926fae733627c666d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6152/magpie-cli-linux-arm64"
      sha256 "aa7a696a66ddc762385a59ac4b086ee4a9d6de22c7a30c0ac9b311f88e36191e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6152/magpie-cli-linux-amd64"
      sha256 "64aa7c4935f9726910b28c878e245db8df3be4554ed06f46f571b117ba2fecc0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
