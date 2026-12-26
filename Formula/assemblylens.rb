class Assemblylens < Formula
  desc "Analyze Unity assembly definitions"
  homepage "https://github.com/srktnc/assemblylens"
  url "https://github.com/srktnc/assemblylens/releases/download/v0.1.0/Srktnc.AssemblyLens.0.1.0.nupkg", using: :nounzip
  version "0.1.0"
  sha256 "2292a14974bdb0bccb06304663aa4028641d4897f35a0d4d77a8ec0a4822b81b"
  license "MIT"

  depends_on "dotnet@10"

  def install
    system "unzip", "-q", "Srktnc.AssemblyLens.0.1.0.nupkg", "tools/net10.0/any/*"
    libexec.install Dir["tools/net10.0/any/*"]
    (bin/"assemblylens").write_env_script Formula["dotnet@10"].opt_bin/"dotnet", %("#{libexec}/AssemblyLens.dll"), {}
  end

  test do
    assert_match "assemblylens", shell_output("#{bin}/assemblylens 2>&1", 2)
  end
end
