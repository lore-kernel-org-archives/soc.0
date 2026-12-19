Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695674;
	b=5G+t5+HZyvpCZrGNH6n9+2FHsxEHEejOeJlgJ9iFKxF4XsV5dnSjNhKgLKvgvxTP8Lkf
	 yELqUbC6Za4oTo46rjvBq4NYI9QQWJ/xM0EcXs8Ne/nDRHwrwv+0LXjdZjGwxZ1XHTBco
	 LMs7gz8Rygumh8uR8OkF5uZDt9ZqlpjILWdVuE7DKG+h5jgD4ZNWCubw9AIJUe1St11eB
	 VW2bSsG3+uk3V7eaQZaAHbW/e1CD3hl9OtWjxKyRJXvLMkswfAmsJwS4/lSbXOxV1dWiW
	 y85EfySi4w156S+cA1t/we2dmlMRbAdvkJMXpv48vpYJYPGUqftQipjfjcnl/DcVYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
	b=jYD3hgtjGLHqnZnmBXSNYuoyJHrjJ7oeN2gYMC7bVPFf/pxmy81+Hq1+DM2CHGWqQvsi
	 IyIE/RJPEgyS9bylA9pN3Bq48HxfjhOAfPKTVfIkLGTg+pAZjHBq+e/Dk6YpeX2l8wKMR
	 XOmEOQJ6QlPBjcHWz6UeGEunCoLbCE0ETzxl9NdccXidspzYEOhDy6+wMGzQec0DFUKnI
	 FRvgDNiA6O4BjxI9/MN8DbQFrSRED9qTPhrz8CFSEJ5JWiTJIB38at0+Ru+CfinJfeG4K
	 aND/bJEyP30d03fxfOjPXL+qOTU+3Ixrf+uiGOUSjtjIY4yLKzQSOjTPUox08H2bntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uesMFoPl;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3300606A333
	for <soc@lists.linux.dev>; Sat, 19 Dec 2026 15:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3300606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uesMFoPl
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1929762b3a.3
        for <soc@lists.linux.dev>; Sat, 19 Dec 2026 07:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695673; x=1798300473; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=uesMFoPlHrytQoC35w8xIid0KIKE5EGpB+YDUyQw89Kolz5IBZSsNXxcvgq4szfvV7
         oD0Rf44wM+2ExW5YB/UfsdTB7sE043Pr8yAEJT879U9rDEQVWpEOuP5eOPmPgXlutfu9
         /hjOzc3qVUah3HEl2O32gpGxNiUoGuUYygPeDqej5p1niohq1LOwxVgCCGKIW61sY/70
         eKZjVDLSzc4JtLWCGE6FHHE8bFjYph7KwJg3yguinYDkJIUMyTJkPJ7/MWJDUZNEwvuG
         U2MHJ7o15PBf1ldKdIIqdELSt9dNDzhd0LpP0tusQqJ738eb/shgpZy054kwaF0rNeJu
         LHLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695673; x=1798300473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7JEdkCxyc3zomNz36rcMJyw9UoUjsDZ0PSkwYCcMKLs=;
        b=cSwlMjMMluyz7OjJJGPCd0I3OdVXpnlPo0R2E6nipL8hoXCIIFKlFQlk+2Qv43321q
         GcAw7k6G2MBo3sJJJmTU6Kx7fpuOjrMzhltQd/gOO7sAw+lOw+YezyULQUPVHP+1dTWS
         e7awZVxa/YBcuOqQS621L9iYBFnzTU9aBLKCV1H4TrYAsJeCeGC8yjHiawzMm9sSnw4e
         NBdw0MPaLWKABuUAh0R6tW3PY/6kYzAyTKufBxcVuy/LwQsOsK7E4jseaq/X2Vhl2Ywz
         uwXI5ZIQuE3KsJ+qiDLuanubj/wuoTxOOmLlz/1PY+JxQEFKjy/Jhu1umMRrLGn/L0J7
         AJmg==
X-Forwarded-Encrypted: i=1; AL+hErHw7x/yePJ8iK6gpKQErrUnOJgz7HExOFlfjuhix4uz2BQvn/7tam2eAw3ELVaHodGl2ZU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqkHluvtdiK+aPJqwzHqFuloZaX0s3n2eLTmB9LT/LRLogoJDe
	QuWNoW5Aj/4yHGsKrBdVs9r+Q8sr5wfUmznmDUrUmQNJj9zByZOcxwzN
X-Gm-Gg: AZFdTZc6PpivJQGs88mT4/p5rGJ94QgPlvE+WAMOuX+jqmpNbVvqQebrXNO+wCIGoUI
	7MvgXCX64xbIfUG8OVTtvz5Q5sQq2hZw/qvLDabqWig1Yi+rLfHiqNKk/oIRZ7WQHc8LZbQELTo
	nb8rcF8Kl/qt9B7mDmltWLfGAhdpi2l+RiFgSvbFiiWuCpEuaraiflC4QM5vJE7NzVDb/mwMW51
	+9XjJdEdFNuphTzhyvBTjgyCEaKQiodt3jieX9js2Y+iapc4U6KvHV/F5RevCSj1YR0bdQrbU5U
	T9W/E2Q9qJ7oZCCCdAPQOvaXqztG6w3OA1h7e0rvYNjhlS5yXKmOvQXhcWhExyg3Sv1tOa6kTjZ
	rBBfOa10VoTlMC4EaS+Y6kbwWBwd4NrxjkUjU6182YozdPsTS2fn6m9h9FgVblYU/n+cz5aT/FQ
	waGqyxIbEUwrB96OlC783n0qdgeCRP7eHKhgr913PqAwRGNU+32bHEOHjy0qehBnRgt++UZufwz
	JI483a9CRRY2ucTY2uUG3aKKiZtVcbscd/x93gbciCyugNLaGH0Z36tx9GWQySFB6j2n78aszGR
	UU1n0GqfCU1gIDFkvkiFvSZ981F8K66jwYZMT7tYpO8luIm1IQoDXrH4yZU=
X-Received: by 2002:a17:90b:510c:b0:3b9:b5cf:2ce0 with SMTP id 98e67ed59e1d1-3b9b690ee01mr1696259a91.36.1797695673189;
        Sat, 19 Dec 2026 07:54:33 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:32 -0800 (PST)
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
Subject: [PATCH v5 1/7] dt-bindings: vendor-prefixes: add phytium
Date: Sat, 19 Dec 2026 23:53:59 +0800
Message-ID: <20261219155405.37268-2-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..374568acb2c7 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0 (Apple Git-157)

