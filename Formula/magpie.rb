class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6535/magpie-cli-darwin-arm64"
      sha256 "536141d55b4485177402e16d4d586f76429e544dd853c10ca89d51a410b964fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6535/magpie-cli-darwin-amd64"
      sha256 "ee3a08209e476ff7327ce414428299bbb572f79eabec72032240e051816a5fdf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6535/magpie-cli-linux-arm64"
      sha256 "4d310189dfccc3f2081a21ca9a7f07a72a2c0ed97ec5b0964e21d8f15b4305c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6535/magpie-cli-linux-amd64"
      sha256 "35badbd76c03aa8b7576f1b60a6ef5c1380f46faa4e0c10aeed97756c793803c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
