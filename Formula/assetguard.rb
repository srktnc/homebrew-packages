class Assetguard < Formula
  desc "Check tracked asset paths and Unity metadata"
  homepage "https://github.com/srktnc/assetguard"
  url "https://github.com/srktnc/assetguard.git", tag: "v0.1.0", revision: "e1a6f3e67f40c4dda1f7f2f8cadd31c44082113e"
  version "0.1.0"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "sage:", shell_output("#{bin}/assetguard 2>&1", 2)
  end
end
