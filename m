Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695689;
	b=znCwjla+jIG5rlCstEomXBqYB/tiHjKggxXHQMCbnM1xjwcLc97aDl+2aEEZ9DhJa/Cc
	 cCH7n6xOUFx9eF9o1FB5LS/Lqd2t+b1MP4f+/DuCnihvQFaViEE9nAhRmuGbCv/WupvMu
	 BvXjD0oCoQUMalY3DFGKGmxFa2sz2yrkb8U8+I3KjjprSMnPjQAZWEbwdv/WQItdSS1Bp
	 dJQt661eBtNei6boPqihs4LaWQABdayZ9d4w7Kiaw1aHwBevGJYTyvvE+gu+ogi3vIu6w
	 LJBuxfu4g/v8mA0rVvtdrrBmU32oLZ3Pl+s9GCuY0482KFlu+MVN2z7odjGrYBPxgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
	b=ftfzir2W8Dwevk5ZaWFKySFC/WWU7eSAfcHsbKUvklsN/N36F+KxA9UcDIOfn2kffQoY
	 +YGg/OMXvevpvGyOfTGP7XTFB3i8qWWRstql9NdBAcViSFAEly2uAjsL87GhtLI1dtrhp
	 +0BjY1thsD63U0XYnh+XD7z5BtCL6eGhlEEzJmLyPRtcy/ALjsfmfXcHl18Q7pYAs+CKt
	 /dpBRC8YJ3hkxHD/d6N/AoJB/ZY2D99W4ZdeI6t2aXcCpHOhhLMzeBfETQNjvK1DR76If
	 BEuhh2J5j1gOOFPSHzKyKYKu7RB37L21OiqViZkF/5m1+dUXlvH2osXUFIPiHEVG3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAa4sb3+;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B6A606A32F
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAa4sb3+
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1525718a12.2
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695688; x=1798300488; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=CAa4sb3+8QNn26rC4JzdGmZTQE72iWErL5XatLY5+suz276ZjeokdcZ5X/f0FcC3GA
         88ykoWAbmkt8x3xzbe2aU5Kk7cG63xIX0IkdoggbFbV1UyW0TF/QZGznvWY1ZS16G+vB
         rVavPPVNF/J1rPxd797wDzzgEXePEzmbWoV+w6px9N6+cSY2O8KTdrNo6j4OmUO7L/6l
         jCzN0eL3pFlUGxDjRXphr/Of9O6STJ2JMPPgWcJNQjryf1qXIhOpxIOJIqQseH9aFX4T
         GYuaEdD/zmtusDu92bEdWJHacluWpL9AkWDOkpTfMVYbWV0/4DJJMOgXJ1o8suIljwJu
         zwXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695688; x=1798300488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=M3ko3tk1uhwM5e7T5xaMx26vwogiJzRmuzqu7L2xvhBmhwZy4nZ9alH1Y9ZVBEdwg0
         G2UrS+TVEp0zuTS/T8Ie+IJyXIVXgUrRGekXGZhDQi86riblEKRO/rZLaoCZkwXz6Xkn
         ZSDEiiOk4zVZU+Bps2XJfWhygdk8yJSqx7HQd0wM5Q6ZFZHaovJohiVUYMJT1lFhvUQz
         MTjlOyU+U50wmtzVHS6frl+GitUtRnKckPvCpyspNBvgCPJaUgsA2KBHQkPXT92Nef13
         Gb55OPViRXadXwDMcMT2zt3gYQpUd2oqdjmSSGKRa+oREXkNjbGSK6+26d4+r08p3tAB
         FPKw==
X-Forwarded-Encrypted: i=1; AL+hErHqPWxojh0FLr79A9DKqyyuyUJHAZSWx3hf7IIWq41mV02PfyP4B+KBFlXmAOKJ6SRe1FA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEC7AM6CaWTwBEh9+Gvc+xlfjGycwGQLMR4BwjNKDji68+9npPm
	t+9KQAmxJ/Jx7AhAb/7dbbS86scnmumZhghuNzVe/WsunsHSqwaZ0bYi
X-Gm-Gg: AZFdTZeh3aKx/B+d55bViTWMZUTJhX4wwCrhOw3N3+zOeZ6q7SLKnDzc0HY3lxaRh65
	1tMoCbwm4H3WQDNL1sM0CE8dAJezFTmNZe20Lu1Vegi8+SfNtWSnQM3LybL+Yd4Qa79jP9dWfR5
	t4x0+jPj35NINuO1ja+9Wstggu6y1qkzoBn/gbeIRKZIPu/prY/4i2v96ClE+hzp5wZ5t+yD5gh
	lT+y7xHTAzReEJIcMm9A2I+43lpBRY/ljyK1eZ8kTVC0wRpuaIwr1Q1WK3YjpwRoyJX2Nki1Axg
	yJ8R08CmAjTQPCqDGqB/ll+xM7hEuIYZF+M5jicc1Y38R5FN6UPAm8QrJtoa2iKCDWf6pcIKZsB
	oV5kvgKub02ZgJI0cclwQ3HlZyOFIXSb5T91BgtgEbHLkxKaSctQXjC1uRV8r+tTA1tFpkVtyVX
	QGqbhuySXKcmJPGcShcoF+l6qV3+KhtGRW/tCY1q3D7nNE6ugK2xfJat3/P+wMuwZK7GybXe1ln
	A0Wmw6AOVymypVmoPJjBE6tmEgoKkvio8xi/LsWsMze2Q8sL1EpSAtSlr2dU/wmVklu0Wcgk3qt
	q+VdMJxiPSITaa9bTa5rKeyYAtkjD7WbANK8ZVvGwxH/BSRR8+nY6h/keSvU
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr1457926a91.20.1797695688090;
        Sat, 19 Dec 2026 07:54:48 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:47 -0800 (PST)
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
Subject: [PATCH v5 3/7] dt-bindings: arm: add Phytium PE2204 platforms
Date: Sat, 19 Dec 2026 23:54:01 +0800
Message-ID: <20261219155405.37268-4-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V3 single-board computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 000000000000..d2cbae8acf20
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v3
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.54.0 (Apple Git-157)

