class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5160/magpie-cli-darwin-arm64"
      sha256 "ab02f21a5b16359aeb5d9e39f717a37191c3f07118782a0a0e599f0bc04faf25"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5160/magpie-cli-darwin-amd64"
      sha256 "e7f143504fb3e1415c64e79390e67a4abf2391b2edab36b9099c19adacf937eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5160/magpie-cli-linux-arm64"
      sha256 "72e87332eb9bfbbfec695266b884d55a0c489d9741f7826135facb6b081e2a68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5160/magpie-cli-linux-amd64"
      sha256 "37335af905e5f77b2e6cb545528ef0b702d2b320b7dc710615e1a3f67bfc29e5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
