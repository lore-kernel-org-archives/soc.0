Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345963;
	b=gk8TytW7qEd8NfcY8Lpbiz9nvpRLoSaesFX0ivVKKgDcPTWcNC9rVaGNpApznjK/9+82
	 6pYkAKcB+f0RU4IpdAD2+Sk3icGfw4dS5Z70eAYocbmQJ8hHox8zX23H1FrSSJjpLoXGZ
	 q10TXq+8GMpdKvYOn4nwxfea6NyQjVH3vVb9HwFZUk2T0mSlh9WDK3oLqaMB1Rvc3t+AA
	 554KsNZCnIttjtH3CjBGXtvyteJv592cBUzGN6NdX7xFGC0LMViWS7AdrTMlp52qxZ4jl
	 GIYp+Y8IDPAOhD59kLfABOlcVuE7x+CMqct+/QHusYpTn3ccwDVS3WwhXM8pxnwmYbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
	b=o9Ty1Ddd8nqEgbQWB5JuB1gQqmusBoyyN7LLlwKOZFd+EgMfR3UFIQ54vb2RsIrRKbfb
	 Gane05BK79L33QHEmGY8utxMXUVHjfMcPBGLHt6EVgHPT15s0TOZy0ZNESF1kqJGcKb0n
	 eypUaJyUyHOTbSorqoVwWlLJPvClUl0tZ9SESsps8nxuXyc5CMou+YpCIxpd8d41MNyBB
	 aowxUfXTDpGHw9Uec463flyqrwX13ZrV2W0XPoPr0TnNxDx1zxhliD9qZ4zLe6bjGIfwl
	 IJFCVnd6JKC04XBBQEI6OipQZwQIJsiopweTIEKAAV0la+w9u7YBDl5+D/00oO3RRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4OtNQRV;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EDC606A33C
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 00:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EDC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4OtNQRV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04e3bf46dso4218175ad.2
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 16:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345962; x=1796950762; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=P4OtNQRVsr6D8FuPV9QY6k4jLg4OWf9In9dLIOJFM/EIuPdp1zQcf9xFnZIcoCx2Iy
         0oySly6hRvpLLwRcexQWzqzoSYEtwL88WXV8Q+dro9Aaa48sWSf+WB7pPYVhSthCD6OK
         Bly3G2f3QxuRYGqlLMqdy5InY9G7YbHnpbzrYEaYqTGGJkFaCh4hJJ83OELQuAPq8rkw
         rAz1szX4etxe8FrHoHcNjiUJXXrUSKLedteh/uEq60s1vEwPsnJFhDV+TCPPhyqVhzov
         Skmii65ZVOcT/8945H9WnlxSHzYxDagcWF1rSERlRpnVl1Qo+ev8ZNdjijAw0NqomHUb
         LxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345962; x=1796950762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=Y5WDfTzLjGE+/zt692f8DWrLB+TkCI0Zh/bzqAvUEEal57Dq7QpkSl6HOfXaPBcx1K
         MfwPjF7f4BQa74iq1wAMPJlEqFapjGQ1chP7++ST8C8ig8KJTwYy9o5tTmhAQOynW1M+
         2udCHTJrLFkr4/12PuHEJYwptT35eEMD5xyffOYv9pKKGHwC5iUy5xjECsCrING4JUAr
         o1SthbYT3NwVs7jmCr1yAR1Gh30AVa4R7Z7AejgXSr7KduyRaza9KniUbBDiW5Y5wY9i
         lYjU4Ki+UZnZYmKR9LOCq9c+d2aHuyVqOECoUNP1oCk/77fXyLX3+l79IOb+kR4hYYnK
         1KRA==
X-Forwarded-Encrypted: i=1; AL+hErFUS5Un5KfvEJJFiNrWb4CgJrVnJc7sabC7nPDQ4CZGr0FFi2JJldp7jhMFLV3CDEgNktc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+JMwP7qaTmB6zdeP1TxCDzQjVOXTTWGPRozLsFWMh3aRjWZ88v
	lGFkloBXx+klFz76ukVMPy2d+MVkBQIw9xraKsZ3/esDbk3iKXavPMsI
X-Gm-Gg: AZFdTZfgfJo3RUFtHfIkM775vljzM4kUY3hvM3r8RpzIrAMCYojf93fG/Wa4CnEIZU+
	1BJGdaviPVY3QhhUOe7h6SL+TfznvexQ1aMQoc+J0s9PwEYk+GwE4h3hfzzp1w2q3BsLpt4Kqri
	/6wF0eF+uGjeifdiUB53hG6mcrblvwbNTS9XixUz+64FAwuk/576lN+pRNsDp3YmTzTA6BJVgps
	Ba8weSb6o2vxrlGQSuXkE4hdKcDBfudQZOzPaAkavCPeNk9jBTOKb/HQ2Fbgh6naz7140DWKmGk
	kLiRiWhatPCtSsIhZh33K/3bcTiGjP6W+vWaeOEoo0oTkdjDdMAcAB9z8ZGU6S5WX2/lOdlty5+
	RQWv1hGiGKNkfI2+Ouj6FCgq0SKRZYfzNucwtoJIE2QSigUiHrlrNFv3dgeWaG2sE5njL2M0J+c
	/IfICBU0KRaghDGoi7i4nBfahd0mpj+4TcBZe3c3HjJrV/kmg1pcnIBYhRg8Z3DLIK4ygH4e5sK
	6/vWggcHZ+EWFHyS8Q8N4W+9qYqCYHvqgRuC9/QpMfkVPIwlv1OO1JYW7hiyzDuJtbUn9LsnjH4
	SVWXinfFsVpvmg4Em4NAXVFXZWVV+ckuTPYKxQ==
X-Received: by 2002:a17:902:ce08:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f1ba164a6fmr2643695ad.22.1796345962151;
        Thu, 03 Dec 2026 16:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:21 -0800 (PST)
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
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Fri,  4 Dec 2026 08:58:57 +0800
Message-ID: <20261204005905.29740-2-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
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

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

