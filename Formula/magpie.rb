class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5584/magpie-cli-darwin-arm64"
      sha256 "36938325947e3197c350a1bf3387756cc24b4c2610b571effc642644034ddc71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5584/magpie-cli-darwin-amd64"
      sha256 "18e390d2ab6e4486e4799ecc38b2b1bb8c5ed06d3b8c16634375bd549fcde695"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5584/magpie-cli-linux-arm64"
      sha256 "8404e2afdd518cc270c2a09b693303ea5be2798be8677d489f690e67a1c948ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5584/magpie-cli-linux-amd64"
      sha256 "1f4a82eeaec82f0abc316cda050b5726cd2ee5e8aca62e7bd78574e4a3da3a00"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
