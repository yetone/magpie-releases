class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5653/magpie-cli-darwin-arm64"
      sha256 "b90291638d2220f6e0a32669e6f1f403df6999ca04f892120e4c30bb8a96ca82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5653/magpie-cli-darwin-amd64"
      sha256 "1c80fd381cafad1dc43dc8e35707021a5384533d27ab5220b596be7f45509657"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5653/magpie-cli-linux-arm64"
      sha256 "3d7450071b8fa1ec6436875b8ac2b8798578813469fe62cc2256504d85d0e3b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5653/magpie-cli-linux-amd64"
      sha256 "74e1b5c018a6c1b8e561272023d60120cdfcc139bcd2b2b17d2431e4e119aaf3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
