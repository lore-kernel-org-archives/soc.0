Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695693;
	b=BomabohchWoRZRQwQm0NB/Xn1k12ewTtBVNsayO4kGH7FYXTzCjI1xrq9Kqeh4AdaW9Z
	 vqc2G3SPHRtL/9K8ynMhx8jaw6IQTTFEouR34r3WPiZ/VbZnS/Zz/g8fGm2OTQSNzvMXb
	 +/cOZOl1srI/my4/KRGDWisUokTIk98iaDZF8TSwzeJfI5ftIm+Jrg76jMMhGLZJuZAgT
	 X+Fu8WvfXcX1zRonMACfnUdSXJecQHuJ+wn0duUd10+Ex614KrWFA2WaCNjAZ2m/A95dr
	 J3NYolqQIcdPFNoi/OOkheRhC9lgmOOGFSo6oStBFUzsHE9L5CFR/w5MjugZzQEW7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
	b=VX4F5qgNZTt8qSKCU6lu6Cm5LS4quM066yqd0GlJYvN8sB+cqi+jN2Nvgcb7KS1BAiDu
	 X57yrBitZyBaKa3UhWjmNDb8TxV35u+3RgowqW2SzRl3V9R+o5ETTZJvrjGHBQCpLjToo
	 uFtnA8pDtIYnvJ9YCvY6c4Yl3HPrzMnrzFpTyFbC0qlpN4EdnR1eyrEpoDpLCiKOUEApu
	 S360lOI3vQYOzy6DW0Qlb9/Sxnm+IOjBpf6Wagsuhf1KuFBsHRnzwlTonbkUjG6Q2BYbu
	 1tcq/eQhXsCOyiOXEPfVMgWCSVTW4RgIMPfAgcGogLb7YFRkvz/LTzyW5eSvhLv2E6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQQj5+v;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE8C606A336
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE8C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQQj5+v
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1383982a12.2
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695693; x=1798300493; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=IOQQj5+vckuNK1BZfdtO7lmElw9wsy4plM6cTOuHtoY1d8rv+Uy+3IXHHIIcHyoFr/
         qO1WwmnDQvJ7pf9j/H7TmHk20xdba8j9eqh5PCIDGYMBDKTxYav+g3fd8z7cOkUvgCmc
         pbAlvafCLN1c68pP2AMPsfLK5YGTAN1aXCoZKUTA9/TdYpcs9AXwDFC4HNE/yVWqorBR
         C93DgklOyCTEctDhZ45BikcyN12nLUlGAEXWdpFiHYKKjCINUUQu3OwC51OLBwPGRgAj
         PBmaBFQzBQ7wppD8iWjXSzLwgIYfa+6Ol0gi1oes/pOZ4TW+nI0wUztmZJL2eDS+7q7A
         +ouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695693; x=1798300493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=1w5sE4o6jyhZBBRvArQ9G4M1Gu5Q/v/dah/k6mXcp54esoKpB3RENic+sTG19enulu
         9u7fp+cKjXc5AGtAwJpss3mJNbZSjeKM/y3Ohv5oeEb/QM/1QitkRNUdVk7UTR1C8KBl
         EZZzJE5Pc8CjkskOi7W2I82AfLdqPrCf1Jujmcnrzn1jNt5NCjO4jRMkJU0oTJaCvVIW
         AOTYK8f7DT87Hkn72RT2AfGGOTmuyBtCKsHgBGeo0HOgEZ+vTb1zeC4KYjDEB9Y72B0W
         xMcdgVXZnmWNE77qPQEMD+80ukNT0ek9df2TzPSTuoVtLIOSQGfAyMFTsgqZljKXytni
         oKQw==
X-Forwarded-Encrypted: i=1; AL+hErF5tdE5MvguA6yH8Dn7YERpv1xeDeaPtMu9SUZ3YnbNqI0hzXCnvjx/ZFWvsWjnNYOzyik=@lists.linux.dev
X-Gm-Message-State: AB4q+uHo3E13WnnIKIZumw6CTMk9lp+f3LNpPLLYcQjAFer314oOLAc6
	SXovPlVUlwnazpy7NktpPV1nrCHnQ2WrHxiJbIVYr+Z/+PVCRIjhq22Z
X-Gm-Gg: AZFdTZe8YRsJ8SiKJcntQCAiTmjAs606PDGlad1bV/IJGdjuYoea2HoOY+b22sEFYwB
	1vh+piO12y5TTMBxIXmFQlZKHkC/Lx6qaT1FwPuzpZ0cVaQoEwn2xbdO5eUTu4XnGXHrD75whKV
	nw6jhtrBKMlT8xDbnbTLKECHYfPQJCQ0NyhtzjW8drj4Yk5jB/r5yPvNae2YsICSHc+ecCftDpM
	OGE4z+iFDWGQ7VYd4wVZ5W1blhHBV+BLeQBktSTerxA6bKZeUanhrGJOpAjk/T0oIEb9+QyOY5c
	OTFpQvlQuNLsRWL/EU07yzhNj1pv0Dgn3k4EYjYS1BBzuFbmXY8XN9mzyn77gi/AfIfzKFPkWU2
	4QE3cQsLEVQqN9MBqgta1JxBriDZ/xFHNSIcpl7gGQH9m3fcTpHADv317AUSiq6lFm/mfjnmNh6
	1GOzbKJSjEdcWKV3bnjP7mMDgdyO0CmtC+tE2imqkneiL9G+dKVULsxHWnd6yXNakBxmdcZfofN
	WFI4yIZJrNN3caNIWBAs0mqj6bBSQIIzgRG1hOiy2aNfwEK73f9oJOVOVUdjc/oRiKDshxbf/B0
	O/hO1jML8MZW9S4kZ5wUqHt6Z0goUWrKGbslfr86y+SvFCZlSnY98ZyHsnaKuYyDoY1W0OKnFfP
	GEc7L
X-Received: by 2002:a17:90a:e184:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9b43502f3mr1544235a91.63.1797695692701;
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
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
Subject: [PATCH v5 4/7] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Sat, 19 Dec 2026 23:54:02 +0800
Message-ID: <20261219155405.37268-5-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..db16fe9e67a2 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -332,6 +332,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.54.0 (Apple Git-157)

