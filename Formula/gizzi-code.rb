# Rendered from allternit-platform cmd/gizzi-code/packaging/homebrew/gizzi-code.rb
# (a template with version and sha256 placeholders) by the release workflow
# publish-gizzi-code-npm.yml, which pushes it to Allternit/homebrew-tap
# Formula/gizzi-code.rb. Change the template, never version or sha256 by hand.
class GizziCode < Formula
  desc "AI-powered terminal interface for the Allternit ecosystem"
  homepage "https://docs.gizziio.com"
  version "2.29.0"
  license "Apache-2.0"

  # gizzi-code doesn't statically link ripgrep; Glob/Grep use `rg` on PATH.
  depends_on "ripgrep"

  # Release tags look like "gizzi-code/v2.0.5"; assets are version-named:
  # gizzi-code-v2.0.5-<target>.tar.gz
  base_url = "https://github.com/Allternit/allternit-platform/releases/download/gizzi-code/v#{version}"

  # macOS ARM64 (Apple Silicon)
  if OS.mac? && Hardware::CPU.arm?
    url "#{base_url}/gizzi-code-v#{version}-darwin-arm64.tar.gz"
    sha256 "ddeb1a9446e18c6315867fdc109b272d32aaa318688622706dcd92f887defda6"
  end

  # macOS Intel
  if OS.mac? && Hardware::CPU.intel?
    url "#{base_url}/gizzi-code-v#{version}-darwin-x64.tar.gz"
    sha256 "f9fec2bf523e6997117bcb39cbab3ed8d05f2c1c0a10f767e727250f7abc7141"
  end

  # Linux ARM64
  if OS.linux? && Hardware::CPU.arm?
    url "#{base_url}/gizzi-code-v#{version}-linux-arm64.tar.gz"
    sha256 "ccae7cdd6c0553a973b3a881853e1fa6ba868fd5fc47f1ea265aec8f0321f290"
  end

  # Linux x64
  if OS.linux? && Hardware::CPU.intel?
    url "#{base_url}/gizzi-code-v#{version}-linux-x64.tar.gz"
    sha256 "ea20ebc35a1f8031d9d4e80de87d3282f1bcb06b950c97ce45ec7a8279c20479"
  end

  def install
    # gizzi-code and the Allternit Factory engine live side by side in
    # libexec: gizzi finds allternit-factory next to its own (resolved)
    # binary, and only `gizzi` / `gizzi-code` go on PATH.
    libexec.install "gizzi-code"
    libexec.install "allternit-factory" if File.exist?("allternit-factory")
    libexec.install "allternit-files-mount" if File.exist?("allternit-files-mount")
    bin.install_symlink libexec/"gizzi-code"
    bin.install_symlink libexec/"gizzi-code" => "gizzi"
    # `allternit-driver mcp` == `gizzi driver mcp` (stdio MCP server for other agents).
    (bin/"allternit-driver").write <<~SH
      #!/bin/sh
      exec "#{libexec}/gizzi-code" driver "$@"
    SH
    (bin/"allternit-driver").chmod 0755

    # Install shell completions
    bash_completion.install "completions/gizzi-code.bash" if File.exist?("completions/gizzi-code.bash")
    zsh_completion.install "completions/_gizzi-code" if File.exist?("completions/_gizzi-code")
    fish_completion.install "completions/gizzi-code.fish" if File.exist?("completions/gizzi-code.fish")
  end

  test do
    system "#{bin}/gizzi-code", "--version"
  end
end
