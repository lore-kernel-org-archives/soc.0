Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959138;
	b=PGCL5+pRytupXw55O2CQ0rdu8ZmClVj8OVfXDY9s0qb1BeQZM07NAS4HSNo8+Ef+BrGo
	 R3b/vupt91ug1XPV25RvMlxcr3RHuHZIooGH8JtYd/Pk0Srx6Q9nQ89NToYAXGUXhhsRC
	 JDZzFzcLpzQhnC9RekfcBl+IZqkKu1ZspYgBTN3+WgrSciYVmaJio6gtehRD2N2P9lqHg
	 iztgswqNcSEZlOH3ACiZ0rXsGLfhXQgCDDEL1EvEuukRvOfHwPmG0bk4f0Rl21Rq+gWf6
	 Thz6GJA+YTz1MhndoJYIvd0VqSjHvaEQoJJeZxwbSjVLbxQdR9LCgqmgaGtr/sbXCRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959138;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=Sc0XRFljENMTknHW6PBusZnj4QmlXdUN3N1SNmBTGlc=;
	b=NM+rkqat6G2MOUjGdw42fhmO74R2BgbOLe45uzZdcdY1rQ7LsaG4crSBA+S5peyTRFAQ
	 2PTvYhXACdhgBQ6oixx9idlinDvdWnZeIAL14qvg5GdQ4vI/P+Jax8vxp+j8vap3a2fvs
	 LsE2LwkgcWej65a7QJfJx9yNIAub3viUUw7Rjqc8LeiWBvgq7Bg8lzpd+bTQkOcO79aD8
	 qlpyyILRhML3aFoFMfpHZO/DXe4yBAYJB35M187GFcXfyaavrR07HbQVuY1rVjTsw5gvP
	 yi4wrqBpLMQ9JXboft7tzufJERc45KqpxEbyqfP8NX4uqlhkaCAWBe+9lhstEg6QKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=G6X8ZYVa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XEg8WAt9;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E00606A31A
	for <soc@lists.linux.dev>; Tue, 22 Dec 2026 17:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=G6X8ZYVa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XEg8WAt9
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 8D7CB1D00172
	for <soc@lists.linux.dev>; Tue, 22 Dec 2026 12:05:37 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 12:05:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797959135;
	 x=1798045535; bh=Sc0XRFljENMTknHW6PBusZnj4QmlXdUN3N1SNmBTGlc=; b=
	G6X8ZYVaiiwitTcIhDKm4iAHoHeT6M3HwOwLWpoIwRrULgyV+4qjJWWxO1++bADm
	6rSWGuYQSfahQH5PqZ8odqXwHJA4rSgZIkCRY2LwaO4Cmu+J11rQn4UMx9qOdlOX
	cZSwKco1c7cfsqaejbo14qSy4m/pATCJashh8+Z6RHXX+3ttm6S1L/qFO5KN/Kqf
	zIGHq9tbgS46t8QXj5of2rCIrHJGTeQVnNMR+j5BxDUqzQ6D3w0uIzpLO/R1QoXx
	ilqCdxNTq7zGl5Am8hO+dmafQg0/4qmtVGIFZCjg+RcJdCAGv0y2lEuDG8A/nzyX
	+A5SMQ3VNi0PKdxDPTzYJQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797959135; x=
	1798045535; bh=Sc0XRFljENMTknHW6PBusZnj4QmlXdUN3N1SNmBTGlc=; b=X
	Eg8WAt9RkwzRLxFzQVkojwzd5YpF4N+8ZA4XkMYghoDEhE0nG4aOulwmes7gSJx4
	1baT76e9UdaZ/aI4Q8TEV9iL67u9UVnHGOdIX+ymaeTkqsD2YQZCfh668QyOnYxs
	9a1p9FQsap0kTIMtudhc2ZgnqDs0RLGdr3nPMf4ziP6FKwgeWlxbjNXk+tH8YwEJ
	jiD5s5DXXt+0Tm2Eo9EjuCaQ+lsTLeVRjpAadZd49ApIHPxPHQ7GuLtbZ5yrMkqH
	rwsfUTOUis9D2eqUkfHGjyzmCanonOV5g+Q58l5lt7D55dBCA8jhu+GD0Mg+Ux3J
	anDxWEpM/0mrl7rTX7VFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797959135; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PHNvY0BsaXN0cy5saW51eC5kZXY+;
	s=fm3:rsa-sha256:COq1NgqErt5TZFp3ihBMYLB5AkJvIsEsYog39fs90ZFMxZV
	I3wZ873DF46wo/BERSTmkwarmqyE6v8goCpzLbh3QYW9DdiP7zyU2D8ssLFWKet0
	hzNYqgHJ7s8kpdVfuBT2q9eNBpLh3BAkm/bmNCDaWYPuWJTfbGi/ldx0xGR4GuS4
	rNE+mW+iYyn35B1NeQaK+kQM8N0VCPwyeBrU05iJdnFWWpdSWexWAj7yZciVALwR
	3GA6VPSdJkECFkl+0YpMCWzGVeQW0ah6RpXQ0C9k5TmyDWRwyGHWn9j4IE/AkKqh
	wHaZhANi4g0pbTpW2IsTzlvBty7jeKt+LJ5DB/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hAiuN2T/sEOhEUWqqfaEtIFobjc3rPtZLtXJxGf8pmc=:oaY/D7jdgHNNjRsNk4VWGN6+HsGx/ghRjjWMBTZmGKI=;
X-ME-Sender: <xms:3K0qa_iq4fMpFxxAfd8lWar9xlRJS82OvNqZlJ2DytJwkrbKvXDkLw>
    <xme:3K0qa21v3x4gc1LyiTZKbuBuC809DFKHpKrTzxk36bmRzndfn081o0VK3dia3oeta
    pnnApPvynNwttBk1HbfNSqC7Y_lAmgcRYA0q_b4xuE6ejEnsb80O4s>
X-ME-Proxy-Cause: dmFkZTF/ZDswK4DszUsS66gPNI7JpPaevKmBYYx6ipH/yZS+ZTcve1df0Kqeg7nVoPDfll
    GA9RctkjrH2XqIp8dvruByi4gMeTKH2DA6t2SzrOLza4v2ob35lKJJ/dXnU8DK9x0BjqIj
    FNbFSHNTJOXKHopYRx3qfwk0ozdAS0mpuHfNkif3NW7Qaj2rHP4x23Bb0op3WBP8eZVLsL
    8W19mUs+kgyChcNSc/Ye65IHzkH4VEDb7BT7FX1op6cZJhnL9KLZJOash6jlsjlBEc8WLP
    3VOls5JOqrnihuC17+wODPtDVe4NMMCumJRHYauWDxsRAgYyq7JIoIWQvfDalLdOyT4fq9
    2NIQ+TjqHLmf8meqYiz06VtZdnC5Aju/bfYFO8sViKY1K1QxaykiejcJ/sYg8+oLHICDD/
    knM2msJRuQ6Oa5hWSIie0LxoHyUQ/Sdn/voqv9iz34qiat9RnsBhTSShxfqUBzBAxpAPSx
    2GuCWduMljB/XK62WxCz/sV85lCs+RPW4UJS18ngA6/ITV/qAm+5ZR8H/m0COBC3BV76VS
    QUKtEzDjKzu6SImlw+shcn9fuZ4eX6hUwSBVQ6sJ+ia57LR3yWZkRI5VUADPm5GU8fh3Zm
    22ES2j6CGNl9ie6nHbwOnqU7e/RwmLysYdz165pZCgkv3TGgmSH/Ii8BykxQ
X-ME-Proxy: <xmx:3a0qa5Oh8nwXjrwDuuP0WKpi82ZIt_GYYWIHvObwIvQP_eIZF8Z2jQ>
    <xmx:3q0qay3EKbls5ucGETgwNQAo1qs82acZfA7xhSjrHqP3CUhczer-9A>
    <xmx:3q0qawmIl9_Ze9xAkWA-hH7DuMJgeJRVY5-mcMCpnXtOGxbiR-mQTg>
    <xmx:3q0qaxUsqhPmuvIDdQffZUAMptGP74uHmxVelGzLuGAecafboodReg>
    <xmx:360qa8HAlkxI9diYSELNeW0FUZGqfmlmFCLOiGwbLIT6MVnBfROqbHXQ>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8976732A009C; Tue, 22 Dec 2026 12:05:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:05:02 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <d03eccff-966d-48d4-b19b-4d3b4d0f66f0@app.fastmail.com>
In-Reply-To: <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com>
 <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
 <f77ac266-08c1-463a-be3e-654bcde93e5a@app.fastmail.com>
 <9d9b755a-1db6-4f65-a62d-0dc9b505b067@app.fastmail.com>
Subject: [GIT PULL 5/5] soc: defconfig updates for 7.5
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-defconfig-7.5

for you to fetch changes up to e6553fd396a28330a017a6a961c596321b7d46b4:

  Merge tag 'qcom-arm64-defconfig-for-7.5-3' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig (2026-12-16 22:12:03 +0100)

----------------------------------------------------------------
soc: defconfig updates for 7.5

As usual, several newly added drivers are enabled in the arm, arm64
and riscv defconfig files.

The u8500 SoC specific defconfig gets a major rework to get it in
sync with Nura (formerly PostmarketOS), which is what the remaining
users are likely running.

----------------------------------------------------------------
Antonio Borneo (1):
      ARM: multi_v7_defconfig: Enable ARM_SMC_WATCHDOG

Arnd Bergmann (8):
      Merge tag 'soc-v7.5-teo-arm64-cpuidle' of git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator into soc/defconfig
      Merge tag 'soc-v7.5-teo-arm-cpuidle' of git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator into soc/defconfig
      Merge tag 'u8500-defconfig-v7.5-soc' of git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-nomadik into soc/defconfig
      Merge tag 'tegra-for-7.5-arm64-defconfig' of git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux into soc/defconfig
      Merge tag 'ti-k3-config-for-v7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux into soc/defconfig
      Merge tag 'riscv-config-for-v7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux into soc/defconfig
      Merge tag 'arm-soc/for-7.5/defconfig' of https://github.com/Broadcom/stblinux into soc/defconfig
      Merge tag 'qcom-arm64-defconfig-for-7.5-3' of https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig

Arpit Saini (1):
      arm64: defconfig: Enable ILI7807S DSI panel driver

Artem Novak (1):
      ARM: bcm2835: make RPCSEC_GSS_KRB5 modular

Bartosz Golaszewski (1):
      arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p

David Heidelberg (3):
      arm64: defconfig: Enable Maxim MAX1720x fuel gauge
      arm64: defconfig: Move bq27xxx into a module
      arm64: defconfig: Add modules for Qualcomm charger and RRADC

Geert Uytterhoeven (1):
      ARM: shmobile: defconfig: Refresh for v7.4-rc1

Krzysztof Kozlowski (4):
      ARM: defconfig: qcom: Drop Qualcomm SoC drivers with defaults
      ARM/arm64: defconfig: Drop redundant Qualcomm interconnect entries
      Merge tag 'renesas-arm-defconfig-for-v7.5-tag1' of https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel into soc/defconfig
      Merge tag 'qcom-arm64-defconfig-for-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/qcom/linux into soc/defconfig

Lad Prabhakar (1):
      arm64: defconfig: Enable Renesas RZ/N1 RTC driver

Linus Walleij (16):
      ARM: configs: multi_v5/7: Enable the TEO cpuidle governor
      arm64: defconfig: Enable the TEO cpuidle governor
      ARM: configs: Refresh U8500 defconfig
      ARM: configs: u8500: Update scheduling and accounting
      ARM: configs: u8500: Enable control groups and namespaces
      ARM: configs: u8500: Update boot and memory configuration
      ARM: configs: u8500: Enable storage support
      ARM: configs: u8500: Enable IP routing and filtering
      ARM: configs: u8500: Build peripheral drivers as modules
      ARM: configs: u8500: Enable I2C mux support
      ARM: configs: u8500: Update media support
      ARM: configs: u8500: Disable unused drivers
      ARM: configs: u8500: Build IIO sensors as modules
      ARM: configs: u8500: Enable security features
      ARM: configs: u8500: Update debug and CoreSight support
      ARM: configs: u8500: Enable audio graph card2

Luca Weiss (1):
      arm64: defconfig: Enable Novatek NT37705 panel

Marouene Boubakri (1):
      riscv: defconfig: enable OpenHW Group CVA6 APU support

Mikko Perttunen (1):
      arm64: defconfig: Enable DWMAC_DWC_QOS_ETH as module

Mohammad Rafi Shaik (2):
      arm64: defconfig: Enable Qualcomm PM4125 and WSA885X drivers
      arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers

Prasad Kumpatla (1):
      arm64: defconfig: Enable Hawi LPASS LPI pinctrl driver

Shawn Guo (1):
      arm64: defconfig: Enable FUSB15201 Type-C controller driver

Srinivas Kandagatla (2):
      arm64: defconfig: Enable pm4125 audio codec driver
      arm64: defconfig: enable SDCA class driver and WCD9378 codec

TAKANO Mitsuhiro (1):
      arm64: defconfig: drop four symbols that no longer exist

Yemike Abhilash Chandra (1):
      arm64: defconfig: Enable DS90UB960 deserializer and DS90UB953 serializer

 arch/arm/configs/bcm2835_defconfig  |   1 +
 arch/arm/configs/multi_v5_defconfig |   1 +
 arch/arm/configs/multi_v7_defconfig |  13 +--
 arch/arm/configs/qcom_defconfig     |  10 --
 arch/arm/configs/shmobile_defconfig |   4 +-
 arch/arm/configs/u8500_defconfig    | 184 +++++++++++++++++++++++++++---------
 arch/arm64/configs/defconfig        |  75 ++++-----------
 arch/riscv/configs/defconfig        |   3 +
 8 files changed, 168 insertions(+), 123 deletions(-)
