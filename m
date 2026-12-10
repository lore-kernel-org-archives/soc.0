Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916489;
	b=ThGFev9/9fMrmgAq24bkF5z6tenmsTKZ5MG8M4+Qu3o9N22C5I0dD/kzMrLQXqHeaSgl
	 S2gYGgL7uHgLMkH0Nq30i53m7/hxU2J/b8VkvbCCM0G9VbkDD7Hhl9ySeuufPJ64tAu2Z
	 extRgTioW1854MOor73FFtZa7KBQAZ7wL4/kV5GshePmZ6hC+nFzXTaji4QgOnNettMmt
	 rMfJy9czuM/Z/nuc4yT2JKeo6j7evLK8XAyagm2s7K/I6wgdC+nKAjXb+nGKpg1SVnOGj
	 Yb8UbrGMs7ii3ZBXsVwD6vFzyV5Am2DrdpCE4QdTDk6ZZhBSjkmt51PADjV1ce2LUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
	b=ls6VTJlet9zu4i0IalHHYVRLifihXMNsJUx3+3uXMKVT2LB1MRT+TrFxUL5r6rgU1ypo
	 oINqGbJEfLhvzk33DLSVzFFSrtumzD9JWU/OFC2iJXm38/cnF+xWWkSz/x/ezEAw+EZi7
	 PymQ52uQPFERZi6zrO0NExHpNw+by/1iuRyxVfIA6tTsEo5vTjU1FJC64FRa+3yTaD5BQ
	 b2pyDxTlT3cEC1T/pR3Zf90S46mZtyuUX3DzHzNUZDanjX8Kn599es9g9v6y04xabfbd9
	 X8t9a8amMUaxyF2+XRIHoV258izbQBlZtTd/rHvpTyKmqB1Dmg4xKDT77hXTxi+ueYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=staRIr6l;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4B3606A32E
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4B3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=staRIr6l
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f020d0169eso4235295ad.0
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916489; x=1797521289; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=staRIr6ltogc2Cm2MuXUL+2D/08EtgPqXq9GHsnoWl0J5FnCiGc2mFBMBHz0D5yLkZ
         WXpxoAt7+/1EpUnCM7dy5SIU6nedjDAbiYtWASXZT3ipzUJ0IPshbojoNQrkPMk6oOrn
         d2lRNrtzcWjyhrIeAfY0c7Y0sU7FHAZ3rX84RY+4YpCQDBywWIVTEfdBW1MBEuRPL46O
         XBvQ322W0uGYfRVvHW0qmBvcEUJnegst4+UuH/+si7NMIspqK7zl9stwOH0VM90u9uMi
         7f+Dwnujh8AlmaV7CIgcVDzjDjS+NzsiG7n3gLhvsqfXLnKWdnZ3VQWNNu0czQLkgwyF
         0xng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916489; x=1797521289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=tuDLYDLlMXUfDomJQ+o89c9rnkllvqT6LaLI8pMzPF3XxhaR0jmOjTVgPEFPohaOPU
         97GNMvOQpI24LxW9QUtPrCosAYnGkxrTSeK8OVjIczcJHvmuezac/PoHYA6CYq9VcwEV
         942RdtDhMYf5LUgU/uOQMlmGiKfRHoWXic5FrjbfTXwkG8VjpPMCPDltV6bU0oK3FAOa
         SvdcZoND3zDvlxPl8WlLySXJ5tmVS7qOGRVjptW47IYIHsogo582rBeb4joicfOiWRr3
         2p1rxwA05XJaBeyJAMghk6r/h4i2OeG6Mu00adw2iKlWS9AH/xCA0jKO3Ze4lS1LZDmo
         xnvw==
X-Forwarded-Encrypted: i=1; AL+hErHFAbOem+h3Wwe6rzBsu8GukXcEtk3+hSBie2bttSSp1K7zD2Of4bgmxtMgk4W6AtXx2TQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9y2X3Q7+vDuGnBpM4WLAt0qBlH26n/wQ3a1NR7FQTY/Amkujb
	ekjmztuDeRb1p+rTvR1XfQN2GXNpWkAwLtlAWZ3jhpldOZRQ1iS39ULD
X-Gm-Gg: AZFdTZfF7kOBJ8TZr2cqfLptMyFOxx7cHqBv65eaOoHUnq5yU2blOpqpN9LXuzN03TG
	vkxGcjP6z5O0PoZ9q58gKo4Rb12S5earcmfvrdrvpDDvrIgsVeXqQm6+keImVn65loJ7xAcY9/B
	6w1JXlNyjrjxh79GYG2/ZJrIWtl5uEzrYY9uwGfLKTQP7RjNLXb/umpyPUCKhRiwMr55bbZcJ2J
	o4DTLaCRlNjeFkn9SiQvdyR1rkor3UeIYw4tybplQL3sNb3P4IRzhK56/Mmfxf2ZNPbfT0OWr5F
	jeBEIMtcUn9qP5xUfMW3vD7oag5NNZqF5A+tm3tU4T2nFsHhzQ6TdKy7kPTyDL7dMdLxNZ33dLI
	7lhQjUb5195YXDpMvDn/Gpj0pz7TsKAh8TnqJxkANMwe6nO6M6NlKXQqasBxgHTsYtc6Y2zmbva
	6Vd7zIFtoYZqt8adIRfSnI9df8dHKvOk4UCA0Qw8M+lyLiK9f+RkcuXACLc/AnRPhbY245AqTys
	pPgEUJpXLiVCBBMg5LYwUtYjszJZc8EPyIfa3BHFgI3xCMMMgFD98XxEZxGA/XmCv8YCLdwh7yx
	Gbv9h1LqX4GWh1nqhCiOJFs=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id d9443c01a7336-2f42c43a86bmr71624265ad.31.1796916488609;
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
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
Subject: [PATCH v4 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Thu, 10 Dec 2026 23:27:26 +0800
Message-ID: <20261210152731.95070-5-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000000..a66b9b52c5c30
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

