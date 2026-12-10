Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916497;
	b=PgMCMh1q+FXHW36zxAfTudpggLt4lCqhKj4cTZYZXonpXIK01XIJqijrPts/vN3GSS1y
	 Iq8v0XK8InKRE5h742mAEDZ4xILVq6baR66sif7Y19zXjuvCM3CUbfDxcasTKQ50jNXwx
	 sqWkKzoSTh2/pNEiAnb9Puk+UWyI3olcY7P06AJP4c21dS0BVXDJzzWdE2RavhvB7vkY/
	 dvZfXuQz6fy0Tg18WbUWXNruY9xFXVpgFQAhKXLeeuOfjchmGlfVViaYEJ7E+dEBgD9Gm
	 +MFcN5b/sf6twd8jaJMEXgNEzKFWaEclsT8EmrwQ74wysmUPByppp7JCfFEqw0eWgDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
	b=eykM+OIrg47NsdobgPBwpTDFTrHxKMlXhv3+z4ioHkFQdkL1FY9pRf3A4sNmedY+k+yM
	 aGuEDLGa5buU0T4Rq6ENhKM7V1Gyax0XnSvaFFsVhsARRJ4iGk45X0Uh+VMCYbhtdAtjL
	 UB0jbK7PGksBI6j9Pai7dkDI1IrNgRx5GcvgKkZg28+MDFRZbwvLAYChKVNlWVj2S8shB
	 uNWp8fht86hgEo/svWoyWfynOR/aI9MD8avE26UqeAj91ExrOK9miOHDSS+w+B/i6Arff
	 eAH3bzx0pZcQNw77p3dq7F90Ig/wtkyddeoti90E2yvaxUEndR8BASf5pwpEThDPdvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qi6D8oBe;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C62606A32F
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qi6D8oBe
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f037bc348dso19228005ad.0
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916496; x=1797521296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=Qi6D8oBeFfNpqRegUSAudSlKtHFj6FmoUx9Q9FT7eHrgZacGTadKeCF+MQNszCRsiZ
         pqxlm8fYEjN2YrHvXKpVaCNqhRggE4sGMGFKN+qxJyd1nrGtUXbcQf2nhDPGWW0Shttm
         y1y/gcpBH7biGr+OE032Z5V7XWiI3sv4tSdGcgiSEYT7uR7Kl2/gFC0PrTolJ0fhLeNk
         zWAJoZqsulvh+Szr1sVwkhjitUdkdD+pRS105hmQ3/3tt3DnmQUbPtPW/qskA5lzEYK7
         NpnmaUchZezn5iP8MrSnRItkFCdlMOn5GC71B8z9VvXoGkUjie3bNlSApVkDOSUwl/6M
         SEeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916496; x=1797521296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=uT3bCYKEw1Bj2oesTYoT+us9Eht5dSJOaUYLUytEBDodw7U/qZVEjWVHgREvRIk5hl
         YbV612SGWV5o/7mZtCPu3wvXJzoqBQiNwl1o1TPqQwzNRsK2MrnnAGl/3MPUon+45wem
         beBHYlrEl8rCrPvo4gcYqSGbEB9KuwO2CvPSGKOuv4liScikwXi9/rNUq+tXhJ+k1LAY
         wORPk15p+hli64ExOGgTueNctY0vmRZcTInofVIxwtmRjDgLNqo5yL0Zu8b1oNQ+uACP
         a0wgQglPEc26wY9Ar16JyuC3Q/m42pvtnyYw9AXA0IfAL7maJcjMSIMkKEYlNLHXFVP4
         tAFA==
X-Forwarded-Encrypted: i=1; AL+hErHmoM37wjwaRIFIH4xY936qCRlC/6KFPHs1b6CObvT+uNfqF+7YKXHG49dIRolOrGDiKuI=@lists.linux.dev
X-Gm-Message-State: AB4q+uG5TaBvbTS3w7WBtMtNix7S402GAmoF5oCrVk006vcrg/0FltKP
	fT4BsudExMtlLBXh4L4xaH/CJtbKcKmr4558PpCRuidNbwv8tag2TY6M
X-Gm-Gg: AZFdTZcjbYCrO/PSXJGhUQRKGiVxyhkssXwUjALJ4W2bqmSR8SinYg1WRAlr0hIUuTr
	xl0VrVbA/bEoOCY8V/dA87BFpArnLXsC1BF9U/xidXyEoCJjcBtsI5GT4A3ACCpB082tYOi8K+W
	1SQm0VQ6tHL3bTe3yNbUHw3YEBgotdfOdz8Ed9wsuFwOBjCGMOJN67p8b05zWtgPLZ68ndojBrD
	spley1YJ4he17TP/pZ1wP7eO8X90i+nVzb3bxSzYBF2ySY5WpIQ/cYuEjxRTcGWGycXI94+dEXE
	85Vb+KVt1NC+RsRMvUhurbP2o8rBz7aEVIg4xPg13Zn1nFWWgieOVS0v/LXWBnyfxIgx3Xnt6V/
	fTDzkF2Hg6xh/ByDc0WLsJRapdYJd+EgHVO+U7lKW6PMqLAceJWfLXTnwGBD7ehTK3Klel6ZwUU
	PwYgRWYGy+iAF9JEQFt03fbGywAwXGfFj6PY2gnHeqXiPb99lrcivPrN2fHl3U8XbzPUlGhJ8Ap
	tu9Q30Iy7sjCmTFdrcuvFTUw4aikJXJ1mhYzdbgbbPjpWToTBYDbuwVvf6AoVLPCN/2yPBFOD94
	IA2g08fWPebLwGgQvQOkaCQ=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr74670515ad.31.1796916495951;
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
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
Subject: [PATCH v4 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Thu, 10 Dec 2026 23:27:27 +0800
Message-ID: <20261210152731.95070-6-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82cef..bea5ebb5ac874 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3

