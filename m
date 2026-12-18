Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561653;
	b=N2liLwRsIcd1H0mIustPV1xT5DO1uZKnT517Hv+slXY1NVOaBSpTrf7jloSmXL9VLtAq
	 bHITF6qaJ+El32hUZByRC8nSxjcHotsJwt08bdf2HeDSxfLxEslp8UUJ5AiLY/P33oOIn
	 +ezuzcNiSmpeZ2kr9KTE5jbIIyaSvcyXl5AtPzoa9cGsXZUU9xs3eBPaEHwMAL1LSXKBC
	 rEtLsomowQzzUV07jY+cr5/dA1A6E5UOzgFHJ5UF8jH3tXbfitnhYdtGnw4gm2kNEUkcY
	 hPsxML6q8KeUger9wGa9gcYXhoDW+hGWYpn7N5apTg/D6JHqmNYcmZFnrlizmD92vLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561653;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qbITOtYUxJJCDBG4JjtcvIEFVW3y7G1Olqwqk5n0is0=;
	b=I/DPgjP8/fw0yxMhlU0E0C79OPfC6jpaooxwkgFHO050dzsuNdhcMP8Yyr2UtCva2+6G
	 e/Z2g7nD2Fv+/a7RRCNFINRuCiZZPfan9KHMIB6WDDvPbmtiIEJYn010gMizOfH9GoNKH
	 9Ytlz6wz5vzhU4VkPuUgLAjgXwG9JdThiZJ5nqCjIGviq5ilpEs/T96wPY5+ZFHmvdZCD
	 RsdRV9YJFmDTbiQjtn6DvH+7lv7YwPuh3uSA4Wz+uCjJL883ggQjOp7qki4RLoc4C2EBT
	 hbaDbuPcoC6H/EySs++wHeR9OyLO0sLbPLfCknWjQUvkX68pB93P65eYfCycVw2RUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dnw3h2V6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BA3606A32C
	for <soc@lists.linux.dev>; Fri, 18 Dec 2026 02:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dnw3h2V6
Received: by smtp.kernel.org (Postfix)
	id 5A8251F000DA; Fri, 18 Dec 2026 02:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD601F000D9;
	Fri, 18 Dec 2026 02:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561653;
	bh=qbITOtYUxJJCDBG4JjtcvIEFVW3y7G1Olqwqk5n0is0=;
	h=From:To:Cc:Subject:Date;
	b=Dnw3h2V6F/SnlptotxyEvW6rdqz0Sm8JSEWYt585U0dnBqCMhHhf5LpOYchZMGsfh
	 xPpjVd4QgX+POd+3qxhGyuOvHZVw4CM1we3CS2XhE7XWx3llR0yfjEIGOeVMJ3y8o+
	 O3Sn1eLZqsaIfcRjH7kSrda5rTVgNvm/F/7pKOlxhDyi+mQlGYIoEnMSFeEpZfI/N5
	 sMwYRXlD6Dc4K317kfLIclITX7+FRqT4z4VChAq5BlyGif9L+qlhIa3AMP35fRQDMj
	 ngQsUmmMITnGUo+z4tXXtTxaYA0KZZANCWeHbHBC+3wnQfnYo7qa6Q131agG6E7oX1
	 FoWfjGBiPv2mA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>,
	soc@kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
Date: Fri, 18 Dec 2026 10:20:26 +0800
Message-ID: <20261218022026.22943-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

Extend ARCH_BERLIN to cover Synaptics arm64 SoCs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
Hi Arnd,

This patch is the only one patch for berlin SoC series this window, so
I sent it to you directly rather than via. the Pull Requst, could you
please merge it.

Thanks in advance,
Jisheng

 arch/arm64/Kconfig.platforms | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..b830161fe68b 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -108,13 +108,13 @@ config ARCH_BRCMSTB
 endif
 
 config ARCH_BERLIN
-	bool "Marvell Berlin SoC Family"
+	bool "Synaptics/Marvell Berlin SoC Family"
 	select DW_APB_ICTL
 	select DW_APB_TIMER_OF
 	select GPIOLIB
 	select PINCTRL
 	help
-	  This enables support for Marvell Berlin SoC Family
+	  This enables support for Synaptics SoCs or Marvell Berlin SoC Family
 
 config ARCH_BITMAIN
 	bool "Bitmain SoC Platforms"
-- 
2.55.0

