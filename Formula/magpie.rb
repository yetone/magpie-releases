class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7978/magpie-cli-darwin-arm64"
      sha256 "744d01f516f88cd42ac1a95344ff3f390f925f604731613093829dc620920077"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7978/magpie-cli-darwin-amd64"
      sha256 "222de35ad50eff41af22b6c53e7603e26d63287237cc6760169becc18af7b310"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7978/magpie-cli-linux-arm64"
      sha256 "a922f177c2a9333515741c388dd7371edf50fa728987b8ec24e0bc169d985dcd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7978/magpie-cli-linux-amd64"
      sha256 "3eb786b1055db734c36ff98860066e160328b00bcb43233b8bc55aa6e3c9ab46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
