class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6720/magpie-cli-darwin-arm64"
      sha256 "2d50db5fdb00d98ef7aba1770c29be0d08b83d270e9f73d0ca3aab17facb6d37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6720/magpie-cli-darwin-amd64"
      sha256 "8f00c54935da62535cde40f55770ab50f8b19dfb515245dc1eecc7217c2cb6b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6720/magpie-cli-linux-arm64"
      sha256 "51ba162ddce4363f7872f0658514b748fe054f90e8fe88ab98eb90e9ea1efe24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6720/magpie-cli-linux-amd64"
      sha256 "055882795cf3df334d19ce67ad805df843b18b9a66a5194dd088d05417ed4ab2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
