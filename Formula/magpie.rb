class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6670/magpie-cli-darwin-arm64"
      sha256 "f1cef4655083f3d26404e6f1431123d0a2b30fd0902500385480538123a33b4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6670/magpie-cli-darwin-amd64"
      sha256 "42163b9fa0b7563ae7125901670f5d580c3f35e9913f982de6e4ac9192e56212"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6670/magpie-cli-linux-arm64"
      sha256 "06bc0ff9517cb43f902ac937ac4746c936a609279a8c8c2541d0be86c0a8772a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6670/magpie-cli-linux-amd64"
      sha256 "b103e54b5791484b5555e8b9915925b6e807bee2d78a9cd6871eb3e2bca009f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
