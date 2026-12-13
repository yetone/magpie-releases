class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6408/magpie-cli-darwin-arm64"
      sha256 "46f3a038beb050c4d5ffe752d45c9df903ac86dc2f93ee915ac2ee1f98bdd479"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6408/magpie-cli-darwin-amd64"
      sha256 "a42515fbc170fbbc8d040e795f966ed311ccce9bb9a832e3eff641c70aebe9d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6408/magpie-cli-linux-arm64"
      sha256 "4d96346bbacf9354aa483c0d8d098346e9d17e5dc4ad0d736feba63b59225220"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6408/magpie-cli-linux-amd64"
      sha256 "a1d40a0cbfbe001ea212d9d42375829bbd30a9462059975b09ad6cc792ae4514"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
