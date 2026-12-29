Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549414;
	b=YM6u6OJML/HqubZr2J0gHd2VBH26If2aYoKakI67c9JVGqv35XcDWH4/q24Pk7gter1Z
	 JP8nOampkVcRbS+kX8hWfzNFGCWEMy92lwcj6l46Fcu2KDQ3dC/MsUp6rZiaWYdR+XBjt
	 vh0YUmqxxY+ueN8TY/bOJrnereojOqN/nul9uNPfwOuJpQ5iwJtTiC/ffxMb4+rJpeKTD
	 c9b93yD10MLwJRilcKIfjVX+zzDgVBzyOaMRna2bCTYCvfZtT3GyhAFBWXSYyXbH8ZVni
	 n5JedlanMDkrlMZ3wkw+3Zra8GF3RZbjl8HFF3GQ5RU7rcAlYdtel/vlFKwfzLYCI6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549414;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
	b=IFG4/y3ayO63KFEP4GNZVggrIghD/ogrBFFjGm0pBmkU03AuJbpcOY8+ALnEBjiDVbXe
	 KXpOpSKAT6nlZW3MJdGNo7oszpOrXUqk3NAxuvB79EyTSKVz4d3waGM56bh27c4PGj0TB
	 USoW5FUmJJud4H4yg+vb28m3ZUb3FYIt88c6FhuhDxk3FyxlcVXpFpAMvPCHpV1G++uQD
	 qqOfJLUqJq1gSPp4z/ITwjuQ4JdOZAwZmmZlQb736V23paTVbrU98+wtFh80WUvu/XMIF
	 dL1cLVpYSxYZi8W2YOTKD1R8rhT5P5hKkDdW1GmI1B+s4s++Ktq9/byfgst3mKR3BLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="SurW/LY5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97183606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SurW/LY5
Received: by smtp.kernel.org (Postfix)
	id 4BE901F000E4; Tue, 29 Dec 2026 13:03:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549414;
	b=HaNoJuZu/CcUJfZ8Vbvbvnv9iRZ4EQEQnqB85j6TOuk0ywKH/94AuGABZaBy9UACDd/6
	 VybNGzCTrVOO6kemMk6ofLEePOIiwZTN2aIIR1k/XO9orVSzGzevkXbjPruoH1fHAouJz
	 WtRG1ILaL8d7AtHT64RKohv2cgpCeL885JFLeVFgsHr+IblZ3hNGgqmX1lTeSveRr+vpZ
	 347NEmAz8k8BxAXhXee4fJuynVTnIdL2VMXo5LaSHx1sm2wwdfyQcWbto23h9FhRwZF3d
	 6vOOP/DxwpAauFD8jIjR6DZCWj5inMK56/b7c63jcijCGs2GE5upd2kxsI8UXLviflA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
	b=sIibBBGishyKu/2H6MrHW9CLhqZJSfR1j8U+a3ebtyfHuJqjbObHjbleSaTmIlXp5he0
	 8W8AdXBa4VVHLkYiITjew3LrYcEIaAjnJVQ2c/eYHzuYhqbIHggWLIsrsibcUYmHmUYvD
	 7sfO1xfTU/mXNcqIbmXSEudWHU1pYT6T6bZvH8FCYAmZNI3f2yFMRONxES3DL7VWumx7C
	 rDO+kqG5esQTzMDwd0acIfbJpW8/xXUdLyK3VNqbNDQaK0P0i0LMpNrn9teqBF0/k7PJk
	 mqxx73/Yja3kpJ8LyVyy3wXCzEiGf0FY7yJVpFxnBEjcKyZUXtaarXmBZcKmc4lVs+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="SurW/LY5";
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45DFA1F000DC
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:03:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SurW/LY5
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 45DFA1F000DC
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2510834a12.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549412; x=1799154212; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=SurW/LY5w42orBpvG+efZO6TEF32V5naBHUnzT02EUcYFoYtZdlc0+eOdFLfswwAB9
         L3yzvCNcNYM8hru6Xp8pCj/+yLB9xr16KJZH1UnRhqrvJoY9hnclfqVmWN12jsklZU51
         XVee76GeYos5Z7xOcr+qobHgQ8JwrZK/3utzgFbfWwK64Po8FYUt20gzu/IeHSPNS6RH
         aAj/r9aIdM0OIDdDNDuafBpBRTQtugOVodrC7/u+3c2hXEnTWQskAMo/7vhZh7Dk39p/
         qi0jmMCTGrQzV0rK4J4E/rNJgLrkjVSu1DDb4lmVarxsvJU3k7SRCJ6PnGbg7xkXJ2Tj
         gCCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549412; x=1799154212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16bY3K6D+odE3myfnowYpb5T7n6BHRruw/ovjct1Na8=;
        b=xd/Y/YecyAg61fM1JefH/MfEfh08SGnuv0HZHoxWX4nNjplfk66H/aNYhOgoHhFT1A
         hwanIUbU42dgSAnVETk6JkVDvO4yY+YFWSdz8I+eCIAglHB6xfz+vtIQN0HMMLM1vphE
         gfIS5e8+KH53RpCUmDSE6a7r2GZoEwM0UR6d7Aw9h+gxXOYW4n6dUJQBe+i+iRD67z8d
         Tdnbegbr5uAA7IHvzTR2piSm4OpbyK3pMM8W5bTHWsardJZZY3kpKrmm7pH/GiC/+Y1k
         hycyAbwzvghTsrGTNkEzoiLONj1N5pYC51hi1xeZo+csQW7wK/r3AwwxqFnNjfBACvLL
         jOyw==
X-Forwarded-Encrypted: i=1; AL+hErG05wW5nVYZBXs2H3Vj+Et30KpQE31DUcVWeURw6t6N2atg7rw9pE+AIZbWvKptVtmqduU=@kernel.org
X-Gm-Message-State: AB4q+uFit0EXpf/lOyoxSUqm873t5fhejyiZ9Tm/2HJ6eKeENr1Ohlwr
	C51yWQ/1c6DUj8MiT9MFKx09841JgdkMEJm+Xe+aIw/beLTqF0ZiPs4FpXBPnClxutY=
X-Gm-Gg: AZFdTZdb1knD8rwv01d12qf6t63QIpdvgt8982eV2g6fvShfhFUsJJKSgvMhR1x8dho
	VsfATJJgS07Ha8nod3QU7dBVkK6ZBR6a6l6dwLz3mNUjqRlSvjIxKl+0x7uNHC4lYLTXSijBON5
	iC80nUhQNpoaWkOkE8SRE9uNVSktPd1LEYJYsORQgJ43oH7I2qyPaVSWFIdFc4PiySjwcAf8ZcP
	y9KSmSnQjfNSjXksHCXHHhWor8QmOsKuQ24SP0fLS/AkBM+3IbCDaHSoeemRGm+PQkLbT4I3OTt
	uyne7zam2aqj+RE7ey95039KzR/LznA+5Wei7BrSGnTJwgmTh4sVDYKuu/HJwWum/cFNBqzswl/
	2735/dL3t2gzRat+JKqhtZCOcRA70HuPRtl8PGpjpSb+Ad8eC80kajT5JdmKNPyEVFVfyL42P99
	hEWQXoeuFtMPot4BiZekOyUcuGxlhIaRWZb3QEKsiT1DNfb6QBVChMMAeS/GTkNgfyCQu2Sd9jK
	xlih1mPSZPJVuttGK9L2jXDkAkgu1Aha2FuRijCrwhSOhq9ck3ckmDZR2DeCn/i5N5DcfrpqZ8Y
	Lb104mzL1KtLIIXQRU3W/aezNGd/vpVhbygxsU4I3kO/lie8RTmoX1XKimm/1e40vJ9PT1P0Wqy
	GIOlZ
X-Received: by 2002:a17:90b:5282:b0:3bc:3119:e855 with SMTP id 98e67ed59e1d1-3bc3119e8b7mr9312177a91.18.1798549412603;
        Tue, 29 Dec 2026 05:03:32 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:32 -0800 (PST)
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
Subject: [PATCH v7 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Tue, 29 Dec 2026 15:03:06 +0200
Message-ID: <20261229130311.189856-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za>
References: <20261229130311.189856-1-ag@ffroot.co.za>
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

