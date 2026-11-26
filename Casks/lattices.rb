cask "lattices" do
  version "0.16.0"
  sha256 "f12676709d02e6ce0076ce1faa3fa04b51307bdf13ff3599a29617932cff1f43"

  url "https://github.com/lattices-dev/lattices/releases/download/v#{version}/Lattices.dmg"
  name "Lattices"
  desc "Workspace manager for windows, projects, and agents"
  homepage "https://lattices.dev/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Lattices.app"

  uninstall quit: "dev.lattices.app"
end
