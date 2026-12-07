class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5904/magpie-cli-darwin-arm64"
      sha256 "56fbbb80f3b6eb05c34bc535fdf69eab8fc9f4834be03fee977c417bdba2f60c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5904/magpie-cli-darwin-amd64"
      sha256 "9eef617fdd660849f41183db6ab0e0acb685fe44d121f98a0fb591bfa08c19a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5904/magpie-cli-linux-arm64"
      sha256 "01e0b450c366912df9dbdc899bf5475efabbf8aef208fc5fd1b3ab99783feb4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5904/magpie-cli-linux-amd64"
      sha256 "9a5a2887195ac0f606df6e1fbfc548620e4b6f384ba8cc5bf29dbb359a35d1ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
