set -e
sudo apt-get update && sudo apt-get install -y imagemagick
mkdir -p www && cp index.html www/
npm install
npx cap add android
J=android/app/src/main/java/com/sharnay/billing
cp MainActivity.java PrintPlugin.java $J/
sed -i "s/versionCode 1/versionCode ${RUN:-1}/" android/app/build.gradle
grep -o 'base64,[^"]*' index.html | head -1 | cut -c8- | base64 -d > logo.jpg
RES=android/app/src/main/res
rm -rf $RES/mipmap-anydpi-v26
for f in $RES/mipmap-*/ic_launcher*.png; do
  convert logo.jpg -resize 480x -background '#2b4a70' -gravity center -extent 512x512 -resize 192x192 "$f"
done
for f in $RES/drawable*/splash.png; do
  convert logo.jpg -background '#2b4a70' -gravity center -extent 732x732 "$f"
done
npx cap sync android
