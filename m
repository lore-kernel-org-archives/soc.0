Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345969;
	b=q8vcyzQW2rKZL0q3qlj6VIyyQj6nHyaywlAADUxpE3LxXrXbpGMTJoFQEtv0iCF8gNZb
	 gk1Po1Hhw/+ByskdQ+xEsWKB53aFyetLHS2NTNwAljXZWrrlGdfQ+p2kf5XCJwrX9iF+z
	 nqlF/hkUbkZJBccKzEHkOMf+sCU6ePYWmYlF/E/fyjtTV9w2qwDMrQKbk96MplSmQ/+y4
	 kr4/TxaZV66YJY12eCsehIM3qBEZSQe5VJzVBGtWXqtpmXTukkEMq4j4NNMWZmAnaN/pc
	 2M43+Pv+3lmq5bt+5oeROkUquUZPdyMrO1Pi8P88d+imjAxUY2e1fIypWXkA51Arb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
	b=h5aWNAfmRgb6WnjGMD+iS89SDzHfWhIRqlGD82477s97wZ27Tf0aPpSozTVJDv7ZVBvl
	 7sxsfROV/4zVG8N70uGyAQVjMPFB51F/dT/SNYcnojkSgIQOENj5XzErlCGcDBwo9s3bq
	 Ris4zRzpGdq0ZooHw7fzPXxXFjMuteMzuMclf6k9rmBUbAkG7x3r2HaCjIAcvZlUSNFB1
	 hbkHTpQjuLQ8c1uajZa2+dfzy2q143lYOwJDprRG3pU/KJF68VvgB6gadfpGOZCQHWoqv
	 1xcJuEc89V32/wbBRJj67u+yxD0zw0Bk7KTCkPKal108YQHgSngQWXkriMLgcekJwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JP16eOEO;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16593606A322
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 00:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16593606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JP16eOEO
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso4456205ad.0
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 16:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345968; x=1796950768; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=JP16eOEO8+TkBizIgvOeaR5Utz8lImCo1TzAf0SP+lSHiEWfWPoDRuM1C9be+g1kyD
         m1ntRWCSXlvrevpCWt1RU98WiDJnev/DQKyPh5AWoPAVmTWCn6gxPa3704Ufvvw2KeQH
         ZHsNfj3LoPhdZBiTjyCgwEH9eRBYlPOkB7rii/hTPurXpesKz4snbKuiH3Bz7MRZI4sw
         hSc21u7hIeUpV5Dfidp8KaifqTNUIXnjXCTI0Dl/T186mlQgXUDxxZTx9SrjYcxK8g9j
         88lX4366zcD0xX+TsDgLCzDc8oTPgTqSiOn5x/Z/XfyzYfDrg2SXodGt29lWftTdCa2+
         Jb+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345968; x=1796950768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wc4W86ZXEY83okaP/+tRdWl51e8DMJYOWaLW3Rv/E4A=;
        b=mtqSsYraEbBut6Eu7BSG7dDpnkQ7oVhMhOkJll4tjk3jhwCxWjBvnio4d9UT588FWR
         qNVNPPamsXulC17JS05pPkL5QKmf2aR4jSn7Y7DpBJpwvQ7fztqAG/+bzZQyd7wt4QqQ
         FHHpCmRC31AxwpZG4WesHkoGo2lHt8W/Lu1HfBYijNF366/E8zWFOz/B6vormUsM/kj7
         m2Af2DWOmRp1kiCMdjjB9dYp/n5OgkwCio4YlR7eLtaC9bOjnFALYSaxTJio1O2wCkVC
         o8cjmiLOfDu6YSLa7NJU90h4SGQIYSCgiv+SCB7DwtEG+/D+Y9AhsJVEGYiLnAgWlwb/
         41ig==
X-Forwarded-Encrypted: i=1; AL+hErGcja/XOtzAb48/1d1wIy46Z2zRcQMq+VjEv/DNBpVdUY+NAjeVwItIq8CjjtfN+5iqEL4=@lists.linux.dev
X-Gm-Message-State: APuU4Z8qxRB+l27XeiK8+T2qqr3Wj1YZXkM/nf33nwZwVWCxpdn78d2W
	OjRfiWif9hLTZvkXUG5QHKG4DZaiM9/dCQlaohP4otocwGkgfN86pYvh
X-Gm-Gg: AZFdTZdrfoiAh9E6ND1ASy6qn6fnOgGEwEp7yCi3yGnxeDOK/Xjr5p5Kf9mpsWwjmDZ
	oevgI8fhWp6jaWPN6bNqV+MdJDsH7sgf/fQV4SQfyZP0U4AOkYQxncgqoI14iHVh8djTJ1m4ZKp
	rdVaKyCx4xoeYlTLH5+xH84AAKgr0Jh8hfM3OcNzWnK5XNzjbjJpbJegzv4+pQqH78VuoAYQgD4
	fWnHzwGqF4DCwYTTOHMRVXy3fVJErelBYzqDbSU8fBkHns3LF1/YCmRXMTwKrAGHvvJUJFGYohH
	fRhrHQgoPfqBdGGmYsBMfTT2SGRjCAunSsKcK+8H2iZXP7rPQYfE/9IlEanAnf0/a9suS8nudM8
	GOkldpLk7JSwgP0zm4mI9gCRgKUjaMguL5CDs66hTbV3O92enyiVqPlpG+UlIDuHi6vDhwKZeRj
	Eqr+0xHAk/ldinNgZkYPCcnEYHQYaml9ywEn1oRdDDhzMzaK3mRCJz64jhlujeM2dDaMHSaW4sL
	PKkL5LZELmlIO79LNIh2OkdH4D+CywbaoJf4yZGRj7RljAetnA5KOGWVN9FzvvmyoT+MxqqGm8r
	kvstEH2I2SL31eq4O5Se78LGMdwtP0gzeVBJvg==
X-Received: by 2002:a17:903:2ec8:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f1ba23c31amr2760695ad.57.1796345968356;
        Thu, 03 Dec 2026 16:59:28 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:27 -0800 (PST)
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
Subject: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:58 +0800
Message-ID: <20261204005905.29740-3-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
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
2.47.3

