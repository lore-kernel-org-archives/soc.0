Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460183;
	b=ogszIpIUw/S9mvetWEDoo+oQ4bvY3krEvlXszPyx8MzTGmrVk+a7PNUaC2ryTyWqVxaf
	 W83cIl86ZvbgEJ2D7aZhhmQSPzAztns0TIlD+iFovg3la8cLQmi/kV7AqhnZImFVJYZhZ
	 EVIyShhhV3hXmybH/EbdF9qTpU1ePDMXgQjzb7I0FQsNoIzGNfQAp5DIZzrKKYufJGJA8
	 yqUWN/R3vx+cJ5/c7tQFZAjBViYGqRxhrRfExow9yt2EWP+5zzptT3A1739jVWTjM4J9c
	 Me0ZfcazOdMbah40nDGot8RfHdOLOhWYtclB2xFdsH/9RDxc2g2JcvV7AASbesIkHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460183;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D8BvaO3g5j46KoZcuyjTJMAKc6voFWiKKo9qpm7LCiU=;
	b=1HiJi6/1J6CsWvu74v8WhEFdcKFvXfBMmEJ7cQqdmqeGyxQRySX0C05iqkOoupUlrsaP
	 WHYXpQMZAZffjWwr95C1icY1VBiD/lb4e6YK+hsiGWVy0ORDtzJCIRYBne745c36c9cBW
	 crkf3D3fwZQJV3HhqEQsCvA3uWtub90J/IeWW/KnOniFZkz0eC6xzyKFi+9U6hns8okZ3
	 O/n+V1VQ5IDvcCbCZm+KQmxnoXZFlenWQ/kTGW8YKxm9cgvPCiExtLaV3EYTI7ibAtGp3
	 TrJyOxx9oVEKLq0vyVG41gRDIfTiEKoVw3nC7E619BcI+e9Ex4zPdaa7rsIWJ+t9rMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXw8AcG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BBD606A320
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXw8AcG2
Received: by smtp.kernel.org (Postfix)
	id 7324B1F00936; Wed, 16 Dec 2026 22:29:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758D61F01562;
	Wed, 16 Dec 2026 22:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460183;
	bh=D8BvaO3g5j46KoZcuyjTJMAKc6voFWiKKo9qpm7LCiU=;
	h=From:To:Cc:Subject:Date;
	b=hXw8AcG2PDIzIbZniQiz9qlyDWcSxE8ja6h04wbRTlXy/C9c7k4dNQE4IpXFT8AMR
	 Dxi8hAg9h25I27WiHHSkDZwci8JLhd+3pz8IGIKHcIuZBYuwIziSs3b5HYxpg5Ge8s
	 pTFO07cgAHs10P48ajXFVOEH2rXXiCA3TVM/6xylasq4QNeFmxcsVbI3SBEwJszvvj
	 gYMjNlnRA1/i2iggZi8rxwBQ6WWu5dDY0LGwXjdsT2+8JsldSIl4HNpob9Yr861Qkr
	 yBLk+Bau/r+dHv8+VbIyxCYkGEqxqdB5ki9rSkkrVTWwQQe+PItPumRqhgO+cFYcyV
	 z5V+tXMpTm+ww==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Nizat Mikayilli <nacht@dxdmail.cc>,
	Xilin Wu <sophon@radxa.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	David Heidelberg <david@ixit.cz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephen Chen <stephen@radxa.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Aaron Kling <webgeek1234@gmail.com>,
	Ayushi Makhija <ayushi.makhija@oss.qualcomm.com>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	=?UTF-8?q?Dawid=20Wr=C3=B3bel?= <me@dawidwrobel.com>,
	Demeter Barna <me@fromdisposition.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Marco Mattiolo <marco.mattiolo@hotmail.it>,
	Marko Zidaric <darkobas@gmail.com>,
	Oleg Keri <okerixx@gmail.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Yong Zhang <zy349931@163.com>,
	Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [GIT PULL] Even more Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)
Date: Wed, 16 Dec 2026 16:29:38 -0600
Message-ID: <20261216222939.1732484-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resending
https://patchwork.kernel.org/project/linux-soc/patch/20261214222347.1457734-1-andersson@kernel.org/
with new subject, since Patchwork mixed it up with prevous PR.

The following changes since commit 3992fe79694c1f69e85c1e23d2669824d0b2a9c5:

  arm64: dts: qcom: sc8180x: add ADSP APR audio services (2026-12-09 12:57:45 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-for-7.5-3-resend

for you to fetch changes up to 457855803966543b2fa0d6407e87df50820ec572:

  arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin (2026-12-13 21:21:48 -0600)

----------------------------------------------------------------
Even more Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)

Enable UFS, USB 3.0 and HDMI on the Radxa Dragon Q6A. Match the current
boot firmware's reserved-memory layout, use board-specific compute DSP
firmware, and keep Linux from accessing firmware-protected QSPI resources.
On Kodiak, enable wakeup from the secondary USB controller, give the
camera I2C buses stable numbering, and prefix the DisplayPort audio
controls to avoid mixer name collisions.

Enable audio on the Nord RRD and the Adreno GPU on the Fairphone 6. Add
USB-C data and power role switching on Valve Deckard, describe the
PM8550B Type-C and VBUS resources it uses, and keep its USB supply on.
Enable the compute DSP and fourth PM8550VS on the Samsung Galaxy Tab S9
Wi-Fi, and describe its fuel gauge, thermistors, flash LED and vibrator.

Describe the Lenovo Yoga Slim 7x embedded controller for thermal and fan
monitoring and keyboard backlight control, and enable the supply needed
by its third USB-C port's USB 2.0 repeater. Add the touchscreen on the
Mahua ThinkPad T14s Gen 7. Describe Wi-Fi and Bluetooth through the M.2
Key E slot on the Glymur CRD and the soldered-down M.2 modules on the
Mahua ThinkPad T14s Gen 7 and Dell XPS 13 9345.

Add SM8750 CPU operating points and interconnect paths to scale DDR and
last-level cache bandwidth with CPU frequency. Add the camera clock
controller interconnect votes on SM8750 and Eliza, and correct the
SM8750 MTP panel supply voltage. Describe the SM8350 UFS inline crypto
engine and add operating points for the Shikra SD inline crypto engine.
Fix the SM8550 transmit SoundWire port configuration so it matches the
hardware.

Describe the Pixel 3 and 3 XL fuel gauge and touchscreen bus-switch pin,
and link the OnePlus 6 and 6T fuel gauge to the charger for power-change
notifications. Describe the Bluetooth control GPIO on the Xiaomi Mi
Pad 5 Pro variants. Fix SD card detect, touchscreen interrupt flags and
volume-down pin configuration on Sony Xperia Nile devices.

Complete the SDM845 DisplayPort audio description. Revert the LG G7
ThinQ display description to remove validation warnings: neither the
panel binding nor the driver was merged.

----------------------------------------------------------------
Aaron Kling (1):
      arm64: dts: qcom: sm8750: add cpu OPP table with DDR and LLCC bandwidths

Abel Vesa (3):
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add touchscreen support
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe WiFi/BT M.2 connector
      arm64: dts: qcom: x1e80100-dell-xps13-9345: Describe WiFi/BT M.2 connector

Alexey Minnekhanov (3):
      arm64: dts: qcom: sdm630-sony-nile: Set pin properties for volume down
      arm64: dts: qcom: sdm630-sony-nile: Fix touchscreen interrupt flags
      arm64: dts: qcom: sdm630-sony-nile: Add missing SD card detect GPIO

Ayushi Makhija (1):
      arm64: dts: qcom: sm8750-mtp: Set sufficient voltage for panel nt37801

Bjorn Andersson (1):
      Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display panel"

David Heidelberg (3):
      arm64: dts: qcom: sdm845-google: Add MAX17201 fuel gauge
      arm64: dts: qcom: sdm845: DP output must have sound-dai-cells property
      arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to charger

Dawid Wróbel (1):
      arm64: dts: qcom: sm8250-xiaomi-elish: add BT swctrl-gpios to qca6390 PMU

Demeter Barna (1):
      arm64: dts: qcom: sm8350: Add the inline crypto engine

Kuldeep Singh (1):
      arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node

Luca Weiss (1):
      arm64: dts: qcom: milos-fairphone-fp6: Enable GPU

Marco Mattiolo (1):
      arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin

Marko Zidaric (1):
      arm64: dts: qcom: glymur-lenovo-yoga-slim7x: Enable SMB2370_2

Neil Armstrong (3):
      arm64: dts: qcom: pm8550b: add USB VBUS regulator and Type-C nodes
      arm64: dts: qcom: sm8650-valve-deckard: set BOB2 as always-on
      arm64: dts: qcom: sm8650-valve-deckard: add Type-C connector

Nizat Mikayilli (6):
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable CDSP
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add GPIO vibrator
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add rear flash LED
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add board thermistors
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable PM8550VS-C
      arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge

Oleg Keri (1):
      arm64: dts: qcom: glymur-lenovo-yoga-slim7x: add the embedded controller

Shawn Guo (1):
      arm64: dts: qcom: nord-rrd: Add sound support

Stephen Chen (3):
      arm64: dts: qcom: kodiak: Add I2C aliases for CCI
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Correct GPIO_27 label
      arm64: dts: qcom: kodiak: Mark secondary USB controller as wakeup source

Wenmeng Liu (2):
      arm64: dts: qcom: sm8750: Add interconnects to camcc
      arm64: dts: qcom: eliza: Add interconnects to camcc

Xilin Wu (6):
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable UFS controller
      arm64: dts: qcom: kodiak: Add sound DAI prefix for DP
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable USB 3.0 and HDMI ports
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use board-specific CDSP firmware
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop QSPI node and reserve its pins
      arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map

Yong Zhang (1):
      arm64: dts: qcom: sm8550: fix the swr2 port configuration

Zijun Hu (1):
      arm64: dts: qcom: glymur-crd: Switch WiFi/BT to pcie-m2-e-connector

 arch/arm64/boot/dts/qcom/eliza.dtsi                |   3 +
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 112 +++------
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    |  14 +-
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |   6 +
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 151 ++++++-----
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |   8 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts              | 154 ++++++++++++
 arch/arm64/boot/dts/qcom/pm8550b.dtsi              |  47 ++++
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 280 +++++++++++++++------
 .../boot/dts/qcom/sdm630-sony-xperia-nile.dtsi     |  17 +-
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi |  61 ++++-
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi     |  12 +-
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts      |  67 +----
 .../arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi |   2 +
 arch/arm64/boot/dts/qcom/sdm845.dtsi               |   2 +
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  20 ++
 .../boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi  |   1 +
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  13 +
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 147 +++++++++++
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  21 +-
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  52 +++-
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |   2 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 204 +++++++++++++++
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     | 122 +++------
 24 files changed, 1088 insertions(+), 430 deletions(-)
