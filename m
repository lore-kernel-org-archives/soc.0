Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695680;
	b=DyfqNEmle8fz31/F7bsqe+xmsIkWdxwrdMSiHBVO1WAkk9zT6YU6VieZUKA1w3RXS+Kj
	 /m8+VYo1SCKKkmf30EduDCADU86HZnpyaGe2NQPXObf/fK3R+cjD2iii7wk/OC0t3o42q
	 g3GTwmk2leizpbOC3TNNRZblxMr2jR/0GKComVNBrR3EBnCCv1G3J80iK+lS/LBQC9p/B
	 iYygBBGNIulvh3U14SYG8738a/LwsiriZUdcrpeBWEsFepxNwua2qxgfgd4OmGdLrfotv
	 QVo9wYT+R8qRAtb7pe/Q+u5NmzSAZPRHwK9wWWC98TrGai1/cqNAnBew7Jr9oowEOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
	b=UcxS6flAHIwXK00Px13R4y8UKFibMXfsh8gLAUXS7lmmuZ9eVzRCxZXkOHGYafu+RwRf
	 0guiGADOfr0+MBNoAqXd/fbIxZ4wmfLpTVPrvlY9YAZ54zN2MOmyxRUEE6/CztgAbG6vI
	 VE8pFryK1/yCXGUlyeQs29x2/E5Ka28NBDOBXVVcCSM8LK9zgpjaaL7pCtLNoqZwl6rAs
	 lNtLZ5BL9x3jep2xnXUI76CcvCZ2ZrIWxSuDkS7SkMplrr49niKsuL/TVJ3Z1Ex8n6Shw
	 AfzjArnbnMsOkKPBfy5a5cy0Qw8TLStHZbVFANUCRAqrifgMwmtrwRSWDpJY4K2NtfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J+UfIfI/";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5824606A333
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5824606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+UfIfI/
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2468a852dso184903b3a.3
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695679; x=1798300479; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=J+UfIfI/l+bpvvj0HI4sBKdB5La8DjaJbul5tAkaXMWrDCRlx3K2ADETzaGCEKk8fT
         YXbzIn1nJyd11hIIn2iRS2/G2nWwhJp6i4fgJGasqehCFFz9gdVEk7+LvWIOhTCv4zqa
         iK1Sbl3Z38d6RMDN7f4vbKKnjtoo60QZL3FNfNMLLbw7CPospQ8v2nXSW/ACPltS/YY7
         g/Spk/sbwoGpp76RKYnQXBXIDykiE40oCc1xkSQpX5gEkVb//w9XZ0l898A4osd9qyTY
         El6Kq2mxhvmqCKcpRv7ggJnWdxlaZTA7HRM667dToYLY/OsWegiw+ieskPZPOiTQC69m
         Hy0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695679; x=1798300479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8egbEyfxPk+wTuwc3XMvmDNllnhJGu93VgV81Ft9OI=;
        b=WjGZJla9uL5qvJxnRbjNWJKgvOFNmzCnYbCATgmETzBZ4mGRSEXFYuxKA6CZSVmBKS
         AQbVL+HhXVmIcJLYf4rWK9Y+16+9QJvcS1IXMdCn5/reszam2wZB2Ft1yNG47YSI4ZlB
         aB7VieCgSAa4HM+iM4ksblBkBvGECj5GIQyVxNGiIMrrbtZv8N0eLUOz61jV4a17Y92X
         W4XOYu6316vToGkZqaf7/jPlcEPRHO9aWCc2NLr+uxrzFEL3/JPn4jC8qz+gUwc3V8f+
         9VmqSq/0rpX7IyKBwXIGVTgHdo9cEYr1ZJjmJ3OHek5ImGgFHKVRyC416KiKNhUAun4k
         4Z0A==
X-Forwarded-Encrypted: i=1; AL+hErH2XJNL1We1JpSNAbDI1NJqfLfimsXw71OUgZDIVRFEVmDLi4AaIHUORtnsMZGhqgXTRqI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGkdqU+dXeRq5x5faUWZaPzMstFlTIqFGF9qEGh+vCcXbigJRCC
	rzRJMsIwestmWtx1Gi28rbpoLPjVT/0vCkbOSP1rNp/3eLKeMKnCGCzP
X-Gm-Gg: AZFdTZf1KE6XJ2+8B9dOz/8ollG4y9cD9Ndh4wCMRvGKFUX1GG0bNnOZMJCwjRsSgJ0
	+xGqISPNVL6vduloo4Lb0DhkK0goGpnJCrQW7GRAkT/MmDrwM9pj3x/bMcxiCmP95UxHgG0Cf8S
	Sfnl5rZKJhOAbWbRhuuMwvR8Aysj6EU5PK1wrneWFElRDth/INcOgySx2DLRTGqwWtO+up2x4bz
	shRMUsTaMmZxdIevuHXTj1jQBTOIVa9IijfFfcF7CUYY0vMw2sWoe/oGxzsL7lh+5O6BbF3QLp2
	IC7RIw75rK0GeXyuyuh+gaZyIj3HN4JhUSO8UOskezxEihrN4O0ByRS2kZpeCIvcvtS1NncIY3l
	3i9gx+jJyfT8bkyREJgoe2yRFQ8JUzgX0ZWE7CrtZGTVBXBc9fooQQLc4pj8LpiifRf3NR6jpDX
	cI9cvu2NHUac+L/9S2tDxT3cXLX+VI5tLPHOILJ/JVXrGR4lfPz86U8Zh7x3TAH4lQDSkCjgX6E
	j68UNdeZcp8pcz75edwny1uXIQD1uegy48yRmZYy72+oOtmcvRJanocfJYHYbUWuuYiD4prOgj9
	ePkYGOzB1u6ZpyR8s2t+hIgVc8P0PvcohU+NiOV0VU5PNCktrzNojfyVuVGZJ17RT6w6TkFr62+
	iA5tt
X-Received: by 2002:a17:90b:2643:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3b9b6a89014mr1562537a91.63.1797695679011;
        Sat, 19 Dec 2026 07:54:39 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:38 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/7] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Sat, 19 Dec 2026 23:54:00 +0800
Message-ID: <20261219155405.37268-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..658da1fdc4ff 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
-- 
2.54.0 (Apple Git-157)

