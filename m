Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633950;
	b=vfyd3cOlznHsk+s+gdwynfF9LaxQYzP1i2QlKI0/eG4M9eaQDLBOhM8fFEI1u2Upp7K6
	 D+d22Nck2Sy16vFnrwzx0AF9d+h+tCuKdm4xoC6rErtcJfdfXug37Yh6EmHR+F447lXLY
	 ZSt39sJWja89tK5/7zM9He5dGLeVlhAsxYx9O78GdYqT+9Dp+mhkdjkaRmKCWvYofTQHR
	 hjdKNWbLJ4jnei91Gs8ecsbI/lTcqSBz6V5GVwzb6xfqUKeHdr/66QqfAf3Zov1WtDkBZ
	 4QOhmIivKEb4JofxlHkYsYKvREzNLJIO3ddDmC3TX8af9OL7NUcgi2hpShpyw0yXEYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633950;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
	b=VDjpdweIpL0XHND2baE5DhQb84KqzoN6wuoOQmtcDcvyGg1VQyWVmWaVojHMUPoC5RtX
	 2evozhsYfmFXpqY8A5S1oyZfBWqaYvs2hMyiJBLgRdYK6LG1RYGbLoYnc6paJB0zTLwLz
	 7bHT4VCUF4eXu/DdXyd+ABJ0/0ZxLLOR32ZT1cqT0MqYdD3PQhqDCqcmSf/tUK7964v1a
	 aQBbzZ5BWElh1QhotijmI2C20Y00F3Z1KUeCy9RkZbavNsX/6dhM92RYNqhUl+hgDWYC9
	 CojzIpnsJ2e9Zq3DYE+S4vT/mfWzO++BoLGK3qoV/b5XzlEnlomiCBDFoHdsdDJXnXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fWZ0LU+4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50CA606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fWZ0LU+4
Received: by smtp.kernel.org (Postfix)
	id 778761F00A15; Mon,  7 Dec 2026 08:59:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633950;
	b=g7+DfZrl+rE1fB9HBlkfjYh33z6fUsv5D9TSS92z5FJd0wMYAJQd/j+9Ee+6JeocFYP9
	 wfSSPuVzYQ5YrQB+HK5rnzaTdFTuxtJP+Z9VyC0AU5qsKU6v+m69BzRtNUHyR/05ajIKX
	 thyTyltz5KGUNSn5FS8wR3CkbU6zM8timIidG9dv/Iz1o5uUqqVCHvXhA99Gm/nr4FYeh
	 vaqO2tnmQjwcTpJyX+Do2Y57Fn+I+wQ1dQOoFcnWwOn5QwqZrYJTvMqQx8HoiSwCUEgBM
	 Z1AAkQVH8X9nGVQs8yJx72yT+cUopiD4AQJKAzxcqSOde1v6k949cjKWS6ie4UTMRuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
	b=m9gMo1LsGKcgQV5zuadDowhAiEgzip72Ew9q0wR7iz7YvWtNXJtGwmcWyZyM/tC9Hj6s
	 6gjE5xKWfkcaMlT55jrDyBnkO+xzo1omz1MGYQq5ygVWuZ9VGhHzQSAVhpc2mpOBsAxJo
	 W3aEcGHaSdXzPBRfMeV6RdizxlCDAt9Tt8vjzA52QChBgLqNlquv1MaBjZ7/kPssUcVIF
	 fgR6OYFw/hfKgCjXg1uz9KoptBKdVvvmaN1Gn2GnowsBSEmAYRfLXp7PAClmznAR/ARQ1
	 sXMHedOT33jMkIw5t3r5xlrHR/Zv2YjIT/8e58yy6ArhhhkebU7XVevyHNFwt2rhOjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fWZ0LU+4;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1CF91F00936
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fWZ0LU+4
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E1CF91F00936
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so27680465e9.1
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633948; x=1797238748; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
        b=fWZ0LU+42mRa2S4IkRCGB/+eudUBHC/g7mZBNNqrS/v3a/nw9qqIkaoRWe4u5AEsgS
         pm9S5/zgjSxvrd6bvLJqQwneVBzs+DPPtjWmrJtTBLnjfaGeVG8luugx5vh2ELAQIAd5
         a9p8c8UT3W8qqNXD8itdbyQi8RfQAfydv6k2U8YJP7qKyjY1Lt8YiNJEn4Y+HAPR02qc
         FsJMwU5CxYrcbski/Cg3KkEF8Cv5RyBbvjePDhK+CikHzS9oLhPSVJzdP5sy2IkxqkjF
         kfkd/LN9maECxk0fCTa97WhIQJBryggZAEQ82A0lYefOozGzDjHEy9qOYR6Nt/2IleNy
         BR6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633948; x=1797238748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cuhpVQeuiUzHm8sIS9eZYiL0zQ2v7tUcxa7iCGkM7pA=;
        b=YBQoXNy/amk2+Eul9xULHvbycmcZJYl8dTS7H3+pSYnBGrydIHT/mHF4A8J4PwUZZT
         i13sX7n+bO+98lW2dLA0mMNXDozJiF//oKV1bRCOqrqeEa7Ysas14Gv8Kp65gAR71dvB
         K3eLrucKQwnwEoDqobxQyZjzEs52neGMdLvFrMKKH8BdP2g8JZofY23we5/+l8sj+OHP
         +a8F2YzOAmHEJBgPqj47u3uLaDz2zz6VrUtTHNXDfusf33amoBg9JWH3KRDIdVNvlmJz
         kD+CrlttRhsp6s4w+0xtMlOwwokJnuUveXcEsbDGifRW1Zlbrwqzlts6t10ck8oC4BTF
         0whw==
X-Forwarded-Encrypted: i=1; AL+hErFDyaXgxudUWhahjjW3lJuZOQNEANSmL6w0TOh+YNo4PIWgOkyvzIqxZUz5tSotGYP+KRk=@kernel.org
X-Gm-Message-State: APuU4Z/0AciVrik0iiu9tXsZYrdAdG9k19ONeknqoriDMPNgh9s4bv6Z
	BbQg+5z+BSYrw1qtemGhb3NyGHmeECM9hfb3IEZ7eY0AgzZxyCjnQwNahO5k4wzzXZs=
X-Gm-Gg: AZFdTZctSdfhqo4a38UK3ASmsQ0VRgL2R6fe4elzr6W1SzXtjV2nFsnh07E1MgOEyGP
	/jOVER9oFkDUZOG7FuGDawZxyTo5URLCK+dGekV0pa7wumtMh0Gkun2LihRga8D5AVhnBt2Njg9
	WswugrrHMYuGau+2lsfjdqZm9AP8KGTjs4QlWAsTaTylNe/pMr8QRRfzZaS1I068ESyw1260M+z
	9Ns4edVXr1BEkpBzs2bwAIVl3TSzgiCd7e6LxEhVGsr1F/l1EtqDnb3vjX/Gy3281vgUhLuh7Y8
	WrQyx7Ppm7e9s5wC30vjmm+QLuArGAg0sIgxXbtDfJd0JAC5KrhQk+bgUX1AVx+dibRBX+LHRUJ
	Ck04XLRVR6WpD8OG42kv0UbJzhNoho/KNN/UlJUyR7zdDp+DUxRt6pyxKzVr4tb4gZYEXc4O+t4
	6unQB5RH9RtHG9v83XtgZ6SVtbUKRbNDP3Zvkm4cBOSxJK1r4Wo7xUR6yuYbDyrxeHJLyqhnQwN
	ncUGGGK7axH+Aro7YhlzAXpQ7QFldUY6NQeF7KTcwXklO2nliTL8TiJklGloH3gj9FWigX8uEsU
	6Wq1/IOqaKnflgsV7UZsCO1En6iKGe1UsqhVAM9oIUpjk/mwuwtoxCU6Aa/c
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bbeb8ecbf2mr186850935e9.29.1796633948359;
        Mon, 07 Dec 2026 00:59:08 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:07 -0800 (PST)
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
Subject: [PATCH v6 1/6] dt-bindings: vendor-prefixes: Add Tibbo
Date: Mon,  7 Dec 2026 10:58:43 +0200
Message-ID: <20261207085848.397481-2-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207085848.397481-1-ag@ffroot.co.za>
References: <20261207085848.397481-1-ag@ffroot.co.za>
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
index a75a0130c4c7..26bad6a49701 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1774,6 +1774,8 @@ patternProperties:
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

