class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6626/magpie-cli-darwin-arm64"
      sha256 "d024b5bb4a19e8078abc622771d69508b661ed9cd9782fb05b2845d6f8c148a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6626/magpie-cli-darwin-amd64"
      sha256 "9dc27fff2959cc08f004466aa136c3572d2973e4a3b7d762c9283133e7432cd2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6626/magpie-cli-linux-arm64"
      sha256 "40447157f6d7fc40e9115c467c892e550638c8200037831c894d9c8b4a836ba8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6626/magpie-cli-linux-amd64"
      sha256 "fc230f1bbffc5053969d7e33a83ee6147fd1c57571a4101e3c572e6f4685c39d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
