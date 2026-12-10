class Exfig < Formula
  desc "Export colors, typography, icons, and images from Figma to Xcode, Android, Flutter, and Web"
  homepage "https://github.com/DesignPipe/exfig"
  version "3.7.0"
  license "MIT"

  on_macos do
    url "https://github.com/DesignPipe/exfig/releases/download/v#{version}/exfig-macos.zip"
    sha256 "1ef7027bcb135e6f3840ff76bd405bf1cd1af741b48dac9b7f00bc67cd825b31"

    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/DesignPipe/exfig/releases/download/v#{version}/exfig-linux-x64.tar.gz"
    sha256 "cb335cd82d3185117c88c1afe73121befc8520040fd04deec74930d6c13b2a3e"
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
