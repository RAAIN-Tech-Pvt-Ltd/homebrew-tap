class OnecrewosCli < Formula
  desc "Keep every coding agent and repository on track"
  homepage "https://onecrewos.com"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.3/onecrewos-cli-0.1.3-darwin-arm64.tar.gz"
      sha256 "bde11db39eec7c03c27e66deef72917e162c45f9636d68825eb3366c0f4b3ffb"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.3/onecrewos-cli-0.1.3-darwin-x64.tar.gz"
      sha256 "23e632107d653c248bdce1181532571ba7f42c64705abc2639a567d009059791"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.3/onecrewos-cli-0.1.3-linux-arm64.tar.gz"
      sha256 "2d42055c350df1b07c7e51e1c409d091dc6470cbf09f4bd94c78105ecda119a8"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.3/onecrewos-cli-0.1.3-linux-x64.tar.gz"
      sha256 "3471494209fd2eda529f2b75b075ba40e2cdee05efd9bae6f2a8f80f54fa136e"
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
