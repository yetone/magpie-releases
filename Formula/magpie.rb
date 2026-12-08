class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5919/magpie-cli-darwin-arm64"
      sha256 "87697dbf9bd6439edcf8344a50c95845cfc86061781b7cac843ea983fa59f5d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5919/magpie-cli-darwin-amd64"
      sha256 "849122efa5000c5958e404553fb772d9eec26313bb864bfa0b108dbbdf44d265"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5919/magpie-cli-linux-arm64"
      sha256 "de21a1c1e2c573f41677c12d0a48edc4236450fd573ec00e85140878bee04461"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5919/magpie-cli-linux-amd64"
      sha256 "53d0fe93ddcff1ef29c7a0d80b8f5437e08ff7d24ea97d21b60544e448dae1f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
