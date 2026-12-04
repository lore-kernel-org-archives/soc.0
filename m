Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345987;
	b=kDhawyMEXcgzJiibjnZHi/6rC3mKglFUPrzsR/LCQ842z/XDy5hXKPoZZmAOvbSi8I0H
	 ghL7r96dWfrv3mOowbUWWsvsQ1exx4WP5/dz4D3UOPdPLxSfvTjnznxZtswf9mSWmoLrY
	 mSy/+VxPzkbXFbxG7yDvef+Ywsa4hlhk6Ft/ZY9UPAm1adQcxEj+kk5ymT1PnGWJL6qL6
	 S/wuoO3ee7n9FwFxtxyl89jT+ET2XYgF+k9iZwolzerJsxHwOdIlX6ZygaKzTfClTyHwb
	 hH6SlbzrnSiLvTIsow1gVi16/Et008Q76bMJLcatY5aup6V8Yq0m3Ay1sGagPfHH4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
	b=hlE3j2/OLOzQMKIx0U1wYL3vvaANJafMLklOcJjENlxIOr061eMDIgg8JRuPsvaoSkH1
	 fSUOes6EXwIExGvnmRasa3MwxbNihZIXsueabvPvaCeQUoT5YzYZgEpG+A+bEiQq/SSgC
	 Vmj3Vy2xy4x0P0BlUZCnjmna8MJXU24dMbWiXSLYzEw+bYcSGBRbOSE6u83s1x9Ru3ev1
	 1ax4l4eu2EC4qlbnwo2G7N02vJRNLolI2stJihfArC6eXV62LwKdd1jq2v7PneibFcPO5
	 nhYQNG4XeZUHfsv6WxmvBlj+sjQ4KzpjDDV+jnoMuU6d0uCCjwY1ppReot22ONf2Vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1EN6vAO;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFA4606A322
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 00:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1EN6vAO
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso192349a12.3
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 16:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345985; x=1796950785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=t1EN6vAOAkt5PQ5SLYXTEm/Q0RDw8bEvyc0TQPE7bcj5S3twshtRnIwmY+Hrz4Zfpf
         doLQ9pCtHgnYtXrcRbc5qHkj8dOBi57uVFMrsgkSlR30+DaC3JjbLkv88INS+iLCcUBk
         diFpjt4BxcC6t2ezgtBn+DU+FQ+mlnWFLUOwCV8ZH9o4bkPccDMqo518RCHpLGRY2MLp
         va/4XsiYgvG/1v56SRxaH96wrjGmcY7PCWIvelcDGFzxFq9yMqJSlmP5Kfqv0Ah2SkNL
         kVjDJ0ivEEKzOJqNYtqV2pxBB+EpY666rEfVpH/gG6WXUANbjwC5Q1nZ+8NHUbUzgQYM
         8WxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345985; x=1796950785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=l4XN5EZ7WABXQQIpeMN5hq+ZRXDHM5bVy+ActX/eZE/IEbcFl8kFrlCMZOgWj78W7k
         B7JbsUWOYIewZVAtQUhsv6c1B2mDgatDAm0EUBYmJEnoRtfFA/3YcZiSbQ8lY9oxGigZ
         qAFaLVobGuPQr99KfGn+ADY/1ZthG+rAct4m8Gq+NkXTsv0J3n7qNZ2VfkB1BJTf96eo
         RAbghlO9OgQIXEd3G8NQCLcLjYCKUb2QBibl5l+X3S3m5qwRzL9gi6YSGTlPD4DY865w
         1xXwj26kBAn7nG7KgdyFMtXzdWz5KwxvKL9Awt1edj1vDzaCpXOyT25dzDqcl/ha4Xxu
         cV+g==
X-Forwarded-Encrypted: i=1; AL+hErEOFK8YrhC90+dj3087DdH2o9xzJ2075/cyucWZQCuIWFsh5e8GVdDBI8Vele4DmMroNj8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Fpm44ioYHt09/j8geJvL2SoTiN3KfW1OMAFnI7B6fheQ858Na
	agEMDG3CRCDn6aRHqv26z26+YNTXOC/e46lgjgTGQudklDvjTUhcnQ9h
X-Gm-Gg: AZFdTZd5zDQN0tzYYnXg78Ebk8kJwdOM2w1Hgagiggk6qEFafFNxVi6Jkeg3FC5++mQ
	t/R8LeuofjdUJwF2d96G7VNX1U2NUoMNrvQy30aXbzjKTnK7yBaHJFj7lSGdTCclgzgrn8S9Q9I
	dWSbynFz+MydnEYPSL8B+E6od9gh7x05sxPZMLkeqDB6hUy2n4354+xZV+IWtO0UIeoGClRRp4p
	CO+YOhwQatBbKbodDOdZPWL+VswNRbUmb5DlfgCNmQ1EirQNStAktsZ+0s0Q8iMZEnaekkBslrE
	CLzawtyvRC88+M4am4RNIeVolyN6jqVxRrP+W56B8x2L3FBWfvieVfzjhdZ+mVscNXl1qUnEM6v
	CTXA+nirmgpbS2D/YtpVMkNBbg+FIBkHRQTXMDrri/BqIvJQmWWrFi3QlioJkmgpBnqw5YpQt8F
	x/MMRncx1TU0r/dJawwOPhpq90PbvDExAWthgIF1Jx88KXI8GanGoJXDAYihOYralFEkz0u69GA
	2+TQJJ7jf5QRJR0qA8BblV3vXXY+Ia7RLdv/bWabR422e6stcgoG5maMekldurFuIDF1jaRir+6
	XZhqlmh7hrvP/Tqq8jQpxu0xUNPqPaIrQgYSYg==
X-Received: by 2002:a17:903:2a8b:b0:2f1:9d4e:15ec with SMTP id d9443c01a7336-2f1ba139cddmr2751035ad.41.1796345985381;
        Thu, 03 Dec 2026 16:59:45 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:44 -0800 (PST)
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
Subject: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Fri,  4 Dec 2026 08:59:00 +0800
Message-ID: <20261204005905.29740-5-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000..a66b9b52c5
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
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3

