class AzureHealthConsole < Formula
  desc "Read-only Azure health console: triage, dependencies, cost and security in a local page"
  homepage "https://github.com/RafaelSonego/azure-health-console"
  url "https://files.pythonhosted.org/packages/source/a/azure-health-console/azure_health_console-1.6.0.tar.gz"
  sha256 "6b5d728ee8501c773e4615fcd7122ef29b8aa9ac10ab1e3931962ee267ea57c4"
  license "MIT"

  depends_on "python@3.13"

  def install
    # Its own virtual environment; dependencies are the release's locked versions, each checked by its hash.
    system Formula["python@3.13"].opt_bin/"python3.13", "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", "--require-hashes", "-r", buildpath/"requirements-release.txt"
    system libexec/"bin/pip", "install", "--no-cache-dir", "--no-deps", buildpath
    bin.install_symlink libexec/"bin/azure-health-console"
  end

  def caveats
    <<~EOS
      Needs the Azure CLI: `brew install --cask azure-cli`.
      Sign in with `az login`, then run `azure-health-console` to open the console on 127.0.0.1.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/azure-health-console --version")
  end
end
