Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345994;
	b=QzCCCig1tt7D9XmwXlxWGEMNoLssJyXF+sxuoe6DQTUdmBMDqJgQRFbkydyPF6wI+E8u
	 BVPoUbMHLuGTiatmOdaV6OY7qSNjPdJ+cMwY/kjPYPDA7ucCBFOF6YO9O1dNJRsfyeZTQ
	 /VgmgOJ6riMGtnR3/eFYtAVW2IQCElddbTefB4LsCR5PruEAx7k36BQ+1tgGaybdTokFD
	 xoBsfGizg5IgByipdFF37/mihl/G8EekK3KmDEX6zqNSGlfF8ZuiB9isSi1o8DSZ/clY8
	 5t/lJjxArzYbpQXB2hcsKJrm/e5+NIs3krXnndIIyCRcBnkwDbgFxCJKJRqIWb1yqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
	b=o0KtOPXtLqPU9xpUJDTwQHL8ynfIqY8EMGZ47OkTeH/c8hE+ad0GYcPQQ17ULrakQCTv
	 NtftOetrh7a6zocN6SJAFYuS0xDUsGoSuM/wsSzBTKQovNGoaIHhm8/seLbrSPJ74wEfl
	 MEtTKzD05z2HjYztKvo87u4qhlVIhvY7xkUCPRWadjsEMH8EXW1zqCxIFCcV8TrrTtFHv
	 mf/UlVRX6gVJps8oO4x+EC2IqC5bHrvN3v8DKPQHAARdPONq3zjlNtEEOcpMFFymydImO
	 nuq8hXBF7AzDhsFgwYe9cr9cGnvVZQX6nGHzmFGBAYW7IjH57R8ug9UdNEeNcaW0dOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnMHMVO6;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52143606A32D
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 00:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52143606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnMHMVO6
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f01f296937so1390575ad.3
        for <soc@lists.linux.dev>; Thu, 03 Dec 2026 16:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345994; x=1796950794; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=JnMHMVO6XDstdK+TaW8J6fKjBEBUY+SSmffFZQAFZBnQXQac6gkVWntgr4PooNC48l
         EE7rYUbGX3Z8WHp+lUNNJuJu6lKJtXuyrPJLTeqfjF984MavUucXyUQyOygtkJNda+3Q
         gB+GpKAydGwChliZrrtRQhVXdYfDGDuSmrRn4ElMewYII9ntxBOur/Hyoo/hq0q8lvcc
         HozTMLdGLvVkwVlKO7mLu4hG1PEUn+zXhYL4+i1q7g6ypCoRkMzI2Vw3Juxn6AnSPAnl
         XYzbfdwMP6QKIXfMx63gYeNzRdHUPEdor2IIEm7pN1YrGT+EajoT3X2twjVZctp/l1vS
         ESOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345994; x=1796950794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=NU1YsnBRH707vifIi0McsLqIyIEZoHnB3ieA4VmjU8hZoTNZJ8xic1j1MsIZOSxdzl
         XCeEZH3S4Pd7yREQ8pqKtB7IC+ze6t3BJ/DBMz7MfsJQimbtFENkrGcUJbCkYCxzqQAO
         yfr+KQjeciGVKOZ9nz6SE75TGexRzh9zq4QkXwEmtSqLaRdZm/XlHNZCAa8sjn+4wHhd
         dIDHfwMHA2JxOdqNpYY+a8VetEOZ5ttZd628TqI7OYzVFpc/iagbMesB5yXN1d4hUHXh
         xa6SM2XfWb/BqNIXCBuqZ1d+DjrnzTlwoD0G0JO/rafg6feQvxeJAAu4xLf9dtsFF7B+
         MlSQ==
X-Forwarded-Encrypted: i=1; AL+hErEx9fX0T+c1xE0kSFACRIG01KhfcNuJaoRGOgN++PvMuaEJMTCrx0L1q2BOk2YkAoAJ3iU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/qJxOfYYD6ouapflaOuaBFshqVSxs/OB7kWGrfZuwTxHyyZNdY
	cUewgRIRsrlJYSlYudEh8PI9HZOdnvBfUGXWIYzeb6ADbJpK3KXeFHJ+
X-Gm-Gg: AZFdTZev2cvK3A7v4fyw8wxoSD2zMlSKKyOzkAlslkdGlGw8viju/irD9+WNUMbQn7Y
	CnKEOk36Pg5cBCeQcck8whhI1f7XnggniiHEqSsjkFjSzfhURbq61ZXF8SXnR3M59Di3G/nn5oZ
	nAOZbdN0L83Oe44tfLq6w9+EKR6KrGHcTHFOefqjZanwH83zh1WdPtP8OGnxrWenFQ8JLuboEIL
	glRwJH1yzz1q/HtOCr2PipEi7+Lt4JMFhgSqWJXJv3BxAVXavXiA77pQnQuJqKbloNDANZUNPPs
	pT5tSsJALKv0AEQIUzp6tOKJWkJHHJQ5qrCNU7TSPUN1f6hA5IfkKGSZUK3JDlhrlo44b8N37UE
	4MnAUjefj7U0XfRJ9M8ZPwgu4wvg48Y5u4hTHklq/3ffFaq7LjIdWWjfyb3CK5ucR7lRB4Zti8P
	/y8Xo23/AOmwvCCWu6seFR+wQY+YkExmiE8cE3I9JvpaH1BBNe4MQEQM9SBXUTr26c0i45Lnn0s
	uz0IkooZF1De+DUjkHcI8aybtwcJRlcl5wvjdAdVW05xLuBEWIjbJy1rX2QHEukDKnlhf+l0agD
	93AESv635Rj64yTMaThHhjrE2IRmnh8pRXJUVg==
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f1b9bec464mr3476935ad.0.1796345993684;
        Thu, 03 Dec 2026 16:59:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:52 -0800 (PST)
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
Subject: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Fri,  4 Dec 2026 08:59:01 +0800
Message-ID: <20261204005905.29740-6-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82..bea5ebb5ac 100644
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

