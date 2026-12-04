class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5645/magpie-cli-darwin-arm64"
      sha256 "b2a75aa7c7b1cb703d3ffce662c62c08b7da13d7d0d07105b6de64400e6d629a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5645/magpie-cli-darwin-amd64"
      sha256 "96e8e8e340dc4400aa29e5ccddd05f6b4fb27262e0316afbd594a29b47938c7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5645/magpie-cli-linux-arm64"
      sha256 "5e2ea838350207ddba08fed6a80fcdfa820e54989b9c360f260546586ef9d570"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5645/magpie-cli-linux-amd64"
      sha256 "df18347a318a87b833aa3001de7122d32dcde1c2ccaee55fbc87ce4c273ee661"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
