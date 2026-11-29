class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5078/magpie-cli-darwin-arm64"
      sha256 "7033137a67596fe65ae821890ec5b4945a73f88d9b3ea30d5577875c7e5ad61d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5078/magpie-cli-darwin-amd64"
      sha256 "8ca59bb17ba52b49e9d97a09f74f482badaeccac9bd2d8fb3e0224daa9a0a7a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5078/magpie-cli-linux-arm64"
      sha256 "ec127a067cc0e9a7ed13a484f11d873f52188cc2a5b5807b695493e9c0b36426"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5078/magpie-cli-linux-amd64"
      sha256 "a28163474f2d81b3ad90278f5fd989efd1a57f4a076f7b5d453176f21dec190a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
