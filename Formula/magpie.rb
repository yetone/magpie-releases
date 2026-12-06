class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5844/magpie-cli-darwin-arm64"
      sha256 "d5ab7031504918ba1c6589887ef65e405c54864c4fb506352de604e451361363"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5844/magpie-cli-darwin-amd64"
      sha256 "b0947d8449ad7f27a9a372a0fad9c07bbe2997417abdd702e683299ff82c8fdd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5844/magpie-cli-linux-arm64"
      sha256 "cf2ec96605b74b85950cdaae636cc132c6f2a8c415e15c164820a6c803e4506a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5844/magpie-cli-linux-amd64"
      sha256 "d6f838cd325c22ecc49d6b8ebf0f85b9bf3cfeb93d637c6b0ea04cddd3520bc1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
