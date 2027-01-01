class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8216/magpie-cli-darwin-arm64"
      sha256 "5299dc2181550439fde1eab7afabb8b08e64c53d90002306c917c3e31388fad3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8216/magpie-cli-darwin-amd64"
      sha256 "dbcca93ff778cae944a4ef32b410c7dfd1e4a6699adf4b5d79a9d4c80a7b52a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8216/magpie-cli-linux-arm64"
      sha256 "e019ad7fce90eabffde97cb30991828e5875e88392ca5c27616d77c780d040d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8216/magpie-cli-linux-amd64"
      sha256 "c490312d2fff8288b1951fc1d711bf51656261bb19846b565da4ee37877672c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
