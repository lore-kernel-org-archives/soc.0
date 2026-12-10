Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916470;
	b=1yCyZMvdI4Ym/gYJXndb71WHcu+AHtVsWv04h6KhL39O5bSxkufXNpAxt1XNRw/lP0qG
	 nCKlldu6RlSS3DRCLQ7Lx9Kpu0Lm4zeVkSAF4J4PV3vyKsmH4CnQlK8jJ+ddtxx4qwFfc
	 eGsYGBzvAt4W34T/SduY4p06FcZ05AvsJzfhnMrNwk6lVqTkC30yQ5LVcKlusF9CMK95a
	 zC6wavYBmow4LgithrC/6AvoTEUhgBM1DHiSel2GvGOoeVs8ukPccnptxlg+Mb9BMOF9K
	 xhcwyDm4xcQhXhLVxe12N5x6tjlA0XCUEY34wG0r/5PvOA5jk7H47r4gFKqTDKV6w9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
	b=LNEzd5dkMFw/+tB000qt/cxZ2QQ7ocxzbonQqFMTlyxjGnrBkiLyxc1UwuSSJcjREjX2
	 3HwpEJsfrWoM3cNFhNHfVTgck9Gj7Tkzw3HEG70hBclC5BUC4r3eGCCXjI6SGtazTfFHn
	 AiH2jr7fy8Dp96GEvU/+F3pbcuYxqaC6zpwkv9JjEjm7vVqErMROgjaa8jjGnmpY09zFH
	 DQyeZNwYJZIcidGTC5iSoxhf0Mb0OyngKILkDS2yAexO8VgFFJ0pfUOLS43FSiNv56HhX
	 889VqqnJNIX5iqqu1enhfUIa0dK8AdIjzKVvUlyYnQGhu4xUnw2rqG21Lf0U2kGoLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0Q15uzF;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B95B606A32D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B95B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0Q15uzF
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0213202fdso14576445ad.3
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916469; x=1797521269; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=W0Q15uzFMWD7oDF2J39DFoKRYqeZ+LsdzxkjUl2EISbuJrsg15/9r4moIo8C+h1JWr
         bdkmNdtoSurRnYI0TXzp6j150eoYSTM5FPwtzPlNXK4/k7MKr+uaUdy5uf9OBHemPg9H
         2/XAnpa+rQUl0T3Tq/xkao0pC+Gk5zTtqgB2eq/xOZAkoDZ+FRFvCMJ9XU+SJ+rMGc+a
         jeUjKYLi1E6Fa8iV/p4w+dw5OV8u42Ipn4Vw2+01jl4pt6Nx5F2pLwcSMF3wGEI5HtuV
         gbOGRKl1Wkzg7bSWS+bBK/9wCm8+WAxEvBWe6SSMVIkZVnU21osg32ypFV4/6v5NpCcn
         c3sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916469; x=1797521269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=PZzFvjji9GoBE7foI5jGAmFOIzPq175nN/k5kmNDHeXofZWaINlI2KnWXLTDefR+LK
         t49S1uOkj+2Qvx1vvCPz5rZYp0y3cEvsGjjUiZkOYRS68wkHLSdth2YgANCsiTuvj7ry
         SnW8Vbqq7dCJUve+lmpypooVkkYgsAEot6bx5mKXakCvTVYiLEg/2AfbFxMoO8X4ul+o
         75a2CjqfyU9YVAR7mXvY2WTha3Q0moenXtTyC7WopgqZeSqfmU2/ZMJ++ZZAhuNh9lFM
         qVMZyUiIYTNKPHytBhFAtxXsapQJymW19nZaP6iJHnBoMu6tOe6bygTzT7tiN+iRwvPe
         OOZQ==
X-Forwarded-Encrypted: i=1; AL+hErHYrnbeikFUz4EpkVxnDXNUcrojjzmjjCzGuAswJlllASPsU3/SqcvZZAodmJZb3u2cvtg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9vKIP7egYCtIGaL2Q/4GEkDWKq7goZSpysFwlPqq+mrd5qqIU
	0gRnwvy+AGAPK5kNp51sbaR/DP+Yn2ndzjXTDhj9++4lSZBoopO6BkRR
X-Gm-Gg: AZFdTZf9b4D41lRnWwmo+AwtKrZe656MPId2bUdQ5C8TyyOw/3Up3AGdzfktpWhn8cI
	/ExHPs75gEUgwO1s7wPna9L+CxiKHPVaEoxo7X6kRabQGp9pKchFUN9KiTU8VOqYH2BTDOZ2Z+i
	/ln9vLTq+hJWUFxcZiqTwErszdx+X3Wl0bOUQjUWrlqIU9S4VdIcGUlB2Op+r4gozMHD2sQXQMz
	P3PESYTpbTJw6bMi8xMeCS2SNSeURx/mTGjDsUqDesZW/UgbFgFYINNNAzUHrVa6u7R+zW40G8J
	8UIl8wX1qA2Sa/br8ifGpFBZr0WSzw6L8lTs9rGW1l21+TEJcXZmxUT5k9EVeT8LVUY7RjfX2eS
	vHiTHBtel48gZnNvJJKt6Tj9uJn0gxfr4w1Df/FXMrKvKzf696VHEcvc+4yZ3Bo13qQUhhyo7Zf
	v1Kr+c3/F7bloI9SE3wvpUL/CabhOvSwdMdLODmhaDydabj+TSPoPTl98hq7u7WlPWZkr147i5t
	At8l2Jebcxtehh+25BNXrjWiYejf/9F1LxDka5cQufG7axq9KiSCZgSqTeePHDEEL5hMqrA68rY
	odu0nOv6xOcy/E+eQoYJvBo=
X-Received: by 2002:a17:902:c403:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f42c421e79mr72409245ad.12.1796916469066;
        Thu, 10 Dec 2026 07:27:49 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:48 -0800 (PST)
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
Subject: [PATCH v4 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Thu, 10 Dec 2026 23:27:23 +0800
Message-ID: <20261210152731.95070-2-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..374568acb2c74 100644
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
2.47.3

