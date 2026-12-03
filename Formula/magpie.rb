class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5559/magpie-cli-darwin-arm64"
      sha256 "44f59c45d21f84ac7571616d58260c7d6316b8538138234fe38dc646458c95af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5559/magpie-cli-darwin-amd64"
      sha256 "4f769103452fd6f4561330d3af1597c6e039219810156ab39396f231f77c68b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5559/magpie-cli-linux-arm64"
      sha256 "3c87b0d7d0b9504b11dda42d3e84f4f18db73056a059cc45d32f8f03dd8cac04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5559/magpie-cli-linux-amd64"
      sha256 "6e814d5180bc65fc2baa870d13e3650225521e6dbc8baeb34e63f15fe1cea642"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
