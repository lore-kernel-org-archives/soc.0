Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690720;
	b=lBswE5eYqeS4+I5W8L0QaPZ9rhWHYNkmJ9G8B83Mfpr6n1HVii/YZlHaSHYdWj9f/+EB
	 B9hRq4qkke0dwfLLSGDw7heB0yvxfqoR6f+H17hxDpfZQArG7CENK9ElNy2DisGp3UtJI
	 HODFWFOTNZyqUzng7HwlkwG2zu3FwC1KU/ejc16lArAq1SRGCKISPaK29gaCVwjCvd6s0
	 dcVVrSdPvfxKRvsUCKgdwcYD+o41633LbFDlAvL5DWEdwsZh+zArgIQimOX6DJYDqrfmd
	 STKjQtW8K4afOX5xRDPKc3MEoC/VameolJ2Lcpejnx1Zh+NWdQ5pXPRpLepUisTi+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690720;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qHI4PVjD+1laP8+0diCPCofmtqm8831Rba2H9FmLA+0=;
	b=sNP8F55HHDm4Ojmk0X9NW4HVmcZYziC1pu8BsyYDRau/XdhmW86yzcC5miQ3Oo5Aprjz
	 3f9VzOQyBTzCIh9w92A6aDJo41vu3RtcWkxbKrtLCypkAhkz+PcckGsyOyZNtmN1+GgGh
	 m+q5BH4s4x02CQP17yOzkxMD/vFYuoIjp63hbxhtyiV7sFKyDZv+xI2UDff+lGhl/MqFw
	 3Tuh7N+2b5JDIlzsrEgyeFu75V2ii0Ad9jr8ViUS9m28S4UTTkbn1dWWsad2ByKkNdE9L
	 jQr6Vss37GK2uWfmDU8UrMc+jYvIQ+HHSsNE88HnkdSSyYr8ntQqNnvTh087+wGn5IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfaVxGue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53325606A32F
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 14:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfaVxGue
Received: by smtp.kernel.org (Postfix)
	id 07EF91F000DA; Sat, 19 Dec 2026 14:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5928E1F000D9;
	Sat, 19 Dec 2026 14:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690719;
	bh=qHI4PVjD+1laP8+0diCPCofmtqm8831Rba2H9FmLA+0=;
	h=From:To:Cc:Subject:Date;
	b=OfaVxGuetO299MOPvPR9tOdRmf0E38WwnmL2IJboblXv+W6gu+RyATnIMJgByxp5a
	 DhGe9XV3TgJDFTG4lxmmfCeNVDsRVK8xLf5JI0AVDqEURH1+2NeOl/ngvZ05XClCWK
	 lfZtrX+06G16L9qne2Cf9Ba9ra7DepkO6c5/dD/9dg9wSOSPZepQ1LPxYEPhH7+Myu
	 +4rdR68NWG94KDEAWshJGtgJvQuYzUnzsSNqFxIIgbEF3K05O9zRj8kIp24acCm8Yh
	 PXWG1OxVTHkCgLPZJ8ipZubM72qXGRjBipcS0nmNZVsLfFqhPfoD+3re+3X1MOSybH
	 OlNVVpa+7AqPw==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: soc@kernel.org,
	arm@kernel.org
Cc: nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	linux-arm-kernel@lists.infradead.org,
	claudiu.beznea@tuxon.dev
Subject: [GIT PULL] Microchip AT91 device tree updates for v7.5
Date: Sat, 19 Dec 2026 16:31:56 +0200
Message-ID: <20261219143156.222901-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/at91/linux.git tags/at91-dt-7.5

for you to fetch changes up to 215ba6848b4d564da38460779db7d754090a2356:

  ARM: dts: microchip: at91-kizbox3-hs: consolidate gpio-keys pinctrl (2026-11-15 22:10:16 +0200)

----------------------------------------------------------------
Microchip AT91 device tree updates for v7.5

This update includes:
- a cleanup for the Microchip AT91 Kizbox3 board that merges all pinctrl
  phandles into a single pinctrl-0 property

----------------------------------------------------------------
Kendall Willis (1):
      ARM: dts: microchip: at91-kizbox3-hs: consolidate gpio-keys pinctrl

 arch/arm/boot/dts/microchip/at91-kizbox3-hs.dts | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)
