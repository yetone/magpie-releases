class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5664/magpie-cli-darwin-arm64"
      sha256 "da3d18c13096c9fa59d7d2ad4a4f3d252b7953d56752f32f030c3424ad0f88ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5664/magpie-cli-darwin-amd64"
      sha256 "e9e336416ebc4c54fb130fda6b713d14f2ded81bf7fc0e7ffbf51a6242bc84e7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5664/magpie-cli-linux-arm64"
      sha256 "40fe2f866a975856c8acf6aada9b2870c7543d1e057efb833f0e3fae11602d47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5664/magpie-cli-linux-amd64"
      sha256 "0cafacf706e11d83f41f181b083c9af658892aa3ac11517203795841f12b00eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
