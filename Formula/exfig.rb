class Exfig < Formula
  desc "Export colors, typography, icons, and images from Figma to Xcode, Android, Flutter, and Web"
  homepage "https://github.com/DesignPipe/exfig"
  version "4.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/DesignPipe/exfig/releases/download/v#{version}/exfig-macos.zip"
    sha256 "6d9a2b4b27b9b8a429a09044ff8cc669c539149ad4516bad331e94b2acb164f0"

    depends_on macos: :sequoia
  end

  on_linux do
    url "https://github.com/DesignPipe/exfig/releases/download/v#{version}/exfig-linux-x64.tar.gz"
    sha256 "16b2f7b0e22ec72793b042571b5fbb18000ea2cef43eab314bd536db95fd3844"
  end

  def install
    # Binary and bundles must be co-located for Bundle.module to find templates
    libexec.install "ExFig" => "exfig"
    libexec.install Dir["exfig_*.bundle"]     # macOS resource bundles
    libexec.install Dir["exfig_*.resources"]  # Linux resource bundles

    # Symlink to bin for PATH access
    bin.install_symlink libexec/"exfig"
  end

  def caveats
    <<~EOS
      Set your Figma Personal Access Token:
        export FIGMA_PERSONAL_TOKEN=your_token_here

      Get your token from: https://www.figma.com/developers/api#access-tokens
    EOS
  end

  test do
    assert_match "exfig", shell_output("#{bin}/exfig --version")
  end
end
