class OnecrewosCli < Formula
  desc "Keep every coding agent and repository on track"
  homepage "https://onecrewos.com"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.5/onecrewos-cli-0.1.5-darwin-arm64.tar.gz"
      sha256 "100b22177b0bacf7e892af877691d3dbcfb2cba2bbb5d18ee04343a9a26d2323"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.5/onecrewos-cli-0.1.5-darwin-x64.tar.gz"
      sha256 "d8955fe86767d859d35201e7520f5f2a408dbdc5c32760ad5d8360168e521573"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.5/onecrewos-cli-0.1.5-linux-arm64.tar.gz"
      sha256 "00391c1823294e0998789862c40961e59af8669ccf10ed4ad38d87366542c309"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.5/onecrewos-cli-0.1.5-linux-x64.tar.gz"
      sha256 "4916c63a3a378cc70f277e625e760f8a60bfae1f3ba9097feb08c514749052dd"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/onecrew"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onecrew --version")
  end
end
