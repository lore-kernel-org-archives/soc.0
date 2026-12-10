Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916503;
	b=IATgkgTNOeEW2vCT1brs1jYdfNq0HifaZzgtTWWhSAapu0uwJNTV5dpyxMR3tLeazmiW
	 6EE9MHQ1jssoJOaVJEVixxdlbRu+kWbA0Ag6B+MGvOiSB6GypX0kjl2tpzuA9g4koivyC
	 djyridpdv3FIdL0Y8omF/+3lmkxZFx/UV0CGdDUIGi7/FIE/99HskruTQ06a7Mt/tRple
	 rpvgN/r4veJ1dqqXLSBAFw7lIJ1wKG0Ri7aGZ6QrvkvvTquemUty32wdV6eSBABzGj0Wh
	 SxktL3Dcseo+VJCN5iG0F8m3tHadfGHKC/1Ud9gahkr0nAIe0HRyGflrJrQXUXxX+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
	b=2aL3EkGCXfQrgFPS9GcnGRscSWqnAtFLWDSf6RUjgxfOT/CLJKWIWdGq1/nYw4HATmQk
	 7n/E2sEtJudqVgk6qFGVwrtJlcOyP8sbWq3afYhWTy0UWM11E0dUe9g4QLZNwe+sgRt4v
	 zWq1jtthakz1p0RXfMHqlLkkfebaw+MktZOoDmWTHschMzcVtwHSUwNdCskxCR5uHT/s+
	 RcTPQ0ae5RbBVlSEOTbnWh8o+F6V6S29oCymGWn1mRhgM3g0CUaA5UvaC40p9uSG/l6sM
	 8MT/zsZQ7toLKGCobPJhXqLDVKyEjtIKMssgrr8RZl2tvbKSsaI8rOZT7nPXSfgCCIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfO3jY7H;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DFA606A325
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DFA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfO3jY7H
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02f04a426so20217145ad.1
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916502; x=1797521302; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=IfO3jY7H928f461GOyyNVaCzbxVt798BN1IKaALXZQSJzSHyd41PFCm3N5MXduezLV
         48heqxrMGbKXRyWpRahMO8xK4tZCAbxbubG3B4xcrXy+bUYcJhS1hQLGM+3GBGdccEZq
         5SHzZHrUOy4EJ2huSVYpH1O4Buhd8qBRDL8FZ2OMEcs/Cv6Svt8P3LPiavzK97fGQpGi
         1yuHzszhdbZ4Rh5evRTvGlQTa4p0EST2BWTdwD0DevOIS0KObo4cOSqXpn5WRQH2Vdis
         Th6f67YK6nCnr7URJZeKloMSJ3FbdfSKmrlSar/2Sa2LV6OWAL5I+3aA/4sFwHB0THI+
         gTlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916502; x=1797521302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=ttJM3x2P/b6WW8s1nt/N6AEfs5b33uIUSaahH2migxXeTWH8LREaoPKrJ0gyQmXz4m
         vKPQO0JrrsN9D9Cn0Zy1G45u/15ZtsRAyP5ZsFzkAc/Vf7oHjr/DJ5Uu26/Pp4jX8Tf8
         JHowaNwrrAtp1UjZwQVSrFXUFh6B6kxQESWc9N7vWEc8WtBzEqUUDXaUVoRK/bdVXTGh
         BH0Q9floJ2VmB3e0X5cX7ijKigQptGA3YaLYibDSvsFblYHn1ND1cTuAdC2k6lkAllN0
         3Nke1me3QFExn1GlvUY9pxVv0DY1hCfoUvrIn+Gq/Kze0v77f41Nd9hXKyxTSmOUb+mL
         QUJg==
X-Forwarded-Encrypted: i=1; AL+hErGyL5B/l1H+G7Yj0AgQvMSCSRAlBleqL+GtFrUhXIn4iJl8MlWItfUgvcpjo9V/ORvYLo4=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2C9v6LvHxNvy0Wb2ktHIMouoCKYYSXzVmh8ZQ6QJb/pKA1jXS
	APZHtOIfXgeZt1vUukEfsfYCpbDMVule6QBWrB0huP73ZuygUVRGHBeB
X-Gm-Gg: AZFdTZcLez2t7Q/m4Ycf0zjZtAkc9XY356ljwb1EyP14Ill2zvOgpssjh0zcdj9jfoK
	l4zNQ5X0kO+LahBcSX1ot9oTReDdWLfJOusSzp4b/cAIPHwSf2i8JkrqzFXS1j2WuKIuc5UijuU
	1gnWt+8MjnApQLk8CiSNQkvIlSV/svo/0bdeUfsy8Ls8AD8KBsF8SJGFZZNvyi7o5ol+SBfrrVS
	muHsNkSEcNCEbXOqSY32N7G4pP7iXawVmcYA3c1hluymcxUqUR4t1QO2c0fdi/KH+ZdfLX7Yv3d
	2nfkKre6iiJA9EsK+HffYDaXNdKt1elDs9EMxm7AByZZ3rH7mtMqweXoYvwNv/3/tx+w6qsCD2R
	qRNHf8c5NkoVx/oPC4wcGujLFK5verd+hrLOwTDCGtkcbQSY5riz2P3o2fbJ8lM8vkCSXIGVuoZ
	bWXEXESfQEEbCa0Xcj9OYhwo34cCaNhLfTupVfZ8c6PtsT9KluQFbxeHiobsEA8q7JbTldFTIaH
	wtdlYfGJZjpn4WAxguVc9WQim1Qxgqt+AEcCFCl7nGiXGcvHj4mY2dyOWluYeRnAEBeBTBtlRm4
	PXnOG3YNQvkoeDhCNCkLros=
X-Received: by 2002:a17:903:124f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f42c42f497mr74539105ad.11.1796916502253;
        Thu, 10 Dec 2026 07:28:22 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:21 -0800 (PST)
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
Subject: [PATCH v4 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Thu, 10 Dec 2026 23:27:28 +0800
Message-ID: <20261210152731.95070-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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
index 03359e078301f..b19dccb1a9198 100644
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

