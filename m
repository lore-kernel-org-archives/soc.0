Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552292;
	b=SiN6l4G/rJMzLdh3McTVirm+mK3La7LP87t2RxhXk15zSaIQTSgGdrC3NMCk7M6KOs32
	 jdImSQugvTwBJaefL/WtkR2P+eJsUX9mkNhEi2GLIBTrK/qvOkWbQJMzBRNKdkpSPpEXE
	 4sfwir7d8S8D5d8HVfjlhv5F9UL/TYGF80Upe731/yaz8txrdW25C4FajjdIn4OwPFo/o
	 e+2pdy0lm1JEOPOEVhqx9YHZ9pStQ5mTj+DmsLfYAL/NZ+CKEnCj1Yy5VXqY1J2tAArSm
	 1fjGM1/SNg9LCYqN9/TidxVKVA3jDbBGD+JgP47/DVqNIRXUCOXjlZQt3DqK/sWIhkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552292;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
	b=XL8mAQv/YCtI1S9XDOwwXP7utbsF/TtVZkefp6qVLne9qkcQdCj2dBT7Cw73OZDeAm1x
	 dtND6IbGiAR6lrr/hOT/mePsXS/41/YtMm2y0pmDQFkuYOS2/Bu9JsDiPXfrJBZB/s+A+
	 m4TTMzp8s9Geh8m1Dzu8/G/OIecjFVw2VqGFHTJRqg0zC9xxczwi/n5aiLsIcy1Y+4Sj3
	 iAxuf2kDmvou/iQCFRfbxYcyfHRqpU/549JS08tx+e305lj7JXmauILanU1ErCNgvvhUG
	 6IIhc01DhdeEjvCN4JUFcwu8To8rulaoe6gwQLvYVBTEIbH19PNS1nyA5IA2UXRlNeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MMVj5Yi5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4BF606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MMVj5Yi5
Received: by smtp.kernel.org (Postfix)
	id A86611F000E8; Tue, 29 Dec 2026 13:51:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552291;
	b=tdp/dD713xN8cef4wwqbRVhLe37tQWAOtma6sBZ1k7W/8azVhxu13vgBcBN9kV+GiMAR
	 8sF7ZP1Xl/WiL9lwOHLqKdw5jtxoBCJxjzWsfQussPTzoLFT4xNr2wxqlE+UAm2K/Cz/N
	 38bd3ohfkdl0ZcwhlX3WZkI1PG9RZSQ/Dm0cx82ru4ugZws7ZjgvzOoeNqG9iaz9QA5aN
	 pN5Gf0SNM6v4HwrjSIWuL+eZ1TJ7rQlolULtkyDen1hXhCbMYjDmQGrdn/p8l1TpCjAZF
	 raznpoCP3d3CB6bjqis8bwi4bWqmMRfpcv4zNRc1UpdZCKRnlDlcagHDDcu+hTIl3sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
	b=lU0G4XM4wSZmIfDU59EAvFQyhqPBUEv1P1CMIlgHNGWaadz+DbYW3fyNnF2Lr9UQfJf/
	 nJfrxtAueaeYoEnwn8zUaXE9CI69d6O+XHdQ2ecFtLgUl+WlVcwzeN9uTsiGC4xLLFTyq
	 Zmi5MwPVOKTybO/kuKV9mH5FQuDvAKf2UVv/77yY39S+8V4T10DjrHkDx9y/Wb3nxL3ON
	 nZ94ZAcw0jOLatefaOqxU2UGzGS2H/MZnpY9qy13Zq3xLVe/B+QDW8q0nuuwaCBlMd7Q2
	 4OjzLan2pPjeTPnyOo+ODueUYNpo76UHwFno/DstnSSlAgCuwgef03IpkzD3xxy6DmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MMVj5Yi5;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C60D31F000DE
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:51:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MMVj5Yi5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org C60D31F000DE
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7610371eec.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552290; x=1799157090; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=MMVj5Yi5tEbqpmrCbzjCuq2mnDhgolBLnQy8Qq/O3ZxrpO3NegNIsN1pOB5OTl5vwP
         wHs84pqkbV+fMZH9dzrNdCx5Eh3O+40hzs3n9Jpk9rL8NRloJtI+wCNkyuAm7uSVfmBi
         7HTH/2svTazNsY4EcfbvfzJfeurjRgU/79OhcyEBf5b20az7g498tT2dKhhR+bzwvZe8
         dntGIex5usB7P1JOXK9kCEQbLGWXXnZQghNMV9rJF/lJQE7QkLzhW4YPOhU26vp1PE+8
         THg1XBxM6vzc80Sf6PiGzBOn53sghKKxMM68d5e/bemYdP2JRR9fdlJaw5bI1nQltCNb
         ENlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552290; x=1799157090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=t3Wv5gcd5cu4UHXZ8fBfiIJl4aP9dvkWw3pLbjEhsZ1uI3zgmXoqSMomp5VGtTquHg
         vK0csEqa5vT+x5+kl0Z8RK8T/Vgzd0e3DV2bgeFNwGx2jYypJ9LixHB0U5q0dVmc8ePD
         LIiRF53R6yDf9pUZUo5MQYZn2kTvyKVqnN2JYKgQKIxkOqFLdLn7GMYSP516ABr/76AB
         izGdkkb+hpxULOoGofOu5ehcYDsJ2caJAYE+FMKzZeJ+DGl2GXh+CLthA4UHJBSxIFFx
         nqLtQZy0bFFGQK7knKcKqege6z25gayhsIbBIzv7902qNap0lDsjw1QPMl7qkFabdJFB
         S2sA==
X-Forwarded-Encrypted: i=1; AL+hErH2rNjDTrHOyzTEBo6SuDIegUfEXUPX+4K4tMa8YodQb6WlHIylFIIStlT8r9Ohdj/g+WY=@kernel.org
X-Gm-Message-State: AB4q+uEHbWFD3BuYU9nR7PyNtTz5scUsPz7sSm70xPYboCTPrIuL7lP2
	oq4ONNBruqMljOCMSFrTnfkRonJzlT6Y/KdknByGVLRkoDmhI+vrnzYCyfCHSLlroYo=
X-Gm-Gg: AZFdTZdFolTJTnyqEUPQWPT/q+SRPCG5F9QpEbcq1ua5XofSS/8tmfTH6t5gtwVJ38F
	B9grTTOgaXDKnbZH5PTlrU7d7jqIIRc4E2d2ggIRQDCFHFjge5WK0je6LF5ASQ0nT6hyiRym5ua
	zAuBmWJ14IbBCWLXBx5GYAny8ZWo8dNt7DOVFbWvnbepWMqg67gbGD0H8LkP1D8T0bMWwouqrU2
	sBA9VEstNg3wQG+Z/ccQXYrZOXKpLu3GuvjfHymTcYFrK0HzhVtFFBWdO+sx3Qrf8DtLg3eeZDn
	uJQo2UQA5Fj3jQhi8BuHg2UCeE3HeRxiHy2Y4eyBPHBPuW9V+0l3icq8zXPHwJG88bSJ++W2oGT
	pkLTS9eCaX6ma1fz8WlDlRqp29Eq4UcmBR4+Jb8K63VZ9bwSGN8Al+q3M0veI7g4LDpJZXkFL67
	fFw++mWkdNUlcIjxVN7UY1rKFgQtaVY0sDmi6/RaF/ojpdnC0DTMymqEfrOaqtvusKOxtiT1eKg
	lW7upqhX+rTsfUpAHS1ZCfXjpWwWxgSB1rH1HGVElp67XpLCKPJhple5Nfuye86sCIvyLQEvZWV
	r6tH6sR+oj2O6S3BMBvieFzUOKhCZWFxU3eicaFJPJ3SWyA19LahKub8Oq0YZoaZVyFJ+mKG+WZ
	VYR8X
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr35145576eec.30.1798552289867;
        Tue, 29 Dec 2026 05:51:29 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:29 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v8 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Tue, 29 Dec 2026 15:51:02 +0200
Message-ID: <20261229135107.209293-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229135107.209293-1-ag@ffroot.co.za>
References: <20261229135107.209293-1-ag@ffroot.co.za>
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

Add the vendor prefix for Tibbo Technology, the LTPP3G2 board manufacturer.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..b9796eb2013c 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1778,6 +1778,8 @@ patternProperties:
     description: Texas Instruments
   "^tianma,.*":
     description: Tianma Micro-electronics Co., Ltd.
+  "^tibbo,.*":
+    description: Tibbo Technology Inc.
   "^tlm,.*":
     description: Trusted Logic Mobility
   "^tmt,.*":
-- 
2.53.0

