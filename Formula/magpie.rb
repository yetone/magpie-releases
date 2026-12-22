class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7074/magpie-cli-darwin-arm64"
      sha256 "3225d342762343e42062d419b77b3340d2039eeec64302ec1df07acce692093c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7074/magpie-cli-darwin-amd64"
      sha256 "2d96849c05cc6f864d1193f970ee377d0ebeac8c69fb17d8c39351621e5b39eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7074/magpie-cli-linux-arm64"
      sha256 "f107cba2466685543d8911451ce4da708a93d22c0cd700480ad6b84f30fa1205"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7074/magpie-cli-linux-amd64"
      sha256 "f9b2edca19e3bb9404bc34bdf8fe53fa59c9b7d889d96cddfa4415c93c6c4c6b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
