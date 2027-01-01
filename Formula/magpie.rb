class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8236/magpie-cli-darwin-arm64"
      sha256 "1e0457b56207d07c39c832770c758d8cd86f8bd3e83aa858c1bb61db308d3938"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8236/magpie-cli-darwin-amd64"
      sha256 "de3074c1a259684c930e8d42806a95a049bfa42bde206d212b8e8bfb3cb0ef7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8236/magpie-cli-linux-arm64"
      sha256 "b9702bbb2afa8f460af8cd7cdb7933fad71a97301138598816be0d9a7402ee9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8236/magpie-cli-linux-amd64"
      sha256 "6ce802619ef65ddc83efc0299fdf8cf63ed98f0dc91296a4f6db2925d0bec653"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
