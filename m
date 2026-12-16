Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459992;
	b=HFXQvX1hnfw6HIWxPbAAxVld9P4PRglqUAqeevdLoHUMBDrw5q92QLThc3fTNc1tVQOk
	 48Izb6iZ2we4nDeeXXUMQAZ8P6FrFDoCE1hxIrmy9IhkQO/hSp5xpHjdLDG1u0v58xtFf
	 2e9EvhjIVtX90aUcKavtJIVeM90OymMDm4zSqxpoDb1Av+JjdTDiljRWsUxdBVArOB/4d
	 ZvwOev4QO1e98jfJsChXrwwg6TQfo0sIZRzS9vW3gRIHr+uJjLstAG8E6EQfH+8OKZr3l
	 ptu7OgEUIjIAcV6PqezoCP+krP7qt/PTzv2W5bnbQvFxTa2HWbw0xz5Db0FycZTTyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459992;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=S2glnwKG24+zJR4//hzRLFj7UIUhPn6IqJ+M8KXrIc0=;
	b=w8y3RO7W0+ymK4oD7b/IM0U+oyze3DtkWo3WEYK8Yj2qddEetIjxw4MmHxw5Mkg5h9M9
	 3q5KX3L57j9h/l/y80hp6Nnmx9MCB/pBizeWh1ldA+23DqV0VXyq8o5h64Zu/XKRm+4xC
	 OgOYggU1R98v1XKUUu1IfjeuDtk5fGcSseaYYHD3QTDVNWzf7AeaZivKhBA3x7Fq0lkZG
	 dzKNtjzq4i+kAeMPGCkjPfYV239BZBQTVE0Ujrw1BDLYgRJqcHRo4jUeh/9m4gJjT/Ed0
	 EAVYE32lTOooWkDPm30rT38UsR5tWFvHPdHtcymhv97LH0wrH9avmgJ599nEigPxjEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwK3kQYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7427F606A321
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 22:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwK3kQYc
Received: by smtp.kernel.org (Postfix)
	id 65A531F01566; Wed, 16 Dec 2026 22:26:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D361F00936;
	Wed, 16 Dec 2026 22:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459992;
	bh=S2glnwKG24+zJR4//hzRLFj7UIUhPn6IqJ+M8KXrIc0=;
	h=From:To:Cc:Subject:Date;
	b=UwK3kQYcmy7wc7jEQqwc6/K9RxIbSy53J0IKimJrA+2XqfWaWHvljAXJZ3jJaz55B
	 78ngy8efJ4H4bSHwZ4i/bl7h/0VCI/5waZFgAnpbAlePtgybMl0jkqEJo/0xIcdr9X
	 ROHQvij8ir2TxxeBIlc9jGTJE6F+x9/2uLI2AYWZycB1de4dRiOGCD10eqmOKZQJkY
	 G1eFR5hiMzo3QXguQL99iLrpsmHBbn9UpzcpIMKLTTGXIHdNGahFtFllUouTQ6LFQq
	 JsTq1P9PwW8h8pl19/mqOYDPKCvMhfv9ZDsPPglofxl1K9zDuD3XrnX0yvTEpNP9mK
	 NOjAtmHoFtrEA==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	David Heidelberg <david@ixit.cz>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	ShiTou Hong <redstone.dcity@gmail.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Jianping Li <jianping.li@oss.qualcomm.com>,
	Richard Acayan <mailingradian@gmail.com>,
	Aaron Kling <webgeek1234@gmail.com>,
	Birk Skyum <birk.skyum@pm.me>,
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Luca Weiss <luca.weiss@fairphone.com>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	Jie Gan <jie.gan@oss.qualcomm.com>,
	Karthik S <karthik.s@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Paul Sajna <sajattack@postmarketos.org>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Daniel Carter <yass27106@gmail.com>,
	Demeter Barna <me@fromdisposition.org>,
	Erikas Bitovtas <xerikasxx@gmail.com>,
	Fabricio Akio <fabricioakio@gmail.com>,
	Gianluca Boiano <morf3089@gmail.com>,
	Jason Pettit <jason.pettit@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Joonhoe Kim <26rote@gmail.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Robert Ijtsma <robertijtsma@gmail.com>,
	Val Packett <val@packett.cool>,
	Vladimir Bely <vlwwwwww@gmail.com>,
	Yijie Yang <yijie.yang@oss.qualcomm.com>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Ajit Singh <blfizzyy@gmail.com>,
	Alexander Koskovich <akoskovich@pm.me>,
	Andrew Gigena <mail@andrewgigena.dev>,
	Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
	Benjamin Kelenyi <benjamin@wendy.sh>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Christoph Rudorff <chris@rudorff.com>,
	Christopher Obbard <chris.obbard@oss.qualcomm.com>,
	Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>,
	Dipa Ramesh Mantre <dipa.mantre@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Erikas Bitovtas <erikas99876@gmail.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	"Ingo A . Kubbilun" <ingo.kubbilun@gmail.com>,
	Jasper Korten <jja2000@gmail.com>,
	Jesse Casco <jesse.casco@gmail.com>,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Kaipeng Zeng <kaipeng94@gmail.com>,
	Liviu Nicoara <lnicoara@thinkoid.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Luo Jie <jie.luo@oss.qualcomm.com>,
	Maxim Storetvedt <mstoretv@cern.ch>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>,
	Navya Malempati <navya.malempati@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Robert Marko <robimarko@gmail.com>,
	Stanislav Zaikin <zstaseg@gmail.com>,
	=?UTF-8?q?S=C3=A9rgio=20Ferreira?= <ferreira@se-rg.io>,
	Tobias Heider <tobias.heider@canonical.com>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
	Vishal Balasubramanian <vishal.bala.nps@gmail.com>,
	Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
	Vladimir Zapolskiy <vz@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
	Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)
Date: Wed, 16 Dec 2026 16:26:21 -0600
Message-ID: <20261216222623.1732154-1-andersson@kernel.org>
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
https://patchwork.kernel.org/project/linux-soc/patch/20261211035529.827339-1-andersson@kernel.org/
with new subject, after Patchwork marked the previous PR Superseded.

The following changes since commit dde0308a2f8867806a444df1fdd7e685b1c56d5b:

  arm64: dts: qcom: glymur: Add ASUS Ascent QN10 (2026-11-16 19:14:16 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-for-7.5-2-resend

for you to fetch changes up to 3992fe79694c1f69e85c1e23d2669824d0b2a9c5:

  arm64: dts: qcom: sc8180x: add ADSP APR audio services (2026-12-09 12:57:45 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 DeviceTree updates for v7.5 (RESEND)

Add device trees for the HP OmniBook Ultra 14-kg0xxx, Acer Swift Go Pro
AI (SFA14-11), ASUS Vivobook 16 X1607QA, Lenovo IdeaPad Slim 5x 14Q8X9
(LCD and OLED), Samsung Galaxy Book2 Go, Xiaomi 13 Ultra, Lenovo Legion
Y700 Gen4, and Vicharak Axon Pro.

Enable WCD9378 headset audio on the Glymur CRD, ASUS Zenbook A16, and
Mahua ThinkPad T14s, and add DisplayPort audio on the Glymur CRD,
Zenbook A16, Zenbook A14, HP OmniBook X14, and Surface Laptop 7. Describe
HDMI on the Mahua ThinkPad T14s, enable DisplayPort on the Mahua CRD and
Advantech SOM-DB5830, and fix USB-C DisplayPort routing on the Eliza MTP.
Describe the X1 ThinkPad T14s M.2 connectors and fix touchscreen power;
add Dell XPS 13 9345 thermal zones and a Medion SPRCHRGD 14 S1 backlight.

Add Kaanapali camera resources and an S5KJN5 overlay for its MTP, along
with UFS queue registers, display power domains, and trace resources.
Describe the Milos Adreno 810 and its GMU, add SM8350 GPU memory bandwidth
votes, and correct the SC8280XP GPU votes. Add a display card overlay for
the SM8350 HDK and enable the Retroid Pocket Nova and RP6 panels.

Expand Nord with audio, thermistor channels, and RPMh sleep statistics;
extend DMA addressing to the full DDR map and fix SPI DMA wiring. Enable
WCN7850 Wi-Fi and Bluetooth on the Maili MTP, Ethernet on the SA8255P Ride
GearVM, and the PCIe x8 slot on the Glymur QCB. Extend the SM8250 HDK with
PCIe, SD, HDMI and QCA6390 wireless, enable HDMI and DisplayPort audio on
RB3 Gen 2, and add a Waveshare touchscreen overlay for Arduino Monza.
Add Hamoa PCIe operating points and move PCIe and UART graph endpoints
to the board trees. Use the shared Glymur power grid on the OmniBook.

Enable audio on the SDM670 Google phones and SHIFT6mq, and describe the
SC8180X audio services, SLIMbus and DMA resources. Add front cameras and
flash LEDs to the Pixel 3 descriptions and the display panel to the Pixel
3 XL. Wire up VBUS boost on SDM670 Google and several SDM845 phones, and
correct the minimum battery voltage on Pixel 3 devices and SHIFT6mq to
avoid premature low-battery shutdown. Describe the Fairphone 4 regulator
supplies and add thermistors and a grip sensor to SM7125 Samsung devices.

Add an Agatti EL2 overlay and enable modem and compute DSP cooling on
Shikra. Fix RPM message RAM mappings for EL2, keep ADSP remote heaps
out of the kernel's normal memory map, and correct FastRPC descriptions.
Fix the Lemans Ethernet IOMMU stream masks, video clock inputs across
several SoCs, and swapped SM8650 camera PHY clocks. Add SD controller
resets and watchdog reset status on IPQ platforms, fix the IPQ9650 PCIe
clock rate, and describe the IPQ8074 networking PLL.

Document additional board compatibles, including the Galaxy Book4 Edge,
Galaxy Tab S7 FE LTE, ASUS Vivobook S16 S3607QA, and HP EliteBook 6 G1q.
Update the SM6115 display and CoreSight bindings, correct the SCM ADSP
VMID definition, and remove obsolete and undocumented aliases.

----------------------------------------------------------------
Aaron Kling (4):
      arm64: dts: qcom: qcs8550-retroidpocket-nova: Remove pwm backlight
      arm64: dts: qcom: qcs8550-retroidpocket-nova: Enable panel
      arm64: dts: qcom: qcs8550-retroidpocket-rp6: Remove pwm backlight
      arm64: dts: qcom: qcs8550-retroidpocket-rp6: Enable panel

Abel Vesa (1):
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe the HDMI port

Ajit Singh (1):
      arm64: dts: qcom: lemans: Add Vicharak Axon Pro

Alexander Koskovich (1):
      arm64: dts: qcom: milos: Add Adreno 810 GPU and GMU nodes

Andrew Gigena (1):
      arm64: dts: qcom: sm8150: use standalone ICE for UFS

Balaji Kalkonda (1):
      arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux for DP alt mode

Barnabás Czémán (3):
      arm64: dts: qcom: msm8917: change prng compatible
      arm64: dts: qcom: msm8937: change prng compatible
      arm64: dts: qcom: msm8953: change prng compatible

Bartosz Golaszewski (2):
      arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes
      arm64: dts: qcom: lemans-sa8255p: add ethernet nodes

Benjamin Kelenyi (1):
      arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Birk Skyum (4):
      arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs from MIC BIAS1
      arm64: dts: qcom: x1-hp-omnibook-x14: Add the DisplayPort audio links
      arm64: dts: qcom: x1-asus-zenbook-a14: Add the DisplayPort audio links
      arm64: dts: qcom: x1e80100-romulus: Add the DisplayPort audio links

Bjorn Andersson (2):
      Merge branch 'arm64-fixes-for-7.4' into arm64-for-7.5
      arm64: dts: qcom: sm8250-xiaomi-elish: Fix compatibles

Chen-Yu Tsai (1):
      arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers

Christoph Rudorff (1):
      arm64: dts: qcom: msm8916-samsung-j5: Add proximity sensor

Christopher Obbard (1):
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop serial stdout-path

Daniel Carter (2):
      dt-bindings: arm: qcom: document Asus Vivobook 16 X1607QA
      arm64: dts: qcom: add device tree for Asus Vivobook 16 X1607QA

David Heidelberg (15):
      arm64: dts: qcom: sdm845-google: Add dual front IMX355 cameras
      arm64: dts: qcom: sdm845-google: Enable PMI8998 camera flash LEDs
      arm64: dts: qcom: sdm845-shift-axolotl: Enable sound subsystem
      arm64: dts: qcom: sdm845-samsung-starqltechn: Update panel compatible
      arm64: dts: qcom: sdm845-google-crosshatch: Add display panel
      arm64: dts: qcom: pmi8998: Add node for PMIC VBUS booster
      arm64: dts: qcom: pm660: Add node for PMIC VBUS booster
      arm64: dts: qcom: sdm845-google: Enable vbus support
      arm64: dts: qcom: sdm845-oneplus: Enable vbus support
      arm64: dts: qcom: sdm845-shift-axolotl: Enable vbus support
      arm64: dts: qcom: sdm845-lg: Enable vbus support
      arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable vbus support
      arm64: dts: qcom: sdm670-google: Enable vbus support
      arm64: dts: qcom: sdm845-google: Fix battery minimum design voltage
      arm64: dts: qcom: sdm845-shift-axolotl: Fix battery minimum design voltage

Demeter Barna (2):
      arm64: dts: qcom: sm8350: Flatten USB controller nodes
      arm64: dts: qcom: sm8350: Vote the GPU memory bandwidth

Dhruvin Rajpura (1):
      arm64: dts: qcom: nord-ride-embedded: Add PMIC ADC thermistor channels

Dipa Ramesh Mantre (1):
      arm64: dts: qcom: shikra: Enable CDSP & Modem cooling

Ekansh Gupta (1):
      arm64: dts: qcom: glymur: Fix fastrpc compute-cb reg values for cdsp

Erikas Bitovtas (3):
      arm64: dts: qcom: sm7125-samsung: drop unused label
      arm64: dts: qcom: sm7125-samsung: add grip sensor
      arm64: dts: qcom: sm7125-samsung: add thermistors

Fabricio Akio (2):
      arm64: dts: qcom: pm660: Add the charger state change interrupt
      arm64: dts: qcom: pmi8998: Add the charger state change interrupt

Gianfranco Mariotti (1):
      arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard compatible

Gianluca Boiano (2):
      dt-bindings: firmware: qcom: scm: fix CP_ADSP_SHARED VMID value
      arm64: dts: qcom: sdm630: fix ADSP FastRPC heap assignment

Hangxiang Ma (4):
      arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: kaanapali: Add CCI controller nodes
      arm64: dts: qcom: kaanapali: Add camera MCLK pinctrl
      arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay

Hans de Goede (1):
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Fix touchscreen power on

Igor Opaniuk (4):
      arm64: dts: qcom: qrb2210-arduino-imola: name the QUP firmware
      arm64: dts: qcom: agatti: add an EL2 overlay
      arm64: dts: qcom: agatti: add the Embedded USB Debugger
      arm64: dts: qcom: qrb2210-arduino-imola: enable the EUD

Ingo A. Kubbilun (1):
      dt-bindings: arm: qcom: add ASUS Vivobook S16 S3607QA

Jason Pettit (2):
      arm64: dts: qcom: add HP OmniBook Ultra 14-kg0xxx
      arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use glymur-cob.dtsi

Jasper Korten (1):
      arm64: dts: qcom: Add Samsung Galaxy Book2 Go

Jens Glathe (2):
      dt-bindings: arm: qcom: Add Lenovo IdeaPad Slim 5 variants
      arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x 14Q8X9

Jesse Casco (1):
      arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the IR LED

Jianfeng Liu (1):
      dt-bindings: arm: qcom: Document Xiaomi elish panel variants

Jianping Li (5):
      arm64: dts: qcom: talos: Make the ADSP remote heap no-map
      arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map
      arm64: dts: qcom: glymur: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map
      arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map

Jie Gan (3):
      arm64: dts: qcom: kaanapali: enable ETR and CTCU devices
      arm64: dts: qcom: shikra: Mark cti_riscv device as failed
      dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid

Joonhoe Kim (2):
      arm64: dts: qcom: kaanapali: Describe the UFS MCQ registers
      arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed

Juerg Haefliger (1):
      dt-bindings: arm: qcom: Document HP EliteBook 6 G1q

Kaipeng Zeng (1):
      arm64: dts: qcom: Add support for Acer Swift Go Pro AI (SFA14-11)

Karthik S (3):
      arm64: dts: qcom: qcs6490-rb3gen2: kodiak: Enable secondary mi2s
      arm64: dts: qcom: qcs6490-rb3gen2: Add sound-dai-cells to lt9611
      arm64: dts: qcom: qcs6490-rb3gen2: kodiak: Enable DP audio

Kathiravan Thirumoorthy (7):
      arm64: dts: qcom: ipq9574: add support to get watchdog bootstatus from IMEM
      arm64: dts: qcom: ipq5332: add support to get watchdog bootstatus from IMEM
      arm64: dts: qcom: ipq9650: Set PCIe RCHNG clock to 100 MHz
      arm64: dts: qcom: ipq5332: add reset to SDHC
      arm64: dts: qcom: ipq5424: add reset to SDHC
      arm64: dts: qcom: ipq5210: add reset to SDHC
      arm64: dts: qcom: ipq9650: add reset to SDHC

Krzysztof Kozlowski (8):
      dt-bindings: arm: qcom: Fixup sorting of Eliza SoM entries
      arm64: dts: qcom: msm8937: Fix CPU4 thermal trip point type
      arm64: dts: qcom: sm8150: Fix missing wake-gpios in PCI
      arm64: dts: qcom: msm8916: Disable disconnected DSI
      arm64: dts: qcom: msm8996-oneplus: Disable disconnected DSI
      arm64: dts: qcom: msm8996pro-scorpio: Disable disconnected DSI
      arm64: dts: qcom: Remove undocumented, unapproved aliases
      arm64: dts: qcom: Remove deprecated hsuart aliases

Liviu Nicoara (1):
      arm64: dts: qcom: x1e80100-dell-xps13-9345: Add thermal zones

Lorenzo Bianconi (1):
      arm64: dts: qcom: qcs6490-rb3gen2: Enable TC9563 embedded GPIO controller

Luca Weiss (4):
      arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks
      arm64: dts: qcom: sm6350-lena: Use QCOM_ID_SM6350 from qcom,ids,h
      arm64: dts: qcom: sm7225-fairphone-fp4: Use QCOM_ID_SM7225 from qcom,ids,h
      arm64: dts: qcom: sm7225-fairphone-fp4: Add parent supply for regulators

Luo Jie (1):
      arm64: dts: qcom: ipq5210: Fix xo_board parent clock

Manivannan Sadhasivam (3):
      arm64: dts: qcom: hamoa: Move the PCIe and UART graph nodes to the board DTs
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe the PCIe M.2 Key M connector
      arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe PCIe M.2 1620 LGA connector

Maxim Storetvedt (1):
      dt-bindings: arm: Add Samsung Galaxy Book4 Edge

Michael McAllister (2):
      dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      arm64: dts: qcom: sm6115: Add missing MDSS AHB clock

Mohammad Rafi Shaik (2):
      arm64: dts: qcom: nord: Add gpr node
      arm64: dts: qcom: nord-ride-embedded: Add sound support

Nabige Aala (1):
      arm64: dts: qcom: mahua-crd: Enable DisplayPort

Navya Malempati (1):
      arm64: dts: qcom: nord: Add RPMh sleep stats

Neil Armstrong (1):
      arm64: dts: qcom: sm8650-valve-deckard: add more reboot modes

Paul Sajna (3):
      arm64: dts: qcom: sdm845-lg-judyln: Drop qcom,te-source property
      arm64: dts: qcom: sdm845-lg-judyln: Enable slpi
      arm64: dts: qcom: sdm845-lg-judyln: Set regulator-always-on for ibb

Qiang Yu (1):
      arm64: dts: qcom: glymur-qcb: Add PCIe3a support

Qianhui Xu (3):
      arm64: dts: qcom: sm8750: mark the ADSP fastrpc node as non-secure domain
      dt-bindings: arm: qcom: document the Lenovo Legion Y700 Gen4
      arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo Legion Y700 Gen4

Richard Acayan (5):
      arm64: dts: qcom: sdm670: add adsp
      arm64: dts: qcom: sdm670-google: enable adsp
      arm64: dts: qcom: pm660l: add analog audio codec
      arm64: dts: qcom: sdm670: add digital audio codec
      arm64: dts: qcom: sdm670-google: add sound card

Rob Herring (Arm) (2):
      arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil'
      arm64: dts: qcom: Add MSM8996 SAW3 syscon compatible

Robert Ijtsma (2):
      arm64: dts: qcom: sc8180x: add SLIMbus controller and BAM DMA nodes
      arm64: dts: qcom: sc8180x: add ADSP APR audio services

Robert Marko (1):
      arm64: dts: qcom: ipq8074: Add CMN PLL

Shawn Guo (7):
      arm64: dts: qcom: nord: Sort adreno_smmu_0 node by unit address
      arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
      arm64: dts: qcom: glymur: Add videocc sleep clock
      arm64: dts: qcom: sm8750: Fix videocc clock inputs
      arm64: dts: qcom: nord: Fix videocc clock inputs
      arm64: dts: qcom: nord-rrd: Add PMIC ADC thermistor channels
      arm64: dts: qcom: nord-embedded: Raise i2c18 pad drive strength

ShiTou Hong (6):
      arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
      arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
      arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
      arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
      arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
      arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs

Srinivas Kandagatla (6):
      arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
      arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
      arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
      arm64: dts: qcom: glymur-crd: add DisplayPort audio DAI links
      arm64: dts: qcom: glymur-asus-zenbook-a16: enable WCD9378 headset codec
      arm64: dts: qcom: glymur-asus-zenbook-a16: add DisplayPort audio DAI links

Stanislav Zaikin (1):
      arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific pmic-glink compatible

Sérgio Ferreira (1):
      arm64: dts: qcom: x1e80100-medion-sprchrgd-14-s1: Add PWM backlight

Tobias Heider (1):
      arm64: dts: qcom: x1-denali: Rename firmware to adsp/cdsp_dtbs.elf

Tyler Baker (1):
      arm64: dts: qcom: monaco: reserve firmware carve-outs

Val Packett (2):
      arm64: dts: qcom: hamoa: add operating points for pcie4/5/6a
      arm64: dts: qcom: sm7325: Remove duplicate motorola-dubai dts

Vinayak Katoch (1):
      arm64: dts: qcom: maili: Add memory-region for audio PD

Vishal Balasubramanian (1):
      dt-bindings: arm: qcom: Add Samsung Galaxy Tab S7 FE LTE

Vishnu Saini (1):
      arm64: dts: qcom: monaco-arduino-monza: Add Waveshare 8" DSI touch overlay

Vishnu Santhosh (3):
      arm64: dts: qcom: shikra: Mark RPM message RAM as no-memory-wc
      arm64: dts: qcom: agatti: Mark RPM message RAM as no-memory-wc
      arm64: dts: qcom: sm6375: Mark RPM message RAM as no-memory-wc

Vladimir Bely (2):
      arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
      arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1

Vladimir Zapolskiy (1):
      arm64: dts: qcom: sm8350-hdk: Add display card overlay

Xilin Wu (1):
      arm64: dts: qcom: sc8280xp: fix GPU peak bandwidth votes

Yepuri Siddu (1):
      arm64: dts: qcom: shikra: Add WCN clock to wcn3988-pmu node

Yijie Yang (2):
      arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN support
      arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth support

Yongxing Mou (1):
      arm64: dts: qcom: kaanapali: Add INT2 GDSC to Kaanapali DPU

Yuanjie Yang (1):
      arm64: dts: qcom: hamoa-advantech-som-db5830: Enable DisplayPort

Zhangfei Gao (1):
      arm64: dts: qcom: nord: widen SoC bus to 40 bits

Zhongyuan Zhang (2):
      dt-bindings: arm: qcom: Add Xiaomi 13 Ultra
      arm64: dts: qcom: Add Xiaomi 13 Ultra

Ziyue Zhang (1):
      arm64: dts: qcom: talos-evk-som: disable PCIe L1SS for QCA6698

 .../bindings/arm/qcom,coresight-tnoc.yaml          |    5 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |   57 +-
 .../bindings/display/msm/qcom,sm6115-mdss.yaml     |    5 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   32 +-
 arch/arm64/boot/dts/qcom/agatti-el2.dtso           |   25 +
 arch/arm64/boot/dts/qcom/agatti.dtsi               |   39 +-
 arch/arm64/boot/dts/qcom/apq8016-sbc.dts           |    9 +-
 .../boot/dts/qcom/apq8016-schneider-hmibsc.dts     |    9 +-
 arch/arm64/boot/dts/qcom/eliza-mtp.dts             |   36 +
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  |  152 +-
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           |  116 +-
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   |  787 +++++++++
 arch/arm64/boot/dts/qcom/glymur-qcb.dts            |   45 +
 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi           |   63 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  115 +-
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   |  121 ++
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         |   16 +-
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  223 ++-
 arch/arm64/boot/dts/qcom/ipq5210.dtsi              |    3 +-
 arch/arm64/boot/dts/qcom/ipq5332.dtsi              |   17 +
 arch/arm64/boot/dts/qcom/ipq5424.dtsi              |    1 +
 arch/arm64/boot/dts/qcom/ipq6018.dtsi              |   49 -
 arch/arm64/boot/dts/qcom/ipq8074.dtsi              |   27 +-
 arch/arm64/boot/dts/qcom/ipq9574.dtsi              |   16 +
 arch/arm64/boot/dts/qcom/ipq9650.dtsi              |   16 +
 .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |   81 +
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         |    7 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            | 1071 ++++++++++++-
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |    7 +-
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi        |   34 +
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi   |    1 -
 arch/arm64/boot/dts/qcom/lemans-sa8255p-ride.dts   |  199 +++
 .../boot/dts/qcom/lemans-vicharak-axon-pro.dts     |  517 ++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi               |    4 +-
 arch/arm64/boot/dts/qcom/mahua-crd.dts             |   16 +
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   |  170 +-
 arch/arm64/boot/dts/qcom/maili-mtp.dts             |  119 ++
 arch/arm64/boot/dts/qcom/maili.dtsi                |   12 +
 arch/arm64/boot/dts/qcom/milos.dtsi                |  165 ++
 ...naco-arduino-monza-waveshare-8-dsi-touch-a.dtso |   94 ++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  |    6 +-
 arch/arm64/boot/dts/qcom/monaco.dtsi               |   55 +
 arch/arm64/boot/dts/qcom/msm8916-mtp.dts           |    1 -
 .../boot/dts/qcom/msm8916-samsung-a3u-eur.dts      |   10 +
 arch/arm64/boot/dts/qcom/msm8916-samsung-gt510.dts |    6 +
 arch/arm64/boot/dts/qcom/msm8916-samsung-gt58.dts  |    6 +
 arch/arm64/boot/dts/qcom/msm8916-samsung-j5.dts    |   52 +
 .../boot/dts/qcom/msm8916-samsung-serranove.dts    |    6 +
 arch/arm64/boot/dts/qcom/msm8916.dtsi              |    7 +
 arch/arm64/boot/dts/qcom/msm8917.dtsi              |    2 +-
 arch/arm64/boot/dts/qcom/msm8937.dtsi              |    6 +-
 arch/arm64/boot/dts/qcom/msm8953.dtsi              |    2 +-
 .../boot/dts/qcom/msm8996-oneplus-common.dtsi      |    2 -
 arch/arm64/boot/dts/qcom/msm8996.dtsi              |    2 +-
 .../boot/dts/qcom/msm8996pro-xiaomi-scorpio.dts    |    8 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |   35 +-
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  250 +++
 arch/arm64/boot/dts/qcom/nord-rrd.dts              |   84 +
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  215 ++-
 arch/arm64/boot/dts/qcom/pm660.dtsi                |   16 +-
 arch/arm64/boot/dts/qcom/pm660l.dtsi               |   37 +
 arch/arm64/boot/dts/qcom/pmau0102-nord.dtsi        |    8 +
 arch/arm64/boot/dts/qcom/pmi8998.dtsi              |   13 +-
 arch/arm64/boot/dts/qcom/pmk8550.dtsi              |    2 +-
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |   16 +-
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts       |   94 +-
 .../boot/dts/qcom/qcs8550-retroidpocket-nova.dts   |   49 +-
 .../boot/dts/qcom/qcs8550-retroidpocket-rp6.dts    |   51 +-
 arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts |    7 +-
 arch/arm64/boot/dts/qcom/qrb2210-rb1.dts           |    2 -
 arch/arm64/boot/dts/qcom/qrb5165-rb5.dts           |    1 -
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   |    1 -
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts |    2 +-
 arch/arm64/boot/dts/qcom/sc7180-idp.dts            |    1 -
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       |    1 -
 .../dts/qcom/sc7280-samsung-galaxy-book2-go.dts    |  644 ++++++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              |   87 +
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi             |   16 +-
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |    3 +-
 arch/arm64/boot/dts/qcom/sdm670-google-common.dtsi |  146 ++
 arch/arm64/boot/dts/qcom/sdm670.dtsi               |  198 +++
 .../arm64/boot/dts/qcom/sdm845-google-blueline.dts |    2 +-
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi |  206 ++-
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     |   62 +-
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi     |    7 +
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts      |    8 +-
 .../arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi |    7 +
 .../boot/dts/qcom/sdm845-samsung-starqltechn.dts   |    4 +-
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts  |  209 ++-
 .../dts/qcom/sdm845-xiaomi-beryllium-common.dtsi   |    7 +
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi       |    2 +
 arch/arm64/boot/dts/qcom/shikra-iqs-som.dtsi       |    2 +
 arch/arm64/boot/dts/qcom/shikra.dtsi               |   74 +-
 arch/arm64/boot/dts/qcom/sm6115.dtsi               |    3 +-
 .../dts/qcom/sm6350-sony-xperia-lena-pdx213.dts    |    3 +-
 arch/arm64/boot/dts/qcom/sm6375.dtsi               |    3 +
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  172 +-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  |   49 +-
 arch/arm64/boot/dts/qcom/sm7325-motorola-dubai.dts | 1453 -----------------
 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts  |    2 +-
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |   28 +-
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts            |  460 +++++-
 .../boot/dts/qcom/sm8250-xiaomi-elish-boe.dts      |    2 +-
 .../boot/dts/qcom/sm8250-xiaomi-elish-csot.dts     |    2 +-
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |    2 +-
 .../boot/dts/qcom/sm8350-hdk-display-card.dtso     |  157 ++
 arch/arm64/boot/dts/qcom/sm8350-hdk.dts            |   12 +-
 .../dts/qcom/sm8350-microsoft-surface-duo2.dts     |    6 +-
 arch/arm64/boot/dts/qcom/sm8350-mtp.dts            |    6 +-
 .../boot/dts/qcom/sm8350-sony-xperia-sagami.dtsi   |    6 +-
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  112 +-
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts  |  816 ++++++++++
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |    7 +
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |   10 +-
 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts   |  129 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |    6 +-
 arch/arm64/boot/dts/qcom/talos-evk-som.dtsi        |    3 +
 arch/arm64/boot/dts/qcom/talos.dtsi                |    2 +-
 arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi  |   48 +
 arch/arm64/boot/dts/qcom/x1-hp-omnibook-x14.dtsi   |   40 +-
 arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  |    4 +-
 .../arm64/boot/dts/qcom/x1e78100-acer-sfa14-11.dts | 1565 ++++++++++++++++++
 .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    |  124 +-
 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     |  169 ++
 .../dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts    |   29 +
 .../boot/dts/qcom/x1e80100-microsoft-romulus.dtsi  |   32 +
 .../dts/qcom/x1p42100-asus-vivobook-16-x1607qa.dts |  232 +++
 .../qcom/x1p42100-lenovo-ideapad-slim5x-lcd.dts    |   30 +
 .../qcom/x1p42100-lenovo-ideapad-slim5x-oled.dts   |   19 +
 .../dts/qcom/x1p42100-lenovo-ideapad-slim5x.dtsi   | 1684 ++++++++++++++++++++
 include/dt-bindings/firmware/qcom,scm.h            |    2 +-
 131 files changed, 12723 insertions(+), 1927 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/agatti-el2.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
 create mode 100644 arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
 create mode 100644 arch/arm64/boot/dts/qcom/monaco-arduino-monza-waveshare-8-dsi-touch-a.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/sc7280-samsung-galaxy-book2-go.dts
 delete mode 100644 arch/arm64/boot/dts/qcom/sm7325-motorola-dubai.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm8350-hdk-display-card.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm8750-lenovo-elden.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1e78100-acer-sfa14-11.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-asus-vivobook-16-x1607qa.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-slim5x-lcd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-slim5x-oled.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-slim5x.dtsi
