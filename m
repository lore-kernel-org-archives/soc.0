Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633954;
	b=JRib17WvvvKgFt8iHyD1BF2KCmw2avvrcDLHWnM6aaH+J4tH/NXceZY/G4h2qFM63fBq
	 U3fxlmIDkeEpNnaCTFa6GP5dixdpuTaMGJ3ObRpkSb3QZxH4/fyjiMvI0JE1Itbz/pfk9
	 +v8O7OS7OBpjVykPgZrog8v80QlSpQ8xdSBAE/YOfgmiFw4ND4wLG/OTI07EivcmK9BMb
	 /9MIOibK2rbmB2RsOWVRJkhXXta07MXTn8XxJ0AW10lAaCnyPRVoHc5tR+fXLqEmaXnvt
	 eqaKV5NjcMkZeJ03xnkIQxFeer26sus3ifNcwGUtYdqVUFPa44e8HUsnsmOJ/+dVF8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633954;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
	b=T/3X+c13Ue1xko9lpUxQ2Uf3a8tEZIDrKvbP5VLp+YUNHS/R8/WT57ncNvJ2GNP1Mu4e
	 8H4HxnmW4xKTyKsdFXveJJPv6FpuhWoFjObr35nyW/9JmZxv/w8OKXms4ke6lsGNtv/96
	 ccd/MQo+zvOn/4do9d9viZCtVhBxfSgs9RWcnj6tuF8jSFZSllGwUfw6Md9uyyQw+HWkS
	 4XcAuJJbjvKWegKpi5ycA5JKCjDxfQSCgElbHcQGBsvbjTxTkk/41I+gkP/wviH7UCthC
	 /mypjz3skea5I9GEnbycSDIus0ExFFkbLd4XSSWTpdpWv4vaFonH6xUh9sc7y4V9i4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o+DP34hP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45AE606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o+DP34hP
Received: by smtp.kernel.org (Postfix)
	id A3E761F0093B; Mon,  7 Dec 2026 08:59:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633954;
	b=RKwBaB4rUvqQX4i2RgGKH5ehSgNDr/WSGW4jtG6VnrEc/jnMwcl6qv+vRsxADaudxtl8
	 AjDLrYoBSs8e2Xw3BOSqfE+7KOKGyLUrj2Wniyf1yxk7qslOvpPQWF9W+y2crokVJ9+N0
	 WMRv8w1Fqv4zD3I9K/VS3SSUB6YdS8PtvXNxR4yRafuMfcMuPUezrtDlFonnIZEmvZyFZ
	 5UkVmRBYQpD027T9ZsY9ON6IDQ9IRjNbtd/rSzpfWGxSNeif7lzt3krQbayhugBfutkHw
	 ekWV2Iv8ex7qcYDiembX3TE2z3dyZQCVCP+yjAoutR8Y0YlndbaE696ejLfcIOhEIPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
	b=SqAKx4l0WOGHSW7D7hB6VlFODIKKYQuInt4yxYwUVaXFyvdKrc0teoks3Cc5NtCxPwui
	 yshbIF7psmRyN4AyaHJhWj1mST2+uEONgYaFf2A0NO/NgPsg0Un8MX9UJ5jJa7vfLqeyF
	 ckyOwTERkFGzkEJ+yL4NFHkASOn65c0kJH9LYuehnDe+CbGWi4tmdRjVCdgX1BakvT6Zt
	 sEAPmBzzY7zbYoBtlGsHRrJ7aj2A4CbZ/wvx4RQoRM5oyMQ+763Z8g0gUB4CYOnDHFBRi
	 1LhYUnOTHO5YTKl3xPaigD1MqsKmhWC+gJhqZ7+np0qGluLxEZ8h/Ofos3OsDg1mKIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o+DP34hP;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B01F11F00A13
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o+DP34hP
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B01F11F00A13
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2060042f8f.3
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633952; x=1797238752; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
        b=o+DP34hPJc7wdGqd0BVS7aoQDoGr25ubjjJ/9T+jMLy7i89WuRAlcki9Lir2Pd1O86
         3PX5BpDv6qTDL4JOS0DDR/jm8cFyJIFywe984aKRFLnS0Fpfd3rKuDhAs6t0OD/MnJdP
         3kV77KhC3m5L4556XxnTyPvai+wN8xrYU02x23QyWx4+lTouNBTowmyhrskHLMWB0BQp
         Wfat7mnWih5FvhxT7qruw2mKsIYoe1ZvaC/hYyWLrOqO0I+kavxUHOcChEVFZABL7Iea
         eyOrEinew7ZlXAEq5S4wTppkZRiz3ta2UNmGJeRjjLrqfQvKJz/eWROiNwerBB3VT3df
         hfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633952; x=1797238752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nSffooCsibj+Mn0m0oS7uO1vqivHQ7DYTdfr/3/FqKY=;
        b=BdDQ6NKxcq84IexSe+tJ/Xw790wDRB5lg2nz4kU5zl9j+EnadxRUBAWZHbJeSgIfqP
         MUKy1OP84gs6VKfkW4OxHOBjJwhznQhK6vgkWLNqogD8CCj5Jpi4bz86DDHtclMlknGc
         jwvuMYQ53G/xG0/JTjt2Vy0IhUEDbh6MCXc6KVLIDyy46DTxH5GgVeZJW4kc5KPH/8cE
         xJ2J2fXhxytgf+X9aJeLiOcl7JofqOPHnzrpQ9PgVNflCbE82RUQ60uulZRRtJ+qHrEH
         Vaf0MSA7Xb2fkaFcKcTD5GrOEi0Gp+zjr6nkU+yHFNvOkVsKf9LQj1gsavNNW+yUFhg6
         1/oA==
X-Forwarded-Encrypted: i=1; AL+hErG/FjZUz6acLC9PSDS0GBIj/Hlq98bLdnPUksXr4YN1KOQoJ00LMAOXsaYnSe2xXfSy4R4=@kernel.org
X-Gm-Message-State: AB4q+uGDYweV3w2XRPte417neMwTzCHX3lG34hFt0OLQ6hVE6pBiexH3
	aDgEgEhRh65iSl3pacmo8MSg8NP265poLdjkKsI0gilKcvrZ52QLmDv3QNTVJerVkAY=
X-Gm-Gg: AZFdTZdecxn9l42mkrCSpDcMkhefNNy9X1FgNLfyVnKoDzLVXJUzakbRkktEnNr6F53
	ND+fFHeviuYFAFrLiqrceX9SqufK0XR+AcDFXaOvizKtmaOV/b9yo76Can3M3Yh41KhzkAZFmnG
	aSulACTwCehwxDydO0lIMMqvkXVPzZDV7510oizDNbnCJHWo9RpN7UsvG3BdU+9jP+Bsh3sPtNZ
	boTvWEQ9qgvBjYz6ab0w3g1tk2kBbVOAxfZhJ73nG2CkpEWuNOkizYHqyOExy7Ge++j9LXNotTY
	8xros7HqxVnQF0mpvLhKeX8JfkMPVukh4l8vIppHOpcf9EDdekToQG2XJ63iHSKC6VSeE11+LS2
	JZLxRSuAypW/f4I4vquE6z4EsR4mw+AdLIwT9IS4xB1nBfo/rWKPw9aNf8EiUqTd3vmLLp81/pr
	YoNF/4WgspPA6w5GKZzpRfXlskMrco55XFkZUNPKEj/qvZY/wtIl1Y0XNQJ9u2GTeUxclDCi3yc
	06sIBPQb3YILK6sZQT+b3Or5VYmaFbGasURR/JiIk+ekGV4H/Cjn3DhiwP+TNNpa2TSwZrAR+F6
	LoQwAnhU2R2RDIRFBxcft/O0xqt99QjuJTysdN+smDLiSempMIGg2hrkQubT
X-Received: by 2002:a05:6000:45c7:b0:488:88ec:59c3 with SMTP id ffacd0b85a97d-4d1e9b2095cmr13887017f8f.14.1796633952069;
        Mon, 07 Dec 2026 00:59:12 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:11 -0800 (PST)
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
Subject: [PATCH v6 2/6] dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
Date: Mon,  7 Dec 2026 10:58:44 +0200
Message-ID: <20261207085848.397481-3-ag@ffroot.co.za>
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

Add tibbo,ltpp3g2 to the list of compatible boards for the Sunplus
SP7021 SoC binding.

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

