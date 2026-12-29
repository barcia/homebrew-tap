cask "darkview" do
  version "0.7.0"
  sha256 "f7482c40a9822a7404a45180b7788397b324d46d15c0c63aaa1dabc20bd2e480"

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
