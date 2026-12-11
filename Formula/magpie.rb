class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6252/magpie-cli-darwin-arm64"
      sha256 "a4fbdcbbc2e3c451fdd1cc7065fc86e6ebb13d77c04fd619706f30ab0d4131fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6252/magpie-cli-darwin-amd64"
      sha256 "e4e73f60222126b534d88d248958cffba5179f92240cbd2f307ec9fd33d4845e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6252/magpie-cli-linux-arm64"
      sha256 "f2983f941f3200266ee1a9543b8493ae613649a4565e25bb7cfad6c7b7eced11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6252/magpie-cli-linux-amd64"
      sha256 "03c61f3e7610190e24029d6459713e20a8f19111b06d43409295b4770a7ff61c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
