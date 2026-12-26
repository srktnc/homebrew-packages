class Gitpulse < Formula
  desc "Generate offline Git activity reports"
  homepage "https://github.com/srktnc/gitpulse"
  url "https://github.com/srktnc/gitpulse.git", tag: "v0.1.0", revision: "a7f0de9c1f522bfa2858c126054fe091035900e8"
  version "0.1.0"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "sage:", shell_output("#{bin}/gitpulse 2>&1", 2)
  end
end
