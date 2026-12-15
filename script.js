"use strict";
const release = window.TTR_RELEASE;
const download = document.getElementById("download-button");
const campaign = document.getElementById("campaign-button");
const asset = /^https:\/\/github\.com\/Six-Children-Productions\/turbo-toy-racers\/releases\/download\/[A-Za-z0-9.-]+\/Turbo-Toy-Racers-Windows-(\d{4}\.\d{2}\.\d{2})-(Setup\.exe|After-Hours-Cup\.7z)$/;
const setupFile = asset.exec(release?.downloadUrl);
const cupFile = asset.exec(release?.campaignUrl);
if (release?.published && download && campaign &&
    setupFile?.[2] === "Setup.exe" && cupFile?.[2] === "After-Hours-Cup.7z" &&
    setupFile[1] === release.version && cupFile[1] === release.version) {
  download.href = release.downloadUrl;
  campaign.href = release.campaignUrl;
  download.querySelector("span").textContent = `EXE · ${release.size}`;
  campaign.querySelector("span").textContent = `7Z · ${release.campaignSize}`;
}
const dialog = document.getElementById("image-dialog");
let opener;
document.querySelectorAll(".zoom-image").forEach(button => button.addEventListener("click", () => {
  opener = button;
  const source = button.querySelector("img");
  const image = dialog.querySelector("img");
  image.src = source.src;
  image.alt = source.alt;
  dialog.querySelector("p").textContent = source.alt;
  dialog.showModal();
}));
dialog.querySelector("button").addEventListener("click", () => dialog.close());
dialog.addEventListener("click", event => { if (event.target === dialog) dialog.close(); });
dialog.addEventListener("close", () => opener?.focus());
