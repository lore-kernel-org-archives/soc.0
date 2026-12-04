Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346004;
	b=YF2TUc4+Ibp1J+qEwa4uanXfGKu9fw2q4KeT29yPTFlpupNTxG+kxKKzPfdJiO9CT53x
	 jg6xjzHBpKXPdV5Ak4pB7DdT9bL4arL1fmYsH+t4RbI95HsRRs7JZPuS95QobX3eb2i9W
	 b1bjQ8oWoNhkWFD6vGw7oCvIa9TelAX1etZScrHvfnmYGY52PRMDr0+fnjOx5295+OiUw
	 VOBZQtnnOvwO0+H4GEgIMDNQ/q7AtvbobwUdCPhQg6eBMytuOMZZZ1lR/llBROCDRxPD2
	 tx0HDEUV0WQNfipgRBJ+OVh3QH3BbEtkTtctk24DCN39ni4j2Eibz5OSqNMDKYa/UJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
	b=krHKltAgXQ3LSsyEPV1Gy9BTYThN08BhvJY/yJd+3kDVooVzNRFCSTpnw1OY7vN6ohPh
	 WJMRFhqzycdU8fcZ4DXIXPx7W5Wf9uPTC9Lgq3N9kdjIUYHlHa4hhhhq/x0mX4u4gDCF+
	 0hOQR361S85iZ1anQLddVj7vMa/KM07Lzvww7VRPgYXDdmI8u8bq4XmaIYMxhsUzVB8qp
	 XA7si/6y5T4jrB8UXjtUDOa93XF+QVS6c5t3WGpg21k8H3D9iAY3Z6585P9AG4E7Nip9q
	 shkbUtvn8H5WBhNu0YuCayqA+k8dxh/pxk+GzkgBTXSgqnmIQ9ANLOpoBdP6lqGKxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCQfMXCG;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D811606A335
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 01:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D811606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCQfMXCG
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso212373a12.3
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 17:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346003; x=1796950803; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=jCQfMXCGbEstMJIEQSu8bFNrPtI2wVgIVwoNkEvDhNV5U+W1ind4kVy45KglkplgTl
         jLal8pTcAtDfcGjE8omn3b8tNCbKoth2hM9tlb+oZO6gg5YH42mqwtw9pW7RcCaIf5i4
         3c+mv8I1taGBiJG1Bb9CE6F0HDpWAficWPbHLlyHpG8iZg3AOKTgQN8nMsWGGtjtjJCR
         uLxOgDgXIZXy7ujs8dW44R/+FDGnjsHTNORkIT59mtNLLR3dmAX9RiXkmYo3MQbt5ixE
         gndyWFBz9MIITrz4dYkrkB5hnLDMiUOfxu6NmDmkDnmgTfNVG/ihzHKW1z8IKqwXgHXD
         VQig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346003; x=1796950803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tjs4UQc28aQdd/3nDX6PAOVjHjKG632N6rYcbrVC+X4=;
        b=neoP6mNrc6Tzlq1dKPNh4WA0gCtFbNgaRp/6cDj5UBGq+tntlNHbM8Lb7bJWKe5+Y8
         cDdMjNn61AwxlhHWDRAdA0Q2sCameRtXb+lVUAAyGE/Mb1yPpN/SWPpP1kDaCoJAwb7s
         bs2JMA407u+v/nxS7R2yLRUVAaRvshXct9rZxSqzsO3pNyls2tZMiOwE+foJEXLiF2Ua
         406P5GpB1QwOjZG7gmCh+6t+CLq3pKPrh61/Gr8DSf8LkyCVbWmSprNV3zUcEXtD9OcV
         kItcQAQeo6RtoafIRY6IFJKLE9w7BIKZPZ+29b9O26sln3p8o0Vjo8ULljk1w6En7HsD
         pGdg==
X-Forwarded-Encrypted: i=1; AL+hErH3SuTA1FP89J9ZGvg1CsMWmD7Rm+BHkRk2YcpaeAzk4mN1xRqUJspBw/qEdQ5Hf/7/TWE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8/e6npbVFwpvurKsWz2DAEWtY9MiR32ftzDzangzxcP619NYjn
	LaFw6cbiw+3Z4uudkcossV6Rnw/p3ibX1C3MsiNFSzSiOIttsz3efVtw
X-Gm-Gg: AZFdTZc3QQGkokZQHHUyVaVztYQDNJhMbwoTobwbiniPewJyY5hZeyAwXL6USUY8h1q
	26jGK6o3idSj4A3nr4tQonG4Uz+NxrDhpK+Kiki3IxkdE1WIcAPQztS1NC9I+dPFMsp8ER0cA7O
	6O8U/mYiMq1A2g8pvEjGbp5di8jqZBpJ+NlbXs15jcUm6xKonQCdesjQNJaL3+syua/aR4Xwr0+
	Bg/fm+VY9U9GwGQWMiAT5fWlWPK3AwSTLk8SzWkoN4M8LHEaOCd7/HlqQmIqiG+wf+BajbP4wMd
	MIiHP1CR0DEpaThG3bdCYgwWFs0m2K5GoW6c8v5BPAQLqvyQfkINJIxwrh/p0uO9ajWeGL0Ldtf
	Rjqbdo+kaswe1sfXgxvZqYi14zcTPmRkkyv/Tt+YqvIQBTW/eFLojwzHqvwPzzgDDyu8vz30kU8
	CXTBrHHApA+2IOLJEBVEqu9M9cVnSkzUZLiXl//6x7ljoITC7cbwNC4iuSk+Zm4IlaXpsxx2Fx5
	ewACZxXqqxVpISGJX0/VI74VYZiozDGHQolXG9EKyMXtjpGzCHkPvTqtfS2+KxqlaGfV6YjgFys
	o9MPUMPC19qhFMxe5CK8SrpuXtyfQyGPSmtQHQ==
X-Received: by 2002:a17:902:f549:b0:2e8:9820:80cf with SMTP id d9443c01a7336-2f1ba22372bmr2668695ad.58.1796346003399;
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Fri,  4 Dec 2026 08:59:02 +0800
Message-ID: <20261204005905.29740-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..b19dccb1a9 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3

