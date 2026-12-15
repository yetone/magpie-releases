class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6549/magpie-cli-darwin-arm64"
      sha256 "102c7dbe585fd631258e1da4a86fe7dd849a8a8b8f7752f73575e41bfa9c7dfe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6549/magpie-cli-darwin-amd64"
      sha256 "0bc6537854ccda4caa5c34c0cb1547fc30d3b88fe819c4da83af6378ffae9b8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6549/magpie-cli-linux-arm64"
      sha256 "bc20b2f001354c2bea0670dc99c6cbe1b6928c5e11465383311812b6af5a22ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6549/magpie-cli-linux-amd64"
      sha256 "a319c4849861b8140415274eea56b7303bf95ed4ecd781bae01d1a307c99f950"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
