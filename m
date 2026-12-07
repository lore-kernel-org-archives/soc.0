Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633961;
	b=O4INPlaBpfrJ5P7iAGrmfhn6czUqvDeXMfGT9JVBt2IFvYyGc6h91E+AoxCyf8mqZc0S
	 RWx1JXtAqjZda8t7sbF4bP0VBrQjoV89mOcoFMI94JYsK8E1PsAS8Wy0lCnX7qoNqFmNg
	 P+BEx0R/teVaUZy8dqr0s+0QybUaIBeA60/7ySOF7Z+nIRJifgn5iH7GDMK3gmotCpfxt
	 2gUyeeZXnX97YWWv5ItmqdP6fiiBkrsyoD49QU8OL/G6HPSdd0APgOf5kmfLh0HvXwnWZ
	 uZIUg9y+YE46k9d6qkO2gwIzELfD0SLVRduMlnFta851QHDHsEdpTaWwhPsGXR/xW2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633961;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=LVSz8n+ojeYVuejzUJvkxR7RDhZ9Ns6AvHpSMwoFqLVu+rw24S6wHSDubRZGpcFntZUa
	 l1caJC5gv4j55bR/eACSTN7XNq2vTM7eEs99W3qYYWUWP9ThHCbnEn1Iswfygokgwhd+B
	 V4i1UIlu1IFzonxaz6UejnF/PAAsjmzcAAA+0r8uEK3AJ19QARhHxwpS7LtKfU8+9F7tt
	 zeoQ8AO1HkWgwebZbm5SCOvoJcDqEY6UTACCZ9hLhLNQxWVb1UyuS/B2oAbRsEOisfyzm
	 7OabWceQJ6KtsWnkq+vPkiemp1VZXSx1PgU4hBND+beD+lTnF9Y0vT8O+jo8n0yfHew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VzQHrTo3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625F0606A31F
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 08:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VzQHrTo3
Received: by smtp.kernel.org (Postfix)
	id 0DC931F00A07; Mon,  7 Dec 2026 08:59:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796633961;
	b=gqUfJs6aXGDq/T1d90JaKr5bs/u1eUQxakclPLrLNSHoGxD2K6Uzlffz+H29utjxuW0l
	 3UAQK4jbO2dRC83WsLpZl7NmdVjpZIpXyK97rZf0U2T7l3SmZLWpeFeSgYxYNuVBzP5aD
	 8M75uMWhLQFllWLpu5ubihOGoRiqs/O0FBOc8BBB5FQlR3VXTcEzLQsXtuizL4R6cX74C
	 YZfqPzcHijnzzKHY8fdJBC9MIWHJO8Re0NP5aWqbO6BO630F4yPqKZEc65lyjzbYJACdH
	 dLro87HGP2BAm+R5JbeC5f0fHJFLrXi9gaKMUiprPZLIAeqTzncLXLJ8CjENr/3C8mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796633961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=DKk4rlsDn07yTQ+NPEOCxNWWbcNYHVq4l3tsm7TYhEJbxOplFFLjaleiT3a3QwIpltNl
	 KM0gcs4bBg08bmppJKh1zxBu/Yeu874mkEdSzCmthF65IPGY+w//MNWR5F9L0+Jy7j6l/
	 30LwuyAvl1o1yNwPSVioaJBFOMxCAEkMEvt8vuGcydybV5knELHDoc8gunRH8dJlVINPI
	 jfQXZDfmSXCSJQCRWTPf8A/4CQDzsvfJqX1qA0iu6aAWAx4YOUoAs5t6soyxNm3LMnIhU
	 zdEgR3JLec6dKydqjf0xhNg0xJ1XlXUpq0WEL/UfHLuY686MibYZyalZ0aUtsZZfFaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VzQHrTo3;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 745691F00936
	for <soc@kernel.org>; Mon,  7 Dec 2026 08:59:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VzQHrTo3
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 745691F00936
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2011726f8f.2
        for <soc@kernel.org>; Mon, 07 Dec 2026 00:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633959; x=1797238759; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=VzQHrTo3uH/AUed8Xsjs2RHscYYqh2nb9BfvQB6Nk+H4fY7TYyJW+5Rllt3vpdTs3t
         kPd1mYLONj1/dDO48o0+7rFnBzFFGM2ezENNSu3UTG8XnslFpzXzkaw3lUdtrA6W8ltP
         FXHG16xKm3gSo0SMnBMdXD9WVfod8olGtIIZL/S2MmJ9BNaE6UfUd9h0ILihfT4cxh/B
         OXL2dGaK6oyxr37Sx9QdRjegkXN2dtp/3yDD1iVHT3Z1cYh/yBF1CMZb8vw2TEWt/E/k
         GucG7x+4HbOLJOEa7qGTTzr6zVJimrHzdiA+34zjz9rLEZrAxUoBjfStbNf4ImZUoyEt
         V/qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633959; x=1797238759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=W4s4TpQnQF4wvRGyDEnp1+5hb91AeazBq4ovFmZwkYCpv5yyx/9qVa5hOsP+C5fkc3
         1nGdD1vo7cAlsgJGBQhGqUjA+sKRfyLShltC4d3jYkGesNzELhN3HYnPEigorOIArPMj
         BZyhLH0UTAZCor8iZsQo0a7t4MBQTn8d2C/fucGrj6JkCnDVbV7FfRyLXz3bnb1bSUX+
         eZCqzBOW58Tuo1XI1GzLa2DY+Npvk4knsAjAK1gLixcNZHhk2F/trpB7mZXCr8X51mR4
         Xk8Z5imf3yMWJxDCu8AUG4HaP5VRM3LR/c+JJumif0cBLFlrCj1ByFkhS6zghWbquxjw
         uSBQ==
X-Forwarded-Encrypted: i=1; AL+hErEKE29iwyb/IRBOeN1W3yoQ25a8gsYM7C7O0dJylq0AdZkJ3nAnwMHNF7w/vvQGjz2k+AU=@kernel.org
X-Gm-Message-State: AB4q+uE8K6HbGdkQTbRWJRZG+Mj16jpVg2cVdISQgNnfRSajUjU896X0
	nu5Kdjp+yiOilKWk1Uo3Y/cb20UKVkcd5VKBO5dttgvL5wUpO42/Mi7075VOuFZvDlWCHtCz70F
	av+SKcbQ=
X-Gm-Gg: AZFdTZd2IBfF0bDKJ79IJUYzfXPzz9kgJKQpw3rKW4tAKiVvxdRaEE0473oXzRL+6QE
	DSQtBs5U/Cw18/yNBBbxwCYYzHouEtUzG26BLORotzeZPCEX3g0eARaTP8/EEwJYfk1Q5EQADVv
	rboXwuTDQ1YhJotqYsW/O5iyuZUX+hbZxcgfp28sDUjE6mTsUcchewbMxPKZ9Kg9O+cnC2+k7bo
	rKTx64jg/WZnAezDJ5mF9E3crIpPDuW8BdVeytMZLLX9xrs8+QopZ0FEzZbtYpeQ30u93qRRLIP
	XhKQax42yIjo+rLckRhZbyJhESPiXFykZzW9pPqEzsVspcxpzFqNx9MHUJ1ph0wR0gz3vnnhOvt
	eb5eqXSPuJbQxbpnphoM3sZPFUqL38R0ar+dRCmBD9nfP8WTjEyaQnlNTRi6fElx9ydCCUKP7FB
	Ltxq7ppv+s4cu7EKnHtanqtJ7Lmb7Oa6oON4bNabpM+bq5AT23O1KM1M4evs6/CC9XSfT1gCaAs
	lh1FWnsB7bqX6ignryDNUnagvb3XPhMnrgm/fUze2D4e1bYGlb66r6hrinp342cPP38YXZc4Lve
	umGlt/pLUJxa5BZ44Nm7yEBj+qZpnjh5oPyy66xq1cuBO7bMLVjNB7GK/OyU
X-Received: by 2002:a05:6000:25c6:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4d1e8dbd238mr20046534f8f.10.1796633959061;
        Mon, 07 Dec 2026 00:59:19 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:18 -0800 (PST)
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
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v6 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Mon,  7 Dec 2026 10:58:46 +0200
Message-ID: <20261207085848.397481-5-ag@ffroot.co.za>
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

The SP7021 firmware implements PSCI 0.2 via SMC. Add the psci node
and enable-method = "psci" on each CPU node to allow the kernel to
bring up all four Cortex-A7 cores.

Verified by boot log: "psci: SMC Calling Convention v1.0" and
"smp: Brought up 1 node, 4 CPUs".

Acked-by: Qin Jian <qinjian@cqplus1.com>
Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
---
 arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
index 493d32357e4e..b73cfde7ace4 100644
--- a/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
+++ b/arch/arm/boot/dts/sunplus/sunplus-sp7021-achip.dtsi
@@ -24,27 +24,36 @@ cpu0: cpu@0 {
 			device_type = "cpu";
 			reg = <0>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu1: cpu@1 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <1>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu2: cpu@2 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <2>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 		cpu3: cpu@3 {
 			compatible = "arm,cortex-a7";
 			device_type = "cpu";
 			reg = <3>;
 			clock-frequency = <931000000>;
+			enable-method = "psci";
 		};
 	};
 
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
 	gic: interrupt-controller@9f101000 {
 		compatible = "arm,cortex-a7-gic";
 		interrupt-controller;
-- 
2.53.0

