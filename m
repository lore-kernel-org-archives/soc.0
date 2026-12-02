Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207942;
	b=VDT3Xrq8DTnS2FVFiZAowRW9k53dBO75o/BNWUSldGCsgAl3Ac+9CfnDX23q7qRkHNe1
	 2IRCE3ITQQd8lcg3pJKNeS25YZzC1x7wHexhkPhqhS8CJmoWSsQs0ugWKw0gzVckfTESS
	 /5b7i6BnIGrIb5FBnHmAaEhOVC82HRyu9QQKRij3FlXacsneFtu5yhiw3PRQjvQe43peh
	 MwmZKGlkef5E3rl+yHAfZKyFwH+aTg68u0UFS0aBEMzhV0ObyS0//cumQjfR01GRo6ZDu
	 E/AHbcIsjFauu12vwwUPr3TrszBXowYLC31ZIw9b2wttyJQOFfO5ktLUkqxgKaCizWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
	b=hTV33EJMhPwgWQrHNGi/w+WTd/LtBRCLvpJp3J1FaF8bXTBz+GfqP4dAGjFbO34CXMyW
	 NpFRbXtEWzXvaQ4GmJLbEVrsV5k2dIHmFtn+7mOhSnIHf5ZEUf+C62LK1lUvP9+K2Wq3E
	 CU75dzQfT04HT6fKkEihgERp2XnYHXuEztn/cb8+d8y9Zu2V/bcu0ajeiFeR+4uJXp7YC
	 AFNlvsTd4rV2DxYlIokw7uJoH8JlFr/j/3buQ41u3bp3VHoR+kbBc5VRL93D6Oh6v8z2D
	 1TZAvYUXyGuv3CnT2wiVzozv47VhRUvy3irSSNllK8X2flsu+v/3ngX7nUHFpo92OvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dMzu5ONL;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D772D606A68D
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 10:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D772D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dMzu5ONL
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7710021c88.1
        for <soc@lists.linux.dev>; Wed, 02 Dec 2026 02:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796207940; x=1796812740; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=dMzu5ONLI3WSAn6brE6sJkExTSGh1ZPiKeEWBt9dLMR9ZawwnXZsCSSv+KiKmYNMrU
         lVBi+4RTZOtr/ognYSoekVKQ5fOZgrM0deiDm98Vfj3nEqeiz1VlEpDF+zueU4I7cTdU
         nKyrQYDmbPW0huIHyNLleYeajQC1rJjG2/jvzxOA/1Aaw59gC3Sn2F6sEJWTnCkHHjoN
         bp8wcznbah8faqBKiA/SDQtb8Vu3eGRzu0NMXNot8W41/9r5uWWTarl4MNWmNEGNbi7r
         fEMh/iNzIkbTuoA7sLzUUNfS7SUHcHpLxfDt+5SlnNlCJPxiGczS3SuBe3PGYEeqR74v
         xNaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207940; x=1796812740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=t+B4TgQVPcNrKnugWmuS293ibM9hD5hmD0ETAM90eaeqq6HNJgzGYvHaBy/2dFdJoB
         /sWI82Ot8+sjzvU4p3PX3LItbqzEEmZ2Bupx5/voQH2NY6Rwrkc1ZjEY7zS9Awx4IecP
         s4O+uXw2CprBtSnZuXIZDj5YkgYLU/k5Hk7XLeVpGFcs5YNv2Fvlco0iIi3ygCS4GApa
         WdGw5Dq1DMtTyS+EU1bA1EkqQz98RNi3iq565Y5lyKRmbFvWBUG28P/7cPEwsF/1dxy3
         7GdUQcBqM33tO5achZ0p3+RciLbn/V2Lw+UPlaa8uVKvUCZ6TzWDii7QLfMHp+WQ95uz
         7lgw==
X-Forwarded-Encrypted: i=1; AL+hErGOIHRAkupz1hAMW5xF9Z6Q6P4hNRXfKz1JdCAFvA82bfjxr3wjG1Uhv1gFZ8kdb4QcsZU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+f1uz6qCYBout/DCyT8FsI1mplcSPIuAQSpdMbePFBP6o0Qjxr
	b8e4TgDL+OX7xn5n1so/Snsy9F016yIdhtaIJVg32CfrDNTF+caBtXnnqVWYnNfDHA==
X-Gm-Gg: AZFdTZe/7PKtB4Y0nX7PiM5DR5PLBF+NWarxYNKt/d70IfIi5GJ757movnE9srSGKfC
	4vq37TG5U0zDOQDQZ3JTzoF7dwVFau+apb5DmENB8lmc89wyZe38QBA89qbVXifDHtSbqWgJShI
	2A6sdFleeP8R3Nv8zUub4gBGqA0lRA5FTF0HNVWwEp2U/65A632Gz5SmJ+O6EGVBuK2i5W+U1xa
	r18NOlY5/gBqu1CS5YTnZ9N2Rtmy1HmSLZs1HKL/8awYG7I7AlfQaPkzt2o7IDtlms+ZSCREX6d
	0NyMOqpmY3FAJw6fNgyhJ5ok5jSOA/kncirppBwDuG1df+YldzkDOK0/BtP7GpJ5zk2sxYbtP2L
	ey6awGmmYd4FW+kn+uG46sv3/ZTU1oLpWnG8XurqtAD4XyjsNx+pOZwN6PRsKN7W5ZK/rp+woSU
	78IwlttHx6QHSXgutVRIBpD9Mvysk9yL55As259MXQ3gJ8ZqK/CvDQoul4J761ik0urdHLKyBg6
	TCK+1LBZBKe+dR6x8/s63yp4LcGL5CmfovG9fcd0bw9S/AhbOmbl/SXDUr+SKaZge5GsPeFmxBU
	8ngIdx8vf8sSTJFj+YBqCENEKKLZUHi8aq/iKByPstIEdBpKGBLDQha9RU/gz7W83oBqRH3lXIi
	QnxUcxKfwDo47mgzH3Q==
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr3714965eec.38.1796207939833;
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm58172718eec.4.2026.12.02.02.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  2 Dec 2026 17:38:53 +0700
Message-ID: <20261202103853.3885406-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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

This reverts commit f918e380449880824c415a39214b553aa7f64d5d.

Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
This exposes a bug in onboard_usb_dev, which loops in deferred probing
for about 90 seconds during boot, and systemd goes into emergency mode.

A fix for onboard_usb_dev has been posted [1] but has not yet been
reviewed. Revert this commit until the bug is fixed.

Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
Signed-off-by: James Clark <jjc@jclark.com>
---
I am sending this revert at the request of Thorsten Leemhuis, the Linux
kernel regression tracker (see the last Link: above).

Tested on a BeagleY-AI: with this revert on top of
v7.4-rc5-48-g693c2e04e3f1, it boots normally.

 arch/arm64/Kconfig           | 1 -
 arch/arm64/Kconfig.platforms | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..dc4292f29a7f 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -196,7 +196,6 @@ config ARM64
 		if DYNAMIC_FTRACE_WITH_ARGS
 	select HAVE_SAMPLE_FTRACE_DIRECT
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
-	select HAVE_SHARED_GPIOS
 	select HAVE_BUILDTIME_MCOUNT_SORT
 	select HAVE_EFFICIENT_UNALIGNED_ACCESS
 	select HAVE_EXIT_THREAD
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..c52dc955df5f 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -37,6 +37,7 @@ config ARCH_APPLE
 	bool "Apple Silicon SoC family"
 	select APPLE_AIC
 	select APPLE_PMGR_PWRSTATE if PM
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for Apple's in-house ARM SoC family, such
 	  as the Apple M1.
@@ -336,6 +337,7 @@ config ARCH_QCOM
 	select GPIOLIB
 	select PINCTRL
 	select HAVE_PWRCTRL if PCI
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for the ARMv8 based Qualcomm chipsets.
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1

