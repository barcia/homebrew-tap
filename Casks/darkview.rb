cask "darkview" do
  version "0.6.0"
  sha256 "6e297b0f18d0abb37aebbf8510dcfcf0048151830c06dc939dfa860d1ff44b03"

  url "https://dl.barcia.dev/darkview/darkview-#{version}-macos-universal.dmg"
  name "Darkview"
  desc "Photo viewer and verified importer with RAW support"
  homepage "https://darkview.barcia.dev/"

  livecheck do
    url "https://dl.barcia.dev/darkview/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sequoia

  app "Darkview.app"

  zap trash: [
    "~/Library/Application Support/Darkview",
    "~/Library/Application Support/dev.barcia.darkview.desktop",
    "~/Library/Caches/dev.barcia.darkview",
    "~/Library/Caches/dev.barcia.darkview.desktop",
    "~/Library/HTTPStorages/dev.barcia.darkview",
    "~/Library/Preferences/dev.barcia.darkview.desktop.plist",
    "~/Library/Preferences/dev.barcia.darkview.plist",
    "~/Library/Saved Application State/dev.barcia.darkview.savedState",
  ]
end
