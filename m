Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552313;
	b=dPSBtxQ457pfElg6YotJnv38738SQhpjo2/v1+zBVLVyZU/fOmYbLJroCDC40NpW7Kdv
	 Q6nB+qHeMrW44ozv/dcFF68UtdrTGZleq6Wj7rK01hwiQyp1K5w15ePIZl3C3fI4AOEFF
	 o7bX0yGPjJaet6Iqu//beq4xbyM9t2b+YRsqWZtpNNOcP5Bwo3pxCvVaENWt1T3/aflcB
	 l+foq7qQ5l9Ux2oMsqNxqJKZI7dgsbyFrI6/xUTJqyg57iFHwpXLFo14ycvxwLyl8V/vv
	 UWHZZzKhryTwE4l+0OvLGqf1O8njisSll9Vo6gOHuS403af8mEb8EQhNlq4oCgJog+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552313;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=WdJOcJMOc7Sh+HT6aZVjRsE9e4YBEs54UbzrZtuqAI/iKwGonGVO7/ZsKxSJmulOERjG
	 +10eL3YKJwKN0Oq8xuUU3o5NHkTSf1xDBs1agWLj5EvcM0+EjiNPzV4xIvAC9OjuqF1H1
	 j18V02q8wLDig/pwY1YYWBSrC8rLXsmkAOjUvEGY7x31elzqIJMs4wPkEUTMakLt6Wzlb
	 dIxRFzASSFjmbsrBbUpdsGNqk5vb73+Dh3JeOZKnM5+SMs6zFG4b/ZeSt5/JGstl9jsYA
	 s+lhc9HU07gAaBmKqvniQIySsSsuuwZVIS3PgmNaKM0q+g/GERR0ZNRTG87Cj4JjxYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GogtqYFu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97393606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GogtqYFu
Received: by smtp.kernel.org (Postfix)
	id 8A31E1F000DA; Tue, 29 Dec 2026 13:51:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798552313;
	b=SkTJmGkJXSclR/6Ln7+cLZadagVN1Jrsie0s3nMFKkAgAD57KcaZbD2bIDVy9L6Maao6
	 h2A2RiAr7SbYruI0p86S3uHwQ6oaNo6pAhmyEmYPQLtJGDhTYQ350wbbQ0WPHcKf1xLkU
	 fRXon/b5Wi8kMVNa77sA/51OUfRGx7Gx6/zJukvnge/yLdssfij5bG1tpTJQq5iTAypvf
	 6HBMPfyJwM2pdl2nSx4y8YuZLCYx2QqK9Xl0FNhwWUrVhTLSSZN7mu2I/ZV4155JI/9gy
	 IeSJKtrKhhZPvH0GaxMcAI1aQ/EAgfO1QEdT33ECnw+D5yDouAtUTtQs3pZmJUXRIzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798552313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
	b=xED1Q44zzunkIyuE1vE6o0lo3r8sl0RAFAxWK4Yw1E4lqld/XGoplxYBkdqUwI79VpSf
	 X8SPw13xqctxgsf09I1crmejRgVQ2viKUi2+Rubm03oVQDJbHnk5k8J7r02njIPedhnNR
	 DOl4cUlAg/JfdxLyFe4PSiDY+M+6+mGVzFdSbgG6gVzTKcWi2kAZAhHq/z8p/m3WOpIKR
	 ZFNqlxKxq7f4O1XVO9hECZG22lKClL5M52nVaf3hsyZ2hxDELSgr22pcuC2gw1LQYTOlK
	 eufUuEAUsZqqj/8tVliE1Ai3igO0IaAbsd4c94u5jerM/7uQoTFyHaCmEedd1dmlkSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GogtqYFu;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 251961F000E4
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:51:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GogtqYFu
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 251961F000E4
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so9634316eec.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552311; x=1799157111; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=GogtqYFuIiRuwIILUCSGQrj+Kfz8j3fkOKoqkmtL2ztlX2gvh6oOzwtTInBmzrCdzu
         V/co2a++CGRzYj8mmbjTfNuPiRL4cPpA6+zgIirAnjTCJBQtJ1E+9dlMg0ORy2HhTR5E
         o9hyFA91Fd8g/p+6cFV55OtyzQK+I8Gkxus/jsj42BI6Sj4cRIQmP6tZ5u22wTnjHpiv
         Exb7hYDIhGrCuYbB0NTTphLqxwaPGFiGFn5hjFlcPpOd2s2JdugWNAxtmwZvmYqKjcsU
         DQMMF5F6ZXopRehXxlHIDcujsMi9OciPOe8pxjmUpbT+J64a3mhXYupny81/vYgHLGhu
         ZMlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552311; x=1799157111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ap7sv7ELWJC5CESmBpdPhGLHRWMooda8O6LARISFzmg=;
        b=P179MttQfZ3nboqEcnJzaswHrhsa3b3dkF6m6KsTqFJVguqOgzNNLNDpMPJKHzhCc7
         Ypqh/IvuiNQ7N1wu0c09xQT4QX90RJgAKdrX/AxdsLjdLnCZVTwq1KndgNaY/am3hbFc
         6Qdh+GcF7tcsZANSSs8aJ1vM4iX64Pq/Syjb9PZxuQWB7IlqdLM/M+hdSj0tKbfrtuio
         GXfTilDJ+8V0IwkJfiMw4PvKBSVZfcHPW3e9/I/IwrWtkjmJREHy+4xxZXlEz1c49gEW
         EVRiTP7LNUB+qe6/BX/1cH/WOxI/3HXDkEMv0MOHqiPOLB39iSUGNVDjaQF+482W3/kE
         MfOQ==
X-Forwarded-Encrypted: i=1; AL+hErG8eQ8TkYuK2snKPPSuuZ6Wv8XKePvJq73FPV9NL6LUnEwLZuGhiBJw5bkLbeEMrIYzkws=@kernel.org
X-Gm-Message-State: AB4q+uGGJyVLWh9DZqeFECjGvaEqgQ3+HlPi647q3Jw9xDlQPhHiw8Oc
	0Y7ay3GznB7M99RBKkZjt1UQxSpkL+9WMkrzYprYhJy+K7PyE6T6mxuxOu0YXU31llg=
X-Gm-Gg: AZFdTZdFmGTV0BWSjmfOfj3FIhqQjfQOziLdmQexR0T3zYtHp8v1wAzJAH9zuaYP2GH
	T81IjokfRWjlEcKfLe4My9Wd24sTdq7oNyCMe/CVxpcb7hgtUhrDAZcWFGBlnNibRIYruUZ8cDv
	ZQLGTAj5rA0orKwwRtB5T/4m6eVWVvkI0Sb/KnWOjyYDajb78M71QMvnXqySVonCWZoOqrOS/BO
	J2UvqHG+YrHDfd8ogwiiXRDOQGDLT9p/hIDO/NqXEAzb3Fcmv7bwL55KdWIlPp7Ciy0B2+rMO7x
	0Td9uQCnnHf+UVNsaQ2wBl65PD5U+Ptl0fE4aBGMN4KFmWYcnM7L3JvXwlZzAOx1LWM5dT8IiSs
	hHXq9dQWR756kftrkP42lB0HFV3/5ODYY54xoRbiSFlNkBjQWlyzI6JSVFFstx/YZjJO4Kf/t6z
	WDJe3FvGgxdnr55DAlkP7uQgRnCHbSpkGe9xQsZH75lb/wR4Kxvox5hnCinYaRyqrUw83o/z5hd
	Fmlu7pjb4q8elAe4JPwWg/AjN1nPqvMi2Siut5oYsQ54zm4+O1XnPMnY5oNnf8seLUl9itJE3Zs
	w7Jd12WtW5B4JM7OFY0+Nsf2Pq1daSylkkfhunvGVS3pEWEGtRsBwGx9i/dFbGALzdo2aCol3yL
	1TZwNcOdDTwr5xLujKESDFtQIVQ==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr35060827eec.5.1798552311237;
        Tue, 29 Dec 2026 05:51:51 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:50 -0800 (PST)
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
Subject: [PATCH v8 4/6] ARM: sunplus: enable SMP via PSCI on SP7021
Date: Tue, 29 Dec 2026 15:51:05 +0200
Message-ID: <20261229135107.209293-5-ag@ffroot.co.za>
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

