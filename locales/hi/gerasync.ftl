# GeraSync (`--cfg gerasync`) के टेक्स्ट, जो `main.ftl` और `ui.ftl` के टेक्स्ट की जगह लेते हैं: ऐप का नाम
# और बिना Client ID के साइन-इन। Google सेवा से जुड़े टेक्स्ट जैसे हैं वैसे ही रहते हैं।

# ui.ftl
about-name = GeraSync
about-unofficial = GeraSync एक अनौपचारिक Google Drive क्लाइंट है और Google से संबद्ध या Google द्वारा समर्थित नहीं है।
quit-title = GeraSync बंद करें?
onboarding-files-text = GeraSync { $path } पर एक फ़ोल्डर है। इसे Dolphin में खोलें और किसी भी अन्य फ़ोल्डर की तरह उपयोग करें।
onboarding-offline-command = gerasync pin <path>
onboarding-sign-in-text = जारी रखें पर क्लिक करें: आपका ब्राउज़र Google साइन-इन पेज खोलता है।
onboarding-waiting-unverified = अगर आपको "Google ने इस ऐप को सत्यापित नहीं किया है" दिखे, तो "उन्नत" और फिर "GeraSync पर जाएँ" पर क्लिक करें: Google का सत्यापन अभी पूरा नहीं हुआ है। आपका डेटा केवल इस कंप्यूटर और Google के बीच आता-जाता है।
pref-drive-folder = GeraSync फ़ोल्डर
onboarding-summary-mount = GeraSync फ़ोल्डर
folder-refused-nested = यह फ़ोल्डर पहले से किसी सिंक किए गए फ़ोल्डर या GeraSync फ़ोल्डर के अंदर है।
folder-refused-contains = इस फ़ोल्डर में कोई सिंक किया गया फ़ोल्डर या GeraSync फ़ोल्डर है।
mirror-config-text = मेरे Drive की सभी फ़ाइलों की एक प्रति आपके कंप्यूटर के इस फ़ोल्डर में रहती है, जो बिना इंटरनेट भी उपलब्ध होती है। साझा Drive GeraSync फ़ोल्डर में ही रहते हैं।
uninstall-title = GeraSync अनइंस्टॉल करें?
uninstall-body = प्रोग्राम इस कंप्यूटर से हटा दिए जाएँगे और GeraSync फ़ोल्डर फिर नहीं दिखेगा। क्लाउड में Google Drive की आपकी फ़ाइलों को नहीं छुआ जाएगा।
uninstall-done = GeraSync अनइंस्टॉल हो गया
share-missing = यह विंडो अपने फ़ाइल प्रबंधक में GeraSync मेनू से खोलें।
versions-missing = यह विंडो अपने फ़ाइल प्रबंधक में GeraSync मेनू से खोलें।

# main.ftl
login-page-title = GeraSync
notify-title = GeraSync
notify-offline-body = कनेक्शन वापस आने पर GeraSync फिर से सिंक करेगा। ऑफ़लाइन उपलब्ध फ़ाइलें अब भी खुलती हैं।
notify-disk-low-body = { $free } MB जगह बची है। GeraSync ने कैश से जितना संभव था, जगह खाली कर दी।
cli-uninstall-confirm = क्या इस कंप्यूटर से GeraSync अनइंस्टॉल करें? [y/N]
cli-uninstall-done = GeraSync अनइंस्टॉल हो गया।
cli-no-service = GeraSync सेवा नहीं चल रही है ({ $error })।
tray-no-service = GeraSync सेवा नहीं चल रही है
tray-open-folder = GeraSync फ़ोल्डर खोलें
tray-hotkey-search = GeraSync खोज खोलें
window-home = GeraSync
window-uninstall = GeraSync अनइंस्टॉल करें
