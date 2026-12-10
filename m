Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916516;
	b=wGB+BJ9dBXlm/vf7Zk3IS6z0bQU1gMvFygVDNWfNP+4lbsyJcE4iTqaG/V9JIVJQdwg7
	 bpGFVorYEm/gDokDJbfMoC/59Vkw6YmpiRw7NMu7TTOGpVrHpaknxni3PdxqkPuqnuzej
	 H2mTnBnp9trWeBGF7BBVU7DvXqct/S6418OcEZxRUkyd9vSWuJOP8Udfumqfw4Q8gvvI7
	 dD31GjM616SwrKwsNv1r4IwsbEjXjCHvz0APVUiP6zUbmMBk9TlDpaikGBSoMb48rcGLl
	 dGKnprCBb0LzeJ8pKWrXKSynT0Lvj9L6LZ3v6IvaLIyxJLQIjejWAzAy2/TI69Erltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
	b=dZ0klphuAOddAcF9PeCwryUEiAQSnePV7h+jabNeoGAJiC9DThTtB9MVKY/T6cJgLjyN
	 GMuzAFkCCWRLjK5cDdVBP96laF6+YdxEMAuKejbPTzJWkHQjqBfSFH9+ZGHg7KUypMZVM
	 G+FIGB9Ow0POqRr6a37J70AfOuIUQL2Z/GZyQj8FBzQNzj4tipiugRMv9kn5qAkmvieuz
	 mnMENGMCQYo4zRRW/WfGBfqOmnqtDiAoVe15u74zoc2WEesi2acJPa+I9wuTYAC3hVS20
	 Q6j/jcrcAdDGE2ypKQjmITE6cdXVT1dzro4GpBR6ehGWdHpT20a2+zhPoMtB3dufKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTYOBobm;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1B8606A331
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1B8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTYOBobm
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14f644f55so395880a12.3
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916515; x=1797521315; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=eTYOBobmqGF2P+je5sPCXcj4a0bNGP0FxqeyGPtdYe+PVGDN3Xgd2Ui+vIN8bURQjn
         gj1PUL8AyCt5V1hebZQmH4P2n/0IR8oN8SvS7OmBDu+l8FewWi4JsbMIeiD+Wv9NyaLY
         PI/UocOV6XWC3kzX09hTUFqHX0qUuh59nwxqUdDFVNDurNT6U5usy0NRUIR75whY10Ne
         NzgTvoZdweyJ5v3TWTfWJe0jr6E789tbbpPq35k5x2G/+Y5yvzgwSReTNeeZENpwlkx7
         88PAloST8Pjg2oZ3xUmH5CyEq/OsRBbVylRPxTQffWkeS9NrKRR8U9tx8zIlxqwEVOzN
         dd4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916515; x=1797521315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=l7+HzDvSEOgBg3Ub32qJzBrE4OmLiYnMScVcl4y0ZdLeQ6nvlwXjbvuYDELRNdDmR+
         FPZddoCQfUri1GLPusAH7bvUjrYVQJFiFqaBSIJxmehihRNayVwEGmQy+R3HUfOwx045
         W0hgXuZUyW9fSYNE4o8WNx/bE3d+h1f3Rk+0F8PUimOrRXPtXEzeG6O8jTSDh4kQLwT9
         r4vBubHwKooAodHXblnf/FfhDhz+fZIBaIsb1dQJ3ZYTLOc6wq8QPNGPUwbomP5y/Jqb
         0bUT6/Ye71JhypwQFQ8n0s2C9saoPJ9MBGqpQzcwGV0z4L/jHKWCjuy/PU5Hk0DSdGbN
         kVgQ==
X-Forwarded-Encrypted: i=1; AL+hErGngAaoe/MDpAKAV2NlNqyn4Y3g4Q3UNrgGsdpwFRoSc4pZ+3afVf/iPZZFozyIQHj3YIo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGWyvVgqX2Lt9YPYiFqPD0EjbUoEJKeLzKDlgtOSHOomkcni0gC
	xyQDiZaCE0r4yheOVxSEF+AJ43k3UbmxqEVI4Xxv8FsL+bq7yc2OThXX
X-Gm-Gg: AZFdTZdRCtDlTGpxRcnu/X9D6tnjGk87rIpD/P0/44voJSfsCF2A8KeHeMlQGMxURAR
	MdU+DQ91Gww3YGbKOA8x46iQJVRlsAeED8XcdQMMJj3USPGcHNvdTTkqsa45WBsAJIGvDSOgTnq
	h3LQwBmOo56dO+So4pKmcgJFfFaBhL2jkK8J4dy95U/9HbHIB98/jNgQvozftXM12AL3jUKfPMm
	UQ6VglhCRFi6xwhTH7qaRc5TE04g6CoLXJo6KsJvdErZ6SMUQomMQTH3eG4HDGswPESZSqsNRdH
	hjVVt5fuKRA6/G3kn18ywp6QIzlEQMxHGK1jLeF5JsCtkNYDOs3MZ/u9CJRM65Hfb2j11oOYBmP
	0n5fwj036qJL9BO2RNiPmRtFIxwJgKuNyPisWZ13rba9gGqljDKZ2oV9AQTd0PMT8HsydDvYVST
	d+HM+8iRa7R4aZiubcDSg6Mr2NrfR4vUfvJ729l4y2BrdHkuoNiC8hN+AYtLSab7IQrdujvjeDu
	ppim5T9rz4hFypuzQSm9x3eL6kMVJbwAGe3ZyHa55lNVTYawPClnJmLXi6WZqQmoUzv1qSWiezg
	vsL9ExHIDVMTMpHk4vWN2l0K
X-Received: by 2002:a17:902:e547:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f42c595ebfmr63772395ad.51.1796916515570;
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Thu, 10 Dec 2026 23:27:30 +0800
Message-ID: <20261210152731.95070-9-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..704713ad96457 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3

