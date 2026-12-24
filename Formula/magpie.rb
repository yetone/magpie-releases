class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7361/magpie-cli-darwin-arm64"
      sha256 "b8c99536f500fad14401d85c8d2457ea203599e665fb7487d67f272f6ea9fb33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7361/magpie-cli-darwin-amd64"
      sha256 "4cd96d450bdce6914a94909d8cb343a1503fc519d3dc359a2edd3ee9549aab82"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7361/magpie-cli-linux-arm64"
      sha256 "9f41ea355614205822bdea4fdd35515deb9b93595398fb579d88dc4292a81d6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7361/magpie-cli-linux-amd64"
      sha256 "507efb5f44f1fd9cee2fa2134f8273112109c5ae8d4ce034f3128c53d09d6d10"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
