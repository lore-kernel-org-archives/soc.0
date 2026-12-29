Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552298;
	b=l/8R40WIwqWJY+QQ0Scz0QjYoG0OadVLEzIEdn/ZvTqmlF+yHu7GWsrwH4Ay2yd2GSic
	 ZyriiwBO+1NPsuad6kbw4XW+G+h8cYazCQtB2NVTfpviZy1hw1T/Uij4JFWcx6jlneSFB
	 jWbIq0YR0AVkeHLANq27+3Vss0C5MuUUsxbBnXl32wkwxTzrt80rezZ4/VSry7lvhkoPy
	 IK0cN/gvl6vcK58axXJjYnjjdwC0vFVoFCyViFdSCara4L+A3uj68Rvcd77/OT3TJP1Yq
	 FulKUJJno1PQEN/kcoKqG7/UYa+jc6y2XLURj8MFquupjI8sT2bS7DZ1TqBeMw2eUyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552298;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
	b=pDH8179QfCJcjlLtcj0JIuJCcN0Gbuj6Y3a/o8R6T/4HxDT6q/wUnYN3xS0Xz1inq48S
	 grKoEIgwlBVQVAwf2VA/C8ZyUlj1I6A4WVw+brvr3VEZSvH4GlpEo5PS05D7466CWfhKK
	 5+uEazd6YbmxBZ6iMIV2Uzyg3xxEvCWmqXdtFlGnVdklx4wrmjMwjRtaHsS9rYX46ze3b
	 aV/8TQZZNrLzrDmMKUh/nH3j/+Sv7YAqbAyxP5hOdZjQUPsIJHIAT13fqJ3feodFx3dvs
	 R+AflzgApoTRo3G3Ivo5mUhrZN/SL1YW276fl6KSu60HAAFaKYlG4vWDAxm90l3w7qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mqFeBJOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F13606A684
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mqFeBJOK
Received: by smtp.kernel.org (Postfix)
	id BB6601F000E8; Tue, 29 Dec 2026 13:51:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552298;
	b=wNsu2rKcjOCVKoz341hd3TGY0HYeItsQ4A9PuSZq7lpDohQ0II91czrbUAxM5YMJipik
	 CdDum8q+slX2y+9QgYWzVyuaPxMRPuKyX0Aw3Jly14u2Md0o5dEfg/M/l18tAr5mzHA+Q
	 Fgr3A8nR1lv/sfC14c9zz93NFFU4+9XIV/EHHhoMtFfVbPcwTvGJXbZ2x8I0nLKhPXD1O
	 2Q5Hja7LTmnpGmg4pxenoqZXkkdSzbVmtdZ7XtWukTIbgYcny1IhOwDkZgyV1yZ/jHPhC
	 wdPwgWfbBd3EvycYmRZvhX3aJj4N4sxKnmmQ/cr0zXw1K4TQAz9bhDqVMSRN1jCjqrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
	b=P2hDOtx5ou7Ew4R0uexxbsDmBrN7HcNBtxKoFaaUodn8jv/P5bGAnhBIE7VUzFXRWMVt
	 iAlbQVnNQ9KVp62zm6bncYbp5p0Wdg9qbG0jDFbWFlJ2/rhuy1DphX1CxS5NIbQBs1p51
	 uLwOOHwEmVB0gtwHs+Yob40eKMPOJLgg7KUFCOHLOW6RpezZZq9Y50ghvN3BeOk4FbiFq
	 aNxj/l++aI5pK57njGNTQ8lA1yUdtNSxsrLb+caadh0huN2tJ4lHmrm5/evBvqlCGwsCl
	 TpJXT0N13PJhal8stfiicYUyOTZvbWy+8oxju9LlM2zfwEKwMpQEUlJ3LYKVoyb8DMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mqFeBJOK;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 247A91F000DA
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:51:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mqFeBJOK
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 247A91F000DA
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so9804492eec.0
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552297; x=1799157097; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=mqFeBJOKKKLd+rvbK2svWfpfzhtni5OwEglRCPEtaHwv0ccZ/W25gvf3MzsEDIrlSf
         px5qnB/QKt4jlUsn/KsvltR6oKHWDVFDbos78tgHCAnF4hLS7c+rVKl5//3CvVNr0a05
         3LLiXbp2mpU+eXUP2N0oAEcN28D4AH5rkX4ERHLlRh+wyqshKAezwb3uCp5qh7aAxOSk
         joCk79C0Lip1IT6BI71EX7EZ7h4ftL2KNub5SlP40XOSTqrMy4kSV7flzuitC/SmL8Eq
         0CFuSwrdbLLjvHUZAL1ZP8RQu1UzcvAZarDhTh7gx716SYtuGJah2mj6iv3jVMK8BIrc
         8UzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552297; x=1799157097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aw9AWYdyzqhFdkMYFsdZm21SFP0/AfTe/74ijrRPYhs=;
        b=qT0nUR3ve1K8zaXssl+4hQ3jqOaTxkMc3Umj1TuI6v9NEsAufQXk1q2upaBOkFdjRW
         oO3TSGtNknJhYRr3DYvO/z8wLeixYcz5qXBa15YHz2PYLAN8zaLoU02gJ5XQaoginVbu
         TLjFYtCdcHG6qlM+r+xKd+un/FHJDp7KKN8JZfmPiy4fmlnhuH9H+Po8rvMb6TY7o3Ny
         mgjgQp5pADLGROd4oITFaqOdbgzrYYxsxCAxONsAWsxgJtn5EpStHCRNLWamF/QC+JfN
         r8ssqKMjvhGg0kEJFUvQrLP923udzXcR/F2gi97AxyNXALCMlE3nIl1ZYn/lWPwlEgGD
         33Vw==
X-Forwarded-Encrypted: i=1; AL+hErH9nTLDpsY4OIwdn7DHYv1Ppfjoc4Rc8KZz6rqA0DiRhI7j7wt5eIDmJRBhFWKo0u4sTiM=@kernel.org
X-Gm-Message-State: AB4q+uGNBft1nCx4yMCeXqpzqy4xA6iw1JcMHzH94Wp1mcprmQklyCkY
	EYkvtbE2qu6rbfEumeGQ8Vgk/RkFNfaltAED6/PsGnwEiyDX1QDVX08cN6tQwieiXUs=
X-Gm-Gg: AZFdTZeW6zTOdOcE7pUUY0xBQwlyT7Y6j6to4hi1z811v1EdfiNJMGttvY7PrVb1Bsz
	Xw70luPHkT3TQe6/etDNkryFcwcDE66jvH7t7kwbsUwR7MNvQc3pdkK3k8XtKrC5AtzeuNWSmqa
	+0vHLLvH3Sq3iJF/yP6fL7rJMbmeAPsQMdWSYURy6ekSa9KPGD3Ox2dVvnGIuj5jOpAJjr0XnPS
	zASss48HrVP5c2vmZcEmC608aaN0MPcFCX4T/QbY/MCGaAkwcttN6FB7Y7Ien2FHVX2ibIUy9ka
	evJVJgl/T2SDfo/DjAFb98Sooe1mecW72uN5rAlkJAukvi9YeafnG+BmZcOoPHVY/+nOhy+xjYZ
	SvLjGLfHfF2JnIV7jqXFv356wWTHHU/37EGtgsF/KYcSreEMLb3BjU0CbZJqidlE7BU410napUK
	LwUB2GgDOzHRM3DS0XwUWqXHXpIzznBtdLm4ts5MnWN2bnHskGOS+2txe2gbAQq4fBr2ENB2/1Z
	DUhCZfci92KpdPjbGIJe9WfyHLIEhZyIW1pnnBRKlPGKiCiMyhJaQtUiTKe+q8giMAj6nkOwCFC
	gQGiREYUSpD4FrKXiBVbzjiU7QY4EYq61OHxp+4wwHfUfJrESEVntNjnZCvKIZHNLcRQQ95pWHT
	TbScx
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr34816761eec.5.1798552297254;
        Tue, 29 Dec 2026 05:51:37 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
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
Subject: [PATCH v8 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Tue, 29 Dec 2026 15:51:03 +0200
Message-ID: <20261229135107.209293-3-ag@ffroot.co.za>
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

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

Also add myself as a maintainer of this binding, as I maintain the
LTPP3G2 board and its DTS.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
index def7d0cfeb31..8ec006576f74 100644
--- a/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
+++ b/Documentation/devicetree/bindings/arm/sunplus,sp7021.yaml
@@ -9,6 +9,7 @@ title: Sunplus SP7021 Boards
 
 maintainers:
   - qinjian <qinjian@cqplus1.com>
+  - Andrew Gaylard <ag@ffroot.co.za>
 
 description: |
   ARM platforms using Sunplus SP7021, an ARM Cortex A7 (4-cores) based SoC.
@@ -22,6 +23,7 @@ properties:
       - enum:
           - sunplus,sp7021-achip
           - sunplus,sp7021-demo-v3
+          - tibbo,ltpp3g2
       - const: sunplus,sp7021
 
 additionalProperties: true
-- 
2.53.0

