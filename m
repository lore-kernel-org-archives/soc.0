Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916523;
	b=jOqEgn9rq2YMmJ7G14G8XVTUPhZ3ri9V9Rq1dLEWoqHxmXKqgMTEIftnfDqsUW332jIx
	 a6FXVMHYcGjX5+lD9YrH1EW2JzyzKZjE282qIUh4wHsahcbia7AeVsjlDpCNDdu7mIlqr
	 hjDmm0xGsWgjrMlEcnYJ5miNnSs+bgPzK5KdR5uzRs2tJ/+BbQX5OfjgBEenxlXrGSYYr
	 Ik6FChhecPUq/Hdx/RuEjetpi6cRM+neXedO2rQ6f+Aacmgknzg0lThonSG24/og7gQaL
	 QV2iQHCNECuPbh6J3qjXBcYwHguZB4QA2EyPW2VJXnlLMUq3s9ZQaLr9W54r3Rou0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
	b=ftEMdDghNvqaEGWm0xO0w4XCoA9mGdHyjFJ0SJR3Q43E8MulzWay0fm51tTTMJw75jPo
	 nGiY4k2x/Dm9Tauk3IVbMlhF/5r2Yco96XUj61icXrG6NK7Ny3cG38vShhuFwTORoVbAx
	 6T6eog2jBo8hNu5UsQc0H/s6xdHmtrpIyKSUXAvY5RWvQWj8EqQoW9O7SiBH64BwKpaex
	 ezFF1hUf3k2wZYC5yVRArX9ZTG46w6tn9dBBT8TJ2k8ICVukA029Koub0IbAqtdlhjQFu
	 lpYA9gM0JF8LSFzSlFlwi3Vl/Z4vVTOukBz4BHSLsYDJojZm6HnsaO7xTraSrKxpLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEotZsyG;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E75B606A32F
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E75B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEotZsyG
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f07a960666so20252775ad.1
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916522; x=1797521322; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=kEotZsyGWyOBpuez1QHnpMatSWrxpzns1LEi4QU3CUvpY0EflryD3coeKXCoJjl9u9
         HVaAJuQxFkqknJwn1FMFPps7ZFpcRCBLr3y6Nt2RxQYik2C5DD2VrXdrjle3AASX0q17
         wwybr096wvqzLX9p3grOHD8Qx/36Je1ayj7+Qf5XR0DKz93Zpoqk6b8wFUSBcK2ytTBj
         XYqaV7QM8ufITtNzEdzJ/utotirbZV8t9tcBrtrgrBOBmLLzVzUcQnFPh5duSq47pfaJ
         waVLsAYjztPzVbfa8CS8YQXBRbQ7tSQ2Z7bQnLUtmx4XaMd+voFfy0mOL7KLb/Hm2A0J
         TVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916522; x=1797521322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=yFzhjePwAj5aCh4Xk4tM9/SYW1KgMPzDZQtHGHTwE7eslBQww5tfSrtrtWpUBrEd3t
         Vr/4mWhEL827ma1x3iOnPRMuEGBkFNWliQgaI92m+s2/H8tUgSi3LQ8hcfAgmJ9k2IyN
         aE4qpgbw7tGnm2jK+GnAPcjuIiXe5cYIf/kB6RYoyKINdpP7BV6PCHIp3vUSL4J6eBCv
         1b7ow/3Gq/MI0GAaayPi99zHwxU4GntiFs+puKMFsjrWhL3EqzVPr+4VIM+cZGn/IAnq
         xOPOu1Dt/LyptiETjSpD0O9onK7SUpq8XgBj3tutWG3ea0agK3/pLXoD0LV0UsB7SNJX
         LbSw==
X-Forwarded-Encrypted: i=1; AL+hErEFVctvgaKheZ9OoEEFnpUGlyLCYX5LIvaZeBJAdXIeHmLabl3GjQt6u6cbFXLTXYBBvJY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHc2yO/OoGvhrjYIzj56pSAo5sCsbQO923yGdCy99WVIJvAde0f
	iIP0qGGuGPtxezQ8OIvtjJXTtLqJs3n5dl5EHCcShZ8skSbzt8td5H5JCVn5ZBT0l/hv/g==
X-Gm-Gg: AZFdTZehLe36ztS1ztHWtZ3F1djCE//Zh9FT/SV74zluH/4jYGo8gw3iCURbGSGjARY
	tB7wTJJKTsmh40EYZVnvhOhfcLxQSsNtWNQTCtc1KeXzkdbH1k0LbwvCc2Xg0bJGY2+c+woeKlC
	WB7FOS7jsF9/rN8kS4pXRSyV6Wv77TR0fhpr8EHWlndlPC8rdpD26o7B5alOUB3nxvCQRQz3jbU
	Q3q+WzfdtcyanRdySYbpZj1q7FS6yjufAKQLfnBvPMp8N3VzsNczwAoZSo+k24bFd/pGIK9sd9o
	CaONWe5aUtXuOaMYQOSxRLcqeFUXh52zFl2QEX0BKMlgEDD+LX3NtGL0puO/zCGtzv6JCm2JGfN
	6sDsc4GIIQXTRaxDJzF0aj40ebblLg+O3sDrmdJ6Yso2730s7zxfqULlO0EW1BdaelC6fal9nlw
	2nK09rL15vVU5FdX/9vVyPQZzYhaY7BrXtHUYvtx2i/2xN4wJPyktZu8f/vc8pxkJOx5cXRMyDz
	u9/QF61inHLpq9dBnsMg+mo5//jb4m2oQyH2Ld3AI2agAv5OFSGrHaBjSeguMSa3IJZ0kvE41Qd
	AslYhBvYVW0PCecmoNPqac8=
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr61959985ad.28.1796916521641;
        Thu, 10 Dec 2026 07:28:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:40 -0800 (PST)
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
Subject: [PATCH v4 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Thu, 10 Dec 2026 23:27:31 +0800
Message-ID: <20261210152731.95070-10-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..50d7d9c04ed53 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

