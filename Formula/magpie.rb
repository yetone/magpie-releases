class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6912/magpie-cli-darwin-arm64"
      sha256 "9cd21de04864ee504d614f992321ab59eaac5ea231fa2737d697b5eeed9b6eec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6912/magpie-cli-darwin-amd64"
      sha256 "4a143e003d7643b67b2ab9d0255ac54739a833e504ac796f7aed2c301a815d78"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6912/magpie-cli-linux-arm64"
      sha256 "83eb0778ee1048f59b7502e9f9d8a68075c9d741f4501522378d9e329e691725"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6912/magpie-cli-linux-amd64"
      sha256 "0285dcda6598dc975757419ffc92f9644c0028bd6bab2b4c83ba4a9073caafe0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
