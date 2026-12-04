Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345974;
	b=D5Xm52eSNELrU+kuxKuNGAaqZ/BE1qO9C90mfobreZPBUL7fA4HhGXB0Ppt9qn+QQPxu
	 JRuEPiQsTbPOOiCIserBcfnofWZaPu5Q6GoRbg68aNI0Ua3VdGqDgqEBUtxAXey+wAGrR
	 5ww81JqazP41u4V7nnvj/5K+/OT3TuVVC9FOlIO9FwAhx2HxLCFn9IiNRslDfqEU0bv1t
	 rDqqlwxsvhhgoTH1LZcSeU5m+J4WaJF1WgICCjHkcPn08buYZHg8ILZegBJGDifsDu/iN
	 uYNOoK5Wxy9ePEfylvHaw+pZBzzHdvK0X+X+zd0HoSiLlzqWsip72GpSp05zBJNcoGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
	b=XzUTsDpkyNBsntkD8J49zsRMcDgAVEw6mqJijdoplOrXhcHCArUvFAwYe6SCzvu9hpvk
	 GTDc9CPkPhS3zgWAfagM1Rhl01prgT3M5eiJ9oF/bOjth860SifnUkQeadAza19p5sRcR
	 a3VR/MZOJBKdJsLwaho2zV+IbGX/GVPKVL596Iw8J4PqiGGSdHqbyzHIeN+hNiSqHofSP
	 qXA9ifHGQOP+/bAm0Tx4yjwy5kNm4EBKP40qHDpDC4ckUS0MUpUt24plITa8JF/u6gkq/
	 CbcmIMOSvm8H4Qbt2NKXqDSh2lzz8m1YBJDmYC4oeWyHOJ+HwFbhG7mTwOL9EH/P70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dL2BSjB1;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7EB606A682
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 00:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7EB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dL2BSjB1
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so889686a91.0
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 16:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345974; x=1796950774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=dL2BSjB1yQS2peM4k85HyYfDNLIOT1AIAjRZ/VKLKhwa3IVl3laegMVpQmRgjmNsi0
         0WZViJzeAlf521CrhnO2L9JA2KqzV29mzmxi+7ABAUP4XryBLuGNOI9xPPBXrnUTUDC+
         3kgk/npfAQSCwjvmMlU5ZlxyUliysH9iJygxG3xiqdqKiC88Hxv2NERsddNsOwGnee0t
         mrYd9yiFafsNSsoL5sSG/hO+/z1KtQWphG1t15mCxnL6ien2cJd1rLppVm/YfMQ+Aa6d
         Cp0rq4HbDfkZV/+O0LPUFuIsKzuqBIzQFPckxdijCzfsXETTbbKArXJuOFd8jxZYH94y
         5Yhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345974; x=1796950774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=VJk8UshSj8LlGnyxbjiipbYg3V2Ny/LSp8V5w3gB7Ke1SPohRQ8c6sH0d84nE33AQf
         KX9MSH04jTp/O7fHSSw1CTRCWUDPYeACFli86TBEo/IvlpK4XHItWMaclNLYjWa6+8l0
         3JsKWIEVek7VOMN9fAouRmTFEhoPEeLJ1F8Q+OqVCOGYWye6wJO3TnLBwG6hwFmTcFYl
         bEgEmlQnvMc9QfOjNkhalp1VFrRbdY+1SeKGbRpaVwOgKH4E8Ck+2oxzC15VsBKYZ1FR
         7F9TviZCuA/85xJxm95wRnkk7r8Vr5TZQhJOD/0xIN/HKvAdm9uSUVZ3TkDSPvfOFbGy
         AfXw==
X-Forwarded-Encrypted: i=1; AL+hErHNaIm8pQgpuTRNsrayCqUOw/heteOPmLfKCeZqiL8eKqIHFwU0K+am7c2DB1umXtmEwUE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8dBR6JbxI2QycInmVcrfFhIX31l9bCtFzl9o+TUhYe41kpUjO0
	vMjFONiP9LRdlkDZrX8SN9Kq2rYsp/SV0jvZkCxZVMUCfmme5dOpC5fe
X-Gm-Gg: AZFdTZfE4VKPf37HA7/TYYlwVygmkpFhQ+5Ne3iq/IIsvok0ldmFRXZtYRegVYyaD7D
	1guI9mUKzsjvE04sr3X82oE32MiFPOcyB0DgHi/1h04zGgzBBuqYXYe2QyRfrsk3m5HZy7UdWW/
	jY8xNLf7M55CVJwwP8Sp3mkiZ1DQjMx1gitVYvBgCyfKBXqR0YkODzNv8iny/I5ThWlEU8glR1g
	fecuB/3SxRW2OUfnNizTltaEkEGRse9Pmu4piCqUdO541xKTpm6CPYRwD/BGambTmM6jjCSv2mP
	U+yVK0qavnxo1vFBeYHMsokftq8RlXfnCLdEMvo+oQxAFmMhWpksl15g+QrDCYSccbMnCO3MGg9
	qn3nfsIxu/LAoaZMsTnubyAbJ1D+I+jegeCskp6UfWlTC90F0cWUBlQcrZfzRlOSqmuOeVMPl4T
	NmshB6xOkSW6lm/8kjQkrTiAhuN2awJVWoF9pzSV8adz+ouOmhCGLQLuq2HWVLgWHavChEyetuf
	jfQiEaAogWoxYkpdSZN69EoCa8Sy8pr1ZmT4E3WFGwPOQO/k0+8rnjPHwz2NbcHOh5ZTk32Mmy9
	Eovn5WBI457O2PSp+1O3nBCtugqDTNa2HYt26Q==
X-Received: by 2002:a17:90b:4cd2:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b5e0619676mr162376a91.11.1796345973728;
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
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
Subject: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:59 +0800
Message-ID: <20261204005905.29740-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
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

