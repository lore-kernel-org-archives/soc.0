Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961096;
	b=vftZXTQ9gIqlcnwrW0cwHtnWJICVqw1MbyaG81rJ8n9SCpdvJ2lH61A41UimgQ2sPsfN
	 /2IlyMyHWpp17rjD6Giqb20WI0LnOp3l1jFaveeSpieCqlRLalJbqdtTVqmjPi+TYGATX
	 u5a1ZyTpWzFmvcnQZuum1urfepU8EwtCIq/X9UINEb8PcwsyeTXSPZU4k2lCexNPm9uDP
	 93jek4TXCLhnaSNR6hbPt3wKYHgzOglc6q1OY3iaOZvNkrEilOj0ZL7HX2TuASF3F+9Ww
	 jf5cvR/eHnIIj7KmsfrZMuBkgKNHjrss3cjr5fvelgmMtfRTmpHO2HVg6H3GtEfl1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961096;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oTxnsp3V3Qb0gxwS7TvnvRthFhOi1R1dN181q0WyyeY=;
	b=hhLshDsIaw0xX4MzyGZrkvYeJx8Ei2FsV7BwkDgOrdO4DeSjEyxTnZbM23TsLHyrY4SE
	 qM3TDzvUvl2AAr4qyVV3w1zcw3liah2JbaifJZmGqHq08OtrB4lR/cdw4BYpX0K8MnDSo
	 wbct87FfpErczFhkCbwBGYTBfmJQEjxDxbceFfsijrrYKRT/z8yaXRxpnYm8Mvu633Ywj
	 0uyIBUNNDK96knnKKOaxblpTEN7lJFK91W5Zvs9iK+GJFT+JZ6nSIQ2JBN5IVsxKwKyH+
	 HfWls3uYduWI1xRakbDxRZaEY5kPpJiTsjF6OmCZCwfdjWjbD/pes5aytQ0PDXJ4zig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GN/Ogv+m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AFC606A325
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 03:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GN/Ogv+m
Received: by smtp.kernel.org (Postfix)
	id DA1D01F00A04; Fri, 11 Dec 2026 03:51:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215151F0092B;
	Fri, 11 Dec 2026 03:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961095;
	bh=oTxnsp3V3Qb0gxwS7TvnvRthFhOi1R1dN181q0WyyeY=;
	h=From:To:Cc:Subject:Date;
	b=GN/Ogv+mktAGoWc4C315IyBTsB8JWOgPMY+4sxTaZfEucWAZXi+kTS8TRYMkjhUdt
	 v6pPr6hPbDBbUsP8Y7Q6/z27hdzoaiDNxX1C9jy9L8LKX6NTOta4KS8tpQo3Nd9MwN
	 8ROG3OEkNlGXaKCNX2bZ31HzJkcXeeoxATH96CMRELJvXOJPlHpx2I9jSUSQ2ZUbri
	 /6lkFYIAW5nyTyaTprTJ9R3wP258NEjlmHwpuN2h+UWVuX0BYRMLwYGOOfaaIYx9md
	 xoXWVBxVB9BzoJXgHLtVZ3WM+yaJ8jMYY3fqwFjEKsSSHhqNuXhtC3qgBDopTFc/5e
	 5SnEwKX/iDQ4Q==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Birk Skyum <birk.skyum@pm.me>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Aditya Choudhury <mail@inferno0230.in>,
	Asdlerto Korry <korryasdlerto@gmail.com>,
	Elkin Cruz <elkin@google.com>,
	Elson Serrao <elson.serrao@oss.qualcomm.com>,
	Fabricio Akio <fabricioakio@gmail.com>,
	Haoxiang Li <haoxiang_li2024@163.com>,
	"Ingo A . Kubbilun" <ingo.kubbilun@gmail.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
	Kusuma Harish Etamsetti <kusuma.etamsetti@oss.qualcomm.com>,
	Maxim Storetvedt <mstoretv@cern.ch>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Navya Malempati <navya.malempati@oss.qualcomm.com>,
	Oleg Keri <okerixx@gmail.com>,
	Oleksandr Suvorov <cryosay@gmail.com>,
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
	Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
	Pushpendra Singh <pushpendra.singh@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Sasha Levin <sashal@kernel.org>,
	Shirong Zhao <shxzhaosr@163.com>,
	Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
	Weibin Liu <liuwb@xiaopeng.com>,
	Yige Jiang <yigejiang86@gmail.com>
Subject: [GIT PULL] More Qualcomm driver updates for v7.5
Date: Thu, 10 Dec 2026 21:51:29 -0600
Message-ID: <20261211035131.826762-1-andersson@kernel.org>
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
Content-Transfer-Encoding: 8bit


The following changes since commit 5389b53f69b93a8c642c81ee08ad6654a6ed10a2:

  firmware: qcom: Allow QSEECOM on ASUS Ascent QN10 (2026-11-16 19:46:05 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-for-7.5-2

for you to fetch changes up to 584226828529dcf48627161c0f89d170fbb33c37:

  soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper (2026-12-09 12:48:52 -0600)

----------------------------------------------------------------
More Qualcomm driver updates for v7.5

Add protection domain mappings for Maili, Kalambo and Nord, expose
Nord's NSP sleep statistics, and add the QAM8787P (Seca) SoC ID and
missing PMIC IDs. Recognize the Qualcomm hypervisor UID so the Gunyah
watchdog can probe on the Halliday-based Samsung Galaxy XR.

Enable EFI variable access through QSEECOM on the Lenovo IdeaPad
Slim 5x 14Q8X9 (LCD and OLED), Samsung Galaxy Book4 Edge, ASUS
Vivobook S16 S3607QA and HP EliteBook 6 G1q. Fix bounds checks in
EFI variable enumeration.

Register a CPU context buffer for IPQ crash dumps when download mode
is enabled at boot. Route Iris and Venus video memory protection
through PAS so they can also load firmware with the OP-TEE backend.
Build the TrustZone memory allocator into SCM to break the module
dependency cycle, release shared-memory bridges when adding memory
to the pool fails, and simplify SCM clock, bandwidth and memory cleanup.

Support GENI minicores without program RAM, bringing up the Bluetooth
UART and SPI engine on the Arduino UNO Q. Leave GENI resource
management to protocol drivers and suppress expected missing-firmware
warnings during deferred probe. Temporarily disable Thunderbolt and
USB4 negotiation on platforms with versioned PMIC GLINK altmode
control so devices fall back to USB 3 or DisplayPort, and fix the
altmode driver's firmware-node diagnostic.

Restart SMP2P negotiation after hibernation and avoid spurious edge
interrupts when the remote has not restarted. Accept payload-free
APR and GPR packets, stop PDR lookups on empty pages, preserve PBS
trigger errors, check command database bounds, and handle empty RPM
error replies safely.

Correct SM8750 LLCC settings, fix deferred IRQ lookup handling, and
unregister the LLCC EDAC child on unbind. Fix AOSS cooling device
bounds and teardown and correct its sleep override command. Restore
UBWC swizzling on Milos and UBWC 7.0 HBB16 configurations, and let
the interconnect bandwidth monitor lower bus votes sooner.

Describe Halliday SCM and the Lenovo Yoga Slim 7x Gen 11 embedded
controller. Extend the Embedded USB Debugger binding for QCM2290 and
per-path UTMI routing, including dual-path SM8350. Move newer SoC
IDs with no in-tree DeviceTree users out of the binding header.

----------------------------------------------------------------
Aditya Choudhury (1):
      soc: qcom: ubwc: Don't use swizzle-enable values as flags for Milos

Anup Vishwakarma (2):
      soc: qcom: aoss: fix cooling device use-after-free on teardown
      soc: qcom: aoss: bound the cooling devices to the binding

Asdlerto Korry (1):
      soc: qcom: pmic_glink_altmode: Fix printing of a fwnode with %pOFn

Bartosz Golaszewski (5):
      firmware: qcom: tzmem: guard against IS_ERR() in the cleanup handler
      firmware: qcom: scm: use __free(qcom_tzmem) to simplify cleanup
      firmware: qcom: scm: introduce qcom_scm_clk class for clock management
      firmware: qcom: scm: introduce qcom_scm_bw class for bandwidth management
      soc: qcom: socinfo: add the SoC ID for QAM8787P

Birk Skyum (2):
      soc: qcom: aoss: Fix the prevent_aoss_sleep message
      soc: qcom: smp2p: Start over after a restore from hibernation

Elkin Cruz (1):
      soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure

Elson Serrao (1):
      dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing

Fabricio Akio (1):
      soc: qcom: smp2p: Reset the last values only when the remote restarted

Haoxiang Li (1):
      firmware: qcom: tzmem: Clean up SHM bridge on pool add failure

Igor Opaniuk (2):
      dt-bindings: soc: qcom: eud: add the QCM2290 EUD
      soc: qcom: geni-se: skip the program RAM on minicore engines

Ingo A. Kubbilun (1):
      firmware: qcom: scm: allow QSEECOM on ASUS Vivobook S16 S3607QA

Jens Glathe (1):
      firmware: qcom: scm: Allow QSEECOM on Lenovo IdeaPad 5 models

Juerg Haefliger (1):
      firmware: qcom: scm: Allow QSEECOM for HP EliteBook 6 G1q

Kathiravan Thirumoorthy (1):
      firmware: qcom: scm: Register CPU context save buffer on IPQ SoCs

Konrad Dybcio (4):
      soc: qcom: socinfo: Add missing PMIC identifiers
      soc: qcom: llcc-qcom: Fix SM8750 settings
      soc: qcom: ubwc: Don't use swizzle-enable values as flags for UBWC7
      soc: qcom: pmic_glink_altmode: Disable TBT/USB4 negotiation for now

Krzysztof Kozlowski (2):
      soc: qcom: socinfo: Copy new SoC IDs from bindings
      dt-bindings: qcom: qcom,ids: Remove unneeded ID constants

Kusuma Harish Etamsetti (1):
      soc: qcom: pbs: Preserve trigger errors during cleanup

Maxim Storetvedt (1):
      firmware: qcom: scm: Allow QSEECOM on the Samsung Galaxy Book4 Edge

Mohammad Rafi Shaik (1):
      soc: qcom: pd-mapper: Add support for Nord

Navya Malempati (1):
      soc: qcom: qcom_stats: Add support for NSP subsystem stats

Oleg Keri (1):
      dt-bindings: embedded-controller: add Lenovo Yoga Slim 7x Gen 11 EC

Oleksandr Suvorov (1):
      soc: qcom: cmd-db: bound database walks to the mapped region

Pankaj Patil (1):
      soc: qcom: pd-mapper: Add entry for Kalambo in pdm domains

Prasad Kumpatla (1):
      soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper

Pushpendra Singh (1):
      soc: qcom: icc-bwmon: Reduce zone1 threshold count to 3

Riccardo Mereu (1):
      soc: qcom: apr: accept packets without payload

Sasha Levin (1):
      firmware: qcom: Build the TrustZone memory allocator into qcom-scm

Shirong Zhao (1):
      soc: qcom: pdr: stop on an empty domain page

Sneh Mankad (1):
      soc: qcom: smd-rpm: Avoid out-of-bounds write on empty error message

Stanislav Aleksandrov (2):
      dt-bindings: firmware: qcom,scm: Document Halliday SCM
      firmware: qcom: scm: Detect Gunyah by Qualcomm's hypervisor UID too

Sumit Garg (3):
      firmware: qcom: pas: Add optional video memory protection op
      media: qcom: Use PAS API for video memory protection
      firmware: qcom: scm: Drop export of qcom_scm_mem_protect_video_var()

Viken Dadhaniya (2):
      soc: qcom: geni-se: Leave resource management to protocol drivers
      soc: qcom: geni-se: Silence firmware load warnings during probe

Weibin Liu (1):
      firmware: qcom: uefisecapp: Fix GetNextVariableName overflow

Yige Jiang (1):
      soc: qcom: llcc-qcom: Unregister the EDAC device on unbind

 .../lenovo,yoga-slim7x-gen11-ec.yaml               |  56 ++++
 .../devicetree/bindings/firmware/qcom,scm.yaml     |   2 +
 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     | 163 ++++++++++-
 MAINTAINERS                                        |   8 +
 drivers/clk/qcom/apss-ipq6018.c                    |   2 +-
 drivers/cpufreq/qcom-cpufreq-nvmem.c               |   1 +
 drivers/firmware/qcom/Kconfig                      |   8 +-
 drivers/firmware/qcom/Makefile                     |   3 +-
 drivers/firmware/qcom/qcom_pas.c                   |  27 ++
 drivers/firmware/qcom/qcom_pas.h                   |   5 +
 drivers/firmware/qcom/qcom_qseecom_uefisecapp.c    |   6 +-
 drivers/firmware/qcom/qcom_scm.c                   | 322 ++++++++++++---------
 drivers/firmware/qcom/qcom_scm.h                   |   3 +
 drivers/firmware/qcom/qcom_tzmem.c                 |   3 +-
 drivers/media/platform/qcom/iris/Kconfig           |   1 -
 drivers/media/platform/qcom/iris/iris_firmware.c   |   5 +-
 drivers/media/platform/qcom/venus/Kconfig          |   1 -
 drivers/media/platform/qcom/venus/firmware.c       |   3 +-
 drivers/soc/qcom/apr.c                             |   4 +-
 drivers/soc/qcom/cmd-db.c                          |  67 ++++-
 drivers/soc/qcom/icc-bwmon.c                       |   4 +-
 drivers/soc/qcom/llcc-qcom.c                       |  42 ++-
 drivers/soc/qcom/pdr_interface.c                   |   7 +
 drivers/soc/qcom/pmic_glink_altmode.c              |  17 +-
 drivers/soc/qcom/qcom-geni-se.c                    |  82 ++++--
 drivers/soc/qcom/qcom-pbs.c                        |   7 +-
 drivers/soc/qcom/qcom_aoss.c                       |  54 ++--
 drivers/soc/qcom/qcom_pd_mapper.c                  |  24 ++
 drivers/soc/qcom/qcom_stats.c                      |   5 +-
 drivers/soc/qcom/smd-rpm.c                         |   5 +
 drivers/soc/qcom/smp2p.c                           |  64 +++-
 drivers/soc/qcom/socinfo.c                         |  25 ++
 drivers/soc/qcom/ubwc_config.c                     |   4 -
 include/dt-bindings/arm/qcom,ids.h                 |  91 +-----
 include/linux/firmware/qcom/qcom_pas.h             |   2 +
 include/linux/firmware/qcom/qcom_scm.h             |   2 -
 include/linux/firmware/qcom/qcom_tzmem.h           |   2 +-
 include/linux/soc/qcom/geni-se.h                   |   6 +
 include/linux/soc/qcom/socinfo.h                   |  93 ++++++
 39 files changed, 882 insertions(+), 344 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/lenovo,yoga-slim7x-gen11-ec.yaml
