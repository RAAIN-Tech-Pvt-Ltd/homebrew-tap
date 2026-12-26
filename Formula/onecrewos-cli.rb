class OnecrewosCli < Formula
  desc "Keep every coding agent and repository on track"
  homepage "https://onecrewos.com"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.2/onecrewos-cli-0.1.2-darwin-arm64.tar.gz"
      sha256 "7b486e252bcd5144c440212a3b10fab3ce769346af1a1f0ee72f71c3891e576c"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.2/onecrewos-cli-0.1.2-darwin-x64.tar.gz"
      sha256 "9d26261bba4623069d5daaacaa60026155bb4830927facfff6270b0783cc3a17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.2/onecrewos-cli-0.1.2-linux-arm64.tar.gz"
      sha256 "dff3c1771e08e3aa54810990040e90b46120f75b6e22b1f554f1eadfd08f24c7"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.2/onecrewos-cli-0.1.2-linux-x64.tar.gz"
      sha256 "b248da0bba0af8f4dc1acdffa7416316404e133c3cbf4cae8104d13dcc9ddf6d"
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
