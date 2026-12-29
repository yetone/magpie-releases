class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7990/magpie-cli-darwin-arm64"
      sha256 "094c5480cee30e535aa3bb459fab640941f9c718baae7e6426c8ec62ab604a3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7990/magpie-cli-darwin-amd64"
      sha256 "ea1d6293a9ef9a0533a597e4d10a28c3780a129d4ec7cd9a715597a19d9b410e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7990/magpie-cli-linux-arm64"
      sha256 "c4116455bc544355c60807ddf271be5f7f4f8f003bf72613539e745f3e761ca3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7990/magpie-cli-linux-amd64"
      sha256 "3c975ba43657a37ecf98d24b25b5827da27a6cb2047385720c2f5e0ab2d617b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
