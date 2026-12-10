class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6151/magpie-cli-darwin-arm64"
      sha256 "5b007c1bfbdb8ae7c4321c65b261a25141e98b16762b6700ef10f140fd0fb67b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6151/magpie-cli-darwin-amd64"
      sha256 "3e03e0eb28c9a6a1d16e2e1b3b7c904aefe79120ed49a81cd1f165eafc4b24f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6151/magpie-cli-linux-arm64"
      sha256 "cfc9935771abe49eb3b54ec0383939a8a6f55588178205751951b3f3c3d1f8e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6151/magpie-cli-linux-amd64"
      sha256 "fb8865a63275a00e3652bb9e690a169ca306f19bc17837f12ce4431935f7515a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
