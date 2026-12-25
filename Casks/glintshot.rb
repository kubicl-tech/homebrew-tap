cask "glintshot" do
  version "0.10.0"
  sha256 "712cd4fed966a26b9775609392a6be34ff8be0639a45f6a30ac68d36371680c0"

  url "https://glintshot.app/downloads/#{version}/Glintshot_#{version}_universal.dmg"
  name "Glintshot"
  desc "Screenshot tool with annotation, OCR and redaction"
  homepage "https://glintshot.app/"

  livecheck do
    url "https://glintshot.app/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Glintshot.app"

  uninstall quit: "com.kubicl.glintshot"

  zap trash: [
    "~/Library/Application Support/com.kubicl.glintshot",
    "~/Library/Caches/com.kubicl.glintshot",
    "~/Library/HTTPStorages/com.kubicl.glintshot",
    "~/Library/Logs/com.kubicl.glintshot",
    "~/Library/Preferences/com.kubicl.glintshot.plist",
    "~/Library/Saved Application State/com.kubicl.glintshot.savedState",
    "~/Library/WebKit/com.kubicl.glintshot",
  ]
end
