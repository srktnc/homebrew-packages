class Unitydoctor < Formula
  desc "Scan Unity assets and project settings"
  homepage "https://github.com/srktnc/unitydoctor"
  url "https://github.com/srktnc/unitydoctor/releases/download/v0.1.0/Srktnc.UnityDoctor.0.1.0.nupkg", using: :nounzip
  version "0.1.0"
  sha256 "de1ceea0c80293d83dab1f9dc712d7888bf12f4ad552363688b1fb2962afb9ef"
  license "MIT"

  depends_on "dotnet@10"

  def install
    system "unzip", "-q", "Srktnc.UnityDoctor.0.1.0.nupkg", "tools/net10.0/any/*"
    libexec.install Dir["tools/net10.0/any/*"]
    (bin/"unitydoctor").write_env_script Formula["dotnet@10"].opt_bin/"dotnet", %("#{libexec}/UnityDoctor.dll"), {}
  end

  test do
    assert_match "unitydoctor", shell_output("#{bin}/unitydoctor 2>&1", 2)
  end
end
