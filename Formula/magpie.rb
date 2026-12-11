class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6162/magpie-cli-darwin-arm64"
      sha256 "ef19a230f778d12a0a0e458b1351e5cd35781193df8c115ab3209377eb426158"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6162/magpie-cli-darwin-amd64"
      sha256 "3d15d319e59e4928f70f7132086041bd6715bdd38df638618bac5a1e7068c2fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6162/magpie-cli-linux-arm64"
      sha256 "e218db26816bd04e430839e7f0e5b93a8b628efe549fce06569ff4bd73ee7b90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6162/magpie-cli-linux-amd64"
      sha256 "96216ff3a69f33599719748077858928b8ce560e4f38e90e95d73da60ba34489"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
