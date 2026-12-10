Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916484;
	b=mqWY6IX+fmz6qSBziu6TtLUbUpbMi4hvcAtvqM4Jc7hXjFUk5tXDGnOTjkpfD5i9rn3l
	 iI973uBMKy4/JxLV3T3PUGasmW/IvG6allZ4JjfcwTghEgVls+4B3F86rvAZwAKvisjM3
	 aO5Ia9DQIP/vcCylpJKw5eoVNHpJXnNZehdM8ZBEx8VfPhnMZMCj6brmZ0g+o1FYqxwD8
	 sgK5xqr5so+EqxFZOxKvdyDNPN3VbYJPDvvMnQ300HT/OEl4cmS8uglyp2lKNhsq9Twpr
	 6BRnrn3vk4dRjSFqLQ9zZt/OwKsQsObSx0DuSdMhmksW7v8thjlcsQAA6QK2ldL986Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
	b=aCesb4g8fUSNUo0IzmsOrjYp0rMMNKLX8suV/iLaa+P6iZmHgaByGt0y3Uu2gxQw6rrn
	 NfsJuYT9jH6FSfN58a/4iRLEPHHbBql49rSc/EMMa4FEQ4XmIKrevpudpEy6K6tr6E0zO
	 bHYKaT5i71TR6xpfRA7kbLAZu995X7TY39CFdNyWJQrZdzpMYZgZYDL7o03aRnMyGWJ2k
	 Ga3HgK7XMDImB+wBR6CGufUJljmi7c8iECDJ2w77TUyCC23wdm9e+B+JH9iXdjTH60gNo
	 y+fPVMmTrKexVBI9NgkE1/AOYlBBqM/QSzCQ1jQvhyNGHUq0oLX6rkIEBR08sIZ+P1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R12IgFE/";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CE3606A327
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27CE3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R12IgFE/
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f01f296937so20885175ad.3
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916482; x=1797521282; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=R12IgFE/oOpiA3Bc3/8MxQcNRBSdHXyFCrbubSVVig2qqBUuwjU9SkCpgiacwNMxTJ
         UqAR1o0Ul7vYMUPJe/QsYB2uirt95F/Bo3em0o3oXSXDVDa1JDbsd9IjqAiiuOcpMd9y
         JnNAWRZWPNTQxnQO1nJSog5EgJ5c2y8HEC1fASO5a/WR50uhWB7ZeZ19FytDDF1pZwSY
         oDtGfxG/BzcsjobIBjZAUtkhf9ABZbiIQC+YZRMlz1DvvTPkTmvF7J0WqZ7EhZOLKKu1
         hDSfLf9sLABVlz7C8x3cOpECcnGOt3kbSLsCYnktwcZgr5LJuiW5RMcInf5ZwWGx3o2B
         aC8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916482; x=1797521282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=2JTljF2WQj9HjcaMMsN+1idEHGiQS9AJSyhLDoMRKZImyCoi7X4UMHsYvCxn+6zaoG
         ZNavzTPQmPGsi45k8FhVLogJWBE9XulB2bt+d2VJtdHKVGwO2MMSaIv5WL0WCh7hQcbB
         d+RkTw3glbGWA66weI9f1FhS5K9I56bBU+X+mwv73eCVwNd9vPgjH9zAUl2Qhqr0uy4B
         w9LPXoi7ugF4t0HFjjmhLna2lkVRGaX9Ki6rWHRLsqkHqW2atZaNGbQ7wGYumLwsAqpV
         CfN+5bt4Qz4Aw36qyV+IRX85f8DmvRr/dkH4YwWPzvmoBJGNIzL0cdJqAvTMD5AOUX4h
         mENA==
X-Forwarded-Encrypted: i=1; AL+hErGyZp32SlXSD4wMM2kKQrFczTcwaqW767WxMMjog+0XC5vK5DYgwJfo9605H81ZVDX82uM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEG8ssyYZQVP7eS4ti3ZxD2tcfWDyqIdcNBDDUa75ma4vJTSG2C
	wTAoCO8KkGSpWiCSGauIkLKUjaWLly0lPqR4jbKHTAZg82MHRS41dP6K5L+ROjiF3V7jVQ==
X-Gm-Gg: AZFdTZctW6Z1YuMZRjfugM5ZzOfxqVhqZHyR5CAn50LcZzdJD938QtsEukP2ITWyjPp
	urZIhqh2TtDMOjS0M/X8Nv9RsDuwPMwLtHfFu3ifXzOJfOrkP9oe3suuYsFtUKE06zCLFMDTvfM
	NOz+4sU1t7sZP1B8zthwQZnSzopXltMSvwfb3zF5cPDQUpaj+ySWP6CTk8X9paqSnSvzkik+bz8
	sFfrxsPeHWDGAoQvzFBdpG4HZuD9cI/6zgCWz32l0SVyrBjYhGSGcZrOKEt4650Q6gZnqeUOwDK
	wd5QlDJWKN2+6325HQ8uvcUaM4k009hOvlrfZtMH+HSMITp/BEfQzIg62KIdyn6TUY6x7g3MC7X
	tl36PIHWg9LcLZjBQGaiPmeAoj/ZOmZr4GKxto2RTwwcjlhr00Uih/2C3cesD8/Wr6e+JAUhQMD
	W7aVoN3wbDNON13e3WGfFbx9J1GgpYIQgpxkuR2/5aZW8kdbCJIRYfIlomKDHH7tHA2hG6QuNM8
	2ZTMGIIpmTllNNDPoCALg6YQuB71qjRKXH052tYBWIhAnnOgXoOFuyxIwbhBCGcDgfVz4VwHZm0
	lqpa2BT8AxnQNcx1W8TiZUo=
X-Received: by 2002:a17:903:1aa8:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f42c56a545mr63596245ad.41.1796916482431;
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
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
Subject: [PATCH v4 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:25 +0800
Message-ID: <20261210152731.95070-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcdacf..49976c889f123 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3

